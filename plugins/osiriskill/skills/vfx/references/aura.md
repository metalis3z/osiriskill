# Aura

Sumber utama: note `VFX - Aura`. Resep lengkap Twist VFX (aura RNG) dan VoiceLessDev34 Part 3 (aura api biru/merah) ada di bagian akhir file ini. Rig template, hierarki, dan tiga script transformasi Develuper ada utuh di `scripting.md`.

## Kapan dipakai
Efek yang menempel di karakter dan terus menyala: aura RNG/anime (spec melayang, glow, lens flare, efek tanah), aura api flipbook per anggota tubuh, dan aura transformasi yang dinyalakan/dimatikan pemain. Glow karakter dengan PointLight dan Highlight juga di sini. Partikel salju cuaca bukan di sini: lihat Lighting - Cuaca.

## Langkah membuat
1. Kumpulkan referensi (adegan anime) — (Aura VFX dalam 1 Jam - Twist VFX, 8:28).
2. Pilih wadah efek:
   - Part transparan yang menutupi karakter ("body") + Part transparan datar di tanah ("ground"), dikelompokkan dalam Model — (Aura VFX dalam 1 Jam - Twist VFX, 8:56, 29:13);
   - Attachment "Main" di HumanoidRootPart, berisi Attachment per bagian (Body, Arm, Arm, Leg, Leg, plus satu Attachment di bawah untuk angin) — (How to make VFX Part 3 - VoiceLessDev34, 1:03–1:38, 6:36–8:18);
   - rig template `vfx_Rig` yang efeknya disalin ke karakter saat spawn — (How to ACTUALLY Use VFX - Develuper, 6:09–7:52).
3. Lapisan utama: spec/spirit biru yang melayang lambat, LightInfluence 0, fade Size — (Aura VFX dalam 1 Jam - Twist VFX, 9:22–10:50); atau aura api flipbook Grid4x4 OneShot, Rate 50 — (How to make VFX Part 3 - VoiceLessDev34, 4:00–6:06).
4. Salin aura ke anggota tubuh lain dengan Rate lebih kecil (15 untuk lengan/kaki) — (How to make VFX Part 3 - VoiceLessDev34, 6:22–7:30); partikel kecil di lengan lalu disalin ke anggota tubuh lain — (Aura VFX dalam 1 Jam - Twist VFX, 37:52).
5. Glow badan: PointLight (Range 15, Shadows mati) — (Aura VFX dalam 1 Jam - Twist VFX, 11:35); partikel glow tanpa kedip: Lifetime 1, Rate 2, Transparency bentuk V (1 → 0 di tengah → 1) — 12:21.
6. Isi detail: spec ala RNG, asap ambient tipis, kristal di belakang badan, lens flare tipis — (Aura VFX dalam 1 Jam - Twist VFX, 13:30–25:48). Kalau kehabisan ide, pakai spec — 27:12. Titik-titik dengan Acceleration dan Drag — (How to make VFX Part 3 - VoiceLessDev34, 1:45–3:45).
7. Beam spiral di sekeliling karakter — (Aura VFX dalam 1 Jam - Twist VFX, 20:46–23:00, 35:53) (detail di `beam-trail.md`).
8. Efek tanah dengan Orientation VelocityPerpendicular, ZOffset tidak dinaikkan: ring, ripple, magic circle, glow tanah — (Aura VFX dalam 1 Jam - Twist VFX, 16:13–28:28). Angin melingkar di kaki — (How to make VFX Part 3 - VoiceLessDev34, 9:57–13:30). Ground VFX yang mengikuti pemain lewat script — (How to ACTUALLY Use VFX - Develuper, 7:55–8:45).
9. Partikel dari atas (snowfall) dengan Shape Disc — (Aura VFX dalam 1 Jam - Twist VFX, 31:55–36:39).
10. Highlight di karakter — (Aura VFX dalam 1 Jam - Twist VFX, 37:02).
11. Disable lalu enable semua emitter supaya sinkron — (Aura VFX dalam 1 Jam - Twist VFX, 35:30).
12. Variasi warna: duplikat rig lalu ganti Color dan LightEmission (aura merah gelap [85, 0, 0], LightEmission 0) — (How to make VFX Part 3 - VoiceLessDev34, 13:36–18:00); ganti warna lewat color picker — (How to ACTUALLY Use VFX - Develuper, 5:58).
13. Nyalakan/matikan aura lewat RemoteEvent (tombol G), burst transformasi 0.75 detik, suara aura loop — (How to ACTUALLY Use VFX - Develuper, 7:01–8:45) (script di `scripting.md`).
14. Cek jumlah partikel (Rate dibanding Lifetime) — (Aura VFX dalam 1 Jam - Twist VFX, 38:56). Buat efek di lighting terang, pamerkan di gelap — 23:20.

## Resep per sumber
Resep A "Twist VFX aura biru es RNG" — Aura VFX dalam 1 Jam - Twist VFX. Resep lengkap (hierarki Model > body/ground, sekitar 30 emitter, beam, Highlight) sangat panjang; baca bagian "Resep lengkap per sumber" > Aura VFX dalam 1 Jam - Twist VFX di bawah. Glow karakter dari resep ini:

| Instance | Properti | Nilai |
|---|---|---|
| Part body | Size / Position / Transparency | 8.878, 7.688, 9.546 / 1.247, 3.844, 6.671 / transparan |
| Part ground | Size / Position / Transparency | 20, 0.423, 20 / 1.247, 0.157, 6.671 / 1 |
| PointLight | Color / Range / Shadows | [96, 146, 255] / 15 / mati (Brightness tidak terbaca pasti) |
| Blurred Spec 6 (glow) | Texture | rbxassetid://11037772334 |
| | Size / ZOffset / LightEmission / Brightness | 11.4616 / 4 / 1 / 0.03 |
| | Lifetime / Rate | 1 / 2 |
| | Transparency | V: 1 di awal, 0 di Time 0.5, 1 di akhir |
| Highlight (parent emilia) | DepthMode / FillColor / FillTransparency | Occluded / [156, 199, 255] / 0.5 |
| | OutlineColor / OutlineTransparency | [181, 220, 255] / 0 |
| Blurred Spec 9 (Right Arm) | Texture / Size / ZOffset / Brightness / LightEmission | rbxassetid://11037780665 / 1.62711 / -1 / 0.1 / 1 |
| | Lifetime / Rate | 1 / 10 |

