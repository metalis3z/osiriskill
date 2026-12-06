# Cuaca (hujan ringan, hujan deras + petir, salju, blizzard)

Sumber utama: note `Lighting - Cuaca` + note sumber `Weather Lighting - Ice Guy` (https://www.youtube.com/watch?v=vqhhMHFm-go, 13:54; template "Modern City" bawaan Studio). Hanya satu sumber. Preset hujan deras, salju, blizzard adalah "perubahan dari" preset sebelumnya: terapkan dulu preset dasarnya utuh.

Daftar isi:
1. Kapan dipakai
2. Langkah environment
3. Preset A "Ice Guy Hujan ringan"
4. Preset B "Ice Guy Hujan deras"
5. Preset C "Ice Guy Salju ringan"
6. Preset D "Ice Guy Blizzard"
7. Partikel cuaca (hujan, lantai, jendela, hujan deras, petir, salju, blizzard)
8. Performa
9. Pembanding
10. Sumber

---

## 1. Kapan dipakai
Scene hujan ringan, hujan deras dengan petir, salju ringan, dan blizzard. Ucapan sumber: "environment yang baik bisa dibilang lebih penting dari partikelnya". Kabut volumetrik: `volumetric-glow.md`. Video juga punya cuplikan sandstorm (13:47) tanpa langkah.

## 2. Langkah environment
1. Pakai referensi foto nyata; bandingkan lighting buruk vs bagus — (3:18).
2. Mulai dari sky (Toolbox atau plugin "Skybox Inserter") — (3:30). Nama sky tidak terbaca.
3. Terrain Clouds: hujan ringan = Cover tinggi, Density rendah supaya awan tidak terlalu gelap (0.95 / 0.128) — (3:40).
4. Hari badai "cool dan dull": ColorShift_Top, OutdoorAmbient, TintColor sedikit biru; Saturation dan Contrast turun sedikit; Exposure turun bila terlalu terang; jangan terlalu punchy/kontras — (3:48).
5. Atmosphere: Density naik sedikit untuk kesan berkabut (jangan berlebihan untuk hujan ringan), Color/Decay kebiruan; DepthOfField dan Bloom opsional (nilainya tidak ditampilkan) — (4:16).
6. Benda basah lebih gelap dan lebih reflektif (teks: "more reflective" gelap vs "less reflective" terang; turunkan roughness); genangan reflektif dengan MeshPart + SurfaceAppearance (ColorMap aspal yang dilubangi) + Part tipis ber-Highlight di bawahnya, Transparency part > 1 (dipakai 7); setting Highlight tidak terbaca — (4:28, 8:31).
7. Hujan deras: lebih gelap — Clouds Density naik sedikit, Brightness dan Exposure turun, ColorCorrection dibiarkan, Atmosphere naik sedikit — (8:13).
8. Petir sebagai partikel flipbook sangat terang (Brightness 10, LightEmission 1, LightInfluence 0) — (7:35).
9. Salju: salju memantulkan cahaya → scene lebih terang. Sky lebih cerah, Clouds Density turun, Brightness Lighting turun (tanpa kontras keras), Exposure dinaikkan "lebih dari apa pun", CC Brightness naik, Contrast dibiarkan, Saturation turun, tint dingin; Atmosphere untuk kabut jauh — (10:47).
10. Blizzard: kecerahan hampir sama dengan salju, Atmosphere dinaikkan banyak supaya latar tertutup — (12:57).
11. Performa: batas partikel 400/detik di PC dan 100 di mobile; part emitter menempel ke pemain — (0:40, 5:15).

---

## 3. Preset A "Ice Guy Hujan ringan" (environment, 3:40–4:24)
Atmosphere awal sebelum diubah: Density 0.395, Offset 0, Color [199,170,107].

| Objek | Properti | Nilai |
|---|---|---|
| Terrain.Clouds | Cover / Density / Color | 0.95 / 0.128 / [238,254,255] |
| Lighting | Ambient | [0, 0, 0] |
| Lighting | Brightness | 1 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [0,0,0] / [201, 225, 255] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 0.284 / 1 |
| Lighting | LightingStyle / GlobalShadows / PrioritizeLightingQuality | Realistic / on / on |
| Lighting | OutdoorAmbient | [68, 54, 72] (terlihat, kursor sedang di color picker; ucapan "sedikit biru") |
| Lighting | ShadowSoftness | 0.22 |
| Lighting | ClockTime / GeographicLatitude | 9.612 (TimeOfDay 09:36:43) / 4.119 |
| Lighting | ExposureCompensation | tidak pasti (terlihat -0.83 saat digeser) |
| ColorCorrectionEffect | Brightness / Contrast / Saturation | 0.03 / -0.1 / -0.3 |
| ColorCorrectionEffect | TintColor | [214, 218, 230] |
| Atmosphere | Density / Offset | tidak pasti (≈0.342 saat digeser) / 0 |
| Atmosphere | Color / Decay / Glare / Haze | [184,193,255] / [202,206,255] / 0 / 0 |

Hasil: kota kelabu kebiruan dengan hujan halus.

## 4. Preset B "Ice Guy Hujan deras" (perubahan dari hujan ringan, 8:23–8:29)

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Brightness | 0.87 |
| Lighting | EnvironmentSpecularScale | 0.701 |
| Lighting | OutdoorAmbient | [29, 23, 31] |
| Lighting | lainnya | sama (ColorShift_Top [201,225,255], EnvironmentDiffuseScale 0.284, ShadowSoftness 0.22) |
| Lighting | ExposureCompensation | tidak terbaca pasti ("…0.74" saat diketik, tanda tidak terbaca; ucapan: diturunkan) |
| Terrain.Clouds | Density | dinaikkan sedikit (nilai tidak terlihat) |
| Atmosphere | Density | dinaikkan sedikit (nilai tidak terlihat) |
| ColorCorrectionEffect | semua | sama dengan hujan ringan (0.03 / -0.1 / -0.3 / [214,218,230]) |

Hasil: hujan deras gelap dengan kabut tanah, genangan, dan petir.

## 5. Preset C "Ice Guy Salju ringan" (perubahan dari hujan ringan, 10:59–11:20)
Proses: Clouds Density 0.029 → 0.072; Brightness 1.74 → 0.58.

| Objek | Properti | Nilai |
|---|---|---|
| Terrain.Clouds | Cover / Density | 0.95 / 0.072 |
| Lighting | Brightness | 0.58 |
| Lighting | ExposureCompensation | tidak pasti (0.63 di 11:04–11:08; -0.91 terlihat saat digeser di 11:12) |
| Lighting | lainnya | sama dengan hujan ringan (ColorShift_Top [201,225,255], OutdoorAmbient [68,54,72], ShadowSoftness 0.22, ClockTime 9.612) |
| ColorCorrectionEffect | Brightness / Contrast / Saturation / TintColor | 0.05 / 0 / -0.3 / [214,218,230] |

Hasil: salju terang kebiruan.

## 6. Preset D "Ice Guy Blizzard" (perubahan dari salju)

| Objek | Properti | Nilai |
|---|---|---|
| Atmosphere | Density | dinaikkan; terlihat 0 → 0.855 saat digeser |
| Atmosphere | Offset / Color / Decay / Glare / Haze | 0 / [184,193,255] / [202,206,255] / 0 / 0 |

Uji performa (12:57–13:26): place partikel penuh vs sepertiga ("Snow2" dan "Snow2-Low"), keduanya cukup baik.
Hasil: blizzard putih pekat yang menutupi latar.

---

## 7. Partikel cuaca
Semua dari Weather Lighting - Ice Guy. Banyak nilai lain (kurva Size/Transparency, sebagian ID tekstur) hanya sebagian terbaca; yang tertulis di sini yang terbaca jelas.

**Hujan ringan "Rain" (0:40–2:21)**: Part transparan 50–100 stud (jangan menutupi area besar). Transparency awal/akhir penuh; air itu jernih, jangan blob putih. Orientation FacingCameraWorldUp; EmissionDirection Bottom; Speed sangat tinggi (≈100); Lifetime serendah mungkin sampai sedikit menembus tanah; Rotation/SpreadAngle sedikit.

| Properti | Nilai |
|---|---|
| Texture ID di layar | 3806148993 |
| Brightness / Color | 1.27 / [229,235,255] |
| LightEmission / LightInfluence | 0 / 0.5 |
| Size / Lifetime / Rate | 2 / 0.5 / 200 (teks layar "this is too low" / "probably too high" untuk perbandingan) |

**Efek lantai (2:21–3:16)**:
- "Splash": Orientation VelocityPerpendicular, Speed 0.001, Rate 1800, SpreadAngle 0.1,0.1; Texture ID di layar 16587390596.
- "Puddle": Lifetime 3, Rate 50, Rotation -180,180, ShapeStyle Surface; Texture ID di layar 12302665387.

**Tetes di jendela (4:47–5:35)**: Part seukuran jendela + flipbook. FlipbookLayout Custom, framerate 32, 8x8; Orientation VelocityPerpendicular, Size 1.5, LightInfluence 1, Texture …132461981078574.

**Hujan deras (5:37–7:31)**: satu tekstur berisi banyak tetes; Acceleration untuk efek angin; "falling mist" flipbook 8x8 loop; ground mist = "Hit" (4x4 OneShot) + "GroundMist" (8x8 loop, Acceleration) diduplikat. Texture ID di layar: 17628471654, 13712000835.

| Emitter | Nilai |
|---|---|
| Rain deras | Lifetime 0.4, Rate 200, Rotation 0,360, RotSpeed 5,30, Speed 110,130, SpreadAngle 5,5 |
| Hit | Brightness 1, Color [228,240,255], LightInfluence 0.5, Lifetime 0.6, Rate 1000 |
| GroundMist | Lifetime 2,4, Rate 25, Speed 20,30, SpreadAngle 5,20 |

**Petir (7:35–8:11)**: flipbook OneShot, Lifetime 1, Rate sesuai frekuensi; warna sangat terang; Squash agar tipis; part besar = posisi acak, part ≤1x1 stud = satu titik.

| Properti | Nilai |
|---|---|
| Brightness / Color | 10 / [167,210,255] |
| LightEmission / LightInfluence | 1 / 0 |
| Orientation / Size / Squash | FacingCameraWorldUp / 48 / 0.25 |
| Texture | rbxassetid://14197152549 |

**Salju ringan "Snow" (9:28–10:45)**: tekstur blob agak lonjong, di-squash; Orientation VelocityParallel; Lifetime 5; Rate dinaikkan; Rotation/RotSpeed/Speed bervariasi; SpreadAngle naik; Acceleration kecil.

| Properti | Nilai |
|---|---|
| Brightness / Color | 1.27 / [255,255,255] |
| LightInfluence / Size / Squash | 0.5 / 0.25 / 0.5 |
| Texture | …320426443 |
| Lifetime / Rate | 5 / 400 |
| Rotation / RotSpeed / Speed | 0,360 / -180,180 / 8,12 |
| SpreadAngle / Acceleration | 50,50 / 1,0,-1 |

**Blizzard (12:10–12:57)**: tekstur banyak serpihan, SpreadAngle lebih kecil, Acceleration besar, part dimiringkan; falling mist dan ground mist mirip hujan deras. Texture ID di layar: 12003098335, 16503694665.

| Emitter | Nilai |
|---|---|
| Falling mist | Brightness 1.23, LightInfluence 0.5, Orientation FacingCameraWorldUp, Lifetime 1, Rate 100, Speed 80,120, FlipbookLayout Grid8x8, FlipbookFramerate 64, Loop, Acceleration 5,0,-60 |

## 8. Performa
- Batas 400 partikel/detik di PC dan 100 di mobile; efek harus dipalsukan (mis. satu tekstur berisi banyak tetes) — (0:40).
- Part emitter menempel ke pemain supaya efek mengikuti tanpa area besar — (5:15–5:37).

## 9. Pembanding
Zillgo memakai Terrain Clouds juga untuk siang cerah (Density 0.7, Cover berubah-ubah) — (Cool Lighting Day Night - Zillgo, 0:14); Ice Guy hujan memakai Cover 0.95 dengan Density jauh lebih rendah (0.128).

Tidak dimuat di skill ini (ada di note sumber, bukan cahaya): mesh/decal salju di atap dan bangunan (11:20–12:08, skill `building`), script angin pohon TheDarkWinds (9:01–9:24), suara hujan/petir/angin di SoundService (13:28–13:47).

## 10. Sumber
- *Lighting - Cuaca*
- *Weather Lighting - Ice Guy*
