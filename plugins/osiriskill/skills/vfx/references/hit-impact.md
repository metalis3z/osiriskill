# Hit dan Impact (termasuk mesh angin tanah, debris, crater, camera shake, flash layar)

Sumber utama: note `VFX - Hit dan Impact`. Resep lengkap Meta Bella ada di bagian akhir file ini. Bagian impact/ground/debris Twist VFX adalah potongan resep slash; resep dan script utuhnya di `slash.md`. Script Develuper (ArmShootServer) dan MoldySugar (RockModule, CameraShaker, ColorCorrection) ada utuh di `scripting.md`.

## Kapan dipakai
Efek saat pukulan/tebasan/tembakan mengenai sesuatu: partikel hit di tubuh lawan, impact di titik raycast, flash singkat, Highlight flash di karakter, efek tanah (angin, shockwave, asap, mesh), debris batu/rumput/daun, crater batu, camera shake, dan flash layar. Topik "Mesh VFX" dan "Cinematic dan Kamera" digabung ke sini karena bahannya sedikit.

## Langkah membuat
1. Part kecil Size 1, 1, 1, Transparency 0.7 selama mengerjakan, lalu Attachment dan ParticleEmitter di dalamnya — (Combat Hit VFX - Meta Bella, 0:48–1:32).
2. Tekstur garis/partikel dari Toolbox Images — (Combat Hit VFX - Meta Bella, 1:34–2:39).
3. LightEmission 1, LightInfluence 0, Brightness 12 supaya terang dan glow — (Combat Hit VFX - Meta Bella, 2:42–2:59).
4. Partikel cepat ke segala arah lalu melambat: Speed 5, 25; SpreadAngle 360, 360; Lifetime 0.6, 0.8; Drag 2 — (Combat Hit VFX - Meta Bella, 3:06–4:15).
5. Garis tipis: Orientation VelocityParallel, Size NumberSequence, Squash — (Combat Hit VFX - Meta Bella, 4:27–6:22).
6. Part dibuat Transparency 1, diberi nama `HitVFX`, disimpan di `ReplicatedStorage > VFX` — (Combat Hit VFX - Meta Bella, 6:22–7:16).
7. Saat hitbox mengenai lawan: clone Attachment HitVFX ke HumanoidRootPart lawan, `Emit(GetAttribute("EmitCount"))`, `Debris:AddItem` (angka AddItem = lama efek terlihat: 1 lebih pendek, 2 lebih lama) — (Combat Hit VFX - Meta Bella, 7:19–9:18, 11:47).
8. Impact tembakan di titik raycast: clone part dari folder `ImpactVFX` ke posisi kena, suara sekali, `task.delay(.18)` lalu `Emit(Rate)`, `Debris:AddItem(impact, 2)` — (How to ACTUALLY Use VFX - Develuper, 4:15–5:30).
9. Flash impact super singkat di ujung slash: Lifetime 0.05 dan 0.02, bintang yang tumbuh lalu bintang yang menyusut, glow tipis Lifetime 0.3 — (Slash VFX Wind Breathing - Twist VFX, 43:35–46:10).
10. Highlight flash di karakter: DepthMode AlwaysOnTop, tween FillTransparency ke 0.6 Circular InOut dengan reverses — (Slash VFX Wind Breathing - Twist VFX, 41:42–42:10).
11. Efek tanah: Part tipis di tanah + Attachment berisi angin (VelocityPerpendicular), shockwave datar dengan Size linear, asap stylized dari Disc, asap realistis tipis; ZOffset dinaikkan supaya tidak menembus tanah — (Slash VFX Wind Breathing - Twist VFX, 35:36–39:48).
12. Mesh angin di tanah: MeshPart Material Neon, Size dan Transparency ditween dari atribut (Size0, Size1, Transparency 0.97, EndTransparency 1, durasi Min/Max dibagi 10 oleh script) — (Slash VFX Wind Breathing - Twist VFX, 39:55–41:18).
13. Debris batu, rumput, daun: Speed tinggi + Drag, Acceleration (0, -30, 0), Shape Disc, SpreadAngle 90, 90 atau EmissionDirection Right — (Slash VFX Wind Breathing - Twist VFX, 46:16–50:25).
14. Crater batu dengan RockModule dari Toolbox (Crater, CraterRows, Explosion) — (VFX Scripting Tutorial 2025 - MoldySugar, 5:48–8:03).
15. Camera shake dengan modul Camera Shaker dari Toolbox — (VFX Scripting Tutorial 2025 - MoldySugar, 8:05–8:32).
16. Flash layar: ColorCorrectionEffect sementara di Lighting (Contrast 30, TintColor ungu, lalu Saturation -1 dan Contrast 3, hapus) — (VFX Scripting Tutorial 2025 - MoldySugar, 8:51–9:21).
17. Semua efek Anchored dan CanCollide false — (VFX Scripting Tutorial 2025 - MoldySugar, 3:42).