Resep B "VoiceLessDev34 aura api biru" — How to make VFX Part 3 - VoiceLessDev34 (Arua1 > HumanoidRootPart > Main (Attachment, WorldPosition 28.313, 3, -8.123, Orientation 0, 90, 0) > Attachment (angin), Body (aura + dots biru + dots kuning), Arm, Arm, Leg, Leg (aura); semua Attachment Visible ✘):

| Instance | Properti | Nilai |
|---|---|---|
| Aura (di Body/Arm/Leg) | Texture | rbxassetid://16172858603 |
| | Color / LightEmission / LightInfluence | [85, 170, 255] / 1 / 1 |
| | Orientation / Size / Squash / Transparency | FacingCamera / 1 / 0 / 0 |
| | FlipbookLayout / Mode / Framerate / StartRandom | Grid4x4 / OneShot / 1 / ✘ |
| | Lifetime / Rate | 0.6, 1 / 50 (Body), 15 (salinan lengan/kaki) |
| | Rotation / RotSpeed / Speed / SpreadAngle | -360, 360 / 0 / 3.5 / 10, 10 |
| | Shape / ShapeInOut | Box / Outward |
| dots (biru) | Texture / Brightness / Color | rbxassetid://16171528032 / 4 / [85, 170, 255] |
| | LightEmission / LightInfluence / Orientation | 1 / 0 / FacingCamera |
| | Size | NumberSequence (angka tidak terbaca) |
| | Lifetime / Rate | 0.2, 0.6 / 50 |
| | Rotation / RotSpeed / Speed / SpreadAngle | -360, 360 / -150, 150 / 1, 30 / 80, 80 |
| | Acceleration / Drag / LockedToPart | -20, 0, 0 / 3 / ✔ |
| dots (kuning) | Color | [255, 255, 127]; sisanya sama dengan dots biru |
| Angin (di Attachment bawah, WorldPosition 28.313, 0, -8.123) | Texture | rbxassetid://13832097149 |
| | Color / LightEmission / LightInfluence | [85, 170, 255] / 1 / 1 |
| | Orientation / Size | VelocityPerpendicular / NumberSequence naik ke Time 1 Value ?.56 |
| | Lifetime / Rate | 1.5, 3 / 30 |
| | Rotation / RotSpeed / Speed / SpreadAngle | 90, 180 / 180 / 0.01 / 15, 15 |

Resep B2 "VoiceLessDev34 aura merah gelap" (duplikat Arua1; dots biru/kuning dihapus, diganti satu Dots di Attachment bersama angin) — (How to make VFX Part 3 - VoiceLessDev34, 13:36–18:00):

| Instance | Properti | Nilai |
|---|---|---|
| Aura (semua 5) | Color / LightEmission | [85, 0, 0] / 0 (sisanya sama dengan aura biru) |
| Angin | Color / LightEmission | [85, 0, 0] / 0 |
| Dots | Texture / Color | rbxassetid://867619398 / [85, 0, 0] |
| | LightEmission / LightInfluence / Orientation | 0 / 1 / FacingCamera |
| | Size | NumberSequence (sempat 0.5) |
| | Lifetime / Rate | 1, 2 / 20 |
| | Rotation / RotSpeed / Speed / SpreadAngle | 0 / 0 / 10 / 100, 100 |
| | Acceleration / Drag | 0, 5, 0 / 5 |

Resep C "Develuper aura transformasi" — (How to ACTUALLY Use VFX - Develuper, 5:49–9:22). Efek partikelnya diambil dari Toolbox (properti tidak ditunjukkan); yang tercatat adalah susunan rig template dan script. Hierarki `vfx_Rig` dan tiga script (TransformationLocal, CharEffectsSetup, TransformationServer) ada utuh di `scripting.md` (bagian How to ACTUALLY Use VFX - Develuper).

| Instance | Properti | Nilai |
|---|---|---|
| vfx_Rig (ReplicatedStorage) | isi per bagian tubuh | PurpleFire di Head, lengan, kaki, Torso; GlowEye > RedGlow1 di Head; Wind (Smoke1, Smoke2, Wind1) di Torso; folder Transformation (Explosion: Shards, Shockwave, Specs, SpecsDark; Lighting: Lightning) di Torso; AuraSound + folder TransformSounds di HumanoidRootPart |
| Burst Transformation | durasi Enabled | 0.75 detik |
| GroundVFX part (dibuat script) | Size / Transparency / Anchored / CanCollide | 1, 1, 1 / 1 / true / false; posisi root Y-3, Orientation 0, 0, 0 |

Showcase Pidgey (bukan tutorial, tanpa nilai) — (Excalibur Morgan Showcase - Pidgey, 0:04.5–0:12.5): pusaran magenta-putih dengan garis lengkung, petir pink, pecahan hitam; lalu aura hitam bertepi ungu-biru runcing seperti api keluar dari pedang, kobaran merah-putih.

## Perbedaan antar sumber
- Wadah: Part body/ground (Twist VFX) vs Attachment di HumanoidRootPart (VoiceLessDev34) vs rig template yang disalin script (Develuper).
- Twist VFX lebih suka fade Size untuk partikel yang hidup lama; LightInfluence 0 untuk semua emitter aura. VoiceLessDev34 memakai LightInfluence 1 untuk aura api dan angin, 0 untuk dots.
- Aura Twist VFX dan VoiceLessDev34 dibiarkan Enabled; aura Develuper mulai disabled dan dinyalakan lewat RemoteEvent.

## Tidak terbaca / tidak pasti
- Twist VFX: keypoint Size/Transparency hampir semua emitter, Brightness PointLight, Rate akhir Snowfall (30 atau 3.981), Shape Sphere Smoke Debris (hanya ucapan).
- VoiceLessDev34: Size dots dan angin (Value "?.56"); posisi relatif Attachment Arm/Leg; ID dots 16171528032 vs daftar 16172858603.
- Develuper: properti emitter dan isi folder GroundVFX tidak ditunjukkan.

