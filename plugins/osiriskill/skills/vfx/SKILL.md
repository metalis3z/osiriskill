---
name: vfx
description: "Membuat VFX (efek visual skill/combat) di Roblox Studio: ParticleEmitter (arti properti, Speed 0.001, VelocityPerpendicular, LightEmission, ZOffset, Shape), tekstur dan flipbook (Texture ID, Grid4x4 OneShot), Beam melengkung, slash pedang, aura karakter (spec, glow, efek tanah, Highlight/PointLight karakter, transformasi on/off), hit dan impact (flash, shockwave, mesh angin tanah, debris, crater batu, camera shake, flash layar), projectile/tembakan dari lengan, dan scripting VFX (Emit, atribut EmitCount, Enabled, clone dari ReplicatedStorage, Debris, TweenService, Animation Event, RemoteEvent). Pakai HANYA saat user minta VFX, partikel efek, slash, aura, hit/impact, projectile, beam efek, shockwave, atau efek skill. JANGAN pakai untuk partikel cuaca (hujan, salju, petir, kabut, blizzard), service Lighting, glow lampu, volumetric, atau post-processing sebagai suasana (skill lighting), modeling mesh di Blender (skill mesh), UI/GUI termasuk sprite sheet UI (skill ui), atau membangun map, terrain, dan prop (skill building)."
---

# Skill VFX

Skill ini membuat efek visual Roblox memakai resep dari 12 video VFX (10 tutorial, 2 showcase) yang dirangkum menjadi catatan. Semua nilai, Texture ID, dan script di skill ini berasal dari catatan; nilai yang ditandai "tidak terbaca"/"tidak pasti" memang tidak terbaca di video. Video showcase hanya referensi visual: tidak ada nilai propertinya.

## Bidang skill ini
- ParticleEmitter: struktur Part > Attachment > ParticleEmitter, arti semua properti, NumberSequence/ColorSequence, Envelope, Shape, Flipbook.
- Tekstur VFX: mencari (Toolbox Images, VFX Studio, ZonitoVisuals), upload (Add Image, Kenney Particle Pack), Texture ID per sumber, flipbook statis/animasi.
- Beam untuk efek: beam slash melengkung (CurveSize = diameter × 2/3), beam spiral aura, beam angin di pedang. Trail: tidak ada resep di catatan.
- Slash pedang: satu tekstur (Silme), slash ungu + angin (VoiceLessDev34), slash anime berlapis dengan beam, efek tanah, debris (Twist VFX).
- Aura karakter: aura RNG (Twist VFX), aura api per anggota tubuh biru/merah (VoiceLessDev34), aura transformasi on/off dengan rig template (Develuper), PointLight dan Highlight di karakter.
- Hit dan impact: hit di HumanoidRootPart lawan (Meta Bella), impact di titik raycast (Develuper), flash singkat, Highlight flash, shockwave, mesh angin tanah (MeshPart Neon), debris, crater batu RockModule, camera shake, flash layar ColorCorrection (MoldySugar).
- Projectile/tembakan: muzzle di lengan + impact raycast (Develuper), referensi visual panah/peluru (xander22).
- Scripting VFX: Emit + atribut EmitCount, Enabled on/off, clone ke posisi, Debris, TweenService (beam, mesh, Highlight), Animation Event, LocalScript vs Script + RemoteEvent, Tool.
- Style dan workflow VFX: plugin (ZonitoVisuals, VFX Forge, VFX Studio, Ros Particle Editor, Moon Animator), retime, uji, performa partikel.

## Bukan bidang skill ini

| Permintaan | Skill yang benar |
|---|---|
| Partikel cuaca (hujan, salju, petir, kabut, blizzard), efek hujan/salju sebagai environment, service Lighting, Sky, Atmosphere, Bloom/ColorCorrection/SunRays sebagai suasana scene, glow lampu, volumetric, god rays, Highlight outline style retro/stylized | `lighting` |
| Modeling mesh di Blender (termasuk membuat mesh slash/shockwave sendiri) | `mesh` |
| UI / GUI / HUD, sprite sheet dan flipbook untuk gambar UI | `ui` |
| Map, terrain, bangunan, interior, menaruh prop | `building` |

