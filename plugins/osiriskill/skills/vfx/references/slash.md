# Slash

Sumber utama: note `VFX - Slash`. Tiga resep tutorial (A Silme, B VoiceLessDev34 Part 2, C Twist VFX) dan satu showcase (Pidgey, di `style.md`). Resep lengkap ketiga tutorial, termasuk hierarki Explorer, semua tabel properti, dan script, ada di bagian akhir file ini.

## Kapan dipakai
Efek tebasan pedang/senjata: slash bulan sabit satu tekstur (paling sederhana), slash dua tebasan dengan angin, sampai slash anime berlapis dengan beam, partikel kecil, efek tanah, dan debris. Ada tiga tutorial (Silme, VoiceLessDev34 Part 2, Twist VFX) dan satu showcase (Pidgey).

## Langkah membuat
1. Buat Part pembawa efek (dibuat transparan), tambah Attachment, lalu ParticleEmitter di dalam Attachment — (Sword Slash VFX - Silme, 0:08–0:20); (How to make VFX Part 2 - VoiceLessDev34, 1:25–2:02) (Part "SlashVFX" Transparency 0.9); (Slash VFX Wind Breathing - Twist VFX, 0:13).
2. Pasang tekstur slash, biasanya flipbook 4x4 OneShot — (Sword Slash VFX - Silme, 0:24–1:33); (How to make VFX Part 2 - VoiceLessDev34, 2:14–2:35). Twist VFX mencari tekstur slash "tajam dan pecah" di ZonitoVisuals — (Slash VFX Wind Breathing - Twist VFX, 1:10).
3. Orientation VelocityPerpendicular dengan Speed 0.001 supaya slash tetap rata dan tidak hilang — (Sword Slash VFX - Silme, 0:49, 1:39); (How to make VFX Part 2 - VoiceLessDev34, 4:35–4:50); (Slash VFX Wind Breathing - Twist VFX, 0:25, 1:00).
4. Lifetime pendek: 0.3 — (Slash VFX Wind Breathing - Twist VFX, 0:20), (How to make VFX Part 2 - VoiceLessDev34, 4:08); Silme memakai 1 — (Sword Slash VFX - Silme, 0:49).
5. Beri RotSpeed supaya slash berputar sepanjang lifetime; RotSpeed = derajat per detik, lifetime pendek butuh nilai besar (Twist: -180 sampai 500; VoiceLessDev34: -400) — (Slash VFX Wind Breathing - Twist VFX, 1:40, 4:08); (How to make VFX Part 2 - VoiceLessDev34, 3:17).
6. EmissionDirection Top/Bottom membalik arah tekstur — (Slash VFX Wind Breathing - Twist VFX, 3:45).
7. Matikan Enabled (atau Rate 0) dan putar sekali lewat Emit — (Slash VFX Wind Breathing - Twist VFX, 1:10); (How to make VFX Part 2 - VoiceLessDev34, 2:38); (Sword Slash VFX - Silme, 4:36) (Rate 0, `Emit(1)`).
8. Lapisi beberapa tekstur slash (lapisan gelap di bawah dengan ZOffset kecil, lapisan glow kecil Brightness tinggi, spek kecil dengan Size/Rotation acak). Boleh banyak tekstur karena tiap emitter hanya emit 1 — (Slash VFX Wind Breathing - Twist VFX, 2:16–8:40).
9. Saat mengedit, Retime ×0.5 supaya gerak terlihat; kembalikan ×2 untuk game — (Slash VFX Wind Breathing - Twist VFX, 2:45).
10. Fade akhir: Transparency 0 sampai time 0.5, lalu linear ke 1 — (Slash VFX Wind Breathing - Twist VFX, 9:05).
11. Tambah angin/spike di sekitar slash (wind1, wind2, Spikes) dengan RotSpeed acak dan Size ease-out — (How to make VFX Part 2 - VoiceLessDev34, 5:29–12:56).
12. Tambah beam melengkung di sekitar slash — (Slash VFX Wind Breathing - Twist VFX, 9:48–21:05) (detail di `beam-trail.md`).
13. Tambah beberapa Part "vfx" transparan di sepanjang slash berisi bintang dan spek yang mengikuti arah slash (EmissionDirection Back, LockedToPart, Acceleration -5, 0, 0) — (Slash VFX Wind Breathing - Twist VFX, 21:30–25:00).
14. Slash kedua: duplikat Attachment lalu putar (Slash1, Slash2) — (How to make VFX Part 2 - VoiceLessDev34, 13:55–14:16); atau duplikat Model jadi windSlash2 — (Slash VFX Wind Breathing - Twist VFX, 33:40).
15. Picu dengan script yang disinkronkan dengan animasi — (Sword Slash VFX - Silme, 4:38–5:11); (Slash VFX Wind Breathing - Twist VFX, 26:03–35:00). Lihat `scripting.md`.
16. Opsional: efek tanah, impact flash, Highlight, debris — (Slash VFX Wind Breathing - Twist VFX, 35:36–50:50). Lihat `hit-impact.md`.
17. Gunakan video referensi slash lain untuk latihan — (Slash VFX Wind Breathing - Twist VFX, 49:30).

## Resep per sumber
Resep A "Silme slash bulan sabit merah-hitam" — Sword Slash VFX - Silme (ReplicatedStorage > Effect > Hitbox (Part) > Attachment > ParticleEmitter):

| Instance | Properti | Nilai |
|---|---|---|
| ParticleEmitter | Texture | rbxassetid://14683647384 |
| | Color | [255, 255, 255] |
| | LightEmission / LightInfluence | 0 / 1 |
| | Orientation | VelocityPerpendicular |
| | Size / Squash / Transparency / ZOffset | 10 / 0 / 0 / 0 |
| | EmissionDirection / Enabled | Top / dicentang |
| | Lifetime | 1 |
| | Rate | 2 saat membuat; 0 setelah dipindah ke ReplicatedStorage |
| | Rotation / RotSpeed | 0 / 0 |
| | Speed / SpreadAngle | 0.001 / 0, 0 |
| | Shape / ShapeInOut / ShapeStyle | Box / Outward / Volume |
| | FlipbookLayout / BlendFrames / Framerate / Mode / StartRandom | Grid4x4 / dicentang / 1 / OneShot / tidak dicentang |
| | Acceleration / Drag / TimeScale / VelocityInheritance | 0, 0, 0 / 0 / 1 / 0 |
| | LockedToPart / WindAffectsDrag | tidak dicentang |
| Hitbox (Part) | Color / Material / Transparency | [163, 162, 165] / Plastic / 0 di Studio; saat clone: Anchored true, CanCollide false, Transparency 1, CFrame `hrp.CFrame * CFrame.new(0, 0, -3)` |

Resep B "VoiceLessDev34 slash ungu + angin" — How to make VFX Part 2 - VoiceLessDev34 (Workspace > SlashVFX (Part, Transparency 0.9) > Slash1/Slash2 (Attachment, Visible ✘) > Slash, Spikes2, wind1, wind1, Spikes1, wind2):

| Instance | Properti | Nilai |
|---|---|---|
| Slash | Texture | rbxassetid://13805841956 (alternatif 17237002554) |
| | Color | [170, 85, 255] |
| | LightEmission / LightInfluence | 1 / 1 |
| | Orientation / Size | VelocityPerpendicular / 5 |
| | Enabled / Lifetime / Rate | ✘ / 0.3 / 1 |
| | Rotation / RotSpeed / Speed / SpreadAngle | 0 / -400 / 0.001 / 0, 0 |
| | FlipbookLayout / Mode / Framerate | Grid4x4 / OneShot / 1 |
| | LockedToPart | ✔ |
| wind1 (dua buah) | Texture | rbxassetid://13832097149 |
| | Color / LightEmission / LightInfluence | [170, 85, 255] / 1 / 1 |
| | Orientation | VelocityPerpendicular |
| | Size | NumberSequence dari plugin: 12 titik, Min 0, Max 5, Env 1, ease-out naik |
| | Transparency | 0 sampai Time 0.901, lalu 1 di Time 1 |
| | Enabled / Lifetime / Rate | ✘ / 0.5 / 20 |
| | Rotation / RotSpeed / Speed / SpreadAngle | -360, 360 / 100, 400 / 0.001 / 15, -15 |
| | LockedToPart | ✔ |
| wind2 | Texture / Color | rbxassetid://14858385745 / [255, 255, 255]; lainnya sama dengan wind1 |
| Spikes1, Spikes2 | Texture / Color | rbxassetid://16009567511 / [170, 85, 255] |
| | LightEmission / LightInfluence / Orientation | 1 / 1 / VelocityPerpendicular |
| Semua emitter | Attribute | EmitCount (nilai tidak terbaca); Emit di plugin 12 |