## Resep lengkap per sumber
Isi note sumber apa adanya (langkah, resep, script, nilai yang tidak pasti). Pakai satu sumber utuh, jangan dicampur.

### Aura VFX dalam 1 Jam - Twist VFX
Judul video: How to Learn Roblox Aura VFX in 1 Hour
- **Link:** https://www.youtube.com/watch?v=u2o-wHKDlpw
- **Kanal:** Twist VFX · **Durasi:** 41:46 · **Upload:** 2026-03-01
- **Style yang terlihat:** aura anime/RNG (gaya game "Souls RNG"), biru es, banyak spec bercahaya, dipamerkan di lighting gelap
- **Tool/plugin/script yang dipakai:** ZonitoVisuals 3.11 (panel kiri, perpustakaan tekstur: Artists, Beam/Trails, Flipbooks, Statics, Meshes, Properties, VFX, Scripts), panel plugin VFX di viewport (Emit, Resize, Retime, Copier, Shifter, Curve editor, Attributes, color picker, Emit code; nama plugin tidak tertulis di layar, deskripsi video menyebut VFX Forge, ZonitoVisuals, VFX Suite, Moon Animator), Lunar Sound V2 (panel terbuka, tidak dipakai). Tidak ada script yang ditulis.

#### Isi singkat
Bagian pertama menjelaskan arti tiap properti ParticleEmitter sambil didemokan pada satu emitter flipbook. Bagian kedua membuat aura untuk karakter (model "emilia") dengan referensi adegan anime: spirit/spec biru yang melayang, glow badan, lens flare, beam spiral, efek tanah (ring, ripple, magic circle, glow), spec kaca, snowfall, Highlight, dan partikel di lengan. Banyak bagian dipercepat/dipotong; sebagian besar nilai dibaca dari panel Properties.

