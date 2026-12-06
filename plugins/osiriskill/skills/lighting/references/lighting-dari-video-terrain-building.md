# Lighting dari Video Terrain & Building

Setting lighting yang muncul di 4 video kategori Terrain & Building. Sumber: tabel "Lighting di video kategori lain" di `00 Index Lighting.md`. Hanya bagian lighting (timestamp di tabel itu) yang dimuat; bagian terrain/bangunan milik skill `building`.

Aturan dari index: nilai milik sumber masing-masing, jangan dicampur dengan preset lain. Semua di bawah adalah catatan parsial (banyak nilai tidak terbaca), bukan preset lengkap.

| Note sumber | Waktu | Isi |
|---|---|---|
| Make Your Terrain Better - RKGAM3ZS | 08:54–10:16 | ClockTime, GeographicLatitude, ColorCorrection, ganti skybox, Atmosphere |
| 5 Building Tips - Ice Guy | 02:13–02:57 | SurfaceLight untuk lampu sorot |
| Terrain AAA 2025 - OKI | 03:10–03:32 | skybox, Bloom, ColorCorrection, SunRays (nilai tidak ditampilkan) |
| Environmental Art Building Tutorial - BONES | 25:34–26:31, 29:08–29:30 | skybox, Atmosphere (Color, Haze, Density), waktu hari |

---

## 1. Make Your Terrain Better - RKGAM3ZS (08:54–10:16)
Video: https://youtu.be/WoakBTSFKvA. Style realistic (bukit rumput gelap, pohon pinus realistic).

| Waktu | Langkah | Nilai |
|---|---|---|
| 09:04–09:21 | `ClockTime` dan `GeographicLatitude` diputar untuk posisi matahari | terbaca ClockTime 18.7 / Latitude 35 saat mencoba, lalu ClockTime 8.4, GeographicLatitude 70. Terlihat juga LightingStyle Soft, OutdoorAmbient [70,70,70], GlobalShadows on |
| 09:2x | EnvironmentBrightness dinaikkan (kata video) | nilai tidak terbaca |
| 09:31 | ColorCorrection ditambah: Brightness naik, Contrast naik, Saturation turun | Brightness 0.1 terbaca saat drag; nilai akhir Contrast/Saturation tidak terbaca |
| 09:40 | Sky lama dihapus, Toolbox cari "skybox", pilih salah satu | skybox tidak terbaca |
| 09:54 | Atmosphere: Density dinaikkan | Density 0.414–0.421 terbaca saat drag, Offset 0.25, Color [199,199,199], Decay [106,112,125], Glare 0, Haze 0 |
| 10:14 | DepthOfField ("just messing with these") | FarIntensity 0.178, FocusDistance 32.9, InFocusRadius 29.605, NearIntensity 0.75 |

Tidak terbaca: nilai akhir EnvironmentBrightness, ColorCorrection Contrast/Saturation, Atmosphere Density akhir, skybox.
Hasil (seluruh video): cahaya matahari rendah dengan atmosphere berkabut.

## 2. 5 Building Tips - Ice Guy (02:13–02:57)
Video: https://youtu.be/7kqghm8oqa8. Interior gelap (tambang/gudang bawah tanah).

| Waktu | Langkah | Nilai |
|---|---|---|
| 02:13–02:40 | Tip #2 Lighting: spotlight harus memancarkan cahaya lurus. Insert Part, drag ke depan lampu, scale kecil, buat transparan, tambahkan SurfaceLight, naikkan Brightness; copy-paste ke semua lampu | SurfaceLight: Angle 90, Brightness 1.2 (saat digeser), Color [255,255,255], Face Right, Range 16, Shadows on. Transparency part tidak terbaca |
| 02:47–02:55 | Saat menaruh lampu, fokus pada bayangan ("cool effects and build realism") | — |

Tidak terbaca: Brightness akhir SurfaceLight, Transparency part lampu.

## 3. Terrain AAA 2025 - OKI (03:10–03:32)
Video: https://youtu.be/JOF2aya6WLU. Realistic PBR untuk biome hutan, salju, gurun.

| Waktu | Langkah | Nilai |
|---|---|---|
| 03:10–03:32 | Atur lighting sejak awal, tes terus. Ganti skybox, bloom, sun rays saat live testing | Lighting berisi: Realistic Sky, desert sky, forest sky, snow sky, Bloom, ColorCorrection, SunRays (03:29). Nilai properti tidak ditampilkan |

Lighting lain yang disinggung di note: 02:47 pelajari lighting dari referensi (foto nyata atau game); 03:43 latar boleh "fogged out"; 05:00 teks layar "No lighting?" sebagai kesalahan.

## 4. Environmental Art Building Tutorial - BONES (25:34–26:31, 29:08–29:30)
Video: https://youtu.be/-DoOf32pkPo. Style stylized/cartoony (lembah sungai, rumput hijau-teal, air biru muda).

| Waktu | Langkah | Nilai |
|---|---|---|
| 25:34–25:50 | Ganti skybox (Toolbox, ada yang bagus untuk stylized); skybox memengaruhi Atmosphere | nama skybox tidak terbaca |
| 25:51–26:31 | Atmosphere: Color jangan hijau, tapi "blurry green" (campuran air, langit, rumput). **Haze** mengatur seberapa kuat atmosphere memengaruhi scene; **Density** mengatur seberapa dekat ke kamera. Jangan berlebihan | 26:14 (saat mencoba): Color [114,255,220], Decay [64,114,132], Glare 10, Haze 2. 26:31: Glare 0, Haze 0.1. Density tidak terbaca |
| 29:08–29:30 | Waktu hari: kreator memakai "12 for neutral lighting" | Lighting (29:12): ClockTime 10.9 saat digeser, TimeOfDay 12:42:00, GeographicLatitude 0, ExposureCompensation 0. ClockTime akhir tidak terbaca (ucapan: 12) |

Tidak terbaca: Atmosphere Density, nilai Bloom/ColorCorrection/DepthOfField/SunRays, nama skybox.

---

## Sumber
- `Make Your Terrain Better - RKGAM3ZS.md`
- `5 Building Tips - Ice Guy.md`
- `Terrain AAA 2025 - OKI.md`
- `Environmental Art Building Tutorial - BONES.md`
Index: *00 Index Lighting*