Aturan:
- Satu tugas = satu skill. Aturan ini hanya untuk skill osiriskill; skill resmi Roblox Studio (`rbx-*`) tetap boleh dipakai. Skill lain dimuat HANYA bila user secara eksplisit meminta bidang itu juga (contoh: "buat map dengan lighting dan vfx hit" → `building`, `lighting`, `vfx`).
- Flash layar ColorCorrection yang dibuat script sesaat saat ledakan = `vfx` (resep MoldySugar); ColorCorrection permanen untuk suasana = `lighting`.
- Aura bertema salju (snowfall di aura Twist VFX) tetap `vfx`; hujan/salju sebagai cuaca map = `lighting`.

## Pilih resep
Aturan keras: **pakai satu resep utuh dari satu sumber, jangan dicampur.** Jangan mengambil tekstur dari satu sumber dan Lifetime/Rotation dari sumber lain. Selalu sebut sumber (nama note + waktu video) saat melapor ke user.

| Mau | Baca | Resep (sumber, waktu) |
|---|---|---|
| Arti properti ParticleEmitter, partikel dasar | `references/dasar-particleemitter.md` | "VoiceLessDev34 partikel ungu" (How to make VFX Part 1 - VoiceLessDev34, 0:19–8:30); arti properti (Aura VFX dalam 1 Jam - Twist VFX, 1:19–8:00; Anime Particles Dasar - BlenderBuilder, 0:28–6:58) |
| Cari/upload tekstur, Texture ID, flipbook | `references/tekstur-flipbook.md` | tabel flipbook dan Texture ID per sumber |
| Slash sederhana satu tekstur + pedang Tool yang memberi damage | `references/slash.md` | A "Silme slash bulan sabit" (Sword Slash VFX - Silme, 0:06–6:50) |
| Slash ungu dua tebasan + angin | `references/slash.md` | B "VoiceLessDev34 slash ungu" (How to make VFX Part 2 - VoiceLessDev34, 0:28–14:37) |
| Slash anime berlapis + beam + ground + debris + efek pedang (Demon Slayer wind breathing) | `references/slash.md` | C "Twist VFX wind breathing" (Slash VFX Wind Breathing - Twist VFX, 0:13–57:58) |
| Beam melengkung, beam spiral, beam pedang | `references/beam-trail.md` | beam slash (Slash VFX Wind Breathing - Twist VFX, 9:48–21:05), beam pedang (52:12–56:30), beam spiral (Aura VFX dalam 1 Jam - Twist VFX, 20:46–35:53) |
| Aura RNG biru es (spec, glow, lens flare, efek tanah, snowfall, Highlight) | `references/aura.md` | A "Twist VFX aura RNG" (Aura VFX dalam 1 Jam - Twist VFX, 8:28–41:30) |
| Aura api biru glow / merah gelap per anggota tubuh | `references/aura.md` | B, B2 "VoiceLessDev34 aura" (How to make VFX Part 3 - VoiceLessDev34, 0:30–18:19) |
| Aura transformasi yang dinyalakan/dimatikan pemain | `references/aura.md` + `references/scripting.md` | C "Develuper transformasi" (How to ACTUALLY Use VFX - Develuper, 5:49–9:22) |
| Hit di tubuh lawan saat dipukul | `references/hit-impact.md` | A "Meta Bella hit" (Combat Hit VFX - Meta Bella, 0:48–12:11) |
| Impact flash, Highlight flash, shockwave/angin/asap tanah, mesh angin tanah, debris | `references/hit-impact.md` | B "Twist VFX impact, ground, debris" (Slash VFX Wind Breathing - Twist VFX, 35:36–50:50) |
| Impact tembakan di titik raycast | `references/hit-impact.md` + `references/scripting.md` | C "Develuper impact" (How to ACTUALLY Use VFX - Develuper, 4:15–5:30) |
| Ledakan dengan crater batu, camera shake, flash layar | `references/hit-impact.md` + `references/scripting.md` | D "MoldySugar ledakan" (VFX Scripting Tutorial 2025 - MoldySugar, 5:46–9:21) |
| Tembakan dari lengan (muzzle + impact), referensi visual panah/peluru | `references/projectile.md` | A "Develuper arm shoot" (How to ACTUALLY Use VFX - Develuper, 2:57–5:45); B showcase (Projectiles VFX Pack - xander22, 0:01–0:54) |
| Memutar efek dengan script (Emit, Enabled, clone, Tween, Remote) | `references/scripting.md` | MoldySugar (0:09–9:21), Develuper (2:27–8:45); script slash di `slash.md`, script hit di `hit-impact.md` |
| Mencocokkan gaya (anime, RNG, cartoony, glow vs gelap, cinematic) | `references/style.md` | tabel style; showcase (Excalibur Morgan Showcase - Pidgey, 0:00–0:23) |
| Plugin, alur kerja, uji, performa | `references/workflow-plugin.md` | — |

