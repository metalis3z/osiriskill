# Tekstur dan Flipbook

Sumber utama: note `VFX - Tekstur dan Flipbook`. Texture ID dicatat apa adanya dari layar; pakai ID bersama resep sumbernya (resep lengkap ada di `slash.md`, `aura.md`, `hit-impact.md`).

## Kapan dipakai
Saat mencari, mengupload, atau memasang tekstur partikel/beam, dan saat memakai tekstur grid (flipbook) yang dianimasikan atau dipakai sebagai gambar acak. Daftar Texture ID per sumber ada di bawah; pakai ID bersama resep sumbernya.

## Langkah membuat
1. Cari tekstur di Toolbox: ganti Models ke Images, cari "particle", pilih yang tanpa background, klik kanan > Copy Asset ID, tempel di Texture — (Combat Hit VFX - Meta Bella, 1:34–2:39).
2. Upload tekstur sendiri: game harus dipublish dulu (File > Publish to Roblox, boleh private) supaya Add Image bisa dipakai; Add Image > Choose File > Create — (Anime Particles Dasar - BlenderBuilder, 2:39, 3:09). Contoh file scorch_01 dari Kenney Particle Pack (folder PNG Transparent) — 3:09.
3. Pilih tekstur putih penuh supaya warnanya bisa diubah lewat Color; bisa cari "star texture PNG" — (Anime Particles Dasar - BlenderBuilder, 3:31).
4. Pakai plugin pustaka tekstur: VFX Studio (Textures > filter Flipbook, salin ID ke Texture) — (Sword Slash VFX - Silme, 0:24–0:47); ZonitoVisuals 3.11 (kategori Artists, Beam/Trails, Flipbooks, Statics, Meshes) — (Slash VFX Wind Breathing - Twist VFX, 1:10), (Aura VFX dalam 1 Jam - Twist VFX, 9:43).
5. Simpan daftar ID sebagai komentar di Script "Textures" di Workspace — (How to make VFX Part 2 - VoiceLessDev34, 0:28), (How to make VFX Part 3 - VoiceLessDev34, 0:30).
6. FlipbookLayout memotong tekstur grid: Grid2x2, Grid4x4 (16 frame), Grid8x8, Custom (baru) — (Aura VFX dalam 1 Jam - Twist VFX, 5:15). Sesuaikan dengan teksturnya ("some are 8x8 or 2x2") — (Sword Slash VFX - Silme, 1:22).
7. FlipbookMode: Loop (butuh FlipbookFramerate; Framerate 32 dengan Lifetime 1 = main dua kali), OneShot (sekali per lifetime), PingPong, Random; FlipbookStartRandom — (Aura VFX dalam 1 Jam - Twist VFX, 6:22). Slash dan aura api memakai OneShot — (Sword Slash VFX - Silme, 1:29), (How to make VFX Part 2 - VoiceLessDev34, 2:29), (How to make VFX Part 3 - VoiceLessDev34, 4:00).
8. FlipbookBlendFrames dinyalakan pada tekstur flipbook slash dan asap — (Slash VFX Wind Breathing - Twist VFX, 6:30, 38:45); (Sword Slash VFX - Silme, 1:22).
9. Tekstur 2x2 yang sebenarnya 4 gambar statis: Grid2x2, Mode Loop, Framerate 0.001, StartRandom ✓, sehingga tiap partikel memakai satu gambar acak — (Aura VFX dalam 1 Jam - Twist VFX, 30:38).
10. LightEmission 1 menghilangkan garis/outline hitam pada tekstur (angin, salju) — (Slash VFX Wind Breathing - Twist VFX, 35:36–37:25), (Aura VFX dalam 1 Jam - Twist VFX, 33:06).
11. Boleh menumpuk banyak tekstur slash karena tiap emitter hanya emit 1 — (Slash VFX Wind Breathing - Twist VFX, 6:00).
12. Tekstur untuk Beam harus menyentuh kedua tepi; tekstur partikel biasa di Beam jadi terpecah-pecah — (Aura VFX dalam 1 Jam - Twist VFX, 22:10). Detail beam di `beam-trail.md`.

## Resep per sumber
Pengaturan flipbook per sumber (jangan dicampur):

| Instance (sumber, waktu) | Properti | Nilai |
|---|---|---|
| ParticleEmitter slash ((Sword Slash VFX - Silme, 1:22–1:33)) | FlipbookLayout / BlendFrames / Framerate / Mode / StartRandom | Grid4x4 / ✓ / 1 / OneShot / ✘ |
| Slash ((How to make VFX Part 2 - VoiceLessDev34, 2:29–2:35)) | FlipbookLayout / Mode / Framerate / StartRandom | Grid4x4 / OneShot / 1 / ✘ |
| Aura api ((How to make VFX Part 3 - VoiceLessDev34, 4:00–4:23)) | FlipbookLayout / Framerate / Mode / StartRandom | Grid4x4 / 1 / OneShot / ✘ |
| Shaded Slash 28, Glowing Slash ((Slash VFX Wind Breathing - Twist VFX, 6:30–6:50)) | FlipbookLayout / BlendFrames / Mode | Grid4x4 / on / OneShot |
| Stylized Smoke23 fading ((Slash VFX Wind Breathing - Twist VFX, 38:45)) | FlipbookLayout / BlendFrames | Grid4x4 / on |
| Glass Shard Spec ((Aura VFX dalam 1 Jam - Twist VFX, 30:38)) | FlipbookLayout / Framerate / Mode / StartRandom | Grid2x2 / 0.001 / Loop / ✓ |
| Snowfall ((Aura VFX dalam 1 Jam - Twist VFX, 34:16)) | FlipbookLayout / Mode | Grid8x8 / OneShot |