Resep C "Twist VFX wind breathing" — Slash VFX Wind Breathing - Twist VFX. Resep lengkap (hierarki, beam, partikel vfx, ground, mesh, Highlight, impact, debris, efek pedang, dua script) sangat panjang; baca bagian "Resep lengkap per sumber" > Slash VFX Wind Breathing - Twist VFX di bawah. Inti lapisan slash partikel (Part slash > Attachment; semua Orientation VelocityPerpendicular, LightInfluence 0, Speed 0.001 atau 0, Enabled off, atribut EmitCount; setelah retime Lifetime 0.6 dan Rate 10, di game Lifetime 0.3):

| Instance | Properti | Nilai |
|---|---|---|
| Layered Slash whitegreyblack | Texture / Color / Brightness / Size | rbxassetid://13780268621 / [40, 88, 36] / 1 / 7 |
| | RotSpeed / EmissionDirection / ZOffset | -180 (sebelum retime) / Top / 0 |
| Grey Slash 4 | Texture / Color / Brightness / Size / ZOffset | rbxassetid://84127812322926 / [40, 88, 36] / 0 / 9 / -0.02 |
| Slash28 | Texture / Color / Brightness / Size | rbxassetid://99925185052573 / [45, 88, 37] / 5 / 10 |
| | Rotation / RotSpeed / EmissionDirection / ZOffset | 180 / 400 / Bottom / 0.1 |
| Slash28 (copy) | Color / Brightness / Size / ZOffset | [143, 161, 79] / 10 / 10.2885 / -0.1 (nilai terakhir yang terlihat 5:50) |
| Shaded Slash 28 | Texture / Color / Brightness / Size | rbxassetid://139123885500807 / [45, 88, 37] / 20 / 9.41406 |
| | Rotation / RotSpeed / Speed / EmissionDirection / ZOffset | 240 / 400 / 0 / Top / 0.1 |
| | Flipbook | Grid4x4, BlendFrames on, OneShot |
| Glowing Slash | Texture / Color / Brightness / Size | rbxassetid://13580352351 / [45, 88, 37] / 20 / 11.9939 |
| | Rotation / RotSpeed / Speed / EmissionDirection / ZOffset | 20 / -180 / 0 / Bottom / 0.1 |
| | Flipbook | Grid4x4, BlendFrames on, OneShot |
| Small Slash 2 (×2) | Texture / Color / Brightness | rbxassetid://13580362430 / [45, 88, 37] / 30 |
| | Size / Rotation / RotSpeed | NumberSequence (acak ±1.5) / range mulai 170 / 100 |
| | EmissionDirection / ZOffset / EmitCount | Bottom / 0.1 / 5 (dari suara) |
| 7 emitter (semua kecuali Glowing Slash) | Transparency | 0 di time 0–0.5, linear ke 1 di time 1 |

Showcase Pidgey (bukan tutorial, tanpa nilai) — (Excalibur Morgan Showcase - Pidgey, 0:16–0:17): charge dengan aura magenta panjang di belakang karakter, lalu slash merah besar bentuk V/lengkung, garis ungu lurus horizontal dengan flare putih, star flare 4 sudut merah-putih, titik-titik partikel ungu.

## Perbedaan antar sumber
- Lifetime: 1 (Sword Slash VFX - Silme) vs 0.3 (How to make VFX Part 2 - VoiceLessDev34, Slash VFX Wind Breathing - Twist VFX).
- LightInfluence: 1 (Silme, VoiceLessDev34) vs 0 (Twist VFX).
- Rotasi: Silme tanpa rotasi (RotSpeed 0); VoiceLessDev34 RotSpeed -400; Twist VFX RotSpeed -180 sampai 500 dengan Rotation berbeda per lapisan.
- Warna: tekstur berwarna dengan Color putih (Silme) vs Color ungu [170, 85, 255] (VoiceLessDev34) vs hijau gelap [40, 88, 36]/[45, 88, 37] (Twist VFX).
- Pemicu: script server di Tool, `Emit(1)` (Silme); plugin emit tanpa script (VoiceLessDev34); script `Emit(GetAttribute("EmitCount"))` disinkronkan Moon Animator (Twist VFX).

## Tidak terbaca / tidak pasti
- Silme: ID panel VFX Studio 16791404888 vs Texture terpasang 14683647384; AnimationId 139035392991900 atau 139835392991900.
- VoiceLessDev34: Orientation Slash1/Slash2 tidak tampil (diputar dengan Rotate tool); nilai EmitCount tidak terbaca; Spikes2 Color [170, 85, 255] atau [255, 255, 255].
- Twist VFX: warna akhir Layered Slash dan Grey Slash 4 ([40, 88, 36] vs [45, 88, 37] saat 7 emitter dipilih); Rotation range Small Slash 2 "170, 1.." (angka kedua tertutup kursor).

## Resep lengkap per sumber
Isi note sumber apa adanya (langkah, resep, script, nilai yang tidak pasti). Pakai satu sumber utuh, jangan dicampur.

### Sword Slash VFX - Silme
Judul video: How to Make a Sword Slash VFX in ROBLOX Studio (Beginner Friendly)
- **Link:** https://www.youtube.com/watch?v=sXCFozRopB4
- **Kanal:** Silme · **Durasi:** 6:53 · **Upload:** 2026-06-07
- **Style yang terlihat:** anime/stylized (slash bulan sabit merah-hitam dari tekstur flipbook)
- **Tool/plugin/script yang dipakai:** plugin VFX Studio (gratis, tab Textures > Flipbook) untuk memilih tekstur slash; model pedang "Minecraft Diamond Sword" dan audio "sword slash" dari Toolbox/Creator Store; Script + LocalScript + RemoteEvent di dalam Tool

#### Isi singkat
Video tanpa narasi suara; instruksi berupa teks di layar. Membuat slash dengan satu ParticleEmitter bertekstur flipbook 4x4 di dalam Attachment pada sebuah Part, lalu menyimpan part itu (diganti nama `Hitbox`) di folder `Effect` di ReplicatedStorage. Pedang dari Toolbox diberi LocalScript (tombol E memicu RemoteEvent) dan Script server yang memutar animasi, suara, meng-clone `Hitbox` di depan karakter, `Emit(1)` slash, dan memberi damage lewat `Touched`. Diuji pada NPC dari Toolbox. Tidak ada chapter.

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 0:06 | Teks: perlu plugin VFX Studio (gratis) | Tombol "VFX Studio" di tab Plugins |
| 0:08 | Buat Part yang akan berisi slash | Menu Part: Block/Sphere/Wedge/Corner Wedge/Cylinder; part yang tampil berbentuk bola |
| 0:12–0:20 | Tambah Attachment di dalam Part, lalu ParticleEmitter di dalam Attachment | `Workspace > Part > Attachment > ParticleEmitter` |
| 0:24–0:37 | Buka VFX Studio, Textures > filter Flipbook, pilih slash merah-hitam | Panel detail: ID `16791404888`, Keywords `Slashes, 4x4` |
| 0:41–0:47 | Salin ID, tempel di properti Texture ParticleEmitter | Texture yang terpasang: `rbxassetid://14683647384` (berbeda dari ID di panel; lihat bagian Tidak pasti) |
| 0:49–1:01 | Teks: "Set Speed at 0.001, Rate at 2 and Lifetime at 1" | Speed `0.001`, Rate `2`, Lifetime `1` (awal: Lifetime 5,10; Rate 20; Speed 5) |
| 1:10–1:14 | Teks: "Make the effect bigger by editing the Size proprety, i put mine at 10" | Size `10` |
| 1:16–1:20 | Cek bagian Particles | Drag 0, LockedToPart tidak dicentang, TimeScale 1, VelocityInheritance 0, WindAffectsDrag tidak dicentang |
| 1:22–1:26 | Teks: "Put FlipBookLayout at Grid 4x4 (It depends of the texture some are 8x8 or 2x2)" | FlipbookLayout `Grid4x4`, FlipbookBlendFrames dicentang, FlipbookFramerate 1 |
| 1:29–1:33 | Teks: "Then Set FlipbookMode at OneShot" | FlipbookMode `OneShot`, FlipbookStartRandom tidak dicentang |
| 1:39–1:47 | Teks: "Change the orientation to VelocityPerpendicular" | Orientation: dicoba `VelocityParallel` dulu, akhirnya `VelocityPerpendicular` |
| 1:55–2:02 | Buka color picker Color; teks "We got our effect pretty much ready. You can customize it as you like" | Color tetap `[255, 255, 255]` (HTML `#ffffff`) |
| 2:12–2:48 | Teks: "Now let's use this to make a working sword!"; "Get any sword model, i will get one from the toolbox" | Pencarian Creator Store `sword`; dipakai "Minecraft Diamond Sword" (Tool) ke StarterPack |
| 2:51–3:07 | Uji pedang di Play; di menu Settings, Graphics Mode diubah ke Manual dan Graphics Quality diatur | Nilai kualitas tidak terbaca |
| 3:16–3:20 | Teks: "Delete everything inside except the Handle" | Isi awal tool: `SwordScript`, `LocalScript`, `Handle`, `Animation` |
| 3:28 | Teks: "Now add a Script, a Local Script and a Remote Event" | Tool: `Script`, `LocalScript`, `RemoteEvent`, `Handle` |
| 3:49–4:25 | Teks: "Create a folder named Effect in ReplicatedStorage and add the part that contains the slash inside" | `ReplicatedStorage > Effect > Hitbox > Attachment > ParticleEmitter` (Part diganti nama `Hitbox`) |
| 4:36 | Teks: "And dont forget to put the Rate proprety at 0 for the particle emitter" | Rate `0` |
| 4:38–4:46 | Tulis LocalScript; teks "All script will be in description", "The event will fire everytime we..." | Lihat Script 1 |
| 4:48–4:52 | Teks: "Let's add a sound and put it inside the tool" | Cari audio `sword slash`; Sound bernama `sword slash and impact` di dalam Tool |
| 4:58–5:11 | Tulis Script server; teks "Replace the sound name and the animation ID by yours"; tambah `local damage = 30` dan ganti `TakeDamage(10)` menjadi `TakeDamage(damage)` | Lihat Script 2 |
| 5:14–5:24 | Teks: "Now that everything is done, let's add some npc to test our sword" | NPC kuning-biru dari Creator Store (kategori Characters), disebar di Workspace |
| 5:39–6:50 | Uji: tekan E, karakter mengayun, slash merah muncul di depan, NPC kena damage. Teks "It works pretty well and do some damage" | — |