Bab (dari deskripsi):
- 0:00 Intro
- 1:19 Particle Properties
- 8:28 Aura

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 0:00–1:10 | Showcase aura di dalam game RNG (hujan, malam, siang) | Teks di layar "Nautilus Lost" |
| 1:19 | Penjelasan properti: Color, LightEmission (menghilangkan background hitam tekstur), LightInfluence (pengaruh lighting game), Orientation (FacingCamera, FacingCameraWorldUp, VelocityParallel, VelocityPerpendicular) | Emitter demo: Texture rbxassetid://122736820304816, FlipbookLayout Grid4x4 |
| 2:13 | Size, Squash (meregang), Transparency, ZOffset (geser ke/dari kamera; partikel di bawah tanah muncul lagi saat ZOffset dinaikkan ke sekitar 5) | — |
| 2:57 | EmissionDirection (arah keluar dari part/attachment; panah arah ditampilkan plugin), Lifetime, Rate | — |
| 3:19 | Rotation bisa diisi dua angka dengan koma untuk acak | Rotation -360, 360; Rate 1; Speed 5 |
| 3:42 | Speed: jangan 0 (dengan orientasi perpendicular partikel hilang), pakai 0.001 | Speed 0.001 |
| 4:07 | SpreadAngle membuat kerucut, bisa sampai 180 | SpreadAngle 40, 40 |
| 4:31 | Shape Box/Cylinder/Disc/Sphere, ShapeInOut (Outward, Inward, InAndOut), ShapeStyle Volume/Surface, ShapePartial (cylinder jadi cone, disc jadi cincin, sphere mengubah spread) | Shape Disc, ShapePartial 0.15, ShapeStyle Surface (5:20) |
| 5:15 | FlipbookLayout memotong tekstur grid (4x4 = 16 frame; ada opsi Custom baru) | Grid4x4 |
| 6:22 | FlipbookMode Loop (perlu Framerate), OneShot (sekali per lifetime), PingPong, Random; FlipbookStartRandom | Framerate 32 dengan Lifetime 1 → main dua kali |
| 6:44 | Acceleration (contoh di bawah Attachment, partikel keluar dari satu titik) | — |
| 7:06 | Drag (perlambatan, contoh 10), LockedToPart, TimeScale (jarang dipakai), VelocityInheritance, WindAffectsDrag | LockedToPart dicentang lalu dimatikan (7:35–8:00) |
| 8:28 | Mulai aura; referensi gambar anime ditampilkan | — |
| 8:56 | Part transparan di karakter, emitter spirit | Part Size 8.878, 7.688, 9.546; Position 1.247, 3.844, 6.671 |
| 9:22 | Lifetime dipendekkan, Speed 1–3, arah acak, LightInfluence 0 | Lifetime 0.4, 0.8; Speed 1, 3; SpreadAngle 180, 180 |
| 9:43 | Cari tekstur di ZonitoVisuals; tekstur spec; lebih suka fade Size daripada fade Transparency | Texture rbxassetid://14777370892, Color [102, 150, 255] |
| 10:06 | Perlambat, ukuran maksimum sekitar 2; Envelope di graph = acak | Lifetime 1.6, 3.2; Rate 5; Speed 0.25, 0.75 |
| 10:29 | Duplikat, ukuran lebih besar dengan fade transparansi | Size 0.5, Brightness 3 |
| 10:50 | Tekstur off-center lalu dirotasi supaya melayang | Rotation -360, 360; RotSpeed 180 lalu -45 (diucapkan "-45 to 45") |
| 11:35 | PointLight untuk glow karakter | Brightness diketik (tidak terbaca pasti), Color [96, 146, 255], Range 15, Shadows mati |
| 11:57 | Glow: Attachment + partikel bertekstur fade lembut | Nama "Blurred Spec 6", Texture rbxassetid://11037772334, ZOffset 4, Size 10 lalu 8 |
| 12:21 | Glow tanpa kedip: Lifetime 1, Rate 2, Transparency bentuk V | Transparency V (1 → 0 di tengah → 1); Rate 1 → 2; LightEmission 1; Brightness 0.03; Size 11.4616 |
| 13:30 | Spec ala RNG aura | "small ember specs", Texture rbxassetid://88848729824097, Size 4, Speed 0.001, Rotation -360, 360, Rate 10 |
| 14:41 | Selalu beri fade Size atau Transparency | "fireflies", Texture rbxassetid://137072596387997, Brightness 3 → 10, Size 4 → 2 |
| 15:03 | Asap ambient tipis di belakang, Shape diganti Sphere (menurut ucapan) | "Smoke Debris", Texture rbxassetid://86109448692591, Brightness 10, Size 4 → 2, Rate 10 |
| 16:13 | Efek tanah: VelocityPerpendicular, Speed kecil; ZOffset jangan dinaikkan bila dekat tanah | Orientation VelocityPerpendicular, Size 10 |
| 16:56 | Tekstur kristal di belakang badan | "Chromatic Shards 2", Texture rbxassetid://12401154143, Size 5.73078, ZOffset 4 → -1, Lifetime 1 → 2, Rate 2 → 3 → 1.5, Brightness 0.1 |
| 18:04 | Ring di tanah | "Slightly glowing", Texture rbxassetid://14152113700, VelocityPerpendicular, Brightness 10 → 0.2, LightEmission 1, Rate 20 → 5 |
| 18:49 | LightEmission 1 + Brightness rendah = terlihat lebih transparan tanpa mengubah graph | — |
| 19:33 | Ripple: dibuat menetap seperti glow | "Looped Ripple", Texture rbxassetid://71725986475684, Size 8.32065, Brightness 0.03, Rate 1 → 4 |
| 20:15 | Coba beberapa tekstur tanah | "Abstract Ball 1 8x8" (93672135106767) → "Fast polar" (11817596219) → "Mirrored Fading Noise" (140261203966626), Size 8.10844 |
| 20:46 | Beam spiral mengelilingi karakter | Beam default: TextureMode Stretch, Transparency 0.5 |
| 21:40 | Beam bertekstur | "BeamFilled wavey", Texture rbxassetid://18925205019, CurveSize0 5, Brightness 1 → 0.05 |
| 22:10 | Coba tekstur spec di beam; tekstur yang tidak menyentuh tepi terpecah-pecah | "Multiple Specs 33" (12482525722), lalu ketik 106778694074587 → "Multiple Specs 30" |
| 23:00 | Beam asap; duplikat dengan Curve negatif (mirror) | "BeamSmoke beam 3" (12823611043), TextureSpeed 0.2, CurveSize0 -5, FaceCamera ✓, Segments 50, Width0 5, Width1 5 |
| 23:20 | Tips: jangan membuat efek di lighting gelap; cek di terang | Lighting diubah gelap lalu terang |
| 23:51 | Lens flare (pelangi tipis) | "Rainbow6" (96288653875185) Size 11.4615 Brightness 0.01; "Flare169New" (15501781612) Brightness 0.05 → 0.02 |
| 25:05 | Lens flare lain, rotasi 90° | "Unique Lens Flare 1" (88326177535175), Size 7 → 8.00962, ZOffset -1, Brightness 0.1 → 0.02, Rotation -90 |
| 25:48 | Flare ring tebal; Squash tidak cocok untuk tekstur diagonal | "Flare300New" (100545368205823) Size 13 ZOffset 3 → "Flare230New" (16504678311) Size 12.5072 |
| 26:35 | Magic circle tipis di tanah | "Seven Sided Circle", Texture rbxassetid://17426619371, VelocityPerpendicular, Size 10, Brightness 0.01 |
| 27:12 | Spec di tanah (ide cadangan: selalu spec) | "small ember specs" parent ground, Lifetime 1.926, Rate 2.077, RotSpeed -15, 15 |
| 28:05 | Glow tanah | "Shining Smoke Lens", Texture rbxassetid://107984528801351, Brightness 0.5 → diketik kecil |
| 28:28 | Ring berduri | Blurred Spec 6 dicopy ke Attachment ground |
| 29:13 | Pisah jadi 2 part dalam Model | Part "ground": Size 20, 0.423, 20, Transparency 1, Position 1.247, 0.157, 6.671 |
| 29:58 | Spec kaca keluar dari tanah | "small ember specs" Speed 0.001 → 4 |
| 30:38 | Tekstur 4 gambar dipakai sebagai statik | FlipbookLayout Grid2x2, Framerate 0.001, Mode Loop, StartRandom ✓ ("Glass Shard Spec", 15831917569) |
| 31:07 | Garis lurus ke atas, Orientation FacingCameraWorldUp (menurut ucapan), dibalik 180 | "Sideways Spec 61", Texture rbxassetid://12363816474, Rotation 0 → 180, Speed 4, Rate 6 |
| 31:55 | Snowflake, kecepatan dan lifetime diacak | "Glowing Snowflake Spinning 4x4", Texture rbxassetid://140433578481108, Lifetime 2.412, 4.823, Rate 3.981, Speed 2.654 |
| 32:19 | Diganti menjadi snowfall dari atas | Part ground dipindah ke atas kepala |
| 33:06 | Tekstur salju, LightEmission 1 menghilangkan outline hitam | "Snowfall", Texture rbxassetid://16511071584, Size 10 → 6, Rotation -30, 30, Brightness 5 |
| 34:16 | Shape Box terlihat kotak, diganti Disc | Shape Disc, ShapePartial 1, FlipbookLayout Grid8x8, Mode OneShot |
| 34:39 | Snowflake dibuat putih, glow dikurangi | Color [255, 255, 255], Brightness 5 → 0.05 → 0.025 |
| 35:30 | Disable lalu enable semua emitter agar sinkron | — |
| 35:53 | Beam dinaikkan, Curve 7 terlalu tinggi, 6 pas | CurveSize0 -6, CurveSize1 -6 |
| 36:39 | Snowfall diberi gerak | Acceleration 0, 0, 2 |
| 37:02 | Highlight di karakter | Highlight parent emilia, DepthMode Occluded, FillColor [255,0,0] → [156,199,255], FillTransparency 0.5, OutlineColor [181,220,255], OutlineTransparency 0 |
| 37:52 | Partikel di lengan kanan, lalu disalin ke anggota tubuh lain | "Blurred Spec 9", Texture rbxassetid://11037780665, Size 1.62711, ZOffset -1, Brightness 0.1, Rate 10, Lifetime 1 |
| 38:56 | Cek jumlah partikel: Rate dibanding Lifetime | "electric spec" Rate 10; demo Rate 200 terlalu banyak |
| 39:09–41:30 | Hasil akhir di lighting gelap | — |