Texture ID — Slash VFX Wind Breathing - Twist VFX (dari ZonitoVisuals, kecuali beam utama buatan kreator):

| Instance | Properti | Nilai |
|---|---|---|
| Layered Slash whitegreyblack / Grey Slash 4 | Texture | 13780268621 / 84127812322926 |
| Slash28 / Shaded Slash 28 | Texture | 99925185052573 / 139123885500807 |
| Glowing Slash / Small Slash 2 | Texture | 13580352351 / 13580362430 |
| Star147 / Star145 / Star99 | Texture | 15214318786 / 14198353638 / 10598374841 |
| small ember specs | Texture | 88848729824097 |
| Slightly glowing / Blurred Spec 6 | Texture | 14152113700 / 11037772334 |
| Wind Details / Wind44 / Full Shockwave | Texture | 15556415618 / 79454007816524 / 10529371971 |
| Stylized Smoke23 fading / Poly Smoke Debris | Texture | 11857153748 / 112320696686865 |
| Rock1 / big leaves | Texture | 86836351190415 / 86720501011953 |
| Beam utama / Beam79 / Beam100 | Texture | 73278883937284 / 128022764849916 / 85772363699785 |
| Beam pedang | Texture | 124265501747047 |
| MeshPart angin tanah | MeshId | 93275700630678 |

Texture ID — Aura VFX dalam 1 Jam - Twist VFX:

| Instance | Properti | Nilai |
|---|---|---|
| Emitter demo properti | Texture | 122736820304816 |
| Blurred Spec 16 (spirit) / Blurred Spec 6 / Blurred Spec 9 | Texture | 14777370892 / 11037772334 / 11037780665 |
| small ember specs / fireflies / Smoke Debris | Texture | 88848729824097 / 137072596387997 / 86109448692591 |
| Chromatic Shards 2 / Slightly glowing / Looped Ripple | Texture | 12401154143 / 14152113700 / 71725986475684 |
| Abstract Ball 1 8x8 / Fast polar / Mirrored Fading Noise | Texture | 93672135106767 / 11817596219 / 140261203966626 |
| Seven Sided Circle / Shining Smoke Lens | Texture | 17426619371 / 107984528801351 |
| Rainbow6 / Flare169New / Unique Lens Flare 1 | Texture | 96288653875185 / 15501781612 / 88326177535175 |
| Flare300New / Flare230New | Texture | 100545368205823 / 16504678311 |
| Glass Shard Spec / Sideways Spec 61 | Texture | 15831917569 / 12363816474 |
| Glowing Snowflake Spinning 4x4 / Snowfall | Texture | 140433578481108 / 16511071584 |
| BeamFilled wavey / Multiple Specs 33 / Multiple Specs 30 / BeamSmoke beam 3 | Texture | 18925205019 / 12482525722 / 106778694074587 / 12823611043 |

Texture ID — sumber lain:

| Instance (sumber, waktu) | Properti | Nilai |
|---|---|---|
| Slash, wind1, wind2, Spikes ((How to make VFX Part 2 - VoiceLessDev34, 0:28)) | Texture | Slash 13805841956 (alternatif 17237002554), Smoke1/wind1 13832097149, Smoke2/wind2 14858385745, Smoke3 13832097149, Spikes1 16009567511 |
| Aura, angin, Dots ((How to make VFX Part 3 - VoiceLessDev34, 0:30)) | Texture | Arua 16172858603, WindCharges 13832097149, Dots 867619398, Splatter 11518019293 (tidak dipakai); dots biru di layar 16171528032 |
| Slash ((Sword Slash VFX - Silme, 0:47)) | Texture | 14683647384 (panel VFX Studio menampilkan 16791404888) |
| Hit ((Combat Hit VFX - Meta Bella, 2:42)) | Texture | 7994629137 |

## Perbedaan antar sumber
- Sumber tekstur: Toolbox Images (Combat Hit VFX - Meta Bella), upload file Kenney (Anime Particles Dasar - BlenderBuilder), plugin VFX Studio (Sword Slash VFX - Silme), plugin ZonitoVisuals (Slash VFX Wind Breathing - Twist VFX, Aura VFX dalam 1 Jam - Twist VFX), daftar ID dalam Script "Textures" (How to make VFX Part 2 - VoiceLessDev34).
- FlipbookBlendFrames: dinyalakan oleh Silme dan Twist VFX; VoiceLessDev34 tidak menampilkan nilainya.

## Tidak terbaca / tidak pasti
- ID slash Silme: panel 16791404888 vs Texture terpasang 14683647384.
- ID dots VoiceLessDev34 Part 3: layar 16171528032, daftar script 16172858603 (itu ID aura "Arua").
- Tekstur daun pengganti "stylized leaf 1" Twist VFX: ID tidak terbaca.

## Sumber
Note topik: *VFX - Tekstur dan Flipbook* (index: *00 Index VFX*)

- *Combat Hit VFX - Meta Bella*
- *Anime Particles Dasar - BlenderBuilder*
- *Sword Slash VFX - Silme*
- *Slash VFX Wind Breathing - Twist VFX*
- *Aura VFX dalam 1 Jam - Twist VFX*
- *How to make VFX Part 2 - VoiceLessDev34*
- *How to make VFX Part 3 - VoiceLessDev34*
