# Scripting VFX

Sumber utama: note `VFX - Scripting VFX`. Resep dan semua script MoldySugar dan Develuper ada utuh di bagian akhir file ini. Script slash Twist VFX dan Silme ada di `slash.md`; script hit Meta Bella di `hit-impact.md`.

## Kapan dipakai
Memutar efek dari game: tombol, Tool, Animation Event, hitbox, atau RemoteEvent. Isinya Emit dengan atribut EmitCount, Enabled on/off, clone dari ReplicatedStorage, Debris, TweenService untuk beam/mesh/Highlight, sistem aura per karakter, suara, camera shake, dan flash layar. Di sini pola dan potongan kuncinya; script lengkap per sumber ada di bagian akhir file ini (MoldySugar, Develuper), `slash.md` (Twist VFX, Silme), dan `hit-impact.md` (Meta Bella).

## Langkah membuat
1. Simpan efek di ReplicatedStorage: folder `VFX` (efek), `SFX` (suara), `Modules` (ModuleScript) — (VFX Scripting Tutorial 2025 - MoldySugar, 0:46–1:16, 3:45, 5:48); folder `Effect` — (Sword Slash VFX - Silme, 3:49); folder `VFX` — (Combat Hit VFX - Meta Bella, 6:48); folder `CharVFX` dan `ImpactVFX` — (How to ACTUALLY Use VFX - Develuper, 4:15).
2. Efek harus Anchored dan CanCollide false — (VFX Scripting Tutorial 2025 - MoldySugar, 3:42).
3. Beri tiap ParticleEmitter atribut Number `EmitCount` (tanpa plugin: Properties > Attributes > + > Number) — (Slash VFX Wind Breathing - Twist VFX, 0:40); (How to make VFX Part 1 - VoiceLessDev34, 7:35).
4. Emit semua partikel dalam efek: loop `GetDescendants()`, `IsA("ParticleEmitter")`, `Emit(GetAttribute("EmitCount"))` — (VFX Scripting Tutorial 2025 - MoldySugar, 2:53–3:29); (Slash VFX Wind Breathing - Twist VFX, 27:00). Versi `GetChildren()` pada Attachment — (Combat Hit VFX - Meta Bella, 7:19–9:18).
5. Alternatif jumlah emit: `Emit(1)` — (Sword Slash VFX - Silme, 5:00); `Emit(vfx.Rate)` — (How to ACTUALLY Use VFX - Develuper, 4:00); `Emit(7)` saat Touched dengan cooldown — 2:45–2:51. Emit lebih baik daripada membiarkan Enabled — 2:43.
6. Efek yang menyala sementara: fungsi `enableParticles(effect, enabled)` untuk ParticleEmitter, lalu diperluas ke Beam, Trail, PointLight; pola emit + enable, `task.wait(2)`, disable — (VFX Scripting Tutorial 2025 - MoldySugar, 4:16–5:46, 8:17).
7. Taruh clone di posisi: `CFrame = workspace.Main.CFrame` ke folder `workspace.Fx` — (VFX Scripting Tutorial 2025 - MoldySugar, 1:35–2:35); `hrp.CFrame * CFrame.new(0, 0, -3)` di depan karakter — (Sword Slash VFX - Silme, 5:00); clone Attachment ke HumanoidRootPart lawan — (Combat Hit VFX - Meta Bella, 7:19).
8. Bersihkan dengan `Debris:AddItem` (3 detik — (Sword Slash VFX - Silme, 5:00); 1 detik — (Combat Hit VFX - Meta Bella, 11:55); 2 detik — (How to ACTUALLY Use VFX - Develuper, 5:22)).
9. Input di LocalScript `InputBegan` dengan `gameProcessed` dicek: Q — (VFX Scripting Tutorial 2025 - MoldySugar, 1:50); E di Tool + RemoteEvent ke server — (Sword Slash VFX - Silme, 4:44); F dan G — (How to ACTUALLY Use VFX - Develuper, 3:42, 7:05).
10. Client vs server: efek yang dimainkan lokal hanya terlihat oleh pemain itu; pakai server agar semua melihat — (How to ACTUALLY Use VFX - Develuper, 2:27). Develuper memutar efek lengan di client (lebih responsif) dan impact di server — 3:31.
11. Sinkron dengan animasi: Animation Event `shoot` + `track:GetMarkerReachedSignal("shoot")` — (How to ACTUALLY Use VFX - Develuper, 3:02–4:05); script terpisah yang disinkronkan dengan frame awal ayunan di Moon Animator — (Slash VFX Wind Breathing - Twist VFX, 26:03).
12. TweenService untuk beam: simpan Width0/Width1 sebagai atribut, kalikan `beamMultiplier` 3, tween ke 0; putar Attachment BeamSlash dengan tween CFrame (rotasi -175, bukan 180, supaya tidak berputar balik) — (Slash VFX Wind Breathing - Twist VFX, 28:10–35:00).
13. Tween mesh berbasis atribut, tween Highlight FillTransparency, matikan/nyalakan beam pedang — (Slash VFX Wind Breathing - Twist VFX, 40:50–56:04).
14. Aura per karakter: rig template di ReplicatedStorage, salin efek ke bagian tubuh bernama sama saat `CharacterAdded`, semua disabled; toggle lewat RemoteEvent; ground VFX mengikuti root lewat Heartbeat; simpan referensi agar tidak dobel — (How to ACTUALLY Use VFX - Develuper, 6:09–8:45).
15. Suara: `rs.SFX.VFXTutorialAudio:Play()` — (VFX Scripting Tutorial 2025 - MoldySugar, 3:45–4:14); suara impact dibuat sekali dengan pitch acak — (How to ACTUALLY Use VFX - Develuper, 4:30).
16. Tambahan impact: RockModule, CameraShaker, flash ColorCorrection — (VFX Scripting Tutorial 2025 - MoldySugar, 5:46–9:21) (nilai di `hit-impact.md`).

## Resep per sumber
Potongan kunci (kode apa adanya dari layar). Script lengkap per sumber: lihat paragraf di atas.

`emitParticles` — (VFX Scripting Tutorial 2025 - MoldySugar, 3:11):
```lua
local function emitParticles(youreffect)
	for _,Particles in pairs(youreffect:GetDescendants()) do
		if Particles:IsA("ParticleEmitter") then
			Particles:Emit(Particles:GetAttribute("EmitCount"))
		end
	end
end
```