#### Resep lengkap (untuk membuat ulang 1:1)
##### Hierarki Explorer
```
ReplicatedStorage
└─ Effect (Folder)
   └─ Hitbox (Part, bentuk bola dari menu Part)
      └─ Attachment
         └─ ParticleEmitter (slash)
StarterPack
└─ Minecraft Diamond Sword (Tool dari Toolbox)
   ├─ sword slash and impact (Sound)
   ├─ Script
   ├─ LocalScript
   ├─ RemoteEvent
   └─ Handle
```

##### Properti
| Instance | Properti | Nilai |
|---|---|---|
| ParticleEmitter | Texture | `rbxassetid://14683647384` |
| ParticleEmitter | Color | `[255, 255, 255]` |
| ParticleEmitter | LightEmission | 0 |
| ParticleEmitter | LightInfluence | 1 |
| ParticleEmitter | Orientation | VelocityPerpendicular |
| ParticleEmitter | Size | 10 |
| ParticleEmitter | Squash | 0 |
| ParticleEmitter | Transparency | 0 |
| ParticleEmitter | ZOffset | 0 |
| ParticleEmitter | EmissionDirection | Top |
| ParticleEmitter | Enabled | dicentang |
| ParticleEmitter | Lifetime | 1 |
| ParticleEmitter | Rate | 2 saat membuat; `0` setelah dipindah ke ReplicatedStorage (4:36) |
| ParticleEmitter | Rotation / RotSpeed | 0 / 0 |
| ParticleEmitter | Speed | 0.001 |
| ParticleEmitter | SpreadAngle | 0, 0 |
| ParticleEmitter | Shape / ShapeInOut / ShapeStyle | Box / Outward / Volume |
| ParticleEmitter | FlipbookLayout | Grid4x4 |
| ParticleEmitter | FlipbookBlendFrames | dicentang |
| ParticleEmitter | FlipbookFramerate | 1 |
| ParticleEmitter | FlipbookMode | OneShot |
| ParticleEmitter | FlipbookStartRandom | tidak dicentang |
| ParticleEmitter | Acceleration | 0, 0, 0 |
| ParticleEmitter | Drag / TimeScale / VelocityInheritance | 0 / 1 / 0 |
| ParticleEmitter | LockedToPart / WindAffectsDrag | tidak dicentang |
| Hitbox (Part) | Color / Material / Transparency | `[163, 162, 165]` Medium stone grey / Plastic / 0 (di Studio). Script mengubah saat clone: Anchored true, CanCollide false, Transparency 1, CFrame `hrp.CFrame * CFrame.new(0, 0, -3)` |
| Animation (dibuat script) | AnimationId | `rbxassetid://139035392991900` atau `139835392991900` (lihat Tidak pasti); diganti animasi sendiri |

#### Script
##### Script 1: LocalScript di Tool (4:44)
```lua
local UIS = game:GetService("UserInputService")

local cooldown = 1
local attack = false

UIS.InputBegan:Connect(function(inp, p)
	if p then return end
	if attack then return end
	attack = true

	if inp.KeyCode == Enum.KeyCode.E then
		script.Parent.RemoteEvent:FireServer()
	end

	wait(cooldown)
	attack = false
end)
```

##### Script 2: Script (server) di Tool (5:00–5:11)
```lua
local event = script.Parent.RemoteEvent
local RE = game:GetService("ReplicatedStorage")
local damage = 30

event.OnServerEvent:Connect(function(plr)
	local char = plr.Character
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local humanoid = char:FindFirstChild("Humanoid")

	local animation = Instance.new("Animation")
	animation.AnimationId = "rbxassetid://139035392991900" -- Replace with your animation ID
	local animationTrack = humanoid:LoadAnimation(animation)
	animationTrack:Play()

	script.Parent["sword slash and impact"]:Play()

	wait(0.1)

	local hitbox = RE.Effect.Hitbox:Clone()
	hitbox.Anchored = true
	hitbox.CanCollide = false
	hitbox.Transparency = 1
	hitbox.CFrame = hrp.CFrame * CFrame.new(0, 0, -3)
	hitbox.Parent = workspace

	wait(0.1)
	hitbox.Attachment.ParticleEmitter:Emit(1)

	game:GetService("Debris"):AddItem(hitbox, 3)

	local hits = {}

	hitbox.Touched:Connect(function(hit)
		if hit.Parent:FindFirstChild("Humanoid") and hit.Parent.Name ~= plr.Name then
			if not hits[hit.Parent] then
				hits[hit.Parent] = true
				hit.Parent.Humanoid:TakeDamage(damage)
			end
		end
	end)
end)
```
Versi pertama (4:58) belum punya baris `local damage = 30` dan memakai `TakeDamage(10)`.

#### Tidak terbaca / tidak pasti
- ID tekstur: panel VFX Studio (0:37) menampilkan ID `16791404888`, tetapi Texture yang tertempel di properti (0:47 dst.) `rbxassetid://14683647384`. Panel itu mungkin menampilkan item lain yang sedang di-hover; tidak bisa dipastikan.
- AnimationId: digit ketiga terbaca `0` pada frame terang dan `8` pada frame gelap (`139035392991900` / `139835392991900`). Ini animasi milik pembuat video; teks layar menyuruh menggantinya dengan animasi sendiri.
- Ukuran dan properti Part/Hitbox selain Color/Material/Transparency tidak ditunjukkan.
- Nilai Graphics Quality yang diatur saat play (3:01) tidak terbaca.
- Nama dan ID asset NPC serta audio "sword slash" tidak ditunjukkan.
- Video tanpa ucapan (hanya musik); semua instruksi dari teks layar.

### How to make VFX Part 2 - VoiceLessDev34
Judul video: How to make VFX in Roblox Studio | Part 2
- **Link:** https://www.youtube.com/watch?v=IjeAJ_bJ0Lg
- **Kanal:** VoiceLessDev34 · **Durasi:** 15:17 · **Upload:** 2024-04-22
- **Style yang terlihat:** anime/stylized, sword slash melingkar ungu-putih dengan garis angin
- **Tool/plugin/script yang dipakai:** ParticleEmitter dengan tekstur flipbook 4x4, Rig Builder (dummy "Rig"), plugin emit (panel Emit/Delay/Duration kiri atas), plugin editor kurva (kanan atas, tombol "Edit Particle"), Script "Textures" berisi daftar Texture ID sebagai komentar.

Seri: How to make VFX Part 1 - VoiceLessDev34 (dasar properti ParticleEmitter) → Part 2 (note ini) → How to make VFX Part 3 - VoiceLessDev34.

#### Isi singkat
Video tanpa narasi suara (musik saja), penjelasan lewat subtitle. Kreator membuat sword slash: satu Part transparan "SlashVFX" berisi Attachment dengan 6 ParticleEmitter (Slash, wind1 x2, wind2, Spikes1, Spikes2), semuanya di-emit dengan plugin, bukan Enabled. Lalu Attachment diduplikat menjadi Slash1 dan Slash2 dan diputar supaya muncul dua tebasan miring di sekitar dummy. Arti tiap properti sudah dibahas di Part 1, jadi di sini hanya nilai yang dipakai.