## Resep per sumber
Resep A "Meta Bella hit garis merah-pink" — Combat Hit VFX - Meta Bella (ReplicatedStorage > VFX > HitVFX (Part) > Attachment > ParticleEmitter):

| Instance | Properti | Nilai |
|---|---|---|
| HitVFX (Part) | Size | 1, 1, 1 |
| | Transparency | 0.7 saat mengerjakan, lalu 1 |
| | Color / Material | [163, 162, 165] / Plastic |
| ParticleEmitter | Texture | rbxassetid://7994629137 |
| | Brightness / Color | 12 / [255, 30, 54] (terlihat 6:22) |
| | LightEmission / LightInfluence | 1 / 0 |
| | Orientation | VelocityParallel |
| | Size | NumberSequence (keypoint terbaca: t=0 v=4.5; t=0.499 v=2.44) |
| | Squash | 0.5 (terakhir terlihat) |
| | Transparency / ZOffset | 0 / 0 |
| | EmissionDirection / Enabled | Top / dicentang |
| | Lifetime / Rate | 0.6, 0.8 / 20 |
| | Rotation / RotSpeed | 0 / 0 |
| | Speed / SpreadAngle | 5, 25 / 360, 360 |
| | Shape / ShapeInOut / ShapeStyle | Box / Outward / Volume |
| | FlipbookLayout | None |
| | Acceleration / Drag | 0, 0, 0 / 2 |
| | LockedToPart / WindAffectsDrag | tidak dicentang |
| | TimeScale / VelocityInheritance | 1 / 0 |
| | Attribute EmitCount | dibaca script; nilainya tidak ditunjukkan |
| hitbox (dibuat script) | Size / Transparency / Anchored / CanCollide | 5, 5, 5 / 0.5 / true / false; CFrame HumanoidRootPart × CFrame.new(0, 0, -5) |

Script CombatServer lengkap ada di bagian akhir file ini.

Resep B "Twist VFX impact, ground, debris" — (Slash VFX Wind Breathing - Twist VFX, 35:36–50:50) (bagian dari resep slash; script mesh dan Highlight di `slash.md`):