`enableParticles` — (VFX Scripting Tutorial 2025 - MoldySugar, 5:09) (8:17: ditambah blok yang sama untuk `Beam`, `Trail`, `PointLight`):
```lua
local function enableParticles(youreffect, enabled)
	for _, Particle in pairs(youreffect:GetDescendants()) do
		if Particle:IsA("ParticleEmitter") then
			Particle.Enabled = enabled
		end
	end
end
```

Beam width dan rotasi — (Slash VFX Wind Breathing - Twist VFX, 35:53) (versi akhir 56:04 memakai `math.rad(60)` dan `rotation` penuh di task.delay):
```lua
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

Nilai yang dipakai script per sumber:

| Instance (sumber) | Properti | Nilai |
|---|---|---|
| effectscript (VFX Scripting Tutorial 2025 - MoldySugar) | lokasi / tombol | LocalScript di StarterCharacterScripts / `Enum.KeyCode.Q` |
| clone Sphere/SphereEmit | Size / Parent | `Vector3.new(5, 5, 5)` / `workspace.Fx` |
| LocalScript Tool (Sword Slash VFX - Silme) | tombol / cooldown | E / 1 |
| Script server Tool | damage / jeda | 30 / `wait(0.1)` sebelum clone, `wait(0.1)` sebelum `Emit(1)` |
| Animation (Sword Slash VFX - Silme) | AnimationId | `rbxassetid://139035392991900` atau `139835392991900` (ganti dengan animasi sendiri) |
| CombatServer (Combat Hit VFX - Meta Bella) | hitbox / Debris hitbox / Debris hitvfx / damage | Part 5,5,5 Transparency 0.5 / 4 / 1 / `TakeDamage(2)`, `wait(4)` |
| swordEffect ((Slash VFX Wind Breathing - Twist VFX, 55:48)) | TweenInfo | `.25`, Linear (width 0 → width awal) |
| Mesh tween ((Slash VFX Wind Breathing - Twist VFX, 56:04)) | durasi / easing | `math.random(Max, Min) / 10`; Size+Orientation Quad Out; Transparency Linear `duration - .1`; reset setelah `duration + .01` |
| Highlight tween ((Slash VFX Wind Breathing - Twist VFX, 56:04)) | TweenInfo / target | `beamDuration/1.25`, Circular, InOut, 0, true / FillTransparency .6 |
| TransformationServer (How to ACTUALLY Use VFX - Develuper) | burst / ground | Enabled 0.75 detik untuk efek di folder `Transformation`; part 1,1,1 di Y-3 lewat Heartbeat |

## Perbedaan antar sumber
- Jumlah emit: atribut EmitCount (VFX Scripting Tutorial 2025 - MoldySugar, Combat Hit VFX - Meta Bella, Slash VFX Wind Breathing - Twist VFX) vs `Rate` emitter (How to ACTUALLY Use VFX - Develuper) vs angka tetap 1 (Sword Slash VFX - Silme).
- Tempat script: LocalScript saja (VFX Scripting Tutorial 2025 - MoldySugar) vs RemoteEvent ke Script server (Sword Slash VFX - Silme, Combat Hit VFX - Meta Bella, Develuper).
- `wait` vs `task.wait`/`task.delay`: Silme memakai `wait`; MoldySugar, Develuper, Twist VFX memakai `task.*`.

## Tidak terbaca / tidak pasti
- MoldySugar: baris akhir `enableParticles(Sphere)` tanpa argumen kedua (satu frame transisi menunjukkan `enableParticles(Sphere, false)`); pemanggilan `ColorCorrectionEffect()` tidak terlihat.
- Meta Bella: `hits[plr.Parent.Name] = true` tetap tertulis begitu di versi akhir.
- Develuper: `RaycastParams.FilterDescendantsInstance` dan `RaycastParams.FilterType` ditulis dengan R besar di layar.
- Twist VFX: cara script dipicu dari Moon Animator tidak ditunjukkan; Output akhir menampilkan error `BeamSlash is not a valid member of Script "Workspace.windSlash1.slash"` karena baris 2 sedang diedit.
- Twist VFX: tween bisa macet kalau game lag atau klik ke monitor lain saat loop emit di Moon Animator; reset saja — (Slash VFX Wind Breathing - Twist VFX, 51:50).

## Resep lengkap per sumber
Isi note sumber apa adanya (langkah, resep, script, nilai yang tidak pasti). Pakai satu sumber utuh, jangan dicampur.

### VFX Scripting Tutorial 2025 - MoldySugar
Judul video: 2025 Roblox VFX Scripting Tutorial | In under 10 Minutes
- **Link:** https://www.youtube.com/watch?v=XXCGWREKpo0
- **Kanal:** MoldySugar · **Durasi:** 10:49 · **Upload:** 2025-02-14
- **Style yang terlihat:** anime/stylized (ledakan oranye-kuning dengan flash, shockwave melingkar, spike kuning; showcase akhir ledakan ungu-pink dan efek es biru)
- **Tool/plugin/script yang dipakai:** LocalScript `effectscript` di StarterCharacterScripts; model contoh "2025VFXTutorialExample" dari Toolbox; RockModule V1.0 (Toolbox); Camera Shaker / `CameraShaker` (Toolbox); plugin VFX di viewport (panel Emit/Delay/Duration, curve editor Size/Squash/Transparency, tombol "Toggle Enable" dan "Trail Preview"; nama plugin tidak disebut/terbaca)

#### Isi singkat
Tutorial scripting VFX: menyiapkan efek di ReplicatedStorage, meng-clone efek ke posisi part `Main` saat tombol Q ditekan, memutar partikel lewat `:Emit()` dengan atribut `EmitCount`, menyalakan/mematikan efek lewat `Enabled`, memutar suara, lalu menambah RockModule (crater/batu), camera shake, dan flash ColorCorrectionEffect. Video tidak membahas cara membuat partikelnya sendiri; efek diambil dari model contoh Toolbox.

