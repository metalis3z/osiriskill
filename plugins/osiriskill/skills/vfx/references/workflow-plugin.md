# Workflow dan Plugin

Sumber utama: note `VFX - Workflow dan Plugin`.

## Kapan dipakai
Menyiapkan Studio untuk membuat VFX (plugin dan alat), urutan kerja yang dipakai kreator, cara menguji, dan tips performa.

## Langkah membuat
1. Siapkan pustaka tekstur: ZonitoVisuals 3.11 — (Slash VFX Wind Breathing - Twist VFX, 0:30), (Aura VFX dalam 1 Jam - Twist VFX, 9:43); VFX Studio (gratis) — (Sword Slash VFX - Silme, 0:06), (How to ACTUALLY Use VFX - Develuper, 2:23); Toolbox Images — (Combat Hit VFX - Meta Bella, 1:34).
2. Siapkan plugin emit/edit: plugin apa saja boleh "as long as it emits particles" — (How to make VFX Part 1 - VoiceLessDev34, 0:52). Tanpa plugin, atribut EmitCount ditambah manual di Properties > Attributes — (Slash VFX Wind Breathing - Twist VFX, 0:40).
3. Siapkan subjek uji: dummy dari Rig Builder — (How to make VFX Part 2 - VoiceLessDev34, 0:36); NPC dari Creator Store untuk menguji damage — (Sword Slash VFX - Silme, 5:14).
4. Part pembawa efek dibuat setengah transparan saat mengerjakan (0.7 atau 0.9), lalu Transparency 1 — (Combat Hit VFX - Meta Bella, 1:02, 6:22); (How to make VFX Part 2 - VoiceLessDev34, 1:25). Attachment.Visible dimatikan — (How to make VFX Part 2 - VoiceLessDev34, 12:05).
5. Cari tekstur dulu, lalu atur warna dan properti; duplikat emitter yang sudah jalan, lalu ganti teksturnya — (Aura VFX dalam 1 Jam - Twist VFX, 9:43–10:29, 20:15); (How to make VFX Part 2 - VoiceLessDev34, 9:58).
6. Saat mengedit efek cepat, Retime ×0.5 supaya gerak terlihat, lalu kembalikan ×2 — (Slash VFX Wind Breathing - Twist VFX, 2:45).
7. Loop emit dengan plugin (Shift+R loop, R sekali) — (Slash VFX Wind Breathing - Twist VFX, 0:30).
8. Disable lalu enable semua emitter supaya sinkron — (Aura VFX dalam 1 Jam - Twist VFX, 35:30).
9. Beri nama tiap emitter, grupkan jadi Model supaya bisa di-scale sekaligus (Scale 1.25) — (Slash VFX Wind Breathing - Twist VFX, 21:30, 39:25). Satu Attachment per beam memudahkan duplikasi — 14:50.
10. Efek boleh diambil dari Toolbox lalu dirakit sendiri; banyak yang kualitasnya bagus — (How to ACTUALLY Use VFX - Develuper, 1:06); model contoh dari Toolbox — (VFX Scripting Tutorial 2025 - MoldySugar, 0:09).
11. Animasi skill: hapus keyframe kaki supaya Roblox mencampurnya dengan animasi jalan — (How to ACTUALLY Use VFX - Develuper, 5:39). Sinkronkan efek dengan Moon Animator — (Slash VFX Wind Breathing - Twist VFX, 26:03).
12. Cek di lighting terang, showcase di gelap — (Aura VFX dalam 1 Jam - Twist VFX, 23:20).
13. Performa: bandingkan Rate dengan Lifetime; Rate 200 terlalu banyak, Rate 6 cukup — (Aura VFX dalam 1 Jam - Twist VFX, 38:56). Partikel cuaca: batas 400/detik di PC, 100 di mobile — (Weather Lighting - Ice Guy, 0:40).

## Resep per sumber
Plugin dan alat yang terlihat/disebut (per sumber):

