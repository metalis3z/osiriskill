#!/usr/bin/env bash
# osiriskill: UserPromptSubmit hook.
# Reads the prompt, finds which Roblox fields it asks for (building, lighting, ui, mesh)
# and tells Claude to load exactly those skills. Prompts not about Roblox get no output.
# Needs only bash and awk (Git Bash on Windows, macOS, Linux). Any failure exits 0 silently.

input=$(cat 2>/dev/null) || exit 0

context=$(printf '%s' "$input" | awk '
BEGIN { RS = "\001" }
{
  # prompt string from the hook JSON
  if (!match($0, /"prompt"[ \t]*:[ \t]*"([^"\\]|\\.)*"/)) exit
  p = substr($0, RSTART, RLENGTH)
  sub(/^"prompt"[ \t]*:[ \t]*"/, "", p); sub(/"$/, "", p)
  gsub(/\\[nrt]/, " ", p)
  p = tolower(p)
  gsub(/[^a-z0-9]+/, " ", p)
  text = " " p " "
  n = split(p, w, " ")

  verbs = " buat buatin bikin bikinin bangun tambah tambahin tambahkan ubah ganti perbaiki benerin fix rombak pasang pasangin generate desain design make create build add update rapihin rapikan upgrade improve setup tata susun "
  conj = " dan serta plus juga sama lalu kemudian terus and "

  # Not a game field: websites, Claude setup
  block = " website web html css portofolio claude skill skills hook hooks mcp "
  split("landing page|settings json", blockp, "|")
  for (i = 1; i <= n; i++) if (index(block, " " w[i] " ")) exit
  for (k in blockp) if (index(text, " " blockp[k] " ")) exit

  field[1] = "building"; field[2] = "lighting"; field[3] = "ui"; field[4] = "mesh"
  strong["building"] = "terrain|bangunan|building|interior|dekor|dekorasi|furnitur|furniture|ruangan|kamar|lobby|gunung|bukit|lembah|sungai|tebing|deathrun|greybox|blockout|part to terrain|materialvariant|material variant|material generator|materialcolors"
  object["building"] = "map|rumah|gedung|kota|desa|zona|pohon|batu|prop|props|tanaman|jalan"
  strong["lighting"] = "lighting|pencahayaan|cahaya|atmosphere|atmosfer|skybox|sky|bloom|colorcorrection|color correction|sunrays|sun rays|depthoffield|depth of field|pointlight|spotlight|surfacelight|volumetric|volumetrik|god rays|godrays|cuaca|weather|blizzard|clocktime|efek hujan|efek salju"
  object["lighting"] = ""
  strong["ui"] = "ui|gui|hud|screengui|surfacegui|billboardgui|menu|inventory|inventori|tombol|button|hotbar|hp bar|bar hp|health bar|progress bar|round bar|9 slice|nine slice|9slice|sprite sheet|spritesheet|flipbook|figma|photoshop|uistroke|uicorner|scrollingframe"
  object["ui"] = ""
  strong["mesh"] = "blender|decimate|uv|fbx|topologi|topology|retopologi|retopology|retopo|subdivision|subdiv|sculpt|low poly|lowpoly|poly count|polycount|bulk import"
  object["mesh"] = "mesh|model|poly"

  nstrong = 0; nobj = 0; hasconj = 0
  for (i = 1; i <= n; i++) if (index(conj, " " w[i] " ")) hasconj = 1
  for (f = 1; f <= 4; f++) {
    name = field[f]
    m = split(strong[name], kw, "|")
    for (j = 1; j <= m; j++) {
      pos = index(text, " " kw[j] " ")
      if (pos && (!(name in spos) || pos < spos[name])) spos[name] = pos
    }
    if (name in spos) nstrong++
    if (object[name] == "") continue
    m = split(object[name], kw, "|")
    for (i = 1; i <= n; i++) for (j = 1; j <= m; j++) {
      if (w[i] != kw[j]) continue
      if ((i > 1 && index(verbs, " " w[i-1] " ")) || (i > 2 && index(verbs, " " w[i-2] " "))) {
        if (!(name in opos) || i < opos[name]) opos[name] = i
      }
    }
    if (name in opos) nobj++
  }
  if (nstrong > 0 && !hasconj) { for (k in opos) delete opos[k]; nobj = 0 }
  if (nstrong == 0 && nobj > 1) {
    best = ""; for (k in opos) if (best == "" || opos[k] < opos[best]) best = k
    for (k in opos) if (k != best) delete opos[k]
  }

  # order of appearance in the prompt
  cnt = 0
  for (k in spos) { cnt++; nm[cnt] = k; ps[cnt] = spos[k] }
  for (k in opos) if (!(k in spos)) {
    cnt++; nm[cnt] = k; s = 1; for (i = 1; i < opos[k]; i++) s += length(w[i]) + 1; ps[cnt] = s
  }
  for (a = 1; a <= cnt; a++) for (b = a + 1; b <= cnt; b++) if (ps[b] < ps[a]) {
    t = nm[a]; nm[a] = nm[b]; nm[b] = t; t = ps[a]; ps[a] = ps[b]; ps[b] = t
  }

  if (cnt > 0) {
    list = ""; names = ""
    for (a = 1; a <= cnt; a++) {
      list = list (a > 1 ? ", " : "") "`osiriskill:" nm[a] "`"
      names = names (a > 1 ? ", " : "") nm[a]
    }
    printf "<osiriskill>Bidang Roblox yang diminta: %s. Muat skill %s dengan Skill tool sebelum mulai, lalu ikuti isinya. Satu bidang = satu skill: jangan muat skill osiriskill lain yang bidangnya tidak diminta user.</osiriskill>", names, list
  } else if (index(text, " roblox ") || index(text, " studio ")) {
    printf "<osiriskill>Topik Roblox. Skill osiriskill: `osiriskill:building` (map, terrain, bangunan, interior, prop), `osiriskill:lighting` (Lighting, sky, atmosphere, lampu, cuaca), `osiriskill:ui` (UI/GUI game), `osiriskill:mesh` (model di Blender). Muat hanya skill yang bidangnya diminta user; kalau tidak ada yang cocok, jangan muat.</osiriskill>"
  }
}' 2>/dev/null) || exit 0

[ -z "$context" ] && exit 0
# context has no double quotes or backslashes, so it is safe inside a JSON string
printf '{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"%s"}}\n' "$context"
exit 0