Bab (dari deskripsi YouTube): 0:00 Introduction and setup · 0:35 Creating the rig and part · 1:58 Developing slash particles · 5:30 Refining particle effects · 8:31 Adding environment effects · 10:03 Finalizing the VFX · 12:15 Scripting and conclusion.

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 0:02–0:04 | Tujuan | Teks: "Hello everyone so today I'm making a sword slash effect"; preview slash ungu melingkari Rig |
| 0:28 | Script "Textures" berisi daftar tekstur | Slash 17237002554 atau 13805841956, Smoke1 13832097149, Smoke2 14858385745, Smoke3 13832097149, Spikes1 16009567511. |
| 0:36–0:58 | Buat dummy dengan Rig Builder dan sebuah Part | Teks: "Alr First we are gonna start by creating a dummy and a part". Rig blocky (tampak R6) |
| 1:25–1:53 | Part ditaruh di depan/di dalam Rig, diberi nama SlashVFX | Transparency 0.9, Color [163,162,165], Material Plastic |
| 1:44–2:02 | Insert Attachment lalu ParticleEmitter | Attachment Position 0,0,0, Orientation 0,0,0 |
| 2:14–2:20 | Texture slash | Texture rbxassetid://13805841956 (dipilih lewat Add Image/tempel ID) |
| 2:29–2:35 | Flipbook | FlipbookLayout Grid4x4, FlipbookMode OneShot, FlipbookFramerate 1, FlipbookStartRandom ✘ |
| 2:38–2:56 | Emission awal | Speed 5 → 0, Rate 20 → 1, Lifetime 5,10 → 1.2, Enabled dimatikan |
| 3:17–3:44 | Rotasi slash | Lifetime 0.25, Rotation 90, RotSpeed -400, Speed 0 |
| 3:53–4:05 | Cahaya dan warna | LightEmission 1, Color [170, 85, 255] |
| 4:08 | Lifetime | 0.3 |
| 4:14–4:32 | Size | 1 → 7 → 3 → 5 (akhir 5) |
| 4:35–4:41 | Orientation | VelocityPerpendicular |
| 4:50 | Speed | 0.001 (supaya ada velocity untuk orientasi) |
| 4:59–5:17 | Rotation dikembalikan | 90 → 0 |
| 5:29–5:56 | ParticleEmitter kedua (angin) | Texture 13832097149, LightEmission 1 |
| 6:05–6:41 | Emission angin | Speed 0.001, Enabled ✘, Lifetime 0.5, Rate 20, Rotation -360,360, RotSpeed 100,400 |
| 6:51–8:02 | Size angin lewat plugin kurva | Plugin: Points 12, Min 0, Max 5, Env 1, kurva naik cepat lalu melandai (ease-out). Editor Size bawaan menampilkan 12 titik dengan pita envelope merah muda |
| 7:16 | Plugin emit | Emit 12 |
| 8:37–8:51 | Transparency angin | Keypoint Time 0.901 Value 0, lalu naik ke 1 di ujung (fade di akhir) |
| 9:08 | Orientation angin | VelocityPerpendicular |
| 9:20–9:32 | SpreadAngle angin | 15,15 dicoba, akhir 15, -15 |
| 9:58–10:23 | Duplikat → "wind2" | Texture diganti 14858385745, Color [255,255,255], LightEmission 1 |
| 10:54–11:05 | Transparency wind2 | Grafik mirip wind1 (naik ke 1 di ujung), angka tidak terbaca |
| 11:14–11:29 | Attachment dicek | Parent SlashVFX, Position 0,0,0, Orientation 0,0,0 |
| 11:32–12:02 | "wind1" | Color [170, 85, 255], ZOffset 0 |
| 12:05–12:20 | Attachment.Visible | ✘ (dimatikan) |
| 12:35–12:56 | Spikes1, Spikes2 | Texture 16009567511, Color [170, 85, 255] (Spikes2 juga sempat terlihat [255,255,255]) |
| 13:12–13:21 | Pilih 6 emitter sekaligus | LockedToPart ✔ untuk semua; ada Attribute EmitCount (nilai tidak terbaca) |
| 13:24 | Uji emit | Slash ungu-putih melingkar di pinggang Rig |
| 13:55–14:16 | Attachment diduplikat → Slash1, Slash2 (langsung di bawah SlashVFX) | Diputar dengan Rotate tool; nilai Orientation tidak tampil |
| 14:23–14:37 | Hasil akhir | Dua tebasan miring bergantian di sekitar Rig |

#### Resep lengkap (untuk membuat ulang 1:1)
Hierarki Explorer (13:20 sebelum diduplikat, 14:16 sesudahnya):
```
Workspace
├─ Textures (Script, hanya komentar ID)
├─ Rig (dummy)
└─ SlashVFX (Part, Transparency 0.9)
   ├─ Slash1 (Attachment, Visible ✘)   ← duplikat "Attachment", diputar
   │  ├─ Slash
   │  ├─ Spikes2
   │  ├─ wind1
   │  ├─ wind1
   │  ├─ Spikes1
   │  └─ wind2
   └─ Slash2 (Attachment, isi sama, diputar ke arah lain)
```

| Instance | Properti | Nilai |
|---|---|---|
| SlashVFX (Part) | Transparency | 0.9 |
| SlashVFX (Part) | Color / Material | [163,162,165] / Plastic |
| Attachment | Position / Orientation | 0,0,0 / 0,0,0 (sebelum diduplikat), Visible ✘ |
| Slash | Texture | rbxassetid://13805841956 (alternatif 17237002554) |
| Slash | Color | [170, 85, 255] |
| Slash | LightEmission / LightInfluence | 1 / 1 |
| Slash | Orientation | VelocityPerpendicular |
| Slash | Size | 5 |
| Slash | Squash / Transparency / ZOffset | 0 / 0 / 0 |
| Slash | Enabled | ✘ (di-emit) |
| Slash | Lifetime | 0.3 |
| Slash | Rate | 1 |
| Slash | Rotation | 0 |
| Slash | RotSpeed | -400 |
| Slash | Speed | 0.001 |
| Slash | SpreadAngle | 0, 0 |
| Slash | Shape / ShapeInOut / ShapeStyle | Box / Outward / Volume |
| Slash | FlipbookLayout / FlipbookMode / FlipbookFramerate | Grid4x4 / OneShot / 1 |
| Slash | Acceleration / Drag | 0,0,0 / 0 |
| Slash | LockedToPart | ✔ |
| wind1 (dua buah) | Texture | rbxassetid://13832097149 |
| wind1 | Color | [170, 85, 255] |
| wind1 | LightEmission / LightInfluence | 1 / 1 |
| wind1 | Orientation | VelocityPerpendicular |
| wind1 | Size | NumberSequence dari plugin: 12 titik, Min 0, Max 5, Env 1, bentuk ease-out naik |
| wind1 | Transparency | NumberSequence: 0 sampai Time 0.901, lalu 1 di Time 1 |
| wind1 | Enabled | ✘ |
| wind1 | Lifetime / Rate | 0.5 / 20 |
| wind1 | Rotation / RotSpeed | -360, 360 / 100, 400 |
| wind1 | Speed | 0.001 |
| wind1 | SpreadAngle | 15, -15 |
| wind1 | LockedToPart | ✔ |
| wind2 | Texture | rbxassetid://14858385745 |
| wind2 | Color | [255, 255, 255] |
| wind2 | Lainnya | sama dengan wind1 (duplikat); Transparency mirip, angka tidak terbaca |
| Spikes1, Spikes2 | Texture | rbxassetid://16009567511 |
| Spikes1, Spikes2 | Color | [170, 85, 255] |
| Spikes1, Spikes2 | LightEmission / LightInfluence / Orientation | 1 / 1 / VelocityPerpendicular |
| Spikes1, Spikes2 | Size / Transparency | NumberSequence (angka tidak terbaca) |
| Semua emitter | Attribute | EmitCount (dari plugin, nilai tidak terbaca); Emit di plugin 12 |

#### Script
Script "Textures" (0:28) hanya berisi komentar daftar ID:
```lua
-- Textures

-- Slash = rbxassetid://17237002554 or rbxassetid://13805841956
-- Smoke1 = rbxassetid://13832097149
-- Smoke2 = rbxassetid://14858385745
-- Smoke3 = rbxassetid://13832097149
-- Spikes1 = rbxassetid://16009567511
```
Walaupun bab terakhir berjudul "Scripting and conclusion", tidak terlihat script untuk memicu efek; efek di-emit lewat plugin.

#### Tidak terbaca / tidak pasti
- Orientation Slash1 dan Slash2 tidak tampil angkanya (diputar dengan tool Rotate).
- Posisi/ukuran Part SlashVFX relatif ke Rig tidak terbaca (hanya terlihat digeser, angka drag -2.41 di 1:25).
- Nilai atribut EmitCount tiap emitter tidak terbaca.
- Size dan Transparency Spikes1/Spikes2 serta Transparency wind2 tidak diperlihatkan angkanya.
- Spikes2: di 12:53 diketik Color 170,85,255, di 12:56 tampil [255,255,255]; mana yang dipakai akhir tidak pasti.
- Smoke1 dan Smoke3 di script tertulis dengan ID yang sama (13832097149) sesuai layar.
- Dua emitter bernama "wind1" ada di Explorer; perbedaannya tidak terlihat jelas (salah satu kemungkinan duplikat).

