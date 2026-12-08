#!/usr/bin/env bash
# osiriskill: UserPromptSubmit hook.
# Reads the prompt, finds which Roblox fields it asks for (building, lighting, ui, mesh, vfx)
# and tells Claude to load exactly those skills. Website prompts, and Claude-setup or other-app
# prompts that do not name Roblox/Studio/game, get no output.
# Needs only bash and awk (Git Bash on Windows, macOS, Linux). Any failure exits 0 silently.

input=$(cat 2>/dev/null) || exit 0

context=$(printf '%s' "$input" | awk '
BEGIN { RS = "\001" }
{
  # prompt string from the hook JSON
  if (!match($0, /"prompt"[ \t]*:[ \t]*"([^"\\]|\\.)*"/)) exit
  p = substr($0, RSTART, RLENGTH)
  sub(/^"prompt"[ \t]*:[ \t]*"/, "", p); sub(/"$/, "", p)
  # automated background-task events are not user prompts
  if (index(p, "<task-notification>")) exit
  gsub(/\\[nrt]/, " ", p)
  p = tolower(p)
  gsub(/[^a-z0-9]+/, " ", p)
  # phrases that look like game words but are not ("slash command", "pohon keputusan")
  gsub(/(^| )slash commands?( |$)/, " ", p); gsub(/(^| )pohon keputusan( |$)/, " ", p)
  text = " " p " "
  n = split(p, w, " ")

  verbs = " buat buatin bikin bikinin bangun tambah tambahin tambahkan ubah ganti perbaiki benerin fix rombak pasang pasangin generate desain design make create build add update rapihin rapikan upgrade improve setup tata susun "
  conj = " dan serta plus juga sama lalu kemudian terus dengan and "

  # "studio" alone means Roblox Studio, but not Visual Studio / Android Studio
  studio = 0
  for (i = 1; i <= n; i++) if (w[i] == "studio" && !(i > 1 && (w[i-1] == "visual" || w[i-1] == "android"))) studio = 1
  # Roblox context: these words mark the prompt as Roblox work
  rbx = studio || index(text, " roblox ") || index(text, " luau ") || index(text, " game ") || index(text, " gim ")

  # Websites, Claude setup and other apps: skip unless the prompt also names Roblox/Studio/game
  # ("UI shop roblox, referensi dari website", "pakai mcp roblox buat map" still route)
  setup = " website web html css portofolio claude skill skills hook hooks mcp aplikasi app android ios react flutter vue nextjs python excel vscode "
  if (!rbx) {
    if (index(text, " landing page ")) exit
    for (i = 1; i <= n; i++) if (index(setup, " " w[i] " ")) {
      # "efek skill" / "skill effect" is a VFX request, not Claude skill setup
      if ((w[i] == "skill" || w[i] == "skills") && ((i > 1 && w[i-1] == "efek") || (i < n && (w[i+1] == "effect" || w[i+1] == "effects" || w[i+1] == "vfx")))) continue
      exit
    }
    if (index(text, " settings json ") || index(text, " visual studio ") || index(text, " android studio ")) exit
  }

  field[1] = "building"; field[2] = "lighting"; field[3] = "ui"; field[4] = "mesh"; field[5] = "vfx"
  strong["building"] = "terrain|bangunan|building|interior|dekor|dekorasi|furnitur|furniture|ruangan|kamar|lobby|gunung|bukit|lembah|sungai|tebing|deathrun|greybox|blockout|part to terrain|materialvariant|material variant|material generator|materialcolors"
  object["building"] = "map|rumah|gedung|kota|desa|zona|pohon|batu|prop|props|tanaman|jalan"
  strong["lighting"] = "lighting|pencahayaan|cahaya|atmosphere|atmosfer|skybox|sky|bloom|colorcorrection|color correction|sunrays|sun rays|depthoffield|depth of field|pointlight|spotlight|surfacelight|volumetric|volumetrik|god rays|godrays|cuaca|weather|blizzard|clocktime|lampu|hujan|petir|kabut|fog|badai"
  object["lighting"] = ""
  strong["ui"] = "ui|gui|hud|screengui|surfacegui|billboardgui|menu|shop|toko|popup|inventory|inventori|tombol|button|hotbar|hp bar|bar hp|health bar|progress bar|round bar|9 slice|nine slice|9slice|sprite sheet|spritesheet|flipbook|figma|photoshop|uistroke|uicorner|scrollingframe"
  object["ui"] = ""
  strong["mesh"] = "blender|decimate|uv|fbx|topologi|topology|retopologi|retopology|retopo|subdivision|subdiv|sculpt|low poly|lowpoly|poly count|polycount|bulk import"
  # "model"/"poly" alone are too generic outside a Roblox prompt ("model machine learning")
  object["mesh"] = rbx ? "mesh|model|poly" : "mesh"
  strong["vfx"] = "vfx|particle|particles|partikel|particleemitter|particle emitter|beam|beams|trail|trails|flipbook|slash|aura|hit effect|hit vfx|efek hit|impact|projectile|proyektil|shockwave|emit|emitcount|efek skill|skill effect|skill effects"
  object["vfx"] = ""
  # weather particles belong to lighting: generic particle words + weather word = lighting, not vfx
  vfxgeneric = " particle particles partikel particleemitter particle emitter emit emitcount beam beams "
  weather = " hujan salju badai petir blizzard cuaca weather rain snow storm kabut fog lampu "
  # words that also mean other things ("install uv", "menu di cli"): count only in a Roblox prompt
  ambig = " uv slash trail trails impact emit menu button shop toko popup "

  nstrong = 0; nobj = 0; hasconj = 0
  for (i = 1; i <= n; i++) if (index(conj, " " w[i] " ")) hasconj = 1
  for (f = 1; f <= 5; f++) {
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
  if (!rbx) for (f = 1; f <= 5; f++) {
    name = field[f]
    if (!(name in spos)) continue
    clear = 0; m = split(strong[name], kw, "|")
    for (j = 1; j <= m; j++) if (index(text, " " kw[j] " ") && !index(ambig, " " kw[j] " ")) clear = 1
    if (!clear) { delete spos[name]; nstrong-- }
  }
  if ("vfx" in spos) {
    wx = 0; for (i = 1; i <= n; i++) if (index(weather, " " w[i] " ")) wx = 1
    if (wx) {
      spec = 0; m = split(strong["vfx"], kw, "|")
      for (j = 1; j <= m; j++) if (index(text, " " kw[j] " ") && !index(vfxgeneric, " " kw[j] " ")) spec = 1
      if (!spec) {
        if (!("lighting" in spos)) { spos["lighting"] = spos["vfx"]; nstrong++ }
        delete spos["vfx"]; nstrong--
      }
    }
  }
  # "flipbook" is shared by ui (sprite sheet) and vfx (particle texture): the other words decide
  if (("vfx" in spos) && ("ui" in spos) && index(text, " flipbook ")) {
    ov = 0; m = split(strong["vfx"], kw, "|")
    for (j = 1; j <= m; j++) if (kw[j] != "flipbook" && index(text, " " kw[j] " ")) ov = 1
    ou = 0; m = split(strong["ui"], kw, "|")
    for (j = 1; j <= m; j++) if (kw[j] != "flipbook" && index(text, " " kw[j] " ")) ou = 1
    if (ou && !ov) { delete spos["vfx"]; nstrong-- }
    else if (ov && !ou) { delete spos["ui"]; nstrong-- }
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
    printf "<osiriskill>Bidang Roblox yang diminta: %s. Muat skill %s dengan Skill tool sebelum mengerjakan (sesudah pertanyaan awal, bila ada), lalu ikuti isinya. Satu bidang = satu skill: jangan muat skill osiriskill lain yang bidangnya tidak diminta user.</osiriskill>", names, list
  } else if (rbx) {
    printf "<osiriskill>Topik Roblox. Skill osiriskill: `osiriskill:building` (map, terrain, bangunan, interior, prop), `osiriskill:lighting` (Lighting, sky, atmosphere, lampu, cuaca), `osiriskill:ui` (UI/GUI game), `osiriskill:mesh` (model di Blender), `osiriskill:vfx` (partikel efek, slash, aura, hit, projectile, beam efek). Muat hanya skill yang bidangnya diminta user; kalau tidak ada yang cocok, jangan muat.</osiriskill>"
  }
}' 2>/dev/null) || exit 0

[ -z "$context" ] && exit 0
# context has no double quotes or backslashes, so it is safe inside a JSON string
printf '{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"%s"}}\n' "$context"
exit 0
