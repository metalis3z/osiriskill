# Realistic Outdoor (siang/sore: kota, hutan, rawa, siang cerah animasi)

Sumber utama: note `Lighting - Realistic Outdoor` + detail note sumber. Pakai SATU preset utuh; jangan campur nilai antar preset.

Daftar isi:
1. Kapan dipakai
2. Langkah umum (dengan nilai per sumber)
3. Preset A "Ice Guy Realistic" (kota, sore berawan)
4. Preset B "Ice Guy Hutan siang"
5. Preset C "HollyHollers Sixth Stop sore" (desa/rawa, sunset)
6. Preset D "Zillgo Day" (siang cerah untuk animasi)
7. Varian antar sumber
8. Sumber

---

## 1. Kapan dipakai
Scene luar ruangan bergaya realistis pada siang atau sore: kota, hutan, desa/rawa. Ketiga sumber realistis memakai sky HDRI atau skybox realistis, LightingStyle Realistic, bayangan kebiruan, matahari hangat, warna sedikit desaturated. Penjelasan properti: `properti-dan-efek.md`. Varian malam: `malam.md`. Cuaca: `cuaca.md`.

## 2. Langkah umum
1. Kosongkan isi Lighting (sky dan efek lama) supaya mulai dari nol — (Realistic Lighting - Ice Guy, 0:35), (Realistic Lighting Showcase - HollyHollers, 9:44).
2. Pasang sky lebih dulu, karena sky mempengaruhi cahaya ("bangun scene di sekitar sky"): plugin HDRI Inserter (`drackenstein_quarry_puresky`, `hilly_terrain_01_puresky`) atau skybox dari Toolbox — (Realistic Lighting - Ice Guy, 0:45), (Master Roblox Lighting - Ice Guy, 3:39), (Realistic Lighting Showcase - HollyHollers, 9:54). HollyHollers: "Hal nomor satu yang saya rekomendasikan: menetapkan skybox."
3. Arahkan matahari: putar `SkyboxOrientation` (Y ≈ -45, ucapan) — (Realistic Lighting - Ice Guy, 1:05); atau samakan matahari Lighting dengan matahari di skybox lewat `ClockTime`/`GeographicLatitude` (16.6 / 25) — (Realistic Lighting Showcase - HollyHollers, 10:44). Ucapan HollyHollers: cara termudah tahu arah matahari = lihat sisi awan yang terang/abu.
4. Atmosphere dengan Density rendah (0.247; "sekitar 0.2"; 0.333), Offset 0 atau rendah, Glare/Haze 0 — (Realistic Lighting - Ice Guy, 1:29), (Master Roblox Lighting - Ice Guy, 4:20), (Realistic Lighting Showcase - HollyHollers, 12:53).
5. `Ambient` (warna bayangan) diberi sedikit biru ([52,52,62]; [84,85,121]; [101,118,141]) — (Realistic Lighting - Ice Guy, 2:38), (Master Roblox Lighting - Ice Guy, 0:22), (Realistic Lighting Showcase - HollyHollers, 12:02).
6. `Brightness` dinaikkan (4.5; 5.12; 5.07) — (Realistic Lighting - Ice Guy, 1:53), (Master Roblox Lighting - Ice Guy, 1:05), (Realistic Lighting Showcase - HollyHollers, 11:34).
7. `ColorShift_Top` hangat kekuningan ([197,193,154]; [221,212,174]; [255,239,158]) — (Realistic Lighting - Ice Guy, 2:30), (Master Roblox Lighting - Ice Guy, 1:30), (Realistic Lighting Showcase - HollyHollers, 11:57).
8. `EnvironmentDiffuseScale` rendah (0.214; 0.306), `EnvironmentSpecularScale` tinggi (0.757; 0.9) — (Realistic Lighting - Ice Guy, 2:16), (Master Roblox Lighting - Ice Guy, 1:54). HollyHollers membiarkan keduanya 1 — (Realistic Lighting Showcase - HollyHollers, 12:29).
9. `LightingStyle` Realistic; `ShadowSoftness` 0.2 / 0.08 / 0 — (Realistic Lighting - Ice Guy, 2:48), (Master Roblox Lighting - Ice Guy, 3:00), (Realistic Lighting Showcase - HollyHollers, 11:34).
10. `OutdoorAmbient` sedikit biru ([59,60,70]; [101,102,145]; [51,51,70]) — (Realistic Lighting - Ice Guy, 2:51), (Master Roblox Lighting - Ice Guy, 2:45), (Realistic Lighting Showcase - HollyHollers, 12:24).
11. ColorCorrection: Contrast naik sedikit, Saturation sedikit turun, tint hangat halus (0/0.1/-0.1 [254,255,246]; 0.025/0.1/-0.2; -0.03/0.01/-0.2 [255,244,219]) — (Realistic Lighting - Ice Guy, 3:00), (Master Roblox Lighting - Ice Guy, 6:39), (Realistic Lighting Showcase - HollyHollers, 12:26).
12. Bloom halus: Threshold rendah, Size dan Intensity turun (0.1/7/0.4; 0.2/41/0.941) — (Realistic Lighting - Ice Guy, 3:44), (Master Roblox Lighting - Ice Guy, 7:56).
13. DepthOfField sedikit untuk latar jauh, bukan Blur (0.26/275/50/0; 0.211/0/50/0) — (Realistic Lighting - Ice Guy, 4:28), (Master Roblox Lighting - Ice Guy, 9:25).
14. SunRays sangat halus (0.078/0.022, Sky `SunAngularSize` 5) — (Master Roblox Lighting - Ice Guy, 6:01); HollyHollers "sedikit saja" — (Realistic Lighting Showcase - HollyHollers, 13:47).
15. Bila ada air terrain: `WaterColor` disesuaikan suasana ([62,56,42] untuk rawa) — (Realistic Lighting Showcase - HollyHollers, 11:27).