### Slash VFX Wind Breathing - Twist VFX
Judul video: How to Make Slash VFX | Roblox Studio
- **Link:** https://www.youtube.com/watch?v=zlKdwujvP2A
- **Kanal:** Twist VFX · **Durasi:** 58:09 · **Upload:** 2026-04-04
- **Style yang terlihat:** anime / stylized (slash "wind breathing" hijau ala Demon Slayer; kreator menyebut Demon Slayer dan game Hinokami Chronicles sebagai acuan)
- **Tool/plugin/script yang dipakai:** ZonitoVisuals 3.11 (pustaka tekstur: Artists, Beam/Trails, Flipbooks, Statics, Meshes; di suara terdengar "Sonido Visuals"), VFX Forge (panel Emit, Resize, Retime, Copier, Shifter, Curve editor, Attributes; Shift+R = loop emit, R = emit sekali), Moon Animator (animasi "Scythe OS" pada karakter "SanemiB"), VFX Suite (hanya disebut), Script Editor dengan autocomplete AI (Assistant), TweenService, Highlight.

#### Isi singkat
Tutorial membuat slash angin hijau ("wind breathing slash"). Slash utama dibuat dari tumpukan ParticleEmitter bertekstur slash (Orientation VelocityPerpendicular, emit sekali), lalu ditambah banyak Beam melengkung yang diputar lewat script, partikel kecil di sepanjang slash, efek tanah (angin, shockwave, asap, mesh angin Neon), Highlight + impact flash pada karakter, debris (batu, rumput, daun), dan efek angin di pedang. Semua dipicu script yang disinkronkan dengan animasi Moon Animator.

