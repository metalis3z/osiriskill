# Dasar ParticleEmitter (arti properti, struktur Part > Attachment > ParticleEmitter)

Sumber utama: note `VFX - Dasar ParticleEmitter` dan note sumber yang disebut per langkah. Resep lengkap VoiceLessDev34 Part 1 dan BlenderBuilder ada di bagian akhir file ini.

## Kapan dipakai
Sebelum membuat efek apa pun: arti tiap properti ParticleEmitter dan susunan Part > Attachment > ParticleEmitter. Slash, aura, hit, dan projectile di note lain dibangun dari properti ini. Tekstur dan flipbook ada di `tekstur-flipbook.md`; memicu partikel dengan script ada di `scripting.md`.

## Langkah membuat
1. Buat Part, tambah Attachment di dalamnya, lalu ParticleEmitter di dalam Attachment — (How to make VFX Part 1 - VoiceLessDev34, 0:41). BlenderBuilder menaruh ParticleEmitter langsung di Part — (Anime Particles Dasar - BlenderBuilder, 0:08).
2. Attachment adalah titik di model tempat efek muncul; efek ikut bergerak dan berputar dengan induknya. Glow, trail, beam, dan ParticleEmitter semuanya bergantung pada Attachment — (How to ACTUALLY Use VFX - Develuper, 0:23–1:00).
3. Kenali nilai default: Color [255, 255, 255], LightEmission 0, LightInfluence 1, Orientation FacingCamera, Size 1, Squash 0, Texture sparkles_main.dds, Transparency 0, ZOffset 0, EmissionDirection Top, Enabled ✓, Lifetime 5, 10, Rate 20, Rotation 0, RotSpeed 0, Speed 5 — (Anime Particles Dasar - BlenderBuilder, 0:29). Emitter yang belum diatur memancarkan partikel acak — (How to make VFX Part 1 - VoiceLessDev34, 0:46).
4. Color: pilih dari color wheel (saran: di sekitar tengah wheel); tombol "..." membuat gradasi ColorSequence — (Anime Particles Dasar - BlenderBuilder, 0:33, 0:48). Contoh ColorSequence gelap [20, 0, 30] ke ungu — (How to make VFX Part 1 - VoiceLessDev34, 1:24).
5. LightEmission membuat partikel menyala seperti neon dan menghilangkan background hitam tekstur; gelapkan warna bila terlalu terang — (Anime Particles Dasar - BlenderBuilder, 1:06), (Aura VFX dalam 1 Jam - Twist VFX, 1:19). Nilai negatif memberi efek outline gelap — (How to ACTUALLY Use VFX - Develuper, 2:12).
6. LightInfluence = pengaruh lighting game. Dengan LightInfluence 0 muncul properti Brightness (contoh 12) — (Combat Hit VFX - Meta Bella, 2:42–2:59). Warna merah terlihat pink kalau Brightness tinggi — (Combat Hit VFX - Meta Bella, 5:55).
7. LightEmission 1 + Brightness rendah membuat partikel terlihat lebih transparan tanpa mengubah graph Transparency — (Aura VFX dalam 1 Jam - Twist VFX, 18:49); dengan LightEmission, Brightness dipakai untuk mengatur transparansi — (Slash VFX Wind Breathing - Twist VFX, 50:50).
8. Orientation: FacingCamera, FacingCameraWorldUp, VelocityParallel, VelocityPerpendicular — (Aura VFX dalam 1 Jam - Twist VFX, 1:19). VelocityPerpendicular = rata/flat, VelocityParallel = menyamping — (Anime Particles Dasar - BlenderBuilder, 1:34).
9. Jangan Speed 0 untuk partikel VelocityPerpendicular (partikel hilang); pakai 0.001 — (Aura VFX dalam 1 Jam - Twist VFX, 3:42), (Slash VFX Wind Breathing - Twist VFX, 0:25), (How to make VFX Part 2 - VoiceLessDev34, 4:50).
10. Size, Squash, Transparency bisa diisi NumberSequence lewat tombol "..." — (Anime Particles Dasar - BlenderBuilder, 1:54) (puncak Value 9.31 di Time 0.498), (How to make VFX Part 1 - VoiceLessDev34, 2:47–3:49). Envelope di graph = acak — (Aura VFX dalam 1 Jam - Twist VFX, 10:06).
11. Squash: 1 = lebih panjang, -1 = lebih lebar — (Anime Particles Dasar - BlenderBuilder, 2:21); tekstur diagonal tidak cocok di-squash — (Aura VFX dalam 1 Jam - Twist VFX, 25:48).
12. Selalu beri fade Size atau Transparency; jangan biarkan partikel muncul/hilang mendadak — (Aura VFX dalam 1 Jam - Twist VFX, 14:41). Untuk fade di akhir, tambah titik tengah dulu (0 sampai sekitar time 0.5), baru ujung ke 1; kalau hanya ujung, partikel langsung mulai memudar — (Slash VFX Wind Breathing - Twist VFX, 3:05, 9:05).
13. ZOffset menggeser partikel ke/dari kamera; partikel di bawah tanah muncul lagi dengan ZOffset sekitar 5 — (Aura VFX dalam 1 Jam - Twist VFX, 2:13). Penjelasan lain: "how much the particle shows when covered by a wall or a part" (demo ZOffset 10) — (How to make VFX Part 1 - VoiceLessDev34, 4:02–4:31). Untuk melapis tekstur cukup beda sangat kecil (1/1000) — (Slash VFX Wind Breathing - Twist VFX, 2:16). Efek di dekat tanah: ZOffset jangan dinaikkan — (Aura VFX dalam 1 Jam - Twist VFX, 16:13).
14. EmissionDirection = arah keluar dari part/attachment — (Aura VFX dalam 1 Jam - Twist VFX, 2:57). Top/Bottom membalik arah tekstur slash VelocityPerpendicular — (Slash VFX Wind Breathing - Twist VFX, 3:45).
15. Lifetime, Rate, Rotation, RotSpeed, Speed bisa diisi dua angka "min, max" untuk acak (contoh Rotation -360, 360) — (Aura VFX dalam 1 Jam - Twist VFX, 3:19). RotSpeed = derajat per detik; lifetime pendek butuh nilai jauh di atas 360 — (Slash VFX Wind Breathing - Twist VFX, 4:08). Acak Lifetime dan Speed sedikit supaya gerak tidak seragam — (Aura VFX dalam 1 Jam - Twist VFX, 31:55).
16. SpreadAngle membuat kerucut, bisa sampai 180 — (Aura VFX dalam 1 Jam - Twist VFX, 4:07); 360, 360 = ke segala arah — (Combat Hit VFX - Meta Bella, 3:20).
17. Shape Box/Cylinder/Disc/Sphere, ShapeInOut (Outward, Inward, InAndOut), ShapeStyle Volume/Surface, ShapePartial (cylinder jadi cone, disc jadi cincin, sphere mengubah spread) — (Aura VFX dalam 1 Jam - Twist VFX, 4:31).
18. Acceleration = gaya per sumbu, Y negatif = gravitasi (contoh 0, -5, 0) — (How to ACTUALLY Use VFX - Develuper, 1:42). Drag memperlambat partikel — (How to make VFX Part 1 - VoiceLessDev34, 7:20); partikel berkumpul di ujung — (Anime Particles Dasar - BlenderBuilder, 6:00).
19. LockedToPart: partikel ikut part/attachment tanpa delay saat digeser — (Anime Particles Dasar - BlenderBuilder, 6:20), (How to make VFX Part 1 - VoiceLessDev34, 7:55). TimeScale 0 membekukan partikel — (Anime Particles Dasar - BlenderBuilder, 6:38). TimeScale, VelocityInheritance, WindAffectsDrag jarang dipakai — (Aura VFX dalam 1 Jam - Twist VFX, 7:06).
20. Untuk efek sekali jalan: Enabled dimatikan, partikel diputar lewat Emit dengan atribut EmitCount (contoh 10) — (How to make VFX Part 1 - VoiceLessDev34, 4:57, 7:35). Lanjutan di `scripting.md`.
21. Cek jumlah partikel: bandingkan Rate dengan Lifetime; Rate 200 terlalu banyak — (Aura VFX dalam 1 Jam - Twist VFX, 38:56).