Bab: 0:00 Intro · 0:09 Quick Setup · 0:28 Cloning · 2:53 Emitting Particles · 3:45 How to play Audio · 4:16 Enabling Effects · 5:46 Rock Module · 8:04 Camera Shake · 8:51 Color Correction · 9:21 Outro · 9:40 VFX Showcases

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 0:09–0:22 | Siapkan efek dari Toolbox (model contoh), taruh di Workspace | Model `2025VFXTutorialExample` di Workspace (0:46). Isi: `SpikeMesh`, `SphereMesh`, `TutorialEffectEmit`, `TutorialEffectEnabled` |
| 0:28–0:44 | Buat part baru bernama `Main`, tanpa collision. Ini titik spawn efek | Part biru transparan di udara. Ucapan: "call it ... with no collision" |
| 0:46–1:01 | Pindahkan semua VFX ke ReplicatedStorage | Saat 1:01 tiga part terpilih: Color `[255, 0, 0]` (Really red), Transparency `0.6`, Material Plastic (properti part efek yang terlihat) |
| 1:01–1:16 | Buat folder `VFX` di ReplicatedStorage berisi efek; buat folder `Fx` di Workspace untuk menampung clone | `ReplicatedStorage > VFX > SpikeMesh, SphereMesh, TutorialEffectEmit, TutorialEffectEnabled`; Folder `Fx` Parent `Workspace` |
| 1:16–1:35 | Buat LocalScript `effectscript` di StarterPlayer > StarterCharacterScripts | Script awal `print("Hello world!")` dihapus |
| 1:35–2:35 | Tulis referensi player, service, KEY, dan InputBegan yang meng-clone `SphereMesh` ke `Main` | Lihat Script 1 (1:50). `Sphere.Size = Vector3.new(5, 5, 5)`, `Parent = workspace.Fx` |
| 2:37–2:51 | Test: tekan Q, sphere ter-clone berkali-kali di Main | Bola oranye transparan menumpuk |
| 2:53–3:29 | Tambah fungsi `emitParticles(youreffect)` (loop `GetDescendants`, `IsA("ParticleEmitter")`, `Emit(GetAttribute("EmitCount"))`) | Lihat Script 2 (3:11) |
| 3:42 | Teks layar: "Make sure to anchor your effects and set collision to false!" | Panel properti 4 item: CanCollide sedang di-uncheck; CanTouch tercentang; baris Anchored dipilih saat transisi (3:46, status checkbox tidak jelas) |
| 3:45–4:14 | Buat folder `SFX` di ReplicatedStorage, isi Sound `VFXTutorialAudio`; panggil `rs.SFX.VFXTutorialAudio:Play()` | Sound: PlayOnRemove tidak dicentang (3:57) |
| 4:16–5:09 | Tambah fungsi `enableParticles(youreffect, enabled)` yang set `Particle.Enabled = enabled` | Lihat Script 3 (5:09) |
| 5:09–5:46 | Di InputBegan: clone `TutorialEffectEnabled` (Sphere) dan `TutorialEffectEmit` (SphereEmit), emit + enable, `task.wait(2)`, lalu matikan | Lihat Script 4 |
| 5:48–6:13 | Ambil RockModule dari Toolbox, buat folder `Modules` di ReplicatedStorage, taruh ModuleScript `RockModule` di sana | Ucapan: script ungu (ModuleScript) dimasukkan ke Modules. Explorer 7:14: `ReplicatedStorage > Modules > RockModule`; `Workspace > RockModule V1.0` (README) |
| 6:13–6:50 | `local rockModule = require(rs.Modules.RockModule)`; panggil `rockModule.Crater(workspace.Main.CFrame, 5, 30, 60, true)` | Ucapan: Crater butuh CFrame, ukuran, jumlah min batu, radius, collision on/off. "around 30 rocks" |
| 6:50–7:03 | Hasil crater di tanah; batu lama hilang | — |
| 7:05–7:38 | Edit RockModule: di `task.spawn`, ubah `task.wait` menjadi `1` supaya batu menunggu 1 detik sebelum tween hilang | Lihat Script 5 (7:38). Tween masuk `TweenInfo.new(0.2, Sine, InOut)`, tween keluar `TweenInfo.new(4, Sine, InOut)`, `Debris:AddItem(Rock, 30)` |
| 7:14–7:24 | Tambah `CraterRows` dan `Explosion` | `rockModule.CraterRows(workspace.Main.CFrame, 15, 2, 5, 20, 40, true)`; `rockModule.Explosion(workspace.Main.CFrame, 30, 1, 1.5, true)` |
| 7:38 | Fungsi Explosion di modul | Signature: `RockModule.Explosion(Center : CFrame, TotalRocks : number, MinSize : number, MaxSize : number, PlayerCollision : bo...`; default `TotalRocks or 7`, `MinSize or 0.5`, `MaxSize or 2.5`, `PlayerCollision or false` |
| 7:44–8:03 | Ucapan: di modul, ubah upward force batu Explosion | Nilai yang diubah tidak terbaca di layar |
| 8:05–8:32 | Ambil Camera Shaker dari Toolbox, taruh `CameraShaker` di `ReplicatedStorage > Modules`, setup di script | Lihat Script 6 (8:54) |
| 8:32 | Panggil `camShake:ShakeOnce(4,10, .2, .4)` | Ucapan: parameter magnitude, roughness, dst.; "medium roughness" |
| 8:17 | `enableParticles` diperluas: juga `Beam`, `Trail`, `PointLight` | Lihat Script 3b |
| 8:51–9:21 | Tambah fungsi `ColorCorrectionEffect()`: flash layar ungu lalu negatif singkat | Lihat Script 7 (9:09). Contrast 30, TintColor `Color3.new(128/255, 0, 128/255)`, setelah 0.04 dtk Saturation -1, Contrast 3, hilang setelah 0.02 dtk |
| 9:21 | Hasil: layar pink-ungu saat ledakan | — |
| 9:40–10:35 | Showcase: ledakan kubah ungu-pink dengan partikel bulat pink tersebar; efek es (lantai menjadi biru es, pecahan es); bola api kecil oranye | Tidak ada tutorial untuk efek showcase |

#### Resep lengkap (untuk membuat ulang 1:1)
##### Hierarki Explorer
```
Workspace
├─ Main (Part, biru transparan, tanpa collision, titik spawn efek)
├─ Fx (Folder, tempat clone efek)
├─ RockModule V1.0 (model dari Toolbox, berisi README)
ReplicatedStorage
├─ Modules (Folder)
│  ├─ CameraShaker (ModuleScript dari Toolbox)
│  └─ RockModule (ModuleScript dari Toolbox)
├─ SFX (Folder)
│  └─ VFXTutorialAudio (Sound)
└─ VFX (Folder)
   ├─ SpikeMesh
   ├─ SphereMesh
   ├─ TutorialEffectEmit (berisi ParticleEmitter dengan atribut EmitCount)
   └─ TutorialEffectEnabled
StarterPlayer
└─ StarterCharacterScripts
   └─ effectscript (LocalScript)
```