Bab (dari deskripsi):
- 0:00 Intro
- 0:13 Basic Slash
- 9:48 Beams
- 26:02 Scripting Animation Events
- 35:36 Ground Effects
- 39:55 Ground Meshes
- 41:42 Highlight/Impact
- 46:16 Debris
- 52:12 Final Sword Effect

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 0:13 | Buat Part, masukkan Attachment, lalu ParticleEmitter | Emitter default: texture `sparkles_main.dds`, Rate 20 |
| 0:20 | Lifetime slash pendek | Lifetime 0.3 (suara: "0.2–0.3") |
| 0:25 | Speed hampir nol supaya partikel tetap menghadap tegak lurus (kalau 0 partikel hilang) | Speed 0.001 (0:48) |
| 0:40 | Tambah atribut jumlah emit (tanpa plugin: Attributes > + > Number) | Attribute `EmitCount` = 1 (0:48) |
| 1:00 | LightInfluence 0, Size sementara 5, Orientation | LightInfluence 0, Orientation VelocityPerpendicular, Size 5 (1:45) |
| 1:10 | Cari tekstur slash "tajam dan pecah" di ZonitoVisuals, Enabled dimatikan, loop emit pakai plugin | Emitter "Layered Slash whitegreyblack", Texture rbxassetid://13780268621, Enabled off |
| 1:40 | Warna dasar hijau gelap, RotSpeed dinaikkan supaya berputar sepanjang lifetime | RotSpeed -180 (2:05) |
| 2:16 | Tekstur kedua (garis di tengah), dibuat gelap, ditaruh di bawah dengan ZOffset kecil | "Grey Slash 4": Brightness 0, Color [40, 88, 36], Size 9, Texture rbxassetid://84127812322926, ZOffset -0.02 (2:30). Suara: ZOffset cukup beda 1/1000 kalau hanya melapis tekstur |
| 2:45 | Retime ×0.5 (VFX Forge) supaya slash terlihat pelan saat diedit; nanti digandakan lagi | Setelah retime: Lifetime 0.6, Rate 10 (3:20) |
| 3:05 | Transparency fade pada Layered Slash; tambah titik tengah dulu supaya tidak langsung memudar | Layered Slash: Color [40, 88, 36], Size 7, Transparency NumberSequence (0 sampai ±0.62 lalu naik ke 1 di akhir, dari grafik 3:33) |
| 3:45 | Tekstur slash kecil yang bisa glow, EmissionDirection dibalik ke Bottom supaya arah tekstur benar | "Slash28": Texture rbxassetid://99925185052573, EmissionDirection Bottom, Lifetime 0.6, Rate 10, RotSpeed -90 (4:00) |
| 4:08 | RotSpeed = derajat per detik; lifetime pendek butuh nilai jauh di atas 360 | Slash28: RotSpeed 500 (4:15) lalu 400, Rotation 120 (4:45) lalu 180 (5:00); Size 10, Brightness 5, Color [45, 88, 37], ZOffset 0.1 (4:30) |
| 4:55 | Duplikat Slash28, lebih kecil, diputar sedikit ke belakang, lebih gelap/kuning | Copy: Size 8.125 (5:15); Brightness 0.5, Color [167, 193, 133], LightEmission 1, ZOffset -0.1, Size 9.41406 (5:30); lalu Brightness 10, Color [143, 161, 79], Size 10.2885 (5:50). Suara: "That looks dumb. We're not going to do that." |
| 6:00 | Tambah beberapa tekstur lain (boleh banyak tekstur karena hanya emit 1) | "Shaded Slash 28": EmissionDirection Top, Lifetime 0.6, Rate 10, Rotation 240, RotSpeed 400, Speed 0, FlipbookLayout Grid4x4, FlipbookBlendFrames on, FlipbookMode OneShot (6:30) |
| 6:45 | Tekstur bertepi tajam, dibalik (Bottom), transparan | "Glowing Slash": Bottom, Lifetime 0.6, Rotation 20, RotSpeed -180, Speed 0, Grid4x4, OneShot (6:50); Brightness 20, Color [45, 88, 37], Size 11.9939, Texture rbxassetid://13580352351, Transparency NumberSequence, ZOffset 0.1 (7:10) |
| 7:20 | Tekstur kecil super terang, EmitCount dinaikkan, Size dan Rotation diacak | "Small Slash 2": Brightness 10 lalu 30, Color [45, 88, 37], Size 10 → 7.10799 → NumberSequence (envelope ±1.5), Texture rbxassetid://13580362430, ZOffset 0.1, Bottom, Lifetime 0.6, Rotation "170, 1.." (range, angka kedua tidak terbaca), RotSpeed 400 lalu 100 (7:30–8:35). Suara: EmitCount 5, rotasi acak ±10 |
| 8:40 | Duplikat Small Slash lebih lambat di ekor | Suara: rotasi -40 sampai -120 |
| 9:05 | Transparency fade untuk 7 emitter (semua kecuali Glowing Slash) | Keypoint 0 di time 0.5 (diketik 0.617 lalu 0.5), naik linear ke 1 di time 1 (9:24–9:30). Seleksi 7 item menampilkan Color [45, 88, 37] |
| 9:48 | Bab Beams: tambah Attachment "BeamSlash" di Part, di dalamnya Attachment ujung | Attachment di Position (-9.5, 0, 0), Orientation (0, -90, 0) (11:38). Suara: satu ujung 9.5, ujung lain di arah berlawanan |
| 10:40 | Tambah Beam, tekstur buatan kreator | Beam: Texture rbxassetid://73278883937284, TextureLength 1, TextureMode Stretch, TextureSpeed 1 lalu 0, Transparency 0.5 lalu 0 (10:50–11:05) |
| 11:05 | CurveSize untuk setengah lingkaran sempurna = diameter × 2/3 | CurveSize0 12.667, CurveSize1 12.666 (11:55). Attachment diputar 90° supaya melengkung keluar |
| 11:30 | Ekor 0, ujung depan besar; FaceCamera on; Segments naik | Width0 20, Width1 0, FaceCamera on, Segments 50, Color [133, 255, 111] (11:55–12:10). Suara: beam hanya terlihat benar dari satu sisi (render beam) |
| 12:30 | Copy beam, tekstur bergerigi dari plugin | "Beam79": Texture rbxassetid://128022764849916, Width0 0, Width1 5 lalu 8, LightEmission 1, Transparency 0.5 (12:45–12:55) |
| 13:00 | Versi hitam di belakang: Brightness 0, ZOffset negatif, ujung dipotong dengan Transparency NumberSequence | Beam79: Brightness 0, Color [133, 255, 111], LightEmission 0, ZOffset -0.1, Transparency NumberSequence (13:00–13:35) |
| 13:50 | Beam lain dengan tekstur yang sering dipakai kreator untuk beam slash, ujung dipotong transparansi | "Beam100": Texture rbxassetid://85772363699785, Brightness 0.05 lalu 0.1, ZOffset -0.1 lalu -0.05, Width0 0, Width1 15 (14:10–14:40). Suara: Brightness 3 pada beam utama |
| 14:50 | Semua beam dibesarkan (VFX Forge: kalikan width), satu Attachment per beam | Attachment "BeamSlash" Orientation (-19, 0, 0) (15:20) |
| 15:30 | Tambah banyak beam di sekitar slash (gaya Hinokami Chronicles), ukur ulang CurveSize | Contoh posisi Attachment: (-0.814, -2.847, 0.725) ori (-9.559, 17.247, -2.951) (15:50); (-9.196, 0, 3.474) ori (0, -73, -0) (16:25). Suara: CurveSize 55 untuk beam yang tidak setengah lingkaran |
| 18:00 | Beam kecil-kecil di belakang/atas, makin jauh makin tipis | Beam kecil: CurveSize0/1 3, Width0 3, Width1 0, FaceCamera on, Segments 50 (19:35). Suara: CurveSize 5 |
| 20:40 | Semua beam dipindah ke bawah satu Attachment "BeamSlash" supaya bisa diputar bersama dari pivot | BeamSlash: Parent Part, Position (0, 0, 0) (21:05) |
| 21:30 | Group jadi Model; tambah Part "vfx" (3–5 buah, transparan) di sepanjang slash untuk partikel kecil | Hierarki 26:20: windSlash1 > slash, vfx ×4 (tiap vfx: Star147, small ember specs) |
| 22:30 | Partikel di vfx: lifetime 0.4–0.6, arah Back mengikuti slash, LockedToPart, Acceleration | Lifetime 0.4, 0.6; EmissionDirection Back; Speed 5; LockedToPart on; Acceleration (-5, 0, 0) (22:35–23:25) |
| 23:30 | Tekstur bintang, berkelip dengan 2 "bump" di kurva Size | "Star146/Star147": Brightness 20, Color [45, 88, 37], FacingCamera, Size NumberSequence, Texture rbxassetid://15214318786, Rotation -360, 360 (23:50–24:15) |
| 24:20 | Lifetime dilebarkan, tambah specs | Star147 Lifetime 0.3, 0.75 (24:40). "small ember specs": Brightness 20, Color [45, 88, 37], FacingCamera, Size 3, Texture rbxassetid://88848729824097, Transparency NumberSequence (fade in sedikit lalu fade out), Lifetime 0.3, 0.75, Back (25:00) |
| 26:03 | Bab script: cari frame awal ayunan di Moon Animator, tulis script terpisah | Animasi "Scythe OS" |
| 27:00 | Loop semua ParticleEmitter → `Emit(EmitCount)` | Lihat Script 1 |
| 28:10 | Tambah atribut Width0 dan Width1 di tiap beam (nilai awal) | Beam utama: Width0 30, Width1 0, attribute Width0 30, Width1 0 (28:58) |
| 29:00 | Tween Width ke 0, putar BeamSlash dengan tween CFrame | beamMultiplier 3, beamDuration .25, rotasi 175 (tidak 180 supaya tidak berputar balik) |
| 32:10 | Bug: partikel VelocityPerpendicular yang diputar 180° kadang rusak; dibalik manual satu-satu | - |
| 33:18 | Bug Width1 belum di-set; partikel spek ternyata dimatikan | Suara: "I might just set this to zero ... It's a lot better" |
| 33:40 | Duplikat jadi windSlash2 untuk ayunan kedua, script sama dengan angka 1 → 2 | - |
| 35:00 | Rotasi kedua seperempat putaran lewat task.delay; durasi rotasi lebih cepat dari tween width | beamDuration .225, rotation -175, info = beamDuration/1.25 |
| 35:36 | Ground effects: Part tipis di tanah + Attachment + partikel angin | "Wind Details": Brightness 1, LightEmission 1, LightInfluence 0, Texture rbxassetid://15556415618, Transparency NumberSequence, Lifetime 5,10 → 0.3, 0.6, SpreadAngle 15, 15, Speed 0.001, Orientation VelocityPerpendicular (36:50–37:20) |
| 37:25 | ZOffset naik supaya tidak menembus tanah; tekstur angin kedua | "Wind44": LightEmission 1, VelocityPerpendicular, Size NumberSequence, Texture rbxassetid://79454007816524, ZOffset 2, Lifetime 0.3, 0.6 (37:40). Suara: Size 15, rotasi sedikit berlawanan, ZOffset ~7 |
| 37:45 | Shockwave datar, emit 1, ukuran linear | "Full Shockwave": LightEmission 1, VelocityPerpendicular, Size NumberSequence, Texture rbxassetid://10529371971, ZOffset 2, Lifetime 0.3, 0.6 (38:00) |
| 38:15 | Asap stylized, emit dari Disc | "Stylized Smoke23 fading": FacingCamera, LightInfluence 0, Texture rbxassetid://11857153748, Lifetime 0.4, 0.7, Rotation -360, 360, Speed 0.001, Shape Disc, ShapePartial 1, FlipbookLayout Grid4x4, BlendFrames on (38:45–39:10) |
| 39:25 | Scale Model 1.25; asap realistis tipis | Model Scale 1.25 (39:30). "Poly Smoke Debris": Brightness 0.02, LightEmission 1, FacingCamera, Texture rbxassetid://112320696686865, Lifetime 0.4, 0.7 (39:48) |
| 39:55 | Ground meshes: MeshPart angin dengan script mesh berbasis atribut | MeshPart: Material Neon, Color [248, 248, 248], MeshId rbxassetid://93275700630678 (40:15) |
| 40:50 | Isi atribut MeshPart | EndTransparency 1, MaxDuration 5, MinDuration 5, RotationValue 0, Size0 (0, 0, 0), Size1 (34.576, 7.347, 34.357), Transparency 0.97 (41:08–41:18). Suara: durasi dibagi 10 oleh script (5 → 0.5 detik) |
| 41:42 | Highlight di karakter | Highlight: DepthMode AlwaysOnTop, FillColor [61, 138, 61], FillTransparency 0.5 (saat dicoba), OutlineTransparency 1, Parent SanemiB (41:58) |
| 42:10 | Tween FillTransparency ke .6 dengan Circular InOut, reverses true | Lihat Script 1 baris 56–59 |
| 43:35 | Impact: Attachment "impact" di ujung, partikel flash super singkat | impact Position (0, 0, 10.265) (45:05). ParticleEmitter: Color [45, 88, 37], LightEmission 1, FacingCamera, Lifetime 0.05 (44:20) |
| 44:30 | Flash bintang tumbuh lalu kebalikannya (menyusut) | "Star145": Brightness 10, LightEmission 1, Size NumberSequence, Texture rbxassetid://14198353638, ZOffset 2, Lifetime 0.05 (44:35). "Star99": Texture rbxassetid://10598374841, ZOffset 10, Lifetime 0.02 (45:25) |
| 45:50 | Glow tipis di impact | "Slightly glowing": Brightness 10, LightEmission 1, Texture rbxassetid://14152113700, ZOffset -1, Lifetime 0.3 (46:00). "Blurred Spec 6": Size 15, Texture rbxassetid://11037772334, ZOffset 5, Lifetime 0.3 (46:10) |
| 46:16 | Debris batu dari attachment, Speed dulu 90 lalu pakai Drag | "Rock1": Brightness 0.2, FacingCamera, Size NumberSequence (mengecil), Texture rbxassetid://86836351190415, Lifetime 0.5, 1, Rate 21.784, Rotation -360, 360, Speed 10,30 lalu 30, 50, SpreadAngle 90, 90, Shape Disc, Acceleration (0, -30, 0), Drag 3 (47:20–48:15) |
| 48:25 | Rumput/daun, emit dari samping (Right) | "Grass debris": EmissionDirection Right, Speed 40, 60, SpreadAngle 40, 180, Disc, Acceleration (0, -30, 0), Drag 3 (48:35) |
| 49:00 | "big leaves" hijau | Brightness 0.2 lalu 0.4, Color [115, 255, 108], FacingCamera, Texture rbxassetid://86720501011953, Right, Lifetime 0.5, 1 (49:10–50:25) |
| 49:30 | Lihat video referensi; debris dibuat lebih cepat dan pakai drag | 4 emitter: Speed "60, 100" (angka pertama tidak pasti), Drag 7, EmitCount 5 (50:10–50:15) |
| 50:50 | Ganti tekstur daun tunggal ("stylized leaf 1"), mesh angin tanah diskala & diputar mengikuti slash | Suara: dengan LightEmission, Brightness dipakai untuk mengatur transparansi |
| 52:12 | Efek angin di pedang: 4 Beam di Attachment pada `Cylinder_Cylinder` (Right Arm) | Beam: Brightness 1.5, Color [220, 255, 210], Texture rbxassetid://124265501747047, TextureLength 0.4, TextureMode Stretch, TextureSpeed 1 lalu 1.5, Transparency NumberSequence (dibuat melengkung/eksponensial), CurveSize 0 (52:45–56:30) |
| 53:20 | Matikan beam pedang di script slash (tanpa fade) | Script 1 baris 61–65 |
| 54:15 | Script baru "swordEffect": beam pedang muncul dari width 0 ke ukuran awal | Script 2 |
| 56:20 | Segments diturunkan karena beam tidak melengkung | Segments 10 (suara: "You don't need to up your segments unless it curves") |
| 57:05 | Model slash diskala lebih besar, ground diskala turun | Suara: ground 1.3 |

