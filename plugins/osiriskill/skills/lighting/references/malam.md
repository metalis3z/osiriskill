# Malam (tetap terlihat, gelap total, interior malam)

Sumber utama: note `Lighting - Malam` + detail note sumber. Pakai SATU preset utuh; jangan campur nilai antar preset. Ketiga preset di sini adalah "preset dasar + perubahan", jadi terapkan dulu preset dasarnya yang utuh dari file yang disebut.

Daftar isi:
1. Kapan dipakai
2. Langkah umum
3. Preset A "Ice Guy Hutan malam"
4. Preset B "Zillgo Night"
5. Preset C "ToastDev Malam"
6. Varian antar sumber
7. Sumber

---

## 1. Kapan dipakai
Scene malam outdoor atau interior. Tiga pendekatan di sumber: (a) malam yang tetap terlihat (Ice Guy: game tidak boleh terlalu gelap), (b) malam gelap total yang hanya diterangi lampu berwarna (Zillgo, untuk animasi), (c) interior malam dengan nuansa biru/ungu (ToastDev). Malam bergaya horor: `horror.md`. Lampu jalan dengan beam dan glow: `volumetric-glow.md`.

## 2. Langkah umum
1. `ClockTime` ke malam: di atas 18 sudah malam; semua sumber memakai 0 (TimeOfDay 00:00:00) — (Master Roblox Lighting - Ice Guy, 11:06), (Cool Lighting Day Night - Zillgo, 0:52), (Realistic Interior Lighting - ToastDevRBLX, 5:15). Ice Guy: memakai setting siang langsung → terlalu gelap; "game jangan sampai pemain tidak bisa melihat" (ClockTime 14.5 → 18.5 → 20.5 → 0).
2. Pilih pendekatan:
   - Tetap terlihat: naikkan `Ambient` (boleh lebih biru), `ColorShift_Top` biru karena kini memantulkan bulan, `EnvironmentDiffuseScale` boleh naik sedikit (bulan tidak terlalu terang) — (Master Roblox Lighting - Ice Guy, 11:39).
   - Gelap total: `EnvironmentDiffuseScale` 0, `EnvironmentSpecularScale` 0, `Brightness` 0 — (Cool Lighting Day Night - Zillgo, 0:52).
3. Atmosphere dinaikkan supaya jarak pandang pendek dan terasa lebih gelap (Density 0.289 → 0.4) — (Master Roblox Lighting - Ice Guy, 12:16). ToastDev mengganti warna Atmosphere ke ungu [106,81,150] — (Realistic Interior Lighting - ToastDevRBLX, 5:15).
4. ColorCorrection: malam di dunia nyata kurang kontras, Contrast boleh diturunkan (Ice Guy membiarkan 0) — (Master Roblox Lighting - Ice Guy, 12:22). ToastDev: Saturation 0.1, TintColor ungu muda [234,219,255] — (Realistic Interior Lighting - ToastDevRBLX, 5:23).
5. Sumber cahaya buatan: Part "light" + PointLight Brightness 1, Range 8, Shadows on, warna bebas (contoh [255,0,113], [171,90,255], [6,0,255]); duplikasi per set — (Cool Lighting Day Night - Zillgo, 0:57). Interior: beam jendela diubah ke biru (Cyan, Transparency 0.993) — (Realistic Interior Lighting - ToastDevRBLX, 5:15).

---

## 3. Preset A "Ice Guy Hutan malam"
Sumber: Master Roblox Lighting - Ice Guy, 11:06–12:27. Dasar: preset "Ice Guy Hutan siang" utuh (`realistic-outdoor.md`, preset B), lalu ubah berikut. Panel kecil, angka kabur sehingga warna hanya perkiraan. EnvironmentDiffuseScale sempat 1 saat digeser.

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | ClockTime / TimeOfDay | 0 / 00:00:00 |
| Lighting | Ambient | sekitar [105, 136, 176] |
| Lighting | ColorShift_Top | sekitar [193, 226, 255] |
| Lighting | EnvironmentDiffuseScale | 0.578 |
| Lighting | OutdoorAmbient | sekitar [117, 158, 186] |
| Lighting | ShadowSoftness | 0.14 |
| Lighting | Brightness / ExposureCompensation | 5.12 / 0.25 (tidak terlihat diubah) |
| Atmosphere | Density | 0.4 (Color/Decay tetap [199,170,107] / [92,60,13]) |
| ColorCorrectionEffect | Brightness / Contrast / Saturation / TintColor | 0 / 0 / -0.2 atau -0.1 (kabur) / [255,250,242] |