##### Properti
| Instance | Properti | Nilai |
|---|---|---|
| Part efek (3 item terpilih 1:01) | Color / BrickColor | `[255, 0, 0]` / Really red |
| Part efek | Transparency | 0.6 |
| Part efek | Material | Plastic |
| Semua efek (3:42) | Anchored | true |
| Semua efek (3:42) | CanCollide | false |
| ParticleEmitter di efek Emit | Attribute `EmitCount` | ada (dibaca script); nilainya tidak ditunjukkan |
| Main | CanCollide | false (ucapan) |
| VFXTutorialAudio | PlayOnRemove | false |
| Clone Sphere / SphereEmit | Size | `Vector3.new(5, 5, 5)` |
| Clone | CFrame | `workspace.Main.CFrame` |
| ColorCorrectionEffect (dibuat script) | Contrast / TintColor | 30 / `Color3.new(128/255, 0, 128/255)` lalu Saturation -1, Contrast 3 |
| CameraShaker | ShakeOnce | `(4, 10, .2, .4)` |
| RockModule Crater | argumen | `(workspace.Main.CFrame, 5, 30, 60, true)` |
| RockModule CraterRows | argumen | `(workspace.Main.CFrame, 15, 2, 5, 20, 40, true)` |
| RockModule Explosion | argumen | `(workspace.Main.CFrame, 30, 1, 1.5, true)` |
| RockModule (edit) | `task.wait` di `task.spawn` | `1` |

#### Script
##### Script 1: awal effectscript (1:50)
```lua
--Get all player related references
local player = game.Players.LocalPlayer
local character = script.Parent
local humanoid = character.Humanoid

--Get all service related references, UIS is for your input for example q to start the effect
--rs for replicated storage where all effects, meshes, and sounds are stored
local uis = game:GetService("UserInputService")
local rs = game:GetService("ReplicatedStorage")

--This simply is the button you want to press you can change the Q to anything on your keyboard
local KEY = Enum.KeyCode.Q

--this is what causes the effect to play, gpe is the input and it needs it for inputbegan to even work im sure
uis.InputBegan:Connect(function(input, v)
	if v then return end
	if input.KeyCode == KEY then
		--like stated above this clones the Sphere, then positions it on Main, then sizes it, then puts it in the fx folder -- tidak terbaca (terpotong)

		local Sphere = rs.VFX.SphereMesh:Clone()
		Sphere.CFrame = workspace.Main.CFrame
		Sphere.Size = Vector3.new(5, 5, 5)
		Sphere.Parent = workspace.Fx

	end
end)
```

##### Script 2: emitParticles (3:11)
```lua
local function emitParticles(youreffect)
	for _,Particles in pairs(youreffect:GetDescendants()) do
		if Particles:IsA("ParticleEmitter") then
			Particles:Emit(Particles:GetAttribute("EmitCount"))
		end
	end
end
```

##### Script 3: enableParticles (5:09)
```lua
local function enableParticles(youreffect, enabled)
	for _, Particle in pairs(youreffect:GetDescendants()) do
		if Particle:IsA("ParticleEmitter") then
			Particle.Enabled = enabled
		end
	end
end
```

##### Script 3b: enableParticles diperluas (8:17, baris 19–29 terlihat)
```lua
		-- baris sebelum 19 tidak terlihat di frame ini (versi 9:14 menunjukkan IsA("ParticleEmitter") di baris awal loop)
		if Particle:IsA("Beam") then
			Particle.Enabled = enabled
		end
		if Particle:IsA("Trail") then
			Particle.Enabled = enabled
		end
		if Particle:IsA("PointLight") then
			Particle.Enabled = enabled
		end
	end
end
```

##### Script 4: isi InputBegan setelah audio (5:40)
```lua
uis.InputBegan:Connect(function(input, v)
	if v then return end
	if input.KeyCode == KEY then
		--like stated above ... -- tidak terbaca (terpotong)

		local Sphere = rs.VFX.TutorialEffectEnabled:Clone()
		Sphere.CFrame = workspace.Main.CFrame
		Sphere.Size = Vector3.new(5, 5, 5)
		Sphere.Parent = workspace.Fx

		local SphereEmit = rs.VFX.TutorialEffectEmit:Clone()
		SphereEmit.CFrame = workspace.Main.CFrame
		SphereEmit.Size = Vector3.new(5, 5, 5)
		SphereEmit.Parent = workspace.Fx

		rs.SFX.VFXTutorialAudio:Play()

		emitParticles(SphereEmit)
		enableParticles(Sphere, true)

		task.wait(2)

		enableParticles(Sphere)
	end
end)
```
Catatan: pada satu frame transisi (sekitar 5:34) baris terakhir terlihat `enableParticles(Sphere, false)`; pada frame 5:40, 7:14, dan 9:16 tertulis `enableParticles(Sphere)` tanpa argumen kedua.

##### Script 5: potongan RockModule yang diedit (7:38, baris 73–100)
```lua
			if PlayerCollision == false then
				Rock.CollisionGroup = "RockDebris"
			end

			Rock.Anchored = true

			Rock.CanCollide = true
			game:GetService("Debris"):AddItem(Rock, 30)
			local Tween = TweenSerivce:Create(Rock, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), -- tidak terbaca (terpotong)
			Tween:Play()
			task.spawn(function()
				task.wait(1)
				local Tween = TweenSerivce:Create(Rock, TweenInfo.new(4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut) -- tidak terbaca (terpotong)
				Tween:Play()
			end)
			angle += 360/numRocks
		end
	end

end

function RockModule.Explosion(Center : CFrame, TotalRocks : number, MinSize : number, MaxSize : number, PlayerCollision : bo -- tidak terbaca (terpotong)
	TotalRocks = TotalRocks or 7
	MinSize = MinSize or 0.5
	MaxSize = MaxSize or 2.5
	PlayerCollision = PlayerCollision or false

	local numOfRocks = TotalRocks
```
(`TweenSerivce` tertulis begitu di layar.)

##### Script 6: setup CameraShaker dan rockModule (8:54 dan 8:17)
```lua
local camera = workspace.CurrentCamera
local CameraShanker = require(rs.Modules.CameraShaker)

local camShake = CameraShanker.new(Enum.RenderPriority.Camera.Value, function(shakeCFrame)
	camera.CFrame = camera.CFrame * shakeCFrame
end)
camShake:Start()

local rockModule = require(rs.Modules.RockModule)
```