| Instance | Properti | Nilai |
|---|---|---|
| Highlight (di karakter) | DepthMode / FillColor / OutlineTransparency | AlwaysOnTop / [61, 138, 61] / 1 |
| | FillTransparency | ditween ke 0.6 lalu balik (reverses) |
| impact (Attachment) | Position | (0, 0, 10.265) |
| ParticleEmitter | Color / LightEmission / Lifetime | [45, 88, 37] / 1 / 0.05 |
| Star145 | Texture / Brightness / ZOffset / Lifetime | rbxassetid://14198353638 / 10 / 2 / 0.05 |
| Star99 | Texture / Brightness / ZOffset / Lifetime | rbxassetid://10598374841 / 10 / 10 / 0.02 |
| Slightly glowing | Texture / Brightness / ZOffset / Lifetime | rbxassetid://14152113700 / 10 / -1 / 0.3 |
| Blurred Spec 6 | Texture / Size / ZOffset / Lifetime | rbxassetid://11037772334 / 15 / 5 / 0.3 |
| Wind Details | Texture | rbxassetid://15556415618 |
| | LightEmission / LightInfluence / Orientation | 1 / 0 / VelocityPerpendicular |
| | Lifetime / Speed / SpreadAngle | 0.3, 0.6 / 0.001 / 15, 15 |
| Wind44 | Texture / Size / ZOffset | rbxassetid://79454007816524 / NumberSequence / 2 |
| Full Shockwave | Texture / Size / ZOffset | rbxassetid://10529371971 / NumberSequence linear / 2 |
| Stylized Smoke23 fading | Texture | rbxassetid://11857153748 |
| | Lifetime / Rotation / Speed | 0.4, 0.7 / -360, 360 / 0.001 |
| | Shape / ShapePartial / Flipbook | Disc / 1 / Grid4x4, BlendFrames on |
| Poly Smoke Debris | Texture / Brightness / LightEmission | rbxassetid://112320696686865 / 0.02–0.05 / 1 |
| MeshPart (angin tanah) | MeshId / Material / Color | rbxassetid://93275700630678 / Neon / [248, 248, 248] |
| | Atribut | EndTransparency 1, MaxDuration 5, MinDuration 5, RotationValue 0, Size0 (0, 0, 0), Size1 (34.576, 7.347, 34.357), Transparency 0.97 |
| Model ground | Scale | 1.25 (39:30); di akhir suara: 1.3 |
| Rock1 | Texture / Brightness | rbxassetid://86836351190415 / 0.2 |
| | Size | NumberSequence mengecil |
| | Lifetime / Rate | 0.5, 1 / 21.784 |
| | Speed / SpreadAngle / Shape | 30, 50 / 90, 90 / Disc |
| | Acceleration / Drag | (0, -30, 0) / 3 |
| Grass debris | EmissionDirection / Speed / SpreadAngle | Right / 40, 60 / 40, 180 |
| big leaves | Texture / Color / Brightness | rbxassetid://86720501011953 / [115, 255, 108] / 0.4 |
| 4 emitter debris (akhir) | Speed / Drag / EmitCount | 60(?), 100 / 7 / 5 |

Resep C "Develuper impact tembakan" — (How to ACTUALLY Use VFX - Develuper, 4:15–5:30) (script ArmShootServer di `scripting.md`):

| Instance | Properti | Nilai |
|---|---|---|
| ImpactVFX (Folder di ReplicatedStorage) | isi | FireSparks (Part) > Main (Attachment) > Particles (ParticleEmitter); Smoke (Part); Sparks (Part) |
| Raycast | arah / filter | `(targetPosition - origin).Unit * 500` / Exclude karakter |
| ImpactSound | SoundId / Volume / PlaybackSpeed | rbxassetid://98609496290942 / 0.35 / `math.random(100, 190) / 100` |
| Particles | Emit | `task.delay(.18)` lalu `Emit(particles.Rate)` |
| Clone impact | Debris | 2 detik |

Resep D "MoldySugar ledakan: batu, shake, flash" — (VFX Scripting Tutorial 2025 - MoldySugar, 5:48–9:21):

| Instance | Properti | Nilai |
|---|---|---|
| RockModule Crater | argumen | `(workspace.Main.CFrame, 5, 30, 60, true)` |
| RockModule CraterRows | argumen | `(workspace.Main.CFrame, 15, 2, 5, 20, 40, true)` |
| RockModule Explosion | argumen | `(workspace.Main.CFrame, 30, 1, 1.5, true)` |
| RockModule (edit) | `task.wait` di `task.spawn` | 1 (tween masuk 0.2 Sine InOut, tween keluar 4 Sine InOut, Debris 30) |
| CameraShaker | ShakeOnce | `(4, 10, .2, .4)` |
| ColorCorrectionEffect (dibuat script) | Contrast / TintColor | 30 / `Color3.new(128/255, 0, 128/255)`; setelah 0.04 detik Saturation -1, Contrast 3; Destroy setelah 0.02 detik |

