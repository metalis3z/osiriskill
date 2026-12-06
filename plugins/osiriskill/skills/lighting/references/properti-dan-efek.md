# Properti Lighting dan Efek Post-Processing

Sumber utama: note `Lighting - Properti dan Efek` + detail dari note sumber. Semua nilai dari layar/ucapan video. Format sumber: (nama note sumber, waktu video).

Daftar isi:
1. Urutan kerja dan arti tiap properti/efek
2. Penjelasan tambahan dari note sumber
3. Nilai bawaan place (titik awal, bukan preset)
4. Varian antar sumber
5. Sumber

---

## 1. Urutan kerja dan arti tiap properti/efek
Urutan yang dipakai sumber: properti dulu, lalu efek. Preset jadi ada di file referensi lain (realistic-outdoor, stylized-cartoon, interior-lampu, malam, horror, cuaca, volumetric-glow).

1. **Mulai dari nol bila perlu**: hapus semua isi Lighting — (Realistic Lighting - Ice Guy, 0:35), (Stylized Lighting Tutorial - Lenny, 0:34), (Realistic Lighting Showcase - HollyHollers, 9:44).
2. **`Ambient`** = warna bayangan / hue area yang tertutup dari langit; lebih terang → bayangan lebih terang; bisa diberi hue — (Master Roblox Lighting - Ice Guy, 0:22), (Realistic Lighting - Ice Guy, 1:38), (Game Look 10x Better - Develuper, 0:39).
3. **`LightingStyle`**: Realistic (selalu, bayangan dan kualitas lebih baik) atau Soft (untuk performa; cocok bila banyak lampu manual). Dulu ada Legacy/Retro/Future/ShadowMap — (Master Roblox Lighting - Ice Guy, 0:47), (Realistic Lighting Showcase - HollyHollers, 3:36), (Game Look 10x Better - Develuper, 0:27).
4. **`Brightness`** = seberapa terang matahari (hanya area yang kena matahari) — (Master Roblox Lighting - Ice Guy, 1:05), (Realistic Lighting Showcase - HollyHollers, 1:41).
5. **`ColorShift_Bottom`** jarang terlihat bedanya; set gelap lalu biarkan — (Master Roblox Lighting - Ice Guy, 1:20), (Realistic Lighting - Ice Guy, 2:04).
6. **`ColorShift_Top`** = warna di permukaan yang menghadap matahari/bulan; kuning = hangat, biru = dingin — (Master Roblox Lighting - Ice Guy, 1:30), (Realistic Lighting Showcase - HollyHollers, 1:49).
7. **`EnvironmentDiffuseScale`** = cahaya ambient dari lingkungan/langit (meniru bounce light, "tidak bagus"); biasanya rendah — (Master Roblox Lighting - Ice Guy, 1:54), (Realistic Lighting Showcase - HollyHollers, 2:14).
8. **`EnvironmentSpecularScale`** = pantulan seperti cermin, terutama metal; 0 = metal datar. Ice Guy biasanya 0.9; ToastDev 0.5 bila banyak metal — (Master Roblox Lighting - Ice Guy, 2:16), (Realistic Interior Lighting - ToastDevRBLX, 2:06).
9. **`OutdoorAmbient`** = hanya bayangan outdoor (Ambient = semua bayangan); bedanya terlihat di interior — (Master Roblox Lighting - Ice Guy, 2:45), (Realistic Lighting Showcase - HollyHollers, 4:15).
10. **`GlobalShadows`** mematikan bayangan; **`PrioritizeLightingQuality`** kualitas lebih baik tapi bisa lag di build detail — (Realistic Lighting Showcase - HollyHollers, 3:26, 4:31).
11. **`ShadowSoftness`**: 0 = tajam, besar = blur — (Master Roblox Lighting - Ice Guy, 3:00).
12. **`ClockTime`** (jam 24; > 18 = malam) dan **`GeographicLatitude`** (sudut matahari) — (Master Roblox Lighting - Ice Guy, 11:06), (Game Look 10x Better - Develuper, 0:56).
13. **`ExposureCompensation`** (bagian Exposure, "agak tersembunyi"): naik sedikit untuk kontras/terang; turunkan bila scene terlalu terang — (Master Roblox Lighting - Ice Guy, 3:16), (Volumetrics 3 Cara - Ice Guy, 16:13).
14. **Sky**: pasang lebih dulu karena mempengaruhi cahaya; sumber: plugin HDRI/Skybox Inserter atau Toolbox → sky and atmosphere. `SunAngularSize` diperkecil (5) sebelum memakai SunRays — (Master Roblox Lighting - Ice Guy, 3:39, 6:01).
15. **Atmosphere** = "fog", memberi kedalaman. Density rendah kecuali scene berkabut; Offset tinggi = siluet horizon, rendah = objek jauh menyatu ke langit; Color/Decay/Glare/Haze: Glare hanya bekerja bersama Haze, Decay mewarnai bagian bawah/gelap; sering membuat hasil aneh — (Master Roblox Lighting - Ice Guy, 4:20, 5:20), (Realistic Lighting Showcase - HollyHollers, 5:54), (Game Look 10x Better - Develuper, 1:21).
16. **SunRays**: god rays saat matahari tertutup objek; sering berlebihan → Intensity dan Spread rendah — (Master Roblox Lighting - Ice Guy, 6:01), (Realistic Lighting Showcase - HollyHollers, 8:00).
17. **ColorCorrection** (disebut efek terbaik / paling penting): Brightness seluruh layar (sangat halus); Contrast naik sedikit agar tidak washed out; Saturation turun untuk realistis, naik untuk cartoon; TintColor "seperti filter", sangat halus — (Master Roblox Lighting - Ice Guy, 6:39), (Realistic Lighting - Ice Guy, 3:00), (Game Look 10x Better - Develuper, 2:17), (Realistic Lighting Showcase - HollyHollers, 8:40).
18. **Bloom**: meniru kamera melihat cahaya terang. Intensity (1 = maksimum), Size (lebar glow), Threshold (tinggi = tidak ada bloom, rendah = banyak objek bahkan skybox). Trik halus: Threshold rendah + Intensity rendah. "Bloom lebih banyak bukan berarti lebih bagus" — (Master Roblox Lighting - Ice Guy, 7:56), (Realistic Lighting - Ice Guy, 3:44), (Realistic Interior Lighting - ToastDevRBLX, 1:20), (Realistic Lighting Showcase - HollyHollers, 6:44).
19. **Blur**: mengaburkan seluruh layar; hanya untuk UI terbuka atau cinematic — (Master Roblox Lighting - Ice Guy, 9:00), (Realistic Lighting - Ice Guy, 4:09).
20. **DepthOfField**: hanya mengaburkan yang jauh. FarIntensity = blur jauh, FocusDistance = jarak fokus dari kamera, InFocusRadius = area tanpa blur di sekitar fokus, NearIntensity = blur dekat — (Master Roblox Lighting - Ice Guy, 9:25), (Realistic Lighting - Ice Guy, 4:28), (Cool Lighting Day Night - Zillgo, 0:34).