##### Script 7: ColorCorrectionEffect (9:09)
```lua
local function ColorCorrectionEffect()
	local ColorCorrection = Instance.new('ColorCorrectionEffect')
	ColorCorrection.Contrast = 30
	ColorCorrection.Parent = game:GetService('Lighting')
	ColorCorrection.TintColor = Color3.new(128/255, 0, 128/255)

	task.delay(0.04, function()
		ColorCorrection.Saturation = -1
		ColorCorrection.Contrast = 3

		task.wait(0.02)
		ColorCorrection:Destroy()
	end)
end
```

##### Script 8: isi InputBegan final (9:16, baris 74–100)
```lua
		local Sphere = rs.VFX.TutorialEffectEnabled:Clone()
		Sphere.CFrame = workspace.Main.CFrame
		Sphere.Size = Vector3.new(5, 5, 5)
		Sphere.Parent = workspace.Fx

		local SphereEmit = rs.VFX.TutorialEffectEmit:Clone()
		SphereEmit.CFrame = workspace.Main.CFrame
		SphereEmit.Size = Vector3.new(5, 5, 5)
		SphereEmit.Parent = workspace.Fx

		rs.SFX.VFXTutorialAudio:Play()

		camShake:ShakeOnce(4, 10, .2, .4)

		rockModule.Crater(workspace.Main.CFrame, 5, 30, 60, true)
		rockModule.CraterRows(workspace.Main.CFrame, 15, 2, 5, 20, 40, true)
		rockModule.Explosion(workspace.Main.CFrame, 30, 1, 1.5, true)

		emitParticles(SphereEmit)
		enableParticles(Sphere, true)

		task.wait(2)

		enableParticles(Sphere)
	end
end)
```

#### Tidak terbaca / tidak pasti
- Isi efek `TutorialEffectEmit`, `TutorialEffectEnabled`, `SphereMesh`, `SpikeMesh` (tekstur, properti partikel, nilai atribut `EmitCount`) tidak ditunjukkan.
- Baris pemanggilan `ColorCorrectionEffect()` di InputBegan tidak terlihat di frame mana pun; hanya disebut di ucapan ("ColorCorrectionEffect() and click play").
- Perubahan "upward force" pada RockModule.Explosion (sekitar 7:38–7:46) tidak terbaca nilainya.
- Nama plugin VFX di viewport (panel Emit/Delay/Duration + curve editor) tidak disebut.
- Ujung baris komentar panjang dan argumen TweenInfo yang terpotong di kanan editor.
- Showcase 9:40–10:35 hanya hasil, tanpa cara membuat.

### How to ACTUALLY Use VFX - Develuper
Judul video: How to ACTUALLY Use VFX in Roblox
- **Link:** https://www.youtube.com/watch?v=TkNZETIu0CM
- **Kanal:** Develuper · **Durasi:** 9:24 · **Upload:** 2026-03-31
- **Style yang terlihat:** anime/stylized (aura ungu dengan api ungu, cincin tanah, petir dan beam putih-ungu, partikel hitam bulat; contoh lain aura hijau dan api oranye berputar)
- **Tool/plugin/script yang dipakai:** Toolbox untuk mengambil VFX; Animation Editor (Animation Event); plugin VFX Studio (disebut di 2:23 dan 9:00 sebagai plugin VFX management, gratis); script ArmShootLocal / ArmShootServer, TransformationLocal / CharEffectsSetup / TransformationServer

#### Isi singkat
Penjelasan cara memakai VFX: jenis VFX (glow, trail, beam, ParticleEmitter) dan peran Attachment, arti properti partikel utama, emit lewat server vs client, menembak dari lengan dengan Animation Event `shoot` (efek di client, impact di server dengan raycast), lalu sistem aura/transformasi berbasis "rig template" yang efeknya di-clone ke karakter dan di-toggle dengan RemoteEvent. Pembuatan partikelnya sendiri tidak ditunjukkan; efek diambil dari Toolbox dan dirakit.