Showcase (tanpa cara membuat, tanpa nilai):
- (Projectiles VFX Pack - xander22, 7.8–10.0, 31.4–33.4, 46.0–47.8 detik): Arrow/Ice/Fire Impact = flash besar dengan sinar horizontal, cincin shockwave abu/putih tipis, slash pendek melengkung berputar, lalu sparkle (es) atau ember (api), memudar sekitar 1 detik. 19.8–21.8 detik: Bullet Impact = sekitar 6 percikan titik kuning + cincin abu tipis, kurang dari 0.4 detik.
- (Excalibur Morgan Showcase - Pidgey, 0:04): impact frame penuh layar (latar magenta, bentuk gelap radial, garis putih horizontal); 0:08.5 layar hitam dengan garis merah tajam; 0:19.5–0:22 starburst merah-putih-pink, lengkungan ungu berdiri, petir biru muda, percikan kuning/oranye, asap gelap, shockwave abu setengah lingkaran di tanah, debris.

## Perbedaan antar sumber
- Tempat efek hit: menempel di HumanoidRootPart lawan, emit `EmitCount` (Combat Hit VFX - Meta Bella) vs part impact di titik raycast, emit `Rate` setelah jeda .18 (How to ACTUALLY Use VFX - Develuper).
- Lama efek: Debris 1 detik ((Combat Hit VFX - Meta Bella, 11:55); versi saat diketik 2) vs 2 detik (How to ACTUALLY Use VFX - Develuper).
- Debris batu: partikel bertekstur batu (Slash VFX Wind Breathing - Twist VFX) vs Part batu dari RockModule (VFX Scripting Tutorial 2025 - MoldySugar).

## Tidak terbaca / tidak pasti
- Meta Bella: pembuatan dan nilai atribut EmitCount tidak ditunjukkan; bentuk akhir NumberSequence Size dan Squash tidak pasti; ucapan menyebut ServerStorage tetapi Explorer dan script memakai ReplicatedStorage.
- Twist VFX: Speed debris akhir "60, 100" atau "80, 100"; ID daun pengganti "stylized leaf 1" tidak terbaca; FillTransparency awal Highlight 0.5 (layar) vs 0.6 (suara).
- MoldySugar: perubahan "upward force" RockModule.Explosion tidak terbaca; baris pemanggilan `ColorCorrectionEffect()` tidak terlihat; isi efek SphereMesh/SpikeMesh tidak ditunjukkan.
- Develuper: properti emitter ImpactVFX tidak ditunjukkan.

## Resep lengkap per sumber
Isi note sumber apa adanya (langkah, resep, script, nilai yang tidak pasti). Pakai satu sumber utuh, jangan dicampur.

### Combat Hit VFX - Meta Bella
Judul video: Make Combat/Hit VFX in the easiest way possible, in roblox studio!💥
- **Link:** https://www.youtube.com/watch?v=Y7as1CBH-VA
- **Kanal:** Meta Bella · **Durasi:** 12:17 · **Upload:** 2024-04-03
- **Style yang terlihat:** cartoony/stylized sederhana (garis-garis tipis putih memancar ke segala arah, kemudian diberi warna merah-pink)
- **Tool/plugin/script yang dipakai:** Toolbox (tab Images untuk mencari tekstur; contoh VFX "HITVFX" dari Toolbox di awal); script `CombatServer` dan `CombatClient` dari video combat system sebelumnya; RemoteEvent `RemoteHit`; Sound `Punch Kit Beefy Hit 2 (SFX)` di dalam script