Hasil: scene gelap kehijauan tapi tetap terlihat.

## 4. Preset B "Zillgo Night"
Sumber: Cool Lighting Day Night - Zillgo, 0:52–1:06. Dasar: preset "Zillgo Day" utuh (`realistic-outdoor.md`, preset D), lalu ubah berikut.

Langkah di video:

| Waktu | Langkah | Nilai |
|---|---|---|
| 0:52–0:55 | Kedua "environment", Brightness, ClockTime ke 0 | EnvironmentDiffuseScale 0, EnvironmentSpecularScale 0, Brightness 0, ClockTime 10.5 → 0 (TimeOfDay 00:00:00), GeographicLatitude 0 |
| 0:56 | Hasil gelap | karakter hampir hitam |
| 0:57–1:00 | Tambah Part, beri nama "light", "+" → PointLight; duplikasi untuk set lain bila perlu | — |
| 1:03–1:06 | Atur PointLight | Brightness 1, Range 8, Shadows on, Enabled on |

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Brightness | 0 |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 0 / 0 |
| Lighting | ClockTime | 0 (TimeOfDay 00:00:00) |
| Part "light" → PointLight | Brightness / Range / Shadows | 1 / 8 / on |
| PointLight | Color | contoh: [255,0,113], [255,255,255], [171,90,255], [6,0,255] (beberapa lampu/percobaan) |

Tidak terbaca: posisi dan jumlah Part "light" pada hasil malam.
Hasil: latar hitam, karakter hanya diterangi PointLight berwarna (ungu, biru, merah muda) seperti rim light.

## 5. Preset C "ToastDev Malam"
Sumber: Realistic Interior Lighting - ToastDevRBLX, 5:15–5:51. Dasar: preset "ToastDev Interior siang/sore hangat" utuh (`interior-lampu.md`, preset A), lalu ubah berikut.

Nilai Atmosphere yang terlihat berubah-ubah: di 5:20 Decay [105,103,170], Glare 0.56, Haze 2.22; di 5:21 Density 0.37, Decay [40,49,65], Glare 0, Haze 0; di 5:22 Density 0.519, Haze 8.52 (nilai akhir tidak pasti). ColorCorrection terlihat di 5:23.5.

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | ClockTime / GeographicLatitude | 0 / 0 |
| Lighting | Ambient / OutdoorAmbient | [76,58,36] / [0,0,0] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 0.1 / 0 |
| Part light beam | BrickColor / Color / Material / Transparency | Cyan / [4,175,236] / Neon / 0.993 |
| Atmosphere | Color | [106, 81, 150] |
| Atmosphere | Density / Decay / Glare / Haze | tidak pasti (terlihat berubah di 5:20–5:22) |
| ColorCorrectionEffect | Saturation / TintColor | 0.1 / [234, 219, 255] |

Hasil: lorong gelap, jendela biru, beam kebiruan, nuansa ungu.

---

## 6. Varian antar sumber
- Brightness: Ice Guy tetap 5.12; Zillgo 0.
- Environment scale: Ice Guy menaikkan Diffuse (0.306 → 0.578); Zillgo menurunkan keduanya ke 0; ToastDev tetap 0.1 / 0.
- Ambient: Ice Guy menaikkan dan membirukan; ToastDev tetap hangat [76,58,36] dan memindahkan nuansa biru/ungu ke Atmosphere, beam, dan tint.
- Atmosphere: Ice Guy menaikkan Density; ToastDev mengganti warna (ungu).

## 7. Sumber
- `Lighting - Malam.md`
- `Sumber\Master Roblox Lighting - Ice Guy.md`
- `Sumber\Cool Lighting Day Night - Zillgo.md`
- `Sumber\Realistic Interior Lighting - ToastDevRBLX.md`