Bab: 0:00 Intro · 0:23 VFX types · 0:45 Attachments · 1:05 Particle basics · 2:57 Animation + VFX · 4:10 Impact effects · 5:49 Auras & transformation · 8:47 Final result (deskripsi juga menyebut 2:24 Particles in-game)

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 0:23–0:45 | Jenis VFX: glows, trails, beams, particle emitters; semuanya bergantung pada Attachment | Contoh: dinding dengan efek, roket dengan flash kuning di Attachment |
| 0:45–1:00 | Attachment = titik di model tempat efek muncul; efek ikut bergerak/berputar dengan induknya | — |
| 1:06–1:16 | Ambil VFX dari Toolbox ("A lot of them are surprisingly high quality") | Deretan efek Toolbox di Workspace |
| 1:23 | 1) Rate: jumlah partikel yang dipancarkan | Contoh ParticleEmitter `Sparkles` (Parent Part): Lifetime 4,6; Rate 12; Speed 1,10; SpreadAngle 0,0 |
| 1:30–1:38 | 2) Lifetime: lama partikel tampil, bisa satu nilai atau rentang. 3) Speed: kecepatan partikel | Lifetime 1,10 (Min 1 Max 10); Rate 10; Speed 1,20 (Min 1 Max 20) |
| 1:40 | 4) SpreadAngle: arah sebaran | SpreadAngle 90,0 lalu Y diketik 1; kemudian terlihat `360, -360` |
| 1:42–1:48 | 5) Acceleration: gaya pada sumbu; Y negatif = gravitasi | Acceleration `0, -5, 0`; Drag 3; LockedToPart dicentang |
| 1:50–1:55 | 6) Size, bisa NumberSequence supaya berubah sepanjang umur | Size `<NumberSequence>`; graph naik lalu turun (bentuk segitiga) |
| 1:58 | 7) Squash: tarik/pipihkan partikel; NumberSequence biasanya lebih bagus | Squash 0 (sedang diedit) |
| 2:05–2:09 | 8) Transparency: fade in/out, bisa NumberSequence | Transparency 0 lalu 1; graph NumberSequence dibuka |
| 2:12–2:21 | 9) LightEmission: partikel memancarkan cahaya; nilai negatif memberi efek outline gelap | Emitter lain (Parent Attachment): Brightness 5, LightEmission 1, LightInfluence 0, Size 3, Transparency NumberSequence |
| 2:23 | Teks: "PLUGIN IN THE DESC!" | Logo VFX Studio |
| 2:27–2:43 | Efek dimainkan lokal hanya terlihat oleh pemain itu; pakai server agar semua melihat. Cara terbaik: method `Emit` | Perbandingan CLIENT vs SERVER; label `particle:Emit(2)` |
| 2:45–2:51 | Contoh: Part dengan ParticleEmitter, Script `Touched` memanggil `Emit(7)` dengan cooldown | Lihat Script 1. Explorer: `Workspace > EmitterPart > ParticleEmitter, Script` |
| 3:02–3:24 | Buat animasi tembak, tambahkan Animation Event bernama `shoot` di frame saat tembakan, lalu publish | Animation Editor; track Torso/Head/Left Arm/Left Leg/Right Arm/Right Leg |
| 3:31–3:35 | Teks: "SERVER WORKS TOO / THIS JUST FELT MORE RESPONSIVE FOR ME." Efek tembak dimainkan di client | — |
| 3:40–4:05 | LocalScript `ArmShootLocal` di StarterCharacterScripts: buat Attachment di lengan, clone VFX dari `ReplicatedStorage.CharVFX`, putar animasi saat F, emit saat marker `shoot` | Lihat Script 2. Attachment Position `Vector3.new(0, -1.35, 0)`; `PlaybackSpeed = math.random(120, 190) / 100`; `vfx:Emit(vfx.Rate)` |
| 4:03 | Teks: "PASTEBIN IN THE DESC!" | — |
| 4:15 | Simpan VFX impact di folder terpisah | `ReplicatedStorage > ImpactVFX > FireSparks (Main > Particles), Smoke, Sparks`; RemoteEvent `ShootProjectile` |
| 4:30–5:30 | Script server `ArmShootServer`: raycast dari lengan ke posisi mouse, clone part impact ke titik kena, putar suara sekali, emit setelah `task.delay(.18)`, `Debris` 2 detik | Lihat Script 3. `direction = (targetPosition - origin).Unit * 500`; Volume 0.35; `PlaybackSpeed = math.random(100, 190) / 100` |
| 5:36–5:39 | Tambahan di LocalScript: karakter berputar mengikuti mouse saat membidik | Lihat Script 2b. Lerp 0.2 |
| 5:39–5:45 | Hapus keyframe kaki dari animasi supaya Roblox mencampur dengan animasi jalan | Track kaki dihapus di Animation Editor |
| 5:49–6:07 | Aura dan transformasi; contoh aura ungu, hijau, api oranye. Warna diubah lewat color picker | — |
| 6:09–6:47 | Rig template `vfx_Rig`: rig yang dikosongkan, diisi Attachment/ParticleEmitter/folder per bagian tubuh. Sound transformasi disimpan di HumanoidRootPart | Lihat hierarki |
| 6:47–7:01 | Rig disimpan di ReplicatedStorage bersama RemoteEvent `TransformEvent`; folder `GroundVFX` untuk efek tanah | — |
| 7:01–7:05 | LocalScript `TransformationLocal` di StarterCharacterScripts: tombol G memanggil `TransformEvent:FireServer()` | Lihat Script 4 |
| 7:11–7:52 | Script `CharEffectsSetup` di ServerScriptService: tiap karakter spawn, salin Attachment/ParticleEmitter/Beam/folder/sound dari rig template ke bagian tubuh yang namanya sama, semuanya mulai disabled | Lihat Script 5. Teks: "THIS PART IS IMPORTANT TAKE YOUR TIME!" |
| 7:55–8:45 | Script `TransformationServer`: toggleVFX (burst Transformation menyala 0.75 detik; aura loop Enabled = state), ground VFX (part tak terlihat mengikuti root di Y-3 via Heartbeat), sounds (TransformSounds sekali, AuraSound loop) | Lihat Script 6. Teks: "STORE REFERENCE TO AVOID DUPLICATES" |
| 8:47–9:22 | Hasil akhir: tekan G, burst petir/beam, aura ungu dan cincin tanah mengikuti pemain; tekan lagi untuk mematikan | — |

#### Resep lengkap (untuk membuat ulang 1:1)
##### Hierarki Explorer: arm shoot
```
ReplicatedStorage
├─ CharVFX (Folder)
│  ├─ Star (ParticleEmitter)
│  ├─ smoke (ParticleEmitter)
│  └─ smoke_2 (ParticleEmitter)
├─ ImpactVFX (Folder)
│  ├─ FireSparks (Part)
│  │  └─ Main (Attachment)
│  │     └─ Particles (ParticleEmitter)
│  ├─ Smoke (Part)
│  └─ Sparks (Part)
└─ ShootProjectile (RemoteEvent)
ServerScriptService
└─ ArmShootServer (Script)
StarterPlayer > StarterCharacterScripts
├─ Animate
└─ ArmShootLocal (LocalScript)
```

##### Hierarki Explorer: transformasi
```
ReplicatedStorage
├─ vfx_Rig (Model, rig template)
│  ├─ Humanoid
│  ├─ Head
│  │  ├─ GlowEye (Attachment)
│  │  │  └─ RedGlow1 (ParticleEmitter)
│  │  ├─ Mesh
│  │  ├─ PurpleFire (ParticleEmitter)
│  │  └─ face
│  ├─ HumanoidRootPart
│  │  ├─ AuraSound (Sound)
│  │  ├─ TransformSounds (Folder: TransformSound, TransformSound_2, thunder sound, titan-transformation-lightning...)
│  │  └─ RootJoint
│  ├─ Left Arm / Left Leg / Right Arm / Right Leg
│  │  └─ PurpleFire (ParticleEmitter)
│  └─ Torso
│     ├─ Transformation (Folder)
│     │  ├─ Explosion (Attachment: Shards, Shockwave, Specs, Specs, SpecsDark, SpecsDark)
│     │  └─ Lighting (Attachment: Lightning)
│     ├─ PurpleFire (ParticleEmitter)
│     ├─ Wind (Attachment: Smoke1, Smoke2, Wind1)
│     └─ Left Hip, Left Shoulder, Neck, Right Hip, Right Shoulder
├─ GroundVFX (Folder, isi efek tanah)
└─ TransformEvent (RemoteEvent)
ServerScriptService
├─ CharEffectsSetup (Script)
└─ TransformationServer (Script)
StarterPlayer > StarterCharacterScripts
└─ TransformationLocal (LocalScript)
```
Nama Attachment di Torso tertulis `Lighting` (berisi emitter `Lightning`).