## 2. Penjelasan tambahan dari note sumber

**Master Roblox Lighting - Ice Guy**
- 0:22–0:47 Ambient: saran sedikit biru di bayangan agar terasa "cooler".
- 1:05–1:20 Brightness: untuk game realistis set cukup tinggi.
- 1:54–2:16 EnvironmentDiffuseScale biasanya diset rendah ("2 or .3" di ucapan).
- 2:16–2:45 EnvironmentSpecularScale didemokan dengan meja metal.
- 3:39–4:20 "Bangun scene di sekitar sky", karena sky mempengaruhi cahaya. Plugin "HDRI inserter" atau Toolbox → sky and atmosphere.
- 4:20–5:20 Atmosphere Density rendah "sekitar 0.2" kecuali scene berkabut; Offset rendah (0 = objek menyatu ke sky).
- 5:20–6:00 Color/Decay/Glare/Haze didemokan (oranye, ungu, silau matahari); saran: jangan dipakai untuk kebanyakan build.
- 6:01–6:37 SunRays: di Sky turunkan `SunAngularSize` ke 5; Intensity dan Spread diturunkan agar halus.
- 6:39–7:56 ColorCorrection ("efek terbaik"): Contrast selalu dinaikkan sedikit; Saturation sedikit turun untuk realistis (naik untuk cartoon); TintColor sangat halus, kreator biasanya sedikit kuning. Awal 0/0/0, [255,255,255].
- 7:56–9:00 Bloom (demo part putih). Saran: Threshold relatif rendah, Size tinggi, Intensity turun banyak.
- 9:00–9:25 Blur: kreator tidak memakainya dan menghapusnya.
- 9:25–10:52 DepthOfField saran: NearIntensity 0, InFocusRadius 50, FocusDistance 0, FarIntensity kecil. Contoh di 10:02: FarIntensity 0.378, FocusDistance 0, InFocusRadius 10, NearIntensity 0.75.
- 11:06–11:30 `ClockTime` > 18 = malam; "game jangan sampai pemain tidak bisa melihat".
- 12:31–12:58 Cahaya bocor menembus dinding → dinding terlalu tipis. Alternatif: turunkan suatu nilai di Lighting (nama properti tidak terlihat jelas di frame).
- Pesan kreator: "scene kamu mungkin beda dari punya saya, jangan copy persis; pakai prinsipnya."