#### Resep lengkap (untuk membuat ulang 1:1)
##### Hierarki Explorer (terbaca 29:44, 33:29, 36:36, 41:18)
```
Workspace
└─ Model
   ├─ body (Part, transparan; sebelumnya bernama Part/emiliaAura)
   │  ├─ glow (Attachment)
   │  │  ├─ Blurred Spec 6
   │  │  ├─ Blurred Spec 6
   │  │  ├─ Rainbow6
   │  │  ├─ Chromatic Shards 2
   │  │  ├─ Unique Lens Flare 1
   │  │  └─ Flare230New
   │  ├─ beams (Attachment)
   │  │  ├─ Attachment (berisi Attachment, BeamSmoke beam 3, Multiple Specs 30)
   │  │  └─ Attachment ... (pasangan beam lain; isi lengkap tidak terbaca)
   │  ├─ Blurred Spec 16 (2–3 buah)
   │  ├─ Glass Shard Spec
   │  ├─ Smoke Debris
   │  ├─ small ember specs
   │  ├─ OffCentered Spec 17
   │  ├─ PointLight
   │  └─ electric spec
   └─ ground (Part, Size 20, 0.423, 20, Transparency 1)
      ├─ Glowing Snowflake Spinning 4x4
      ├─ Snowfall
      └─ ground (Attachment, CFrame Position 0, -3.787, 0)
         ├─ Blurred Spec 6
         ├─ Looped Ripple
         ├─ small ember specs
         ├─ Mirrored Fading Noise
         ├─ Seven Sided Circle
         ├─ Slightly glowing
         ├─ Shining Smoke Lens
         └─ small ember specs (salinan; Speed 4; kemudian Glass Shard Spec/Sideways Spec 61 juga sempat di ground)
Karakter emilia
├─ Highlight
└─ Right Arm
   ├─ Attachment
   └─ Blurred Spec 9
```
Attachment beam (21:25): Position -3.689, -3.479, 0; Orientation 0, -86, 0; Parent emiliaAura.

##### Properti per instance
Semua emitter aura memakai Color [102, 150, 255] kecuali disebut lain, LightInfluence 0, EmissionDirection Top.

| Instance | Properti | Nilai |
|---|---|---|
| Part body | Size / Position / Transparency | 8.878, 7.688, 9.546 / 1.247, 3.844, 6.671 / transparan |
| Blurred Spec 16 (spirit) | Texture | rbxassetid://14777370892 |
| | Brightness / LightEmission | 1 lalu 3 / 0 |
| | Size | NumberSequence (dibuat di graph, keypoint tidak terbaca); salinan kedua Size 0.5 |
| | Lifetime / Rate | 1.6, 3.2 / 5 |
| | Speed / SpreadAngle | 0.25, 0.75 (salinan: 0.5, 1) / 180, 180 |
| | Transparency | NumberSequence (fade) |
| OffCentered Spec 17 | Rotation / RotSpeed | -360, 360 / 180 lalu diketik -45 (ucapan: -45 sampai 45) |
| PointLight | Color / Range / Shadows | [96, 146, 255] / 15 / mati |
| Blurred Spec 6 (glow) | Texture | rbxassetid://11037772334 |
| | Size / ZOffset | 8 → 11.4616 / 4 |
| | LightEmission / Brightness | 1 / 0.03 |
| | Lifetime / Rate | 1 / 2 |
| | Transparency | V: 1 di awal, 0 di tengah (Time 0.5), 1 di akhir |
| small ember specs | Texture | rbxassetid://88848729824097 |
| | Size / Speed / Rotation | 4 / 0.001 / -360, 360 |
| | Lifetime / Rate | 1.6, 3.2 / 10 |
| | Transparency | NumberSequence (ujung dinaikkan) |
| fireflies | Texture / Brightness / Size | rbxassetid://137072596387997 / 10 / 2 |
| Smoke Debris | Texture / Brightness / Size / Rate | rbxassetid://86109448692591 / 10 / 2 / 10 |
| Chromatic Shards 2 | Texture | rbxassetid://12401154143 |
| | Size / ZOffset / LightEmission | 5.73078 → 8.15533 / -1 / 1 |
| | Lifetime / Rate / Brightness | 2 / 1.5 / 0.1 |
| Slightly glowing | Texture | rbxassetid://14152113700 |
| | Orientation / LightEmission / Brightness | VelocityPerpendicular / 1 / 0.2 |
| | Size / Lifetime / Rate | NumberSequence / 1 / 5 |
| Looped Ripple | Texture | rbxassetid://71725986475684 |
| | Orientation / Size / Brightness | VelocityPerpendicular / 8.32065 / 0.03 |
| | Lifetime / Rate / Rotation / Speed | 1 / 4 / -360, 360 / 0.001 |
| Mirrored Fading Noise | Texture / Size / Brightness / Rate | rbxassetid://140261203966626 / 8.10844 / 0.03 / 4 |
| Seven Sided Circle | Texture / Orientation / Size / Brightness | rbxassetid://17426619371 / VelocityPerpendicular / 10 / 0.01 |
| Shining Smoke Lens | Texture / Orientation | rbxassetid://107984528801351 / VelocityPerpendicular |
| | Lifetime / Rate / Brightness | 1.926 / 2.077 / 0.5 lalu diketik lebih kecil (tidak terbaca) |
| small ember specs (ground) | Lifetime / Rate / RotSpeed | 1.926 / 2.077 / -15, 15 |
| Rainbow6 | Texture / Size / ZOffset / Brightness / Rate | rbxassetid://96288653875185 / 11.4615 / 4 / 0.01 / 2 |
| Unique Lens Flare 1 | Texture / Size / ZOffset / Brightness / Rotation / Speed | rbxassetid://88326177535175 / 8.00962 / -1 / 0.02 / -90 / 0.002 |
| Flare230New | Texture / Size / ZOffset / Speed / Rate | rbxassetid://16504678311 / 12.5072 / 3 / 0.002 / 2 |
| Glass Shard Spec | Texture | rbxassetid://15831917569 |
| | Brightness / Size / Rate / Speed | 10 / NumberSequence / 6 (di body: 3) / 4 (di body: 0.001) |
| | FlipbookLayout / Framerate / Mode / StartRandom | Grid2x2 / 0.001 / Loop / ✓ |
| Sideways Spec 61 | Texture / Rotation / Speed / Rate | rbxassetid://12363816474 / 180 / 4 / 6 |
| Glowing Snowflake Spinning 4x4 | Texture | rbxassetid://140433578481108 |
| | Color / LightEmission / Brightness | [255, 255, 255] / 1 / 0.025 |
| | Lifetime / Rate / Speed / Rotation | 2.412, 4.823 / 3.981 lalu 10 / 2.654 / -360, 360 |
| Snowfall | Texture | rbxassetid://16511071584 |
| | Size / Brightness / LightEmission | 6 / 5 / 1 |
| | Lifetime / Rate / Speed / Rotation | 2.412, 4.823 / 3.981 (sempat diketik 30) / 2.654 / -30, 30 |
| | Shape / ShapePartial / FlipbookLayout / Mode | Disc / 1 / Grid8x8 / OneShot |
| | Acceleration | 0, 0, 2 (36:45) |
| BeamFilled wavey (Beam) | Texture / Brightness / LightEmission | rbxassetid://18925205019 / 0.05 / 1 |
| | TextureMode / TextureLength / TextureSpeed | Stretch / 1 / 1 |
| | Transparency / CurveSize0 | NumberSequence / 5 |
| Multiple Specs 30 (Beam) | Texture / Brightness / TextureSpeed | rbxassetid://106778694074587 / 10 / 0.2 |
| BeamSmoke beam 3 (Beam) | Texture / Brightness / TextureSpeed | rbxassetid://12823611043 / 10 / 0.2 |
| Beam (pasangan mirror) | CurveSize0 / CurveSize1 / FaceCamera / Segments / Width0 / Width1 | -6 / -6 / ✓ / 50 / 5 / 5 |
| Highlight | Parent / DepthMode / FillColor / FillTransparency | emilia / Occluded / [156, 199, 255] / 0.5 |
| | OutlineColor / OutlineTransparency | [181, 220, 255] / 0 |
| Blurred Spec 9 (Right Arm) | Texture / Size / ZOffset / Brightness / LightEmission | rbxassetid://11037780665 / 1.62711 / -1 / 0.1 / 1 |
| | Lifetime / Rate | 1 / 10 |
| electric spec | Texture / Lifetime / Rate / Rotation / Speed / SpreadAngle | rbxassetid://106778694074587 / 1.6, 3.2 / 10 / -360, 360 / 0.001 / 180, 180 |