##### Properti
| Instance | Properti | Nilai |
|---|---|---|
| Sparkles (contoh 1:23) | Lifetime / Rate / Speed / SpreadAngle | 4,6 / 12 / 1,10 / 0,0 |
| Sparkles (contoh 1:40) | Lifetime / Rate / Speed / SpreadAngle | 1,10 / 10 / 1,20 / 90,0 |
| Sparkles (contoh 1:48) | Acceleration / Drag / LockedToPart | 0,-5,0 / 3 / dicentang |
| Sparkles (1:55) | Brightness / Color / LightEmission / LightInfluence / Orientation / Size / Squash / Texture / Transparency / ZOffset | 1 / [255,255,255] / 1 / 0 / FacingCamera / NumberSequence / 0 / `...assetid://1084970835` (terpotong) / NumberSequence / 1 |
| ParticleEmitter contoh LightEmission (2:14) | Brightness / LightEmission / LightInfluence / Size / Texture | 5 / 1 / 0 / 3 / `...ssetid://15011447462` (terpotong) |
| VFX_Attachment (dibuat script) | Parent / Position | lengan (`RightHand` atau `Right Arm`) / `Vector3.new(0, -1.35, 0)` |
| Sound tembak | SoundId | `rbxassetid://130315587754040` |
| Animation tembak | AnimationId | `rbxassetid://116820094621868`, Looped false, marker `shoot` |
| ImpactSound | SoundId / Volume | `rbxassetid://98609496290942` / 0.35 |
| Clone CharVFX | Enabled | false (hanya di-Emit) |
| GroundVFX part (script) | Size / Transparency / Anchored / CanCollide | `Vector3.new(1,1,1)` / 1 / true / false; posisi `root.Position` dengan Y-3, Orientation 0,0,0 |
| Burst Transformation | durasi Enabled | 0.75 detik |

#### Script
##### Script 1: Emit saat disentuh (2:50)
```lua
local part = script.Parent
local cooldown = false

part.Touched:Connect(function(hit)
	if hit.Parent:FindFirstChild("Humanoid") then
		if cooldown then return end
		cooldown = true
		part.ParticleEmitter:Emit(7)

		task.wait(1)
		cooldown = false
	end
end)
```

##### Script 2: ArmShootLocal (3:42–4:03)
```lua
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local player = game.Players.LocalPlayer
local mouse = player:GetMouse()

local character = player.Character or player.CharacterAdded:Wait()
local humanoid = character:WaitForChild("Humanoid")
local animator = humanoid:WaitForChild("Animator")
local remote = ReplicatedStorage:WaitForChild("ShootProjectile")

-- Detect rig (R6 or R15)
local arm = character:FindFirstChild("RightHand") or character:FindFirstChild("Right Arm")

-- Load animation
local animation = Instance.new("Animation")
animation.AnimationId = "rbxassetid://116820094621868"
local track = animator:LoadAnimation(animation)
track.Looped = false

-- Attach VFX and SFX

local VFX_Attachment = Instance.new("Attachment", arm)
VFX_Attachment.Name = "VFX_Attachment"
VFX_Attachment.Position = Vector3.new(0, -1.35, 0)

local sound = Instance.new("Sound")
sound.SoundId = "rbxassetid://130315587754040"
sound.Parent = arm

for _, vfx in pairs(ReplicatedStorage:WaitForChild("CharVFX"):GetChildren()) do

	local clone = vfx:Clone()
	clone.Parent = VFX_Attachment -- putting every vfx inside the attachment
	clone.Enabled = false
end

-- Input

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.KeyCode == Enum.KeyCode.F then
		track:Play()
	end
end)

-- Animation Event
track:GetMarkerReachedSignal("shoot"):Connect(function()
	-- Sound
	sound.PlaybackSpeed = math.random(120, 190) / 100
	sound:Play()

	-- Arm VFX
	for _, vfx in pairs(VFX_Attachment:GetChildren()) do
		if vfx then
			vfx:Emit(vfx.Rate)
		end
	end
	-- Server
	if mouse and mouse.Hit then
		remote:FireServer(mouse.Hit.Position)
	end
end)
```

##### Script 2b: rotasi karakter saat membidik (ditambahkan di ArmShootLocal, 5:38)
```lua
-- character rotation

local rotating = false

RunService.RenderStepped:Connect(function()
	if not rotating then return end

	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	if mouse and mouse.Hit then
		local target = mouse.Hit.Position

		local direction = (target - root.Position)
		direction = Vector3.new(direction.X, 0, direction.Z)

		if direction.Magnitude > 0 then
			root.CFrame = root.CFrame:Lerp(
				CFrame.new(root.Position, root.Position + direction),
				0.2
			)
		end
	end
end)

track.Stopped:Connect(function()
	rotating = false
end)

-- Input

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.KeyCode == Enum.KeyCode.F then
		rotating = true
		track:Play()
	end
end)
```

##### Script 3: ArmShootServer (4:39–5:22)
```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Debris = game:GetService("Debris")

local remote = ReplicatedStorage:WaitForChild("ShootProjectile")
local impactVFX = ReplicatedStorage:WaitForChild("ImpactVFX") -- Our ImpactVFX folder

remote.OnServerEvent:Connect(function(player, targetPosition)

	local character = player.Character
	if not character then return end

	local arm = character:FindFirstChild("RightHand") or character:FindFirstChild("Right Arm")
	if not arm then return end

	local origin = arm.Position
	local direction = (targetPosition - origin).Unit * 500

	local raycastParams = RaycastParams.new() -- Params just determines the behavior of the ray
	RaycastParams.FilterDescendantsInstance = {character}
	RaycastParams.FilterType = Enum.FilterType.Exclude -- Now the Ray is not affected by any character's part

	local result = workspace:Raycast(origin, direction, raycastParams)

	local hitPosition = targetPosition
	if result then
		hitPosition = result.Position -- makes the ray's collision the hitPosition
	end

	-- Impact Sound

	local ImpactSound = nil

	-- Impact VFX / SFX
	for _, impactPart in pairs(impactVFX:GetChildren()) do

		local impact = impactPart:Clone() -- cloning parts
		impact.Position = hitPosition
		impact.Parent = workspace

		-- playing the sound only once

		if not ImpactSound then
			ImpactSound = Instance.new("Sound")
			ImpactSound.SoundId = "rbxassetid://98609496290942"
			ImpactSound.Volume = 0.35
			ImpactSound.PlaybackSpeed = math.random(100, 190) / 100 -- this makes the pitch change a bit randomly every shoot
			ImpactSound.Parent = impact
			ImpactSound:Play()
		end

		task.wait()

		local main = impact:FindFirstChild("Main") -- Main is the attachment
		if main then

			local particles = main:FindFirstChild("Particles")
			if particles then
				task.delay(.18, function() -- very small delay
					particles:Emit(particles.Rate)
				end)
			end
		end

		Debris:AddItem(impact, 2) -- cleaning the impact parts
	end
end)
```
(Baris 19–20 di layar tertulis `RaycastParams.FilterDescendantsInstance` dan `RaycastParams.FilterType` dengan huruf R besar, bukan variabel `raycastParams`.)