**Realistic Lighting - Ice Guy**
- 0:45–0:53 Setelah insert HDRI (plugin HDRI Inserter), lighting langsung sedikit ter-setup. Nama plugin: toolbar "HDRI Inserter", ucapan "HDRI Insert", deskripsi "Skybox Inserter" (https://create.roblox.com/store/asset/88322615209582/Skybox-Inserter).
- 4:09–4:22 BlurEffect mengaburkan semuanya rata ("gross"); demo Size 17 lalu dihapus.
- 4:28–4:44 DepthOfField: kurangi intensitas, naikkan FocusDistance; jangan berlebihan.
- Penutup: setiap environment berbeda, jangan salin persis; bangunan dan tekstur juga sangat menentukan hasil lighting.

**Realistic Lighting Showcase - HollyHollers**
- Intro: "build is only as good as its lighting".
- 1:32 `Ambient` = hue cahaya keseluruhan.
- 1:41 `Brightness`: terang cahaya, "tidak mempengaruhi bayangan".
- 1:49–2:09 ColorShift_Top mewarnai sisi yang menghadap matahari (demo merah).
- 2:14–3:24 EnvironmentDiffuseScale = cahaya dari lingkungan/langit (mis. langit biru memantulkan biru); EnvironmentSpecularScale = pantulan seperti cermin, berpengaruh ke metal; ganti sky ke sunset memperlihatkan efeknya.
- 3:36–4:13 `LightingStyle` "hampir seperti preset"; sekarang dua pilihan. Soft cocok bila banyak lampu manual (PointLight); Realistic merender cahaya lebih akurat.
- 4:31–4:56 `PrioritizeLightingQuality`: kualitas lebih baik tapi mengorbankan performa; build detail bisa lag.
- 5:03–5:08 `ClockTime` = waktu di game (demo sampai 19:00 = malam).
- 5:26–5:43 Klik kanan Lighting → banyak objek; anak default: Atmosphere, Sky, Bloom, DepthOfField, SunRays. Sky default: biru tua turun ke cyan muda (5:46).
- 5:54–6:42 Atmosphere: Density tinggi → kabut tebal; Glare hanya bekerja bersama Haze; Decay = warna bagian gelap. Contoh terlihat: Density 0.922 / 0.867, Color [199,199,199], Decay [106,112,125].
- 6:44–7:28 Bloom: kesalahan umum = bloom terlalu banyak.
- 7:33–7:58 DepthOfField bisa terasa tidak nyaman.
- 8:00–8:19 SunRays: bloom matahari; "sedikit itu bagus".
- 8:21–8:38 Blur dulu sering dipakai showcase lama; kreator tidak suka.
- 8:40–9:14 ColorCorrection (favorit kreator): Saturation turun penuh → hitam-putih; TintColor "seperti filter".
- 9:16–9:23 Ada objek lain di Lighting, tapi membingungkan dan kreator tidak memakainya.
- 14:25 Penting punya referensi.
- Nilai demo di 1:17–9:14 tidak dimaksudkan sebagai preset.

**Game Look 10x Better - Develuper**
- 0:27 Selalu ganti `LightingStyle` ke Realistic (bayangan dan kualitas lebih baik).
- 1:02 Atmosphere Density 0.3–0.4, Offset 0 (kreator tidak suka offset).
- 1:21–1:40 Glare (glow) dan Haze (kabut): saran sedikit glare warna terang + sedikit haze lebih gelap; lalu dikembalikan 0 karena "tidak mau fog".
- 1:49 Selalu tambah sedikit SunRays (terutama sore/sunset).
- 2:32 Contrast paling penting: game tajam dan bersih.

**Realistic Interior Lighting - ToastDevRBLX**
- 1:20 "Bloom lebih banyak bukan berarti grafis lebih bagus".
- 2:06 LightingStyle Realistic "paling penting"; EnvironmentDiffuseScale biasanya 0; EnvironmentSpecularScale 0.5 kalau banyak metal.

**Volumetrics 3 Cara - Ice Guy**
- 16:13 Kalau terlalu terang: turunkan `ExposureCompensation` (0.2 → -0.37); 16:26 naikkan Contrast sedikit agar tidak washed out.

## 3. Nilai bawaan place (titik awal, bukan preset jadi)

Default "Ice Guy Master" — (Master Roblox Lighting - Ice Guy, 0:16):

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Ambient / Brightness | [70,70,70] / 3 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [70,70,70] / [70,70,70] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 1 / 1 |
| Lighting | GlobalShadows / LightingStyle / PrioritizeLightingQuality | on / Soft / on |
| Lighting | OutdoorAmbient | [70,70,70] |
| Lighting | ClockTime / GeographicLatitude / ExposureCompensation | 14.5 / 0 / 0 |
| BloomEffect | Intensity / Size / Threshold | 1 / 24 / 2 |

Default "HollyHollers baseplate" — (Realistic Lighting Showcase - HollyHollers, 1:17):

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Ambient / Brightness | [70,70,70] / 3 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [0,0,0] / [0,0,0] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 1 / 1 |
| Lighting | GlobalShadows / LightingStyle | on / Soft |
| Lighting | OutdoorAmbient | [70,70,70] |
| Lighting | ClockTime / GeographicLatitude / ExposureCompensation | 14.5 / 0 / 0 |
| Lighting | FogColor / FogEnd | [192,192,192] / 100000 |
| Atmosphere (contoh demo) | Color / Decay | [199,199,199] / [106,112,125] |
| Sky | SunAngularSize / MoonAngularSize / StarCount | 21 / 11 / 3000 |

Default "KHStudios" — (Lighting 100X Better - KHStudios, 0:08):

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Ambient / Brightness | [70,70,70] / 3 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [0,0,0] / [0,0,0] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 1 / 1 |
| Lighting | GlobalShadows / LightingStyle / PrioritizeLightingQuality | on / Soft / on |
| Lighting | OutdoorAmbient | [70,70,70] |
| Lighting | ClockTime / GeographicLatitude | 14.5 / 0 |
| BloomEffect | Intensity / Size / Threshold | 1 / 24 / 2 |

Nilai awal lain yang tercatat di note sumber:
- (Game Look 10x Better - Develuper, 0:27): Ambient [70,70,70], Brightness 2.5, ClockTime 14.5, ExposureCompensation 0, LightingStyle Soft.
- (Stylized Lighting Tutorial - Lenny, 0:08): Brightness 3, ColorShift [0,0,0], EnvironmentDiffuse/SpecularScale 1, LightingStyle Soft; Lighting berisi Atmosphere, Sky, Bloom, DepthOfField, SunRays.
- (Cool Lighting Day Night - Zillgo, 0:33): Ambient [70,70,70], OutdoorAmbient [70,70,70], ColorShift [0,0,0], GlobalShadows on, LightingStyle Soft (sebelum diubah); Bloom 1/24/2.
- (Realistic Interior Lighting - ToastDevRBLX, 0:53): Ambient [70,70,70], Brightness 3, LightingStyle sudah Realistic, OutdoorAmbient [70,70,70], ShadowSoftness 0.2; Bloom default 1/24/2.

## 4. Varian antar sumber
- LightingStyle: semua sumber memilih Realistic; HollyHollers menyebut Soft cocok bila banyak lampu manual, Ice Guy menyebut Soft untuk performa.
- Default ColorShift berbeda per place: [70,70,70] di place Ice Guy, [0,0,0] di HollyHollers/KHStudios.
- Blur: Ice Guy dan HollyHollers tidak menyukainya; ToastDev memakai BlurEffect Size 3 (ucapan 3–5) — (Realistic Interior Lighting - ToastDevRBLX, 1:34).
- EnvironmentSpecularScale: Ice Guy 0.9 sebagai kebiasaan; ToastDev 0 (0.5 bila banyak metal).
- Atmosphere Glare/Haze: Develuper menyarankan sedikit glare warna terang + sedikit haze gelap, lalu mengembalikannya ke 0 karena tidak mau fog; ToastDev memakai Glare 0.93 / Haze 2.22 untuk interior hangat; Ice Guy dan HollyHollers tidak memakainya.

## 5. Sumber
- `Lighting - Properti dan Efek.md`
- `Sumber\Master Roblox Lighting - Ice Guy.md`
- `Sumber\Realistic Lighting - Ice Guy.md`
- `Sumber\Realistic Lighting Showcase - HollyHollers.md`
- `Sumber\Game Look 10x Better - Develuper.md`
- `Sumber\Realistic Interior Lighting - ToastDevRBLX.md`
- `Sumber\Cool Lighting Day Night - Zillgo.md`
- `Sumber\Lighting 100X Better - KHStudios.md`
- `Sumber\Stylized Lighting Tutorial - Lenny.md`
- `Sumber\Volumetrics 3 Cara - Ice Guy.md`