Bila efek yang diminta tidak cocok dengan satu baris pun, pilih resep yang paling dekat (atau tanyakan di pertanyaan awal kalau pilihannya menentukan hasil) dan sebut alasannya di laporan akhir; jangan membuat nilai sendiri. Bila user meminta meniru showcase (xander22, Pidgey), jelaskan bahwa catatan hanya punya bentuk dan warna, tanpa nilai properti.

## Alur kerja umum
Urutan dari catatan:
1. Baca file referensi resep yang dipilih sampai habis, termasuk bagian "Tidak terbaca / tidak pasti" dan resep lengkap per sumber.
2. Siapkan subjek uji: dummy Rig Builder atau karakter — (How to make VFX Part 2 - VoiceLessDev34, 0:36).
3. Buat Part pembawa efek (setengah transparan saat mengerjakan), Attachment, lalu ParticleEmitter di dalam Attachment — (How to make VFX Part 1 - VoiceLessDev34, 0:41; Combat Hit VFX - Meta Bella, 1:02).
4. Pasang Texture ID dari resep, lalu properti sesuai tabel resep. Untuk partikel VelocityPerpendicular pakai Speed 0.001, bukan 0 — (Aura VFX dalam 1 Jam - Twist VFX, 3:42).
5. Efek sekali jalan: Enabled off/Rate 0, beri atribut Number `EmitCount` sesuai resep — (Slash VFX Wind Breathing - Twist VFX, 0:40).
6. Tambah lapisan lain (beam, partikel kecil, ground, debris) sesuai resep, beri nama tiap instance seperti di hierarki sumber, grupkan ke Model — (Slash VFX Wind Breathing - Twist VFX, 21:30).
7. Uji: emit dan lihat di lighting terang, bukan gelap — (Aura VFX dalam 1 Jam - Twist VFX, 23:20).
8. Part pembawa Transparency 1, Attachment.Visible off, efek Anchored dan CanCollide false — (Combat Hit VFX - Meta Bella, 6:22; How to make VFX Part 2 - VoiceLessDev34, 12:05; VFX Scripting Tutorial 2025 - MoldySugar, 3:42).
9. Bila efek dipicu dari game: simpan di folder ReplicatedStorage, tulis script dari resep yang sama (`scripting.md`), bersihkan clone dengan Debris.
10. Cek jumlah partikel: Rate dibanding Lifetime, hindari Rate sangat tinggi (contoh buruk Rate 200) — (Aura VFX dalam 1 Jam - Twist VFX, 38:56).

Ringkasan arti properti inti (detail di `references/dasar-particleemitter.md`):

| Properti | Arti menurut catatan |
|---|---|
| LightEmission | partikel menyala seperti neon; menghilangkan background/garis hitam tekstur; nilai negatif = outline gelap |
| LightInfluence | pengaruh lighting game; 0 memunculkan Brightness |
| Brightness | dengan LightEmission 1, Brightness rendah (0.01–0.05) membuat partikel terlihat lebih transparan |
| Orientation | FacingCamera, FacingCameraWorldUp, VelocityParallel (menyamping), VelocityPerpendicular (rata, untuk slash dan efek tanah) |
| Speed | 0.001 untuk VelocityPerpendicular (0 membuat partikel hilang) |
| ZOffset | geser ke/dari kamera; beda kecil untuk melapis tekstur; jangan dinaikkan untuk efek dekat tanah |
| EmissionDirection | arah keluar; Top/Bottom membalik arah tekstur slash |
| RotSpeed | derajat per detik; lifetime pendek butuh nilai di atas 360 |
| Size/Transparency | NumberSequence; selalu beri fade; Envelope = acak |
| Shape / ShapePartial | Disc + ShapePartial 1 = cincin; cylinder jadi cone |
| Drag / Acceleration | Drag memperlambat; Acceleration Y negatif = gravitasi |
| Flipbook | Grid sesuai tekstur; OneShot = sekali per lifetime; Loop butuh Framerate |