#### Script
Tidak ada script. Panel plugin "Emit code" menampilkan baris yang dibuat plugin (terpotong di layar, 12:54 dan 26:53):
```lua
shared.vfx.emit(workspace.Part.Attachment["Blu -- tidak terbaca
shared.vfx.emit(workspace.emiliaAura.ground["Fi -- tidak terbaca
```

#### Tidak terbaca / tidak pasti
- Keypoint NumberSequence Size dan Transparency hampir semua emitter tidak terbaca (graph di plugin Curve editor kecil); yang jelas hanya bentuk V pada Blurred Spec 6.
- Brightness PointLight (diketik, terlihat ".1" atau sejenisnya, tidak pasti).
- Shape Sphere pada Smoke Debris hanya dari ucapan, panel tidak terlihat saat itu.
- Orientation "FacingCameraWorldUp" untuk Sideways Spec 61 hanya dari ucapan.
- Rate Snowfall: sempat terlihat 30 (34:25) lalu 3.981 lagi (34:35); nilai akhir tidak pasti.
- Ucapan "One maybe" untuk gerak snowfall, layar menunjukkan Acceleration 0, 0, 2.
- Isi lengkap semua Attachment beam dan pasangan Attachment0/Attachment1 tiap Beam tidak terbaca.
- "fireflies" tidak terlihat di hierarki akhir; kemungkinan diganti/dihapus, tidak ditunjukkan.
- Banyak bagian video dipercepat atau dipotong; ada nilai yang berubah di luar layar.

### How to make VFX Part 3 - VoiceLessDev34
Judul video: How to make VFX in Roblox Studio | Part 3
- **Link:** https://www.youtube.com/watch?v=H_FLYCtkOns
- **Kanal:** VoiceLessDev34 · **Durasi:** 18:53 · **Upload:** 2024-06-05
- **Style yang terlihat:** anime/stylized: aura api flipbook biru bercahaya dengan titik-titik dan pusaran angin di kaki; versi kedua merah gelap tanpa cahaya
- **Tool/plugin/script yang dipakai:** ParticleEmitter (tekstur flipbook 4x4), Attachment di HumanoidRootPart dummy, Rig Builder, plugin emit dan plugin editor kurva (sama seperti Part 1 dan 2), Script "Textures" berisi daftar ID sebagai komentar.

Seri: How to make VFX Part 1 - VoiceLessDev34 → How to make VFX Part 2 - VoiceLessDev34 → Part 3 (note ini). Arti properti ada di Part 1; tekstur angin 13832097149 sama dengan "Smoke1"/wind di Part 2.

#### Isi singkat
Audio berisi intro singkat lalu musik; langkah dijelaskan lewat subtitle. Kreator membuat aura (teks layar menulis "arua") pada dummy: attachment "Main" di HumanoidRootPart, partikel titik "dots", aura api flipbook yang diduplikat ke attachment Body/Arm/Arm/Leg/Leg, lalu partikel angin melingkar di kaki. Terakhir rig diduplikat dan diwarnai merah gelap [85,0,0] dengan LightEmission 0, plus partikel "Dots" baru.