#### Isi singkat
Membuat hit VFX sendiri: Part kecil berisi Attachment + ParticleEmitter, diberi tekstur dari Toolbox, lalu diatur LightEmission, Brightness, Speed, SpreadAngle, Lifetime, Drag, Rate, Size/Squash (NumberSequence), Orientation, dan Color. Part dibuat tidak terlihat, dinamai `HitVFX`, disimpan di `ReplicatedStorage > VFX`. Di script server combat, Attachment dari HitVFX di-clone ke HumanoidRootPart lawan saat hitbox mengenai, lalu tiap ParticleEmitter di-`Emit(v:GetAttribute("EmitCount"))` dan dibersihkan dengan Debris.

Bab: 0:00 Intro · 0:46 Setup · 1:40 Texture · 4:15 Number Graph · 5:55 Color · 6:35 Invisible · 7:20 Scripting · 11:25 Testing

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 0:00–0:45 | Showcase combat system lama + VFX dari Toolbox ("HITVFX") | Link VFX ada di deskripsi |
| 0:48–0:56 | Home > Part > Block | Part baru di Workspace |
| 1:02–1:17 | Size diubah jadi 1,1,1; Transparency 0.7 | Size `1, 1, 1`; Transparency `0.7`; Color `[163, 162, 165]`; Material Plastic |
| 1:22–1:32 | Klik + pada Part > Attachment; lalu + pada Attachment > ParticleEmitter | `Workspace > Part > Attachment > ParticleEmitter` |
| 1:34–2:39 | Isi Texture. Cara cari: Toolbox, ganti Models ke Images, cari "particle", pilih yang tanpa background, klik kanan > Copy Asset ID | Texture `rbxassetid://7994629137` |
| 2:42–2:59 | LightEmission 1 ("so it's really bright ... glow"), LightInfluence 0, lalu muncul properti Brightness, diisi 12 | LightEmission `1`; LightInfluence `0`; Brightness `12` |
| 3:06–3:20 | Speed diubah supaya lebih cepat | Speed `5, 25` |
| 3:20–3:33 | SpreadAngle | `360, 360` (partikel menyebar ke segala arah) |
| 3:33–3:56 | Lifetime ("seberapa jauh/lama sebelum hilang") | Dicoba `0, 6`, akhirnya `0.6, 0.8` |
| 3:56–4:15 | Drag ("seberapa jauh partikel bisa pergi dari sumber") | Dicoba 5 dan 1, akhirnya `2` |
| 4:15–4:27 | Rate bisa diubah ("Max is 100") | Rate tetap `20` |
| 4:27–4:41 | Orientation berubah ke VelocityParallel (tidak disebut di ucapan) | Orientation `VelocityParallel` |
| 4:39–4:47 | Size: dicoba 4, lalu 1 dan 0.5 ("tiny little beams") | Size `4` (4:41), `1` (4:47) |
| 4:47–5:19 | Klik "..." di Size untuk membuka NumberSequence (number graph) | Titik t=0 value 4.5 (5:10); titik tengah t=0.499 value 2.44 (5:19); titik t≈0.506 value 9.25 saat digeser (5:17). Bentuk akhir tidak dipastikan |
| 5:29–5:55 | Squash: bisa negatif; dicoba 9; juga bisa NumberSequence | Squash `1` (5:44), `<NumberSequence>` (5:55) |
| 5:55–6:22 | Color: merah terlihat pink karena Brightness tinggi; dicoba kuning, hijau, biru, ungu | Color `255, 11, 0` saat diketik (6:10); terlihat `[255, 30, 54]` dan Squash `0.5` (6:22) |
| 6:22–6:35 | Part dibuat invisible (Transparency 1), diberi nama | Transparency `1`; Name `HitVFX` |
| 6:48–7:16 | Ucapan sempat menyebut ServerStorage; yang dilakukan: folder `VFX` di ReplicatedStorage, HitVFX dimasukkan | `ReplicatedStorage > VFX > HitVFX > Attachment` (9:31) |
| 7:19–9:18 | Di script server combat, setelah baris Debris sound: clone Attachment, parent ke HumanoidRootPart lawan, loop `GetChildren`, `Emit(GetAttribute("EmitCount"))`, `Debris:AddItem` | Lihat Script |
| 11:25–11:47 | Test: tekan Q dekat Rig, efek hit muncul di Rig | — |
| 11:47–12:11 | Durasi efek diatur dari nilai `AddItem(hitvfx, ...)` | Ucapan: 1 lebih pendek, 2 lebih lama; frame 11:55 `AddItem(hitvfx,1)` |