---

## 3. Preset A "Ice Guy Realistic" (kota, sore berawan)
Sumber: Realistic Lighting - Ice Guy (https://youtu.be/adgCWET34rU, 5:18). Scene: free model kota "Realistic map" (layar: kreator tidak menyarankan free model, hanya untuk mempercepat tutorial).

Langkah di video:

| Waktu | Langkah | Nilai |
|---|---|---|
| 0:35–0:43 | Hapus semua isi Lighting (sky, efek) | — |
| 0:45–0:53 | Plugin HDRI Inserter → insert HDRI | Sky `drackenstein_quarry_puresky` |
| 1:05–1:27 | `SkyboxOrientation` supaya matahari di posisi dramatis | awal 0, 45, 0; ucapan Y "like -45"; nilai akhir di layar tidak terbaca |
| 1:29–1:37 | Insert Atmosphere, Density turun "quite a bit" | Density 0.247, Offset 0, Color [199,170,107], Decay [92,60,13], Glare 0, Haze 0 (Color/Decay/Glare/Haze tidak disentuh) |
| 1:38–1:52 | `Ambient` diberi tint biru | [40,40,47] (sementara) |
| 1:53–2:00 | `Brightness` naik untuk kontras dengan bayangan | 3 → 4.5 |
| 2:04–2:15 | `ColorShift_Bottom` diabaikan; `ColorShift_Top` terang dan hangat | [246,247,175] (sementara) |
| 2:16–2:28 | `EnvironmentDiffuseScale` turun "quite a bit" | 1 → 0.243 → 0.186 … akhir 0.214 |
| 2:30–2:35 | Matahari terlalu saturated → `ColorShift_Top` diturunkan | [197,193,154] |
| 2:38–2:40 | Kembali ke `Ambient` | [52,52,62] |
| 2:43–2:47 | `EnvironmentSpecularScale` turun sedikit | 0.757 (sempat 0.271 saat menggeser) |
| 2:48–2:50 | `LightingStyle` Realistic, `ShadowSoftness` dibiarkan | Realistic, 0.2 |
| 2:51–2:58 | `OutdoorAmbient` sedikit lebih biru | [59,60,70] |
| 3:00–3:40 | ColorCorrection: Brightness dibiarkan; Contrast naik sedikit ("jangan berlebihan"); Saturation sedikit turun; Tint sangat halus hangat | 0 (sempat dicoba -0.1) / 0.1 / -0.1 / [254,255,246]. Tint hijau ekstrem di 3:34 hanya demo |
| 3:44–4:06 | Bloom: Threshold turun jauh, Size dan Intensity turun banyak → glow halus | 0.1 / 7 / 0.4 (sempat Intensity 1, Size 13) |
| 4:09–4:22 | BlurEffect hanya perbandingan ("gross") | Size 17, lalu dihapus |
| 4:28–4:44 | DepthOfField: kurangi intensitas, naikkan FocusDistance | akhir 0.26 / 275 / 50 / 0 (sempat 0.75/161.04/0, lalu 0.75/179.22/21.43) |
| 4:47–4:51 | Before/after berdampingan | — |
| 4:53–5:11 | Scene akhir ditambah kabut/asap | cara membuatnya tidak ditunjukkan |

Preset akhir:

| Objek | Properti | Nilai |
|---|---|---|
| Sky | nama / sumber | `drackenstein_quarry_puresky` via plugin HDRI Inserter |
| Sky | SkyboxOrientation | awal 0, 45, 0; diubah ke Y ≈ -45 (ucapan; layar tidak terbaca) |
| Sky | CelestialBodiesShown / MoonAngularSize / StarCount / SunAngularSize | on / 11 / 3000 / 21 (bawaan) |
| Lighting | Ambient | [52, 52, 62] |
| Lighting | Brightness | 4.5 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [0,0,0] / [197, 193, 154] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 0.214 / 0.757 |
| Lighting | GlobalShadows / PrioritizeLightingQuality | on / on |
| Lighting | LightingStyle | Realistic |
| Lighting | OutdoorAmbient | [59, 60, 70] |
| Lighting | ShadowSoftness | 0.2 |
| Lighting | ClockTime / GeographicLatitude | 16.083 (TimeOfDay 16:04:59) / 75.246 |
| Lighting | ExposureCompensation | 0 |
| Atmosphere | Density / Offset | 0.247 / 0 |
| Atmosphere | Color / Decay / Glare / Haze | [199,170,107] / [92,60,13] / 0 / 0 |
| ColorCorrectionEffect | Brightness / Contrast / Saturation | 0 / 0.1 / -0.1 |
| ColorCorrectionEffect | TintColor | [254, 255, 246] |
| BloomEffect | Intensity / Size / Threshold | 0.1 / 7 / 0.4 |
| DepthOfFieldEffect | FarIntensity / FocusDistance / InFocusRadius / NearIntensity | 0.26 / 275 / 50 / 0 |

Tidak pasti: nilai akhir SkyboxOrientation; tidak terlihat apakah ClockTime 16.083 / GeographicLatitude 75.246 diatur plugin HDRI atau sudah ada (terlihat sejak 1:52, tidak diubah manual).
Hasil: kota industri, langit sore berawan, matahari hangat, bayangan sedikit kebiruan, warna agak desaturated, glow sangat halus, latar jauh sedikit blur.

## 4. Preset B "Ice Guy Hutan siang"
Sumber: Master Roblox Lighting - Ice Guy (https://www.youtube.com/watch?v=j2ZhZv_L38M), scene utama 0:00–10:52, nilai akhir.

Proses nilai di video: Brightness sempat 5.37 saat digeser (1:16) → 5.12; ShadowSoftness 0 saat digeser (3:09) → 0.08; ExposureCompensation 0 → 0.25 (3:16); SunRays Intensity 0.056 saat digeser (6:29) → 0.078, Spread 0.022 (6:35); Bloom awal 1/24/2, sempat 1/56/0.941 (8:55) → akhir 0.2/41/0.941 (9:01); Blur dihapus (9:00); ColorCorrection akhir dari panel kecil (7:54).

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Ambient | [84, 85, 121] |
| Lighting | Brightness | 5.12 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [4,4,4] / [221,212,174] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 0.306 / 0.9 |
| Lighting | GlobalShadows / PrioritizeLightingQuality | on / on |
| Lighting | LightingStyle | Realistic |
| Lighting | OutdoorAmbient | [101, 102, 145] |
| Lighting | ShadowSoftness | 0.08 |
| Lighting | ClockTime / GeographicLatitude | 14.5 (TimeOfDay 14:30:00) / 0 |
| Lighting | ExposureCompensation | 0.25 |
| Lighting | FogColor / FogEnd / FogStart | [192,192,192] / 100000 / 0 (tidak diubah) |
| Sky | nama | `hilly_terrain_01_puresky`; SunAngularSize 5 (ucapan) |
| Atmosphere | Density / Offset | 0.289 atau 0.209 (kabur) / 0 |
| Atmosphere | Color / Decay / Glare / Haze | [199,170,107] / [92,60,13] / 0 / 0 |
| SunRaysEffect | Intensity / Spread | 0.078 / 0.022 |
| ColorCorrectionEffect | Brightness / Contrast / Saturation | 0.025 / 0.1 / -0.2 |
| ColorCorrectionEffect | TintColor | sekitar [255, 250, 242] (panel kecil) |
| BloomEffect | Intensity / Size / Threshold | 0.2 / 41 / 0.941 |
| BlurEffect | — | dihapus |
| DepthOfFieldEffect | FarIntensity / FocusDistance / InFocusRadius / NearIntensity | 0.211 (sedang digeser) / 0 / 50 / 0 |

Hasil: langit biru, kabut tipis di kejauhan, bayangan tajam kebiruan, sinar matahari hangat. Varian malam preset ini ada di `malam.md`.

## 5. Preset C "HollyHollers Sixth Stop sore" (desa/rawa, sunset)
Sumber: Realistic Lighting Showcase - HollyHollers (https://www.youtube.com/watch?v=mrPm-nzhaV0), bagian praktik 9:27–14:30. Showcase kreator "Sixth Stop" (`SixthStopDay.rbxl`) semula malam gelap diubah jadi sore realistis.

Langkah di video:

| Waktu | Langkah | Nilai |
|---|---|---|
| 9:44–9:51 | Semua isi Lighting dihapus | — |
| 9:54–10:30 | Cari "skybox" di Toolbox, coba beberapa; dipilih skybox sunset "sangat populer" | nama tidak terbaca; ID terpotong (rbxassetid://60083044…, 60083163…, dll.) |
| 10:44–11:27 | Matahari Lighting disamakan dengan matahari di skybox | Sky: SkyboxOrientation 0,0,0, SunAngularSize 21, MoonAngularSize 11, StarCount 3000 (tidak diubah). ClockTime 16.6, GeographicLatitude 25 (sempat TimeOfDay 15:36:00) |
| 11:27 | Air dibuat "swampy" | Terrain WaterColor [62,56,42] (WaterReflectance 0.1, WaterTransparency 0, WaterWaveSize 0.3, WaterWaveSpeed 3 terlihat) |
| 11:34–11:45 | Tetap Realistic; Brightness naik | Brightness 5.07, ShadowSoftness 0, OutdoorAmbient [51,51,70]; Ambient awal [61,73,89] |
| 11:48 | Ambient "sedikit kuning" | [127,110,89] (sementara) |
| 11:50 | ColorShift_Bottom | [189,117,93] |
| 11:57–12:02 | ColorShift_Top (warna sinar matahari) | sempat [212,255,0] (demo hijau) → [255,239,158] |
| 12:02–12:22 | Sinar sudah sangat kuning → Ambient "biru yang lebih netral" (bukan merah) | [105,105,127] → akhir [101,118,141] |
| 12:24 | OutdoorAmbient tidak diubah | [51,51,70] |
| 12:26–12:51 | ColorCorrection: Brightness turun "ever so slightly", Contrast sedikit, desaturate ("terlalu keras di mata"), tint warm dikembalikan sedikit | -0.03 / 0.01 / -0.4 → -0.2 / [255,255,255] → [255,244,219] |
| 12:53–13:44 | Atmosphere (dawn/dusk lembap di rawa; Roblox otomatis mengisi warnanya). "Menggelembung" saat Glare/Haze dimainkan → tidak dipakai | Density 0.436 (sempat) → 0.333, Offset 0 → 0.218, Color [199,170,107], Decay [92,60,13] (sempat [224,237,255]), Glare 0.26 / Haze 2.69 (dicoba) → 0 / 0 |
| 13:47–13:59 | SunRays "sedikit saja" | terlihat 0.09/0.064 (13:52, digeser), lalu 0.218/0 (13:59); akhir tidak pasti |
| 13:59–14:23 | Hasil. Untuk upload kreator akan mengubah interior (PointLight "super orange"); "tidak sempurna" karena showcase dibangun untuk malam | — |

Preset akhir:

| Objek | Properti | Nilai |
|---|---|---|
| Sky | aset | skybox sunset dari Toolbox (nama tidak terbaca) |
| Sky | SkyboxOrientation / SunAngularSize / MoonAngularSize / StarCount | 0,0,0 / 21 / 11 / 3000 |
| Lighting | Ambient | [101, 118, 141] |
| Lighting | Brightness | 5.07 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [189, 117, 93] / [255, 239, 158] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 1 / 1 |
| Lighting | GlobalShadows / PrioritizeLightingQuality | on / on |
| Lighting | LightingStyle | Realistic |
| Lighting | OutdoorAmbient | [51, 51, 70] |
| Lighting | ShadowSoftness | 0 |
| Lighting | ClockTime / GeographicLatitude | 16.6 (TimeOfDay 16:36:00) / 25 |
| Lighting | ExposureCompensation | 0 |
| Lighting | FogColor / FogEnd / FogStart | [192,192,192] / 100000 / 0 |
| ColorCorrectionEffect | Brightness / Contrast / Saturation | -0.03 / 0.01 / -0.2 |
| ColorCorrectionEffect | TintColor | [255, 244, 219] |
| Atmosphere | Density / Offset | 0.333 / 0.218 |
| Atmosphere | Color / Decay / Glare / Haze | [199,170,107] / [92,60,13] / 0 / 0 |
| SunRaysEffect | Intensity / Spread | tidak pasti (terlihat 0.218 / 0 di 13:59) |
| Terrain | WaterColor | [62, 56, 42] |

Catatan: Bloom/DepthOfField tidak terlihat dipakai setelah Lighting dikosongkan; Explorer akhir hanya Atmosphere, Sky, ColorCorrection (dan SunRays).
Hasil: rawa dan desa, langit sore berawan, matahari rendah hangat, pantulan di air, sepia/kuning sedikit desaturated, bayangan tajam dengan sisi gelap kebiruan netral, kabut tipis di kejauhan.

## 6. Preset D "Zillgo Day" (sky siang realistis untuk animasi)
Sumber: Cool Lighting Day Night - Zillgo (https://youtube.com/shorts/Er8PtxqQPxY, short 1:09). Kata video: lighting bebas dipakai.

Langkah di video:

| Waktu | Langkah | Nilai |
|---|---|---|
| 0:04–0:10 | Toolbox → cari "sky box" → skybox siang | thumbnail "Realistic Clear Sky"; di Explorer "Clear Noon Sky" |
| 0:14–0:18 | Explorer → Terrain → "+" → cari "clo" → Clouds | Clouds jadi anak Terrain |
| 0:20–0:23 | Atur Clouds `Cover`, `Density` sesuai selera | Cover awal 0.5 (digeser: 0.418, 0.694, 0.643), Density 0.7, Color [255,255,…] |
| 0:24–0:27 | `LightingStyle` | Soft → Realistic |
| 0:28 | `ShadowSoftness` | → 0 |
| 0:29–0:31 | "turning down the environment" | EnvironmentSpecularScale 1 → 0.735; EnvironmentDiffuseScale tetap 1 |
| 0:31–0:33 | `Brightness` naik | 3 → 4.49 |
| 0:34–0:40 | DepthOfField (sudah ada); `InFocusRadius` "ke maksimum" | 0.75 / 0.05 / 10 → 50 / 0.75 |
| 0:42–0:44 | Bloom (opsional): Intensity ke 0 | 0 / 24 / 2 |
| 0:45–0:46 | Tambah SunRays | nilai tidak ditampilkan |

Preset akhir:

| Objek | Properti | Nilai |
|---|---|---|
| Sky | aset | skybox siang dari Toolbox (Explorer: "Clear Noon Sky") |
| Terrain.Clouds | Cover / Density | tidak pasti (terlihat 0.418–0.694) / 0.7 |
| Lighting | Ambient / OutdoorAmbient | [70,70,70] / [70,70,70] (tidak diubah) |
| Lighting | Brightness | 4.49 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [0,0,0] / [0,0,0] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 1 / 0.735 |
| Lighting | GlobalShadows / LightingStyle / ShadowSoftness | on / Realistic / 0 |
| DepthOfFieldEffect | FarIntensity / FocusDistance / InFocusRadius / NearIntensity | 0.75 / 0.05 / 50 / 0.75 |
| BloomEffect | Intensity / Size / Threshold | 0 / 24 / 2 |
| SunRaysEffect | — | ditambahkan, nilai tidak terlihat |

Tidak pasti: ClockTime siang (TimeOfDay sebelumnya 14:12:00; slider melewati 10.5 saat diubah ke malam).
Hasil: langit cerah realistis dengan awan Terrain, bayangan tajam, latar sedikit blur. Varian malam: `malam.md`.

---

## 7. Varian antar sumber
- Brightness: 4.5 (Ice Guy kota), 5.12 (Ice Guy hutan), 5.07 (HollyHollers), 4.49 (Zillgo).
- EnvironmentDiffuseScale: Ice Guy menurunkan ke 0.214 / 0.306; HollyHollers dan Zillgo membiarkan 1.
- ShadowSoftness: 0.2 (Ice Guy kota), 0.08 (Ice Guy hutan), 0 (HollyHollers, Zillgo).
- ColorShift_Bottom: Ice Guy membiarkan gelap ([0,0,0] / [4,4,4]) karena "biasanya tidak terlihat"; HollyHollers memberi warna [189,117,93].
- Arah matahari: Ice Guy kota memutar `SkyboxOrientation`; HollyHollers membiarkan orientasi 0,0,0 dan memutar matahari Lighting (ClockTime/GeographicLatitude) agar cocok dengan skybox.
- Atmosphere: Ice Guy Offset 0; HollyHollers Offset 0.218. HollyHollers mencoba Glare/Haze lalu kembali ke 0 karena atmosphere "menggelembung"; Ice Guy menyarankan tidak memakai Color/Decay/Glare/Haze untuk kebanyakan build.
- DepthOfField: Ice Guy kota FocusDistance 275; Ice Guy hutan FocusDistance 0 dengan InFocusRadius 50; Zillgo FarIntensity dan NearIntensity 0.75.
- Bloom: Ice Guy kota 0.1/7/0.4; Ice Guy hutan 0.2/41/0.941; Zillgo mematikan (Intensity 0). HollyHollers tidak memakai Bloom di praktik.
- Ice Guy dan HollyHollers sama-sama tidak menyukai BlurEffect.

## 8. Sumber
- `Lighting - Realistic Outdoor.md`
- `Sumber\Realistic Lighting - Ice Guy.md`
- `Sumber\Master Roblox Lighting - Ice Guy.md`
- `Sumber\Realistic Lighting Showcase - HollyHollers.md`
- `Sumber\Cool Lighting Day Night - Zillgo.md`