## Resep per sumber
Resep "VoiceLessDev34 Part 1: semburan partikel ungu" — How to make VFX Part 1 - VoiceLessDev34 (hierarki Workspace > Part > Attachment > ParticleEmitter):

| Instance | Properti | Nilai |
|---|---|---|
| Part | BrickColor / Color / Material | Medium stone grey / [163,162,165] / Plastic (default) |
| Part | Reflectance / Transparency | 0 / 0 |
| Attachment | Orientation | 0, 0, 0 |
| ParticleEmitter | Brightness | 8 (sempat 110) |
| ParticleEmitter | Color | ColorSequence [20,0,30] (#14001e) → ungu (keypoint ujung tidak terbaca pasti) |
| ParticleEmitter | LightEmission / LightInfluence | 0.5 / 0 |
| ParticleEmitter | Orientation | FacingCamera |
| ParticleEmitter | Size / Squash / Transparency | NumberSequence (keypoint tidak terbaca pasti) |
| ParticleEmitter | Texture | sparkles_main.dds (default) |
| ParticleEmitter | ZOffset | 10 (saat demo 4:31) |
| ParticleEmitter | EmissionDirection / Enabled | Top / ✔ |
| ParticleEmitter | Lifetime / Rate | 1 / 20 |
| ParticleEmitter | Rotation / RotSpeed | -360, 360 / 10 |
| ParticleEmitter | Speed / SpreadAngle | 10 / 360, 0 |
| ParticleEmitter | Shape / ShapeInOut / ShapeStyle | Box / Outward / Volume |
| ParticleEmitter | Acceleration / Drag | 0, 10, 0 / 5 |
| ParticleEmitter | LockedToPart / WindAffectsDrag | ✔ / ✔ |
| ParticleEmitter | TimeScale / VelocityInheritance | 1 / 0 |
| ParticleEmitter | Attribute EmitCount | 10 |

Kondisi demo terakhir BlenderBuilder (bukan resep efek jadi) — Anime Particles Dasar - BlenderBuilder:

| Instance | Properti | Nilai |
|---|---|---|
| ParticleEmitter (di Part) | Color | ColorSequence merah/pink (warna akhir tidak terbaca persis) |
| ParticleEmitter | LightEmission / LightInfluence | 1 / 1 |
| ParticleEmitter | Orientation / Size | FacingCamera / 1 |
| ParticleEmitter | Texture | sparkles_main.dds (sempat scorch_01 dari Kenney) |
| ParticleEmitter | Lifetime / Rate | 10 / 100 |
| ParticleEmitter | Rotation / RotSpeed | 0 / -10 |
| ParticleEmitter | Speed / SpreadAngle | 100 / 0, 0 |
| ParticleEmitter | LockedToPart / TimeScale | ✓ / 0 (demo) |

Contoh nilai demo Develuper "Sparkles" (nilai berubah-ubah saat menjelaskan, bukan satu resep) — (How to ACTUALLY Use VFX - Develuper, 1:23–1:55):

| Instance | Properti | Nilai |
|---|---|---|
| Sparkles (1:23) | Lifetime / Rate / Speed / SpreadAngle | 4,6 / 12 / 1,10 / 0,0 |
| Sparkles (1:40) | Lifetime / Rate / Speed / SpreadAngle | 1,10 / 10 / 1,20 / 90,0 |
| Sparkles (1:48) | Acceleration / Drag / LockedToPart | 0,-5,0 / 3 / dicentang |
| Sparkles (1:55) | Brightness / LightEmission / LightInfluence / ZOffset | 1 / 1 / 0 / 1 |

## Perbedaan antar sumber
- Letak emitter: langsung di Part ((Anime Particles Dasar - BlenderBuilder, 0:08)) vs di dalam Attachment (semua sumber lain).
- Arti Drag: "memperlambat speed partikel" ((How to make VFX Part 1 - VoiceLessDev34, 7:20)) vs "seberapa jauh partikel bisa pergi dari sumber" ((Combat Hit VFX - Meta Bella, 3:56)).
- Rate: ucapan "Max is 100" ((Combat Hit VFX - Meta Bella, 4:15)); Twist VFX mendemokan Rate 200 sebagai contoh terlalu banyak ((Aura VFX dalam 1 Jam - Twist VFX, 38:56)).
- ZOffset dijelaskan berbeda oleh Twist VFX dan VoiceLessDev34 (langkah 13); BlenderBuilder mengaku tidak memahaminya.

## Tidak terbaca / tidak pasti
- Keypoint Size, Squash, Transparency resep VoiceLessDev34 Part 1 tidak terbaca (Size akhir "..25").
- Warna akhir ColorSequence BlenderBuilder tidak terbaca; Rotation -45/180, Speed 40 hanya diucapkan.
- Texture ID contoh Develuper terpotong (`...1084970835`, `...15011447462`).

## Resep lengkap per sumber
Isi note sumber apa adanya (langkah, resep, script, nilai yang tidak pasti). Pakai satu sumber utuh, jangan dicampur.

### How to make VFX Part 1 - VoiceLessDev34
Judul video: How to make VFX in Roblox Studio | Part 1
- **Link:** https://www.youtube.com/watch?v=ITd1yAZs1As
- **Kanal:** VoiceLessDev34 · **Durasi:** 9:06 · **Upload:** 2024-04-11
- **Style yang terlihat:** stylized/anime (contoh di intro: bola api ungu dan efek es); materi video adalah dasar ParticleEmitter
- **Tool/plugin/script yang dipakai:** ParticleEmitter bawaan, plugin "Ros Particle Editor" (logo di 0:54, panel Emit/Delay/Duration kiri atas), plugin editor kurva di kanan atas (tombol "Edit Particle", daftar Color/Size/Transparency/Squash, Points/Min/Max/Env, mode Linear/InSine/OutSine). Tidak ada script.

Seri: Part 1 (note ini) → How to make VFX Part 2 - VoiceLessDev34 → How to make VFX Part 3 - VoiceLessDev34.

#### Isi singkat
Video tanpa suara narasi: audionya hanya musik, penjelasan berupa teks subtitle di layar. Kreator membuat Part → Attachment → ParticleEmitter, lalu mengubah properti satu per satu sambil memperlihatkan efeknya pada partikel default (tekstur sparkles). Hasil akhirnya sebuah semburan partikel ungu kecil yang terkunci ke part. Di akhir (8:26) teks menyebut episode berikutnya akan membuat "cold vfx", tetapi Part 2 ternyata membuat sword slash.

Bab (dari deskripsi YouTube): 0:00 Introduction to VFX · 0:20 Setting up the Part · 0:38 Particle Emitter basics · 1:24 Customizing particles · 2:49 Advanced particle editing · 4:02 Part properties and emission · 4:46 Emission direction and spread · 5:57 Shape and rotation settings · 6:54 Acceleration and drag · 8:04 Conclusion and next steps.

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 0:08–0:10 | Contoh efek yang bisa dibuat | Bola api ungu, efek es/asap biru (hanya ditampilkan) |
| 0:19–0:28 | Buat Part di Workspace | Part default: BrickColor Medium stone grey, Color [163,162,165], Material Plastic, Reflectance 0, Transparency 0 |
| 0:41–0:43 | Buat Attachment di dalam Part, lalu ParticleEmitter di dalam Attachment | Teks: "Then we gonna create Attachment and a ParticleEmitter Inside it." Attachment: Orientation 0,0,0, WorldPosition -13.745, 0.5, 0 |
| 0:46–0:50 | ParticleEmitter default | EmissionDirection Top, Enabled ✔, Lifetime 5,10, Rate 20, Texture …cles/sparkles_main.dds. Teks: "If you create only a particleEmitter it's emit the particles randomly" |
| 0:52–1:00 | Boleh pakai plugin particle emitter apa saja | Teks: "Also you can use any Particle emitter plugin you want, As long as it emits particles". Logo "ROS PARTICLE EDITOR", gambar "Emit(n)" |
| 1:09–1:22 | Color diubah | Color picker: dari 255,255,255 lalu [170, 0, 255] |
| 1:24 | Color diubah jadi ColorSequence | Keypoint awal gelap: R20 G0 B30 (HTML #14001e, Hue 280 Sat 255 Val 30); ujung ungu terang (gradien gelap → ungu) |
| 1:39–1:41 | LightEmission | 0 → 1 |
| 1:58–2:02 | Brightness & LightInfluence | Brightness 110, LightInfluence 0 |
| 2:08–2:33 | Orientation dicoba | FacingCamera → VelocityParallel (2:15) → VelocityPerpendicular (2:29), lalu kembali FacingCamera. Teks: "This propirty changes the Orientation" |
| 2:47–3:11 | Size diubah ke NumberSequence lewat editor grafik | Keypoint akhir (Time 1) dicoba Value 1 → ?.44 → 0 → ..25. Teks: "This propirty changes the Size you can also use ghraps for it" |
| 3:25–3:49 | Squash dan Transparency | Editor grafik Squash dibuka; hasil akhir Squash dan Transparency jadi <NumberSequence>. Teks: "These for squashness and transperansy all that." Brightness terlihat 8 sejak 3:43 |
| 4:02–4:31 | ZOffset | Teks: "Zindex is like how much the particle shows when coverd by a wall or a part". Part tinggi ditaruh di depan partikel; ZOffset 10 (4:31) |
| 4:38–4:42 | Kembali ke Part | Reflectance 0, Transparency 0 (hanya dipilih) |
| 4:57–5:38 | Emission | Enabled dimatikan (pakai Emit dari plugin), Lifetime 5,10 → 1, Rate 20, lalu Enabled dinyalakan lagi (5:38). Teks: "On this point on it's self explainatory" |
| 5:53 | Rotation | -360, 360. Teks: "Rotation and RotasionSpeed controls the rotation in like a 2D way" |
| 6:08 | RotSpeed | 1000 dicoba, lalu 10 |
| 6:23 | Speed | 5 → 10 |
| 6:36–6:40 | SpreadAngle | 360, 0 (X 360, Y 0) |
| 6:55–7:05 | Acceleration | 0,0,0 → 0,100,0 (Y 100). Teks: "This propirty changes the Acceleration" |
| 7:20 | Acceleration diubah lagi | Y 10 → Acceleration 0, 10, 0 |
| 7:20–7:35 | Drag | 5. Teks: "The drag property is like it's slows down the speed of the particle" |
| 7:35 | Attributes | EmitCount 10 (atribut di bagian Attributes, ikon gerigi) |
| 7:55 | LockedToPart | ✔. Teks: "Locked to part locks the particles to the part or attachment" |
| 8:04 | WindAffectsDrag | ✔ dicentang |
| 8:22–8:30 | Penyesuaian akhir | Brightness 8, LightEmission 0.5 |
| 8:34 | Penutup | Teks "Signing out" |

#### Resep lengkap (untuk membuat ulang 1:1)
Hierarki Explorer:
```
Workspace
└─ Part (Part)
   └─ Attachment (Attachment)
      └─ ParticleEmitter (ParticleEmitter)
```

| Instance | Properti | Nilai |
|---|---|---|
| Part | BrickColor / Color / Material | Medium stone grey / [163,162,165] / Plastic (default) |
| Part | Reflectance / Transparency | 0 / 0 |
| Attachment | Orientation | 0,0,0 |
| ParticleEmitter | Brightness | 8 (sempat 110) |
| ParticleEmitter | Color | ColorSequence: [20,0,30] (#14001e) → ungu (warna [170,0,255] dipakai sebelum diubah ke sequence; nilai keypoint ujung tidak terbaca pasti) |
| ParticleEmitter | LightEmission | 0.5 (akhir) |
| ParticleEmitter | LightInfluence | 0 |
| ParticleEmitter | Orientation | FacingCamera |
| ParticleEmitter | Size | NumberSequence (keypoint tidak terbaca pasti, lihat bawah) |
| ParticleEmitter | Squash | NumberSequence (keypoint tidak terbaca) |
| ParticleEmitter | Texture | …cles/sparkles_main.dds (default) |
| ParticleEmitter | Transparency | NumberSequence (keypoint tidak terbaca) |
| ParticleEmitter | ZOffset | 10 (saat demo di 4:31) |
| ParticleEmitter | EmissionDirection | Top |
| ParticleEmitter | Enabled | ✔ |
| ParticleEmitter | Lifetime | 1 |
| ParticleEmitter | Rate | 20 |
| ParticleEmitter | Rotation | -360, 360 |
| ParticleEmitter | RotSpeed | 10 |
| ParticleEmitter | Speed | 10 |
| ParticleEmitter | SpreadAngle | 360, 0 |
| ParticleEmitter | Shape / ShapeInOut / ShapeStyle | Box / Outward / Volume (default) |
| ParticleEmitter | FlipbookLayout | None |
| ParticleEmitter | Acceleration | 0, 10, 0 |
| ParticleEmitter | Drag | 5 |
| ParticleEmitter | LockedToPart | ✔ |
| ParticleEmitter | TimeScale | 1 |
| ParticleEmitter | VelocityInheritance | 0 |
| ParticleEmitter | WindAffectsDrag | ✔ |
| ParticleEmitter | Attribute EmitCount | 10 |

#### Script
Tidak ada script di video ini.

#### Tidak terbaca / tidak pasti
- Keypoint Size akhir: yang terlihat terakhir Time 1, Value "..25" (angka depan terpotong; bisa 0.25 atau 1.25). Keypoint awal tidak tampil angkanya.
- Keypoint Squash dan Transparency tidak diperlihatkan angkanya; hanya terlihat berubah menjadi NumberSequence.
- Warna keypoint ujung ColorSequence tidak terbaca angkanya (terlihat ungu terang, kemungkinan [170,0,255] yang dipilih sebelumnya).
- Video tidak bersuara narasi; semua penjelasan berasal dari subtitle di layar.
- Nama plugin editor kurva (panel "Edit Particle" kanan atas) tidak disebut.

### Anime Particles Dasar - BlenderBuilder
Judul video: HOW TO Make Anime Particles In Roblox Studio! Easy VFX Tutorial!
- **Link:** https://www.youtube.com/watch?v=1_5dpzFk3L8
- **Kanal:** BlenderBuilder · **Durasi:** 7:20 · **Upload:** 2023-08-07
- **Style yang terlihat:** dasar; contoh hasil di awal berupa efek kuning bercahaya, bola putih, dan api biru (0:18), tidak dijelaskan cara membuatnya
- **Tool/plugin/script yang dipakai:** Roblox Studio bawaan (Properties, editor ColorSequence/NumberSequence, Add Image), Kenney Particle Pack (link di deskripsi: kenney.nl/assets/particle-pack). Tanpa plugin, tanpa script.

#### Isi singkat
Tutorial dasar: membuat Part, menambah ParticleEmitter, lalu membahas properti satu per satu dengan emitter tekstur sparkles default. Video penuh potongan meme; isi teknis hanya pengenalan properti. Upload tekstur sendiri dari Kenney Particle Pack setelah game dipublish ke Roblox. ZOffset, VelocityInheritance, dan WindAffectsDrag dilewati.

Bab (dari deskripsi):
- 00:00 Intro
- 00:28 Color
- 01:06 Light Emission
- 01:22 Light Influence
- 01:34 Orientation
- 01:54 Size
- 02:21 Squash
- 02:39 Texture
- 03:48 Transparency
- 03:58 Z-Offset
- 04:08 Emission Direction, Enabled & Lifetime
- 04:35 Rate
- 04:47 Rotation
- 05:03 Rotation Speed
- 05:15 Speed
- 05:32 SpreadAngle
- 05:46 Acceleration
- 06:00 Drag
- 06:20 Locked To Part
- 06:38 TimeScale
- 06:48 VelocityInheritence & WindAffects Drag
- 06:58 Outro

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 0:08 | Workspace → tambah Part, lalu tambah ParticleEmitter di dalam Part | Explorer: Workspace > Part > ParticleEmitter, Weld (3:44) |
| 0:29 | Properti default emitter | Color [255, 255, 255], LightEmission 0, LightInfluence 1, Orientation FacingCamera, Size 1, Squash 0, Texture …sparkles_main.dds, Transparency 0, ZOffset 0, EmissionDirection Top, Enabled ✓, Lifetime 5, 10, Rate 20, Rotation 0, RotSpeed 0, Speed 5 |
| 0:33 | Color dipilih dari color wheel; saran: warna di sekitar tengah wheel | Contoh biru muda 74, 223, 255 lalu merah/pink |
| 0:48 | Klik tombol "..." di Color untuk membuat gradasi (ColorSequence) | Gradasi biru ke pink-salmon di editor (1:01) |
| 1:06 | LightEmission: partikel menyala seperti neon, warna jadi lebih terang; gelapkan warna bila perlu | LightEmission 1 |
| 1:22 | LightInfluence: pengaruh lighting game | LightInfluence 1 |
| 1:34 | Orientation: FacingCamera biasa; VelocityPerpendicular = rata/flat; VelocityParallel = menyamping | VelocityPerpendicular (1:50) |
| 1:54 | Size; tombol "..." untuk graph NumberSequence: besar di tengah, kecil di awal dan akhir | Keypoint tengah Time 0.498, Value 9.31, Envelope 0 (2:16) |
| 2:21 | Squash: 1 = lebih panjang, -1 = lebih lebar | — |
| 2:39 | Texture: agar bisa Add Image, game harus dipublish (File → Publish to Roblox, game private) | Texture default rbxasset://textures/particles/sparkles_main.dds |
| 3:09 | Add Image → Choose File dari Kenney Particle Pack (folder PNG (Transparent)) → Create | File "scorch_01" |
| 3:31 | Bisa juga cari "star texture PNG" di Google; cari tekstur putih penuh agar warna bisa diubah | — |
| 3:48 | Transparency 1 = hilang, 0.5 = setengah tembus | — |
| 4:08 | EmissionDirection = arah keluar dari part; Enabled; Lifetime (detik) | Lifetime 2 → 10 |
| 4:35 | Rate = jumlah per detik | Rate 100 (ucapan); layar sempat 15 lalu 100 |
| 4:47 | Rotation punya Min dan Max (contoh -45 dan 180 diucapkan) | Rotation 0 (Min 0, Max 0 terlihat) |
| 5:03 | RotSpeed membuat partikel berputar | 170 diketik, kemudian -10 |
| 5:15 | Speed | 5 default; 17; 40 diucapkan; 100 terlihat di 6:12 |
| 5:32 | SpreadAngle | Diketik 90 (5:42) |
| 5:46 | Acceleration: dorong ke arah sumbu | Acceleration 10, 0, 0 |
| 6:00 | Drag memperlambat, partikel berkumpul di ujung | Drag 2.25, lalu 5 |
| 6:20 | LockedToPart: tanpa centang ada delay saat part digeser; dicentang tidak ada delay | LockedToPart ✓ |
| 6:38 | TimeScale 0 membekukan semua partikel | TimeScale 0 |
| 6:48 | VelocityInheritance dan WindAffectsDrag tidak dibahas | — |

#### Resep lengkap (untuk membuat ulang 1:1)
Hierarki:
```
Workspace
└─ Part
   ├─ ParticleEmitter
   └─ Weld
```
| Instance | Properti | Nilai |
|---|---|---|
| ParticleEmitter (kondisi demo terakhir yang terlihat) | Color | ColorSequence merah/pink (gradasi biru→salmon dibuat di 1:01, warna akhir tidak terbaca persis) |
| | LightEmission / LightInfluence | 1 / 1 |
| | Orientation | FacingCamera (sempat VelocityPerpendicular) |
| | Size | 1 (sempat NumberSequence dengan puncak 9.31 di Time 0.498) |
| | Texture | sparkles_main.dds (sempat diganti scorch_01 dari Kenney) |
| | Lifetime / Rate | 10 / 100 |
| | Rotation / RotSpeed | 0 / -10 |
| | Speed / SpreadAngle | 100 / 0, 0 |
| | Acceleration / Drag | 0, 0, 0 (sempat 10, 0, 0) / 0 (sempat 2.25 dan 5) |
| | LockedToPart / TimeScale | ✓ / 0 (demo) |

#### Tidak terbaca / tidak pasti
- Warna akhir ColorSequence (keypoint selain biru di Time 0) tidak terbaca.
- Rotation -45 dan 180 hanya diucapkan; layar hanya menunjukkan Min 0, Max 0.
- SpreadAngle: diketik 90 di 5:42, tapi 5:47 panel kembali 0, 0.
- Speed 40 hanya diucapkan; layar menunjukkan 17 lalu 100.
- ZOffset diakui tidak dipahami pembuat video; tidak dijelaskan.
- Cara membuat contoh efek di 0:18 (kuning, bola putih, api biru) tidak ditunjukkan.

## Sumber
Note topik: *VFX - Dasar ParticleEmitter* (index: *00 Index VFX*)

- *Anime Particles Dasar - BlenderBuilder*
- *How to make VFX Part 1 - VoiceLessDev34*
- *Aura VFX dalam 1 Jam - Twist VFX*
- *Slash VFX Wind Breathing - Twist VFX*
- *How to ACTUALLY Use VFX - Develuper*
- *Combat Hit VFX - Meta Bella*
- *How to make VFX Part 2 - VoiceLessDev34*