Bab (dari deskripsi YouTube): 0:00 Introduction · 0:26 Initial setup · 0:57 Particle emitter creation · 1:38 Configuring particle dots · 4:02 Implementing flipbook aura · 5:19 Fine-tuning the glow · 8:11 Adding attachments to limbs · 9:13 Finalizing glow effect · 10:02 Creating wind particles · 11:51 Customizing wind effects · 14:19 Creating a red aura · 15:20 Configuring red aura · 17:59 Conclusion.

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 0:06 | Tujuan | Teks: "Today we are making a arua" |
| 0:30 | Script "Textures" | Arua 16172858603, WindCharges 13832097149, Dots 867619398, Splatter 11518019293. |
| 0:42–0:53 | Buat dummy (Rig Builder) dan attachment | Teks: "As usual we can start by creating a dummy and putting a attachment inside it" |
| 0:57 | Sudah ada model siapan "NotCenteredDots" (Part > Attachment > dots) | dots disalin dari sini |
| 1:03–1:24 | Di HumanoidRootPart dibuat Attachment "Main", di dalamnya "Attachment", lalu dots ditempel | Teks: "If you wonder why did I create a attachment, I recommend you watch the part 1" |
| 1:21 | dots awal | Brightness 4, Color [85,170,255], LightEmission 1, LightInfluence 0, FacingCamera, Size <NumberSequence>, Squash 0, Texture …assetid://16171528032 |
| 1:33–1:38 | Attachment dalam Main digeser ke bawah | Teks: "Create another attachment inside the main attachment and move it down" |
| 1:45–3:45 | Atur dots | Awal: Lifetime 0.2,0.6, Rate 20, Rotation -360,360, RotSpeed -150,150, Speed 10,45, SpreadAngle 100,100. Dicoba: Lifetime 0.6,1 / 1,1.5, Speed 1,10, SpreadAngle 15,15 / 80,80. Akhir: Lifetime 0.2,0.6, Speed 1,30, SpreadAngle 80,80. Teks: "We need to change some of the settings" |
| 2:36 | Motion/Particles dots | Acceleration -20,0,0, Drag 3, LockedToPart ✔ |
| 4:00–4:23 | ParticleEmitter baru untuk aura | FlipbookLayout Grid4x4, FlipbookFramerate 1, FlipbookMode OneShot (dropdown Loop/OneShot/PingPong/Random), FlipbookStartRandom ✘ |
| 4:27–4:57 | Aura: emission | Lifetime 0.6,1, Rate 20, Speed 5 |
| 4:54 | Aura: tekstur | …assetid://16172858603 |
| 5:12–5:15 | Aura: cahaya | LightEmission 0 → 1, LightInfluence 1, Color [255,255,255] |
| 5:27–6:06 | Aura: gerak | Rotation -360,360, RotSpeed 0, Speed 3.5, SpreadAngle 360,-360 dicoba lalu 30,30; Rate 50 |
| 6:22 | Teks | "Once the particle is done, we need to copy and paste it for the other body parts" |
| 6:36–6:57 | Attachment baru "Body" di Main, aura dipindah ke sana | SpreadAngle 10,10 |
| 7:03–7:30 | Body diduplikat untuk tiap anggota tubuh | Rate 15 di salinan untuk lengan/kaki. Teks: "for the arms and legs we can reduce the amount particles it emits" |
| 7:24–7:36 | Posisi attachment digeser ke tiap limb | WorldPosition terbaca: 28.313, 2, -6.727 / 28.313, 0.314, -6.491 / 28.313, 0, -8.508 (Main: 28.313, 3, -8.123, Orientation 0,90,0) |
| 7:38 | Teks | "Perfect as you can see we just got an cool glow effect" |
| 7:45 | dots | Rate 50 |
| 8:00–8:18 | Salinan Body diganti nama | Body, Arm, Arm, Leg, Leg |
| 8:21–8:45 | dots dipindah ke Body dan diduplikat | dots kedua Color [255, 255, 127] (kuning), dots pertama tetap [85,170,255] |
| 8:54 | Warna aura | Color [85, 170, 255], LightEmission 1, LightInfluence 1, Size 1 |
| 9:57–10:12 | ParticleEmitter angin di Main | Texture …assetid://13832097149 |
| 10:18–10:42 | Size dan Orientation angin | Size NumberSequence, Orientation VelocityPerpendicular |
| 10:51–11:42 | Gerak angin | Speed 0.01, RotSpeed 180, Rotation 90,180, SpreadAngle 0,0 |
| 11:51–11:53 | Editor Size angin | Keypoint akhir Time 1, Value "?.56", Envelope 0; garis naik dari kecil ke besar, ada pita envelope di awal |
| 11:56 | Teks | "As you can see we can create a sick wind effect like this" |
| 12:15–12:54 | Angin dipindah ke "Attachment" (yang di bawah Main) | Attachment WorldPosition 28.313, 0, -8.123, Orientation 0,90,0 |
| 13:00–13:30 | Angin akhir | Color [85,170,255], LightEmission 1, Lifetime 1.5,3, Rate 30, SpreadAngle 15,15 |
| 13:36–13:57 | Rig diganti nama "Arua1", diduplikat untuk versi merah | Model Arua1, Parent Workspace |
| 14:00–14:23 | Angin merah | Color [85, 0, 0], LightEmission 0 |
| 14:33–14:50 | Aura merah (5 emitter dipilih bersama) | Color [85, 0, 0], LightEmission diubah (hasil 0 di 15:09) |
| 15:09–15:24 | Partikel "Dots" baru di Body | Color [85,0,0], LightEmission 0, LightInfluence 1 |
| 15:42–15:51 | Tekstur & ukuran Dots | Texture rbxassetid://867619398, Size 0.5 (lalu jadi NumberSequence) |
| 16:24–16:57 | Gerak Dots | Rate 20, Rotation 0, RotSpeed 0, Speed 5, SpreadAngle 100,100, Acceleration 0,5,0, Drag 5 |
| 17:03–17:45 | Dots dipindah ke Attachment | Speed 10, Lifetime 5,10 → 1,2 |
| 18:00 | Warna Dots | 85, 0, 0 |
| 18:05–18:19 | Hasil akhir | Aura merah gelap (kiri) dan biru bercahaya (kanan) berdampingan |