##### Script 4: TransformationLocal (7:05)
```lua
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local remote = ReplicatedStorage:WaitForChild("TransformEvent")

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end

	if input.KeyCode == Enum.KeyCode.G then
		remote:FireServer()
	end
end)
```

##### Script 5: CharEffectsSetup (7:33–7:52)
```lua
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local vfxRig = ReplicatedStorage:WaitForChild("vfx_Rig")

-- Disables all ParticleEmitters and Beams inside an instance
local function disableVFX(instance)
	for _, v in ipairs(instance:GetDescendants()) do -- Use descendants, not just children
		if v:IsA("ParticleEmitter") or v:IsA("Beam") then
			v.Enabled = false
		end
	end
end

local function applyEffects(character)
	for _, sourcePart in ipairs(vfxRig:GetChildren()) do -- Loop through the rig template
		if not sourcePart:IsA("BasePart") then continue end

		local targetPart = character:FindFirstChild(sourcePart.Name) -- Match character body part
		if not targetPart then continue end

		for _, obj in ipairs(sourcePart:GetChildren()) do -- Loop through VFX objects

			if obj:IsA("Attachment") or obj:IsA("ParticleEmitter") or obj:IsA("Beam") then

				local clone = obj:Clone()
				clone.Parent = targetPart

				-- Make sure all VFX start disabled
				if clone:IsA("ParticleEmitter") or clone:IsA("Beam") then
					clone.Enabled = false
				end

				disableVFX(clone) -- Disable nested effects inside attachments

			elseif obj:IsA("Folder") and obj:FindFirstChildOfClass("Attachment") then

				-- Folder that contains transformation VFX
				local clone = obj:Clone()
				clone.Parent = targetPart

			elseif obj:IsA("Sound") then

				local clone = obj:Clone()
				clone.Parent = targetPart

			elseif obj:IsA("Folder") and obj:FindFirstChildOfClass("Sound") then

				-- Folder with multiple sounds
				local clone = obj:Clone()
				clone.Parent = targetPart

			end
		end
	end
end

Players.PlayerAdded:Connect(function(player)
	player.CharacterAdded:Connect(function(character) -- Runs every time the player spawns
		character:WaitForChild("HumanoidRootPart") -- Wait until character is fully loaded
		applyEffects(character)
	end)
end)
```

##### Script 6: TransformationServer (8:07–8:45)
```lua
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local remote = ReplicatedStorage:WaitForChild("TransformEvent")

local transformedPlayers = {}
local groundVFXMap = {}

-- TOGGLE VFX

local function toggleVFX(character, state)
	for _, v in ipairs(character:GetDescendants()) do
		if v:IsA("ParticleEmitter") or v:IsA("Beam") then

			if v.Parent and v.Parent.Parent and v.Parent.Parent.Name == "Transformation" then -- transformation aura
				-- initial burst
				if state then
					task.spawn(function()
						v.Enabled = true
						task.wait(0.75)
						v.Enabled = false
					end)
				end
			else
				-- looped auras
				v.Enabled = state
			end
		end
	end
end

-- GROUND VFX

local function createGroundVFX(character)
	if groundVFXMap[character] then return end

	local root = character:WaitForChild("HumanoidRootPart")

	local part = Instance.new("Part")
	part.Size = Vector3.new(1,1,1)
	part.Transparency = 1
	part.Anchored = true
	part.CanCollide = false
	part.Name = "GroundVFX"
	part.Parent = character

	local attachment = Instance.new("Attachment")
	attachment.Name = "GroundAttachment"
	attachment.Parent = part

	local groundTemplate = ReplicatedStorage:FindFirstChild("GroundVFX")

	if groundTemplate then
		for _, v in ipairs(groundTemplate:GetChildren()) do
			local clone = v:Clone()
			clone.Parent = attachment
		end
	end

	-- Update
	local connection
	connection = RunService.Heartbeat:Connect(function()
		if not character or not character.Parent then
			connection:Disconnect()
			groundVFXMap[character] = nil
			return
		end

		local pos = root.Position

		part.Position = Vector3.new(pos.X, pos.Y - 3, pos.Z)
		part.Orientation = Vector3.new(0, 0, 0)
	end)

	groundVFXMap[character] = part
end

-- SOUNDS

local function handleSounds(character, state)
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root then return end

	local transformSounds = root:FindFirstChild("TransformSounds")
	local auraSound = root:FindFirstChild("AuraSound")

	if state then
		-- activate

		if transformSounds then
			for _, sound in transformSounds:GetChildren() do
				sound:Play()
			end
		end

		if auraSound then
			auraSound:Play()
		end
	else
		-- deactivate

		if auraSound then
			auraSound:Stop()
		end
	end
end

remote.OnServerEvent:Connect(function(player)
	local character = player.Character
	if not character then return end

	createGroundVFX(character)

	local isTransformed = transformedPlayers[player]

	if isTransformed then
		transformedPlayers[player] = nil
		toggleVFX(character, false)
		handleSounds(character, false)

	else
		transformedPlayers[player] = true
		toggleVFX(character, true)
		handleSounds(character, true)
	end

end)
```

#### Tidak terbaca / tidak pasti
- Nilai properti partikel di bagian "Particle basics" adalah contoh demonstrasi yang berubah-ubah, bukan resep satu efek.
- Texture ID contoh terpotong di panel (`...1084970835`, `...15011447462`).
- Properti tiap emitter di CharVFX, ImpactVFX, vfx_Rig, dan GroundVFX (tekstur, warna, rate, dll.) tidak ditunjukkan; efeknya dari Toolbox dan dirakit sendiri.
- Isi folder `GroundVFX` di ReplicatedStorage tidak ditunjukkan.
- Bagian 3:14 di Animation Editor (posisi frame tepat marker `shoot`) tidak terbaca angka waktunya.
- Pada 6:47 `vfx_Rig` masih terlihat di Workspace; ucapan dan script menyatakan rig disimpan di ReplicatedStorage.

## Sumber
Note topik: *VFX - Scripting VFX* (index: *00 Index VFX*)

- *VFX Scripting Tutorial 2025 - MoldySugar*
- *How to ACTUALLY Use VFX - Develuper*
- *Slash VFX Wind Breathing - Twist VFX*
- *Sword Slash VFX - Silme*
- *Combat Hit VFX - Meta Bella*
- *How to make VFX Part 1 - VoiceLessDev34*