#### Resep lengkap (untuk membuat ulang 1:1)
##### Hierarki Explorer
```
ReplicatedStorage
├─ VFX (Folder)
│  └─ HitVFX (Part)
│     └─ Attachment
│        └─ ParticleEmitter
└─ RemoteHit (RemoteEvent, dari video combat sebelumnya)
```
Script server (`CombatServer`) berisi Sound `Punch Kit Beefy Hit 2 (SFX)` sebagai child (diakses `script["Punch Kit Beefy Hit 2 (SFX)"]`). Lokasi script tidak ditunjukkan.

##### Properti
| Instance | Properti | Nilai |
|---|---|---|
| HitVFX (Part) | Size | 1, 1, 1 |
| HitVFX | Transparency | 0.7 saat mengerjakan, lalu 1 |
| HitVFX | Color / Material | `[163, 162, 165]` / Plastic |
| ParticleEmitter | Texture | `rbxassetid://7994629137` |
| ParticleEmitter | Brightness | 12 |
| ParticleEmitter | Color | `[255, 30, 54]` (terlihat 6:22) |
| ParticleEmitter | LightEmission | 1 |
| ParticleEmitter | LightInfluence | 0 |
| ParticleEmitter | Orientation | VelocityParallel |
| ParticleEmitter | Size | NumberSequence (keypoint terbaca: t=0 v=4.5; t=0.499 v=2.44) |
| ParticleEmitter | Squash | 0.5 (terakhir terlihat) |
| ParticleEmitter | Transparency / ZOffset | 0 / 0 |
| ParticleEmitter | EmissionDirection / Enabled | Top / dicentang |
| ParticleEmitter | Lifetime | 0.6, 0.8 |
| ParticleEmitter | Rate | 20 |
| ParticleEmitter | Rotation / RotSpeed | 0 / 0 |
| ParticleEmitter | Speed | 5, 25 |
| ParticleEmitter | SpreadAngle | 360, 360 |
| ParticleEmitter | Shape / ShapeInOut / ShapeStyle | Box / Outward / Volume |
| ParticleEmitter | FlipbookLayout | None |
| ParticleEmitter | Acceleration | 0, 0, 0 |
| ParticleEmitter | Drag | 2 |
| ParticleEmitter | LockedToPart / WindAffectsDrag | tidak dicentang |
| ParticleEmitter | TimeScale / VelocityInheritance | 1 / 0 |
| ParticleEmitter | Attribute `EmitCount` | dibaca script; pembuatan atribut dan nilainya tidak ditunjukkan |
| hitbox (dibuat script) | Size / Transparency / Anchored / CanCollide | `Vector3.new(5,5,5)` / 0.5 / true / false; CFrame `HumanoidRootPart.CFrame * CFrame.new(0,0,-5)` |

