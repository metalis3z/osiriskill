# Horror (lorong gelap, lampu plafon, senter)

Sumber utama: note `Lighting - Horror` + detail note sumber `Master Roblox Lighting - Ice Guy` (https://www.youtube.com/watch?v=j2ZhZv_L38M), bab Horror Lighting 22:06–25:29. Hanya satu sumber.

Pesan kreator: scene kamu mungkin berbeda, jadi pakai prinsipnya dan jangan menyalin persis. Dasar lampu (PointLight/SpotLight, decal shading): `interior-lampu.md`.

## Kapan dipakai
Interior gelap, suram, dan moody untuk game horor (contoh di sumber: lorong rumah tua malam hari).

## Langkah
1. Set di malam hari dengan sky malam yang suram — (22:06).
2. `Ambient` rendah (bayangan gelap); `Brightness` boleh tinggi karena hanya mempengaruhi cahaya bulan (4.77) — (22:26).
3. `EnvironmentDiffuseScale` 0.2, `EnvironmentSpecularScale` 0.9 supaya metal tetap memantul; LightingStyle Realistic; OutdoorAmbient tidak penting karena di dalam; ShadowSoftness mis. 0.2 — (22:40).
4. Lampu plafon: dua Attachment terpisah, satu untuk PointLight (diposisikan lebih rendah supaya tidak menyorot langsung ke plafon), satu untuk SpotLight — (22:49).
5. PointLight brightness rendah, warna sedikit kuning (0.1, [255,244,217], Range 10); dua lampu: satu Range pendek lebih terang, satu Range jauh lebih redup — (23:00).
6. SpotLight sebagai cahaya utama ke lantai: satu falloff lembut (Angle 130, Brightness 0.2), satu lebih langsung (Angle 70, Brightness 0.4; sempat 22.34 saat digeser), Range pas menyentuh lantai (18) — (23:39).
7. Salin lampu ke seluruh lorong, lalu tambah sumber cahaya lain di posisi bervariasi agar bayangan lebih menarik (mis. lampu meja dengan tiga PointLight brightness dan falloff naik bertahap, warna sekitar [255,235,165]) — (23:56, 24:19).
8. Senter (SpotLight "Light", putih, Face Front) untuk menyorot dinding belakang; brightness cukup tinggi; Range pas menyentuh dinding, Angle tidak ekstrem — (24:41). Terlihat 24:55: Angle 45, Brightness 1.5, Range ±36 (sedang digeser); 25:00: Angle 108, Brightness 4.88 (sedang diedit, tidak pasti).
9. Decal shading (gradien/vignette) di sudut dan plafon untuk kedalaman; vignette "grungy" cocok untuk horor — (25:04, 25:52). Part pemancar cahaya sebaiknya Material Neon; contoh kubus Neon dengan decal vignette: BrickColor Oyster, Color [187,185,189], Size 2,2,2 — (25:31).

## Preset "Ice Guy Horror" (lorong, 22:40–25:29)

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Ambient | sekitar [36, 36, 36] (gelap; panel kecil) |
| Lighting | Brightness | 4.77 (sempat 10 saat digeser) |
| Lighting | ColorShift_Bottom / ColorShift_Top | [0,0,0] / [0,0,0] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 0.2 / 0.9 |
| Lighting | LightingStyle | Realistic |
| Lighting | OutdoorAmbient | [70, 70, 70] |
| Lighting | ShadowSoftness | 0.2 |
| Lighting | ClockTime / GeographicLatitude | 20.28 (TimeOfDay 20:16:47) / 40.912 |
| Lighting | ExposureCompensation | 0 |
| PointLight (di Attachment, posisi lebih rendah) | Brightness / Color / Range / Shadows | 0.1 / [255,244,217] / 10 / on (lampu kedua tidak terbaca) |
| SpotLight A (Attachment terpisah) | Angle / Brightness / Color / Range / Shadows | 130 / 0.2 / [255,244,217] / 18 / on |
| SpotLight B | Angle / Brightness / Color / Range / Shadows | 70 / 0.4 / [255,244,217] / 18 / on |
| SpotLight A/B | Face | terbaca "Top" (panel kecil) |
| PointLight lampu meja (×3) | Color | sekitar [255,235,165]; Brightness/Range tiap lampu tidak terbaca (kosong di panel, 3 item dipilih) |
| SpotLight senter "Light" | Color / Face / Range | [255,255,255] / Front / ±36; Angle dan Brightness tidak pasti (45/1.5 lalu 108/4.88 saat diedit) |
| Decal | vignette/gradien gelap | di sudut dan plafon, dari Toolbox |

Tidak terbaca: PointLight kedua lampu plafon dan tiga PointLight lampu meja (Brightness/Range); Angle/Brightness akhir senter.

## Hasil
Lorong gelap dengan pool cahaya kuning dari plafon, pintu terang di ujung.

## Pembanding
ToastDev membuka videonya dengan game horor "Being Watched" (look VHS) sebagai contoh, tetapi setup yang diajarkan adalah interior realistis biasa — (Realistic Interior Lighting - ToastDevRBLX, 0:00). Lihat `interior-lampu.md`.

## Sumber
- *Lighting - Horror*
- *Master Roblox Lighting - Ice Guy*