#### Resep lengkap (untuk membuat ulang 1:1)
##### Aura biru (Rig → "Arua1")
```
Arua1 (Model, dummy)
└─ HumanoidRootPart
   └─ Main (Attachment)              WorldPosition 28.313, 3, -8.123, Orientation 0,90,0
      ├─ Attachment (Attachment)     digeser ke bawah (WorldPosition 28.313, 0, -8.123)
      │  └─ ParticleEmitter          angin
      ├─ Body (Attachment)
      │  ├─ ParticleEmitter          aura api
      │  ├─ dots                     biru
      │  └─ dots                     kuning
      ├─ Arm, Arm, Leg, Leg (Attachment, masing-masing berisi ParticleEmitter aura)
      ├─ RootAttachment
      └─ RootJoint
```
Semua Attachment: Visible ✘.

| Instance | Properti | Nilai |
|---|---|---|
| Aura (ParticleEmitter di Body/Arm/Leg) | Texture | rbxassetid://16172858603 |
| Aura | Color | [85, 170, 255] |
| Aura | LightEmission / LightInfluence | 1 / 1 |
| Aura | Orientation / Size / Squash / Transparency | FacingCamera / 1 / 0 / 0 |
| Aura | FlipbookLayout / FlipbookMode / FlipbookFramerate / FlipbookStartRandom | Grid4x4 / OneShot / 1 / ✘ |
| Aura | Lifetime | 0.6, 1 |
| Aura | Rate | 50 (Body), 15 (salinan untuk lengan/kaki) |
| Aura | Rotation / RotSpeed | -360, 360 / 0 |
| Aura | Speed | 3.5 |
| Aura | SpreadAngle | 10, 10 |
| Aura | Shape / ShapeInOut | Box / Outward |
| dots (biru) | Texture | rbxassetid://16171528032 |
| dots | Brightness | 4 |
| dots | Color | [85, 170, 255] |
| dots | LightEmission / LightInfluence | 1 / 0 |
| dots | Orientation / Size | FacingCamera / NumberSequence (dari model siapan, angka tidak terbaca) |
| dots | Lifetime / Rate | 0.2, 0.6 / 50 |
| dots | Rotation / RotSpeed | -360, 360 / -150, 150 |
| dots | Speed / SpreadAngle | 1, 30 / 80, 80 |
| dots | Acceleration / Drag / LockedToPart | -20, 0, 0 / 3 / ✔ |
| dots (kuning) | Color | [255, 255, 127]; sisanya sama dengan dots biru |
| Angin (ParticleEmitter di Attachment) | Texture | rbxassetid://13832097149 |
| Angin | Color | [85, 170, 255] |
| Angin | LightEmission / LightInfluence | 1 / 1 |
| Angin | Orientation | VelocityPerpendicular |
| Angin | Size | NumberSequence: naik dari kecil ke Time 1 Value ?.56 (angka depan terpotong), ada envelope |
| Angin | Lifetime / Rate | 1.5, 3 / 30 |
| Angin | Rotation / RotSpeed | 90, 180 / 180 |
| Angin | Speed / SpreadAngle | 0.01 / 15, 15 |

##### Aura merah (duplikat Arua1)
Hierarki sama, tetapi dots biru/kuning dihapus dan diganti satu "Dots" di Attachment (bersama angin).

| Instance | Properti | Nilai |
|---|---|---|
| Aura (semua 5) | Color / LightEmission | [85, 0, 0] / 0 (sisanya sama seperti aura biru) |
| Angin | Color / LightEmission | [85, 0, 0] / 0 |
| Dots | Texture | rbxassetid://867619398 |
| Dots | Color | [85, 0, 0] |
| Dots | LightEmission / LightInfluence | 0 / 1 |
| Dots | Orientation / Size | FacingCamera / NumberSequence (sempat 0.5) |
| Dots | Lifetime / Rate | 1, 2 / 20 |
| Dots | Rotation / RotSpeed | 0 / 0 |
| Dots | Speed / SpreadAngle | 10 / 100, 100 |
| Dots | Acceleration / Drag | 0, 5, 0 / 5 |

#### Script
Script "Textures" (0:30), hanya komentar:
```lua
-- Textures

--Arua - rbxassetid://16172858603
--WindCharges - rbxassetid://13832097149
--Dots - rbxassetid://867619398
--Splatter - rbxassetid://11518019293
```
Tidak ada script untuk mengaktifkan aura; emitter dibiarkan Enabled.

#### Tidak terbaca / tidak pasti
- Texture dots di layar terbaca 16171528032, berbeda dari ID "Arua" 16172858603 di script; dots berasal dari model siapan "NotCenteredDots" yang dibuat di luar video.
- Size NumberSequence dots tidak diperlihatkan angkanya.
- Size angin: hanya keypoint akhir Time 1, Value "?.56" yang terlihat; angka depannya terpotong.
- Posisi tiap attachment Arm/Leg hanya terlihat sebagai WorldPosition saat digeser; offset relatif tidak ditampilkan.
- Tekstur "Splatter" 11518019293 ada di daftar, tetapi tidak terlihat dipakai.
- Nilai LightEmission yang diketik di 14:21 dan 14:45 tidak terbaca saat diketik; nilai akhir yang tampil di 14:23 dan 15:09 adalah 0.
- Rate aura per salinan (Arm/Leg) hanya terlihat 15 pada satu salinan; diasumsikan sama untuk semua karena subtitle menyebut lengan dan kaki.

## Sumber
Note topik: *VFX - Aura* (index: *00 Index VFX*)

- *Aura VFX dalam 1 Jam - Twist VFX*
- *How to make VFX Part 3 - VoiceLessDev34*
- *How to ACTUALLY Use VFX - Develuper*
- *Excalibur Morgan Showcase - Pidgey*