#### Resep lengkap (untuk membuat ulang 1:1)
##### Hierarki Explorer (akhir, 57:40 dan 26:20)
```
Workspace
├─ SanemiB (karakter, Model)
│  ├─ Highlight
│  └─ Right Arm
│     └─ Cylinder_Cylinder (pedang)
│        ├─ Attachment
│        │  └─ Beam ×4
│        └─ Attachment
├─ windSlash1 (Model)
│  ├─ swordEffect (Script)
│  ├─ slashS / slash5 (Script, nama tidak pasti)
│  ├─ ground (Model)
│  │  ├─ Part (tipis di tanah) > Attachment > Wind Details, Wind44, Full Shockwave
│  │  ├─ Part > Stylized Smoke23 fading, Poly Smoke Debris
│  │  ├─ MeshPart (mesh angin Neon, atribut)
│  │  └─ (emitter debris Rock1, Grass debris, big leaves, parent "Attachment")
│  ├─ slash (Part)
│  │  ├─ Attachment
│  │  │  ├─ Layered Slash whitegreyblack, Grey Slash 4, Glowing Slash,
│  │  │  │  Slash28, Slash28, Shaded Slash 28, Small Slash 2, Small Slash 2
│  │  │  └─ impact (Attachment) > ParticleEmitter, Star145, Star99, Slightly glowing, Blurred Spec 6
│  │  └─ BeamSlash (Attachment) > Attachment (banyak, tiap pasang + Beam)
│  └─ vfx (Part) ×5 > Star147, small ember specs
└─ windSlash2 (Model, salinan untuk ayunan kedua: Script, ground, slash, vfx ×5)
```
Catatan: letak tepat emitter debris dan glow impact tidak terlihat jelas di Explorer; yang terbaca hanya Parent di Properties.

##### Slash partikel (Part "slash" > Attachment)
Semua: Orientation VelocityPerpendicular, LightInfluence 0, Speed 0.001 atau 0, Enabled off (diputar lewat Emit), atribut EmitCount, setelah retime Lifetime 0.6 dan Rate 10 (di game kreator bilang di-retime balik ×2, yaitu Lifetime 0.3).

| Instance | Properti | Nilai |
|---|---|---|
| Layered Slash whitegreyblack | Texture | rbxassetid://13780268621 |
| | Color / Brightness | [40, 88, 36] / 1 |
| | Size | 7 |
| | RotSpeed | -180 (sebelum retime) |
| | EmissionDirection | Top |
| | Transparency | 0 sampai ±0.62, lalu ke 1 |
| | ZOffset | 0 |
| Grey Slash 4 | Texture | rbxassetid://84127812322926 |
| | Color / Brightness | [40, 88, 36] / 0 |
| | Size | 9 |
| | ZOffset | -0.02 |
| Slash28 | Texture | rbxassetid://99925185052573 |
| | Color / Brightness | [45, 88, 37] / 5 |
| | Size | 10 |
| | Rotation / RotSpeed | 180 / 400 |
| | EmissionDirection | Bottom |
| | ZOffset | 0.1 |
| Slash28 (copy) | Color / Brightness | [143, 161, 79] / 10 (nilai terakhir yang terlihat, 5:50) |
| | Size / ZOffset | 10.2885 / -0.1 |
| Shaded Slash 28 | Texture | rbxassetid://139123885500807 |
| | Color / Brightness | [45, 88, 37] / 20 |
| | Size | 9.41406 |
| | Rotation / RotSpeed / Speed | 240 / 400 / 0 |
| | Flipbook | Grid4x4, BlendFrames on, OneShot |
| | EmissionDirection / ZOffset | Top / 0.1 |
| Glowing Slash | Texture | rbxassetid://13580352351 |
| | Color / Brightness | [45, 88, 37] / 20 |
| | Size | 11.9939 |
| | Rotation / RotSpeed / Speed | 20 / -180 / 0 |
| | Flipbook | Grid4x4, BlendFrames on, OneShot |
| | EmissionDirection / ZOffset | Bottom / 0.1 |
| Small Slash 2 (×2) | Texture | rbxassetid://13580362430 |
| | Color / Brightness | [45, 88, 37] / 30 |
| | Size | NumberSequence (acak ±1.5) |
| | Rotation / RotSpeed | range mulai 170 / 100 |
| | EmissionDirection / ZOffset | Bottom / 0.1 |
| | EmitCount | 5 (dari suara) |
| 7 emitter (semua kecuali Glowing Slash) | Transparency | 0 di time 0–0.5, linear ke 1 di time 1 |

##### Beam slash (BeamSlash)
| Instance | Properti | Nilai |
|---|---|---|
| Attachment ujung | Position / Orientation | (-9.5, 0, 0) / (0, -90, 0); ujung satunya di sisi berlawanan (+9.5) |
| Beam (utama) | Texture | rbxassetid://73278883937284 (tekstur buatan kreator) |
| | Color | [133, 255, 111] |
| | TextureLength / Mode / Speed | 1 / Stretch / 0 |
| | CurveSize0 / CurveSize1 | 12.667 / 12.666 (diameter 19 × 2/3) |
| | Width0 / Width1 | 20 lalu 30 / 0 |
| | FaceCamera / Segments | on / 50 |
| | Atribut | Width0 30, Width1 0 |
| Beam79 (versi gelap di belakang) | Texture | rbxassetid://128022764849916 |
| | Brightness / LightEmission | 0 / 0 |
| | Width0 / Width1 | 0 / 8 |
| | Transparency / ZOffset | NumberSequence (ujung dipotong) / -0.1 |
| Beam100 | Texture | rbxassetid://85772363699785 |
| | Brightness | 0.1 |
| | Width0 / Width1 | 0 / 15 |
| | ZOffset | -0.05 |
| Beam kecil | CurveSize0/1, Width0/1 | 3, 3, 3, 0 |
| BeamSlash | Orientation | (-19, 0, 0) saat diedit (15:20); di script di-set ulang ke 0, 60/90, 0 |

##### Partikel di vfx (Part ×5)
| Instance | Properti | Nilai |
|---|---|---|
| Star147 | Texture | rbxassetid://15214318786 |
| | Color / Brightness | [45, 88, 37] / 20 |
| | Orientation | FacingCamera |
| | Size | NumberSequence dengan 2 bump (kelip), bump terakhir lebih panjang |
| | Lifetime / Rate | 0.3, 0.75 / 20 |
| | Rotation | -360, 360 |
| | EmissionDirection / Speed | Back / 5 |
| | Acceleration / LockedToPart | (-5, 0, 0) / on |
| small ember specs | Texture | rbxassetid://88848729824097 |
| | Size | 3 (konstan) |
| | Transparency | fade in sedikit, fade out |
| | lain | sama dengan Star147 |

##### Ground (Model "ground")
| Instance | Properti | Nilai |
|---|---|---|
| Wind Details | Texture | rbxassetid://15556415618 |
| | LightEmission / LightInfluence | 1 / 0 |
| | Orientation | VelocityPerpendicular |
| | Lifetime / Speed / SpreadAngle | 0.3, 0.6 / 0.001 / 15, 15 |
| Wind44 | Texture | rbxassetid://79454007816524 |
| | Size / ZOffset | NumberSequence / 2 |
| Full Shockwave | Texture | rbxassetid://10529371971 |
| | Size | NumberSequence linear |
| | ZOffset | 2 |
| Stylized Smoke23 fading | Texture | rbxassetid://11857153748 |
| | Lifetime / Rotation / Speed | 0.4, 0.7 / -360, 360 / 0.001 |
| | Shape | Disc, ShapePartial 1 |
| | Flipbook | Grid4x4, BlendFrames on |
| Poly Smoke Debris | Texture | rbxassetid://112320696686865 |
| | Brightness / LightEmission | 0.02–0.05 / 1 |
| | Lifetime / Rate | 0.367, 0.643 / 21.784 (setelah scale model) |
| MeshPart | MeshId / Material | rbxassetid://93275700630678 / Neon |
| | Atribut | EndTransparency 1, MaxDuration 5, MinDuration 5, RotationValue 0, Size0 (0,0,0), Size1 (34.576, 7.347, 34.357), Transparency 0.97 |
| Model ground | Scale | 1.25 (39:30); di akhir suara: 1.3 |

##### Highlight dan impact
| Instance | Properti | Nilai |
|---|---|---|
| Highlight (di SanemiB) | DepthMode | AlwaysOnTop |
| | FillColor | [61, 138, 61] |
| | OutlineTransparency | 1 |
| | FillTransparency | ditween ke 0.6 lalu balik (reverses) |
| impact (Attachment) | Position | (0, 0, 10.265) |
| ParticleEmitter | Color / LightEmission / Lifetime | [45, 88, 37] / 1 / 0.05 |
| Star145 | Texture / Brightness / ZOffset / Lifetime | rbxassetid://14198353638 / 10 / 2 / 0.05 |
| Star99 | Texture / Brightness / ZOffset / Lifetime | rbxassetid://10598374841 / 10 / 10 / 0.02 |
| Slightly glowing | Texture / Brightness / ZOffset / Lifetime | rbxassetid://14152113700 / 10 / -1 / 0.3 |
| Blurred Spec 6 | Texture / Size / ZOffset / Lifetime | rbxassetid://11037772334 / 15 / 5 / 0.3 |