| Instance (sumber) | Properti | Nilai |
|---|---|---|
| ZonitoVisuals 3.11 (Slash VFX Wind Breathing - Twist VFX, Aura VFX dalam 1 Jam - Twist VFX) | isi | pustaka tekstur: Artists, Beam/Trails, Flipbooks, Statics, Meshes (Meshes tertulis DISABLED di video aura), Properties, VFX, Scripts. Di suara slash terdengar "Sonido Visuals" |
| VFX Forge (Slash VFX Wind Breathing - Twist VFX) | panel | Emit, Resize, Retime, Copier, Shifter, Curve editor, Attributes; Shift+R = loop emit, R = emit sekali; bisa mengalikan width semua beam |
| Panel plugin di video aura (Aura VFX dalam 1 Jam - Twist VFX) | panel | Emit, Resize, Retime, Copier, Shifter, Curve editor, Attributes, color picker, Emit code (nama plugin tidak tertulis; deskripsi menyebut VFX Forge, ZonitoVisuals, VFX Suite, Moon Animator) |
| VFX Studio (Sword Slash VFX - Silme, How to ACTUALLY Use VFX - Develuper) | isi | gratis; Textures dengan filter Flipbook (Silme); "plugin VFX management" (Develuper) |
| Ros Particle Editor (How to make VFX Part 1 - VoiceLessDev34) | panel | Emit / Delay / Duration di kiri atas; panel kurva kanan atas ("Edit Particle", Color/Size/Transparency/Squash, Points/Min/Max/Env, Linear/InSine/OutSine; nama plugin kurva tidak disebut) |
| Plugin viewport (VFX Scripting Tutorial 2025 - MoldySugar) | panel | Emit/Delay/Duration, curve editor Size/Squash/Transparency, Toggle Enable, Trail Preview (nama tidak disebut) |
| Moon Animator (Slash VFX Wind Breathing - Twist VFX) | dipakai untuk | animasi "Scythe OS" yang disinkronkan dengan script slash |
| VFX Suite (Slash VFX Wind Breathing - Twist VFX) | status | hanya disebut |
| Lunar Sound V2 (Aura VFX dalam 1 Jam - Twist VFX) | status | panel terbuka, tidak dipakai |
| RockModule V1.0, Camera Shaker (VFX Scripting Tutorial 2025 - MoldySugar) | asal | Toolbox, ModuleScript ditaruh di ReplicatedStorage > Modules |
| Kenney Particle Pack (Anime Particles Dasar - BlenderBuilder) | isi | tekstur PNG (Transparent), diupload lewat Add Image |
| Rig Builder (How to make VFX Part 2 - VoiceLessDev34, How to make VFX Part 3 - VoiceLessDev34) | dipakai untuk | dummy uji |
| Animation Editor (How to ACTUALLY Use VFX - Develuper) | dipakai untuk | Animation Event `shoot` |

## Perbedaan antar sumber
- Twist VFX memakai plugin berbayar/khusus (ZonitoVisuals, VFX Forge); Silme dan Develuper menyebut VFX Studio gratis; BlenderBuilder dan Meta Bella tanpa plugin.
- Showcase xander22 memakai baseplate abu gelap dengan kamera diam dan nama efek di bawah — Projectiles VFX Pack - xander22; Pidgey merekam di Studio mode Play pada baseplate grid — Excalibur Morgan Showcase - Pidgey.

## Tidak terbaca / tidak pasti
- Nama plugin kurva VoiceLessDev34 dan plugin viewport MoldySugar tidak disebut.
- Panel plugin di video aura Twist VFX tidak menulis namanya; hanya deskripsi video yang menyebut daftar plugin.

## Sumber
Note topik: *VFX - Workflow dan Plugin* (index: *00 Index VFX*)

- *Slash VFX Wind Breathing - Twist VFX*
- *Aura VFX dalam 1 Jam - Twist VFX*
- *Sword Slash VFX - Silme*
- *How to ACTUALLY Use VFX - Develuper*
- *How to make VFX Part 1 - VoiceLessDev34*
- *How to make VFX Part 2 - VoiceLessDev34*
- *How to make VFX Part 3 - VoiceLessDev34*
- *VFX Scripting Tutorial 2025 - MoldySugar*
- *Anime Particles Dasar - BlenderBuilder*
- *Combat Hit VFX - Meta Bella*
- *Projectiles VFX Pack - xander22*
- *Excalibur Morgan Showcase - Pidgey*
- *Weather Lighting - Ice Guy*