#### Script
##### CombatServer versi akhir (11:55)
```lua
game.ReplicatedStorage.RemoteHit.OnServerEvent:Connect(function(plr)
	print(plr)

	local hitbox = Instance.new("Part")
	hitbox.Parent = workspace
	hitbox.Anchored = true
	hitbox.CanCollide = false
	hitbox.Transparency = 0.5
	hitbox.Size = Vector3.new(5,5,5)
	hitbox.CFrame = plr.Character.HumanoidRootPart.CFrame * CFrame.new(0,0, -5)

	game.Debris:AddItem(hitbox,4)
	local hits = {}

	hitbox.Touched:Connect(function(hit)
		if hit.Parent:FindFirstChild("Humanoid") and hit.Parent.Name ~= plr.Name then
			if not hit.Parent.Humanoid:FindFirstChild(plr.Name) then
				if hits[hit.Parent.Name] then
					return
				end

				hits[plr.Parent.Name] = true
				local snd = script["Punch Kit Beefy Hit 2 (SFX)"]:Clone()
				snd.Parent = hit.Parent:FindFirstChild("Humanoid")
				snd:Play()
				game.Debris:AddItem(snd,2)

				local hitvfx = game.ReplicatedStorage.VFX["HitVFX"].Attachment:Clone() -- hit vfx stuff
				hitvfx.Parent = hit.Parent:FindFirstChild("HumanoidRootPart")
				for i, v in pairs(hitvfx:GetChildren()) do
					if v:IsA("ParticleEmitter") then
						v:Emit(v:GetAttribute("EmitCount"))
					end
				end
				game.Debris:AddItem(hitvfx,1)
				hit.Parent:FindFirstChild("Humanoid"):TakeDamage(2)
				wait(4)
				hits[hit.Parent.Name] = false
			end
		end
	end)
end)
```

##### Versi saat diketik di tutorial (11:17)
Perbedaan dengan versi akhir: `game.Debris:AddItem(hitbox,2)`; baris parent tertulis `hitvfx.Parent = hits.Parent:FindFirstChild("HumanoidRootPart")` (dengan `hits`); `if v:isA("ParticleEmitter") then`; `game.Debris:AddItem(hitvfx, 2)`; `TakeDamage(5)`; `task.wait(2)`.
```lua
				local hitvfx = game.ReplicatedStorage.VFX["HitVFX"].Attachment:Clone()
				hitvfx.Parent = hits.Parent:FindFirstChild("HumanoidRootPart")
				for i,v in pairs(hitvfx:GetChildren()) do
					if v:isA("ParticleEmitter") then
						v:Emit(v:GetAttribute("EmitCount"))
					end
				end
				game.Debris:AddItem(hitvfx, 2)

				hit.Parent:FindFirstChild("Humanoid"):TakeDamage(5)
				task.wait(2)
```

#### Tidak terbaca / tidak pasti
- Atribut `EmitCount` dipakai script, tetapi video tidak menunjukkan pembuatan atribut itu di ParticleEmitter maupun nilainya.
- Bentuk akhir NumberSequence Size dan Squash tidak dipastikan; nilai yang terbaca hanya keypoint saat digeser.
- Warna akhir: frame 6:22 `[255, 30, 54]`; sesudah itu ucapan mencoba kuning/hijau/biru/ungu, tetapi frame terakhir yang terbaca menunjukkan merah-pink.
- Ucapan menyebut ServerStorage, tetapi Explorer dan script memakai `ReplicatedStorage.VFX`.
- Isi CombatClient (input tombol Q, FireServer ke RemoteHit) dan lokasi CombatServer tidak ditunjukkan di video ini.
- Versi script saat diketik memuat `hits.Parent` dan `hits[plr.Parent.Name]`; versi akhir 11:55 sudah `hit.Parent`, tetapi `hits[plr.Parent.Name] = true` tetap tertulis begitu.

## Sumber
Note topik: *VFX - Hit dan Impact* (index: *00 Index VFX*)

- *Combat Hit VFX - Meta Bella*
- *Slash VFX Wind Breathing - Twist VFX*
- *How to ACTUALLY Use VFX - Develuper*
- *VFX Scripting Tutorial 2025 - MoldySugar*
- *Projectiles VFX Pack - xander22*
- *Excalibur Morgan Showcase - Pidgey*