##### Debris
| Instance | Properti | Nilai |
|---|---|---|
| Rock1 | Texture | rbxassetid://86836351190415 |
| | Brightness / LightEmission | 0.2 / 0 |
| | Size | NumberSequence mengecil |
| | Lifetime / Rate | 0.5, 1 / 21.784 |
| | Speed / SpreadAngle | 30, 50 / 90, 90 |
| | Shape | Disc |
| | Acceleration / Drag | (0, -30, 0) / 3 |
| Grass debris | EmissionDirection / Speed / SpreadAngle | Right / 40, 60 / 40, 180 |
| big leaves | Texture | rbxassetid://86720501011953 (kemudian diganti daun tunggal "stylized leaf 1", ID tidak terbaca) |
| | Color / Brightness | [115, 255, 108] / 0.4 |
| 4 emitter debris (akhir) | Speed / Drag / EmitCount | 60(?), 100 / 7 / 5 |

##### Efek pedang
| Instance | Properti | Nilai |
|---|---|---|
| Beam ×4 (Cylinder_Cylinder > Attachment) | Texture | rbxassetid://124265501747047 |
| | Color / Brightness | [220, 255, 210] / 1.5 |
| | TextureLength / Mode / Speed | 0.4 / Stretch / 1.5 |
| | CurveSize0/1 | 0 / 0 |
| | FaceCamera / Segments | on / 10 |
| | Transparency | NumberSequence, ujung dipotong melengkung |

#### Script
Script 1 (slash), versi 35:53 (bagian beam dan rotasi):
```lua
local part = workspace.windSlash1
local beamSlash = part.slash.BeamSlash
local ts = game:GetService("TweenService")

for i, v in part:GetDescendants() do
	if v:IsA("ParticleEmitter") then
		v:Emit(v:GetAttribute("EmitCount"))
	end
end

local beamMultiplier = 3
local beamDuration = .225
local rotation = -175
local tweenInfo = TweenInfo.new(beamDuration, Enum.EasingStyle.Linear)
local info = TweenInfo.new(beamDuration/1.25, Enum.EasingStyle.Linear)

beamSlash.CFrame = CFrame.Angles(0, math.rad(90), 0)
ts:Create(beamSlash, info, {CFrame = beamSlash.CFrame * CFrame.Angles(0, math.rad(rotation), 0)}):Play()
task.delay(beamDuration, function()
	ts:Create(beamSlash, info, {CFrame = beamSlash.CFrame * CFrame.Angles(0, math.rad(rotation/4), 0)}):Play()
end)

for i, v in beamSlash:GetDescendants() do
	if v:IsA("Beam") then
		v.Enabled = true
		v.Width0 = (v:GetAttribute("Width0") * beamMultiplier)
		v.Width1 = (v:GetAttribute("Width1") * beamMultiplier)

		ts:Create(v, tweenInfo, {Width0 = 0; Width1 = 0}):Play()
	end
end
```

Script 1 versi akhir (56:04, baris 1–59; baris 61–65 dari 54:04). Perbedaan dengan 35:53: `math.rad(60)` dan `math.rad(rotation)` (bukan `rotation/4`) di task.delay, ditambah bagian Meshes, Highlight, dan mematikan beam pedang:
```lua
local part = workspace.windSlash1
local beamSlash = part.slash.BeamSlash -- di 56:04 baris ini sedang diketik ulang ("part.slash.|slash")
local ts = game:GetService("TweenService")
local sword = workspace.SanemiB["Right Arm"].Cylinder_Cylinder

for i, v in part:GetDescendants() do
	if v:IsA("ParticleEmitter") then
		v:Emit(v:GetAttribute("EmitCount"))
	end
end

local beamMultiplier = 3
local beamDuration = .225
local rotation = -175
local tweenInfo = TweenInfo.new(beamDuration, Enum.EasingStyle.Linear)
local info = TweenInfo.new(beamDuration/1.25, Enum.EasingStyle.Linear)

beamSlash.CFrame = CFrame.Angles(0, math.rad(60), 0)
ts:Create(beamSlash, info, {CFrame = beamSlash.CFrame * CFrame.Angles(0, math.rad(rotation), 0)}):Play()
task.delay(beamDuration, function()
	ts:Create(beamSlash, info, {CFrame = beamSlash.CFrame * CFrame.Angles(0, math.rad(rotation), 0)}):Play()
end)

for i, v in beamSlash:GetDescendants() do
	if v:IsA("Beam") then
		v.Enabled = true
		v.Width0 = (v:GetAttribute("Width0") * beamMultiplier)
		v.Width1 = (v:GetAttribute("Width1") * beamMultiplier)

		ts:Create(v, tweenInfo, {Width0 = 0; Width1 = 0}):Play()
	end
end

--Meshes
for i, v in part:GetDescendants() do
	if v:IsA("MeshPart") then
		v.Orientation = Vector3.new(0, math.random(0, 360), 0)
		v.Size = v:GetAttribute("Size0")

		local maxDuration = v:GetAttribute("MaxDuration")
		local minDuration = v:GetAttribute("MinDuration")
		local duration = math.random(maxDuration, minDuration) / 10
		local info = TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		local info2 = TweenInfo.new(duration - .1, Enum.EasingStyle.Linear)

		local transparencyTween = ts:Create(v, info2, {Transparency = v:GetAttribute("EndTransparency")}):Play()
		local sizeTween = ts:Create(v, info, {Orientation = v.Orientation + Vector3.new(0, v:GetAttribute("RotationValue"), 0), Size = v:GetAttribute("Size1")}):Play()

		task.delay(duration + .01, function()
			v.Size = Vector3.new(0, 0, 0)
			v.Transparency = v:GetAttribute("Transparency")
		end)
	end
end

--Highlight
local highlight = workspace.SanemiB.Highlight
local info = TweenInfo.new(beamDuration/1.25, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut, 0, true)
ts:Create(highlight, info, {FillTransparency = .6}):Play()

for i, v in sword:GetDescendants() do
	if v:IsA("Beam") then
		v.Enabled = false
	end
end
```
Catatan: baris sizeTween terpotong di layar 56:04; ujungnya (`Size = v:GetAttribute("Size1")}):Play()`) terbaca dari 40:25. Di 40:25 loop Meshes masih memakai `part:GetChildren()`, di 43:18 sudah `part:GetDescendants()`.

Script 2 "swordEffect" (55:48):
```lua
local sword = workspace.SanemiB["Right Arm"].Cylinder_Cylinder
local ts = game:GetService("TweenService")
local info = TweenInfo.new(.25, Enum.EasingStyle.Linear)

for i, v in sword:GetDescendants() do
	if v:IsA("Beam") then
		local width1 = v.Width1
		local width0 = v.Width0

		v.Width0 = 0
		v.Width1 = 0

		v.Enabled = true

		ts:Create(v, info, {Width1 = width1; Width0 = width0}):Play()
	end
end
```

#### Tidak terbaca / tidak pasti
- Kurva Size/Transparency NumberSequence sebagian besar emitter dan beam tidak dibuka di layar; hanya bentuk umumnya dari suara.
- EmitCount per emitter umumnya tidak terlihat (yang terbaca: 1 di emitter pertama, 5 pada 4 emitter debris; Small Slash 2 = 5 dari suara).
- Warna akhir Layered Slash dan Grey Slash 4: terlihat [40, 88, 36], tetapi seleksi 7 emitter di 9:25 menampilkan [45, 88, 37] untuk semuanya. Nilai akhir yang benar tidak pasti.
- Ada belasan beam di BeamSlash; posisi/rotasi Attachment, CurveSize, dan Width tiap beam tidak semuanya terlihat (hanya contoh yang tercatat di tabel langkah).
- Rotation range Small Slash 2: "170, 1.." (angka kedua tertutup kursor).
- Speed debris akhir: "60, 100" atau "80, 100".
- FillTransparency awal Highlight (0.5 saat dicoba; suara menyebut 0.6).
- Nama script slash di Explorer: "slashS" atau "slash5".
- Tekstur daun pengganti ("stylized leaf 1") dan mesh angin kedua: ID tidak terbaca.
- Cara script dipicu dari Moon Animator (event keyframe) tidak ditunjukkan jelas; suara hanya bilang script ditulis terpisah lalu disinkronkan dengan frame awal ayunan.
- Di Output akhir terlihat error `BeamSlash is not a valid member of Script "Workspace.windSlash1.slash"` (x5), terkait baris 2 yang sedang diedit.

## Sumber
Note topik: *VFX - Slash* (index: *00 Index VFX*)

- *Sword Slash VFX - Silme*
- *How to make VFX Part 2 - VoiceLessDev34*
- *Slash VFX Wind Breathing - Twist VFX*
- *Excalibur Morgan Showcase - Pidgey*