## Eksekusi di Roblox Studio lewat MCP
- Kerjakan lewat Roblox Studio MCP. Panggil `list_roblox_studios` dulu untuk memilih instance (pakai `name`-nya). Tool Roblox lain dimuat lewat ToolSearch dengan kata kunci "Roblox".
- Tidak perlu minta konfirmasi lagi sebelum mengubah game: permintaan user (dan jawabannya atas pertanyaan di awal, bila ada) sudah jadi izin. Sebut di laporan akhir instance dan apa yang dibuat/diubah. Tetap tanya dulu sebelum menghapus objek atau script yang sudah ada. Di laporan akhir sebut juga resep (nama sumber + waktu), hierarki objek, dan script yang ditambahkan.
- Ambil `screen_capture` sebelum dan sesudah untuk cek before/after; untuk efek emit, emit dulu sebelum mengambil gambar sesudah.
- Fakta API Roblox: ikuti catatan. Kalau catatan tidak mencakup, cek docs resmi (skill Studio `rbx-docs-search` atau create.roblox.com/docs), jangan dari ingatan. Script ditulis seperti di catatan, tapi typo layar yang jelas (mis. `RaycastParams.FilterDescendantsInstance` → `FilterDescendantsInstances`, `TweenSerivce` → `TweenService`) dibetulkan sesuai docs lalu dilaporkan. Baris yang ditandai "tidak terbaca" dan nilai yang tidak pasti: pakai nilai yang tercatat, lalu laporkan di akhir.
- Texture ID dan AnimationId milik kreator video; teks layar Silme menyuruh mengganti AnimationId dengan animasi sendiri, jadi minta AnimationId milik user.

## Checklist selesai
Dari catatan:
- [ ] Hanya satu resep dipakai, utuh; sumber (nama note + waktu) disebut ke user.
- [ ] Struktur Part > Attachment > ParticleEmitter dan nama instance sesuai hierarki sumber.
- [ ] Partikel VelocityPerpendicular memakai Speed 0.001, bukan 0 (Twist VFX Aura 3:42).
- [ ] Tiap partikel punya fade Size atau Transparency, tidak muncul/hilang mendadak (Twist VFX Aura 14:41).
- [ ] Efek sekali jalan memakai Emit (Enabled off/Rate 0) dengan EmitCount sesuai resep.
- [ ] Part pembawa Transparency 1, Attachment.Visible off, efek Anchored dan CanCollide false.
- [ ] Efek dekat tanah tidak menembus tanah (ZOffset sesuai resep).
- [ ] Clone di workspace dibersihkan dengan Debris.
- [ ] Efek yang harus terlihat semua pemain diputar di server atau lewat RemoteEvent (Develuper 2:27).
- [ ] Jumlah partikel wajar (Rate vs Lifetime; Twist VFX Aura 38:56).
- [ ] Diuji di lighting terang; screenshot before/after sudah diambil.

## Sumber
Index: *00 Index VFX*

- `VFX - Dasar ParticleEmitter.md`
- `VFX - Tekstur dan Flipbook.md`
- `VFX - Beam dan Trail.md`
- `VFX - Slash.md`
- `VFX - Aura.md`
- `VFX - Hit dan Impact.md`
- `VFX - Projectile.md`
- `VFX - Scripting VFX.md`
- `VFX - Style.md`
- `VFX - Workflow dan Plugin.md`

- `Anime Particles Dasar - BlenderBuilder.md` (BlenderBuilder)
- `How to make VFX Part 1 - VoiceLessDev34.md`, `Part 2`, `Part 3` (VoiceLessDev34)
- `Combat Hit VFX - Meta Bella.md` (Meta Bella)
- `Projectiles VFX Pack - xander22.md` (xander22, showcase)
- `Excalibur Morgan Showcase - Pidgey.md` (Pidgey, showcase)
- `VFX Scripting Tutorial 2025 - MoldySugar.md` (MoldySugar)
- `Aura VFX dalam 1 Jam - Twist VFX.md` (Twist VFX)
- `How to ACTUALLY Use VFX - Develuper.md` (Develuper)
- `Slash VFX Wind Breathing - Twist VFX.md` (Twist VFX)
- `Sword Slash VFX - Silme.md` (Silme)
