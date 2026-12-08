---
name: lighting
description: "Mengatur pencahayaan di Roblox Studio: properti service Lighting (ClockTime, Brightness, Ambient, OutdoorAmbient, LightingStyle, ExposureCompensation, dll.), Sky/skybox, Atmosphere, Bloom, ColorCorrection, SunRays, Blur, DepthOfField, lampu PointLight/SpotLight/SurfaceLight, volumetric, god rays dan glow (Part, Beam, ParticleEmitter), dengan preset realistic outdoor, stylized/anime/cartoon/retro, interior, malam, horror, dan cuaca (hujan, badai, salju, blizzard). Pakai HANYA saat user menyebut lighting, pencahayaan, cahaya, lampu, suasana siang/sore/malam, sky, atmosphere, efek post-processing, atau cuaca. JANGAN pakai untuk membangun map, terrain, bangunan, interior atau dekorasi (skill building), modeling Blender (skill mesh), atau UI (skill ui)."
---

# Skill Lighting

Skill ini mengatur cahaya scene Roblox Studio memakai preset dan langkah dari 10 video tutorial lighting (plus bagian lighting dari 4 video Terrain & Building) yang dirangkum menjadi catatan. Semua nilai di skill ini berasal dari catatan; nilai yang ditandai "tidak terbaca"/"tidak pasti" memang tidak terbaca di video.

## Bidang skill ini
- Properti service Lighting: Ambient, Brightness, ColorShift_Bottom/Top, EnvironmentDiffuseScale/SpecularScale, GlobalShadows, LightingStyle (di catatan disebut LightingStyle Realistic/Soft; dulu Legacy/Retro/Future/ShadowMap), OutdoorAmbient, PrioritizeLightingQuality, ShadowSoftness, ClockTime, GeographicLatitude, ExposureCompensation, Fog.
- Sky/skybox (HDRI Inserter, Toolbox), SkyboxOrientation, SunAngularSize.
- Atmosphere dan Terrain.Clouds (untuk suasana langit/cuaca).
- Efek post-processing: Bloom, ColorCorrection, SunRays, Blur, DepthOfField.
- Light object: PointLight, SpotLight, SurfaceLight, beserta nilainya dan tempatnya (Attachment).
- Trik bayangan: decal shading (vignette), fake shadow, manual bounce.
- Volumetric, god rays, glow: Part/Mesh volume (sisi Studio), Particle volume, Beam volume, script "Simple Volumetric Fog", glow particle, beam kerucut lampu jalan.
- Cuaca: environment hujan/badai/salju/blizzard, termasuk partikel hujan, salju, petir, kabut dari catatan cuaca.
- Script Highlight (outline hitam) dari catatan stylized.

## Bukan bidang skill ini

| Permintaan | Skill yang benar |
|---|---|
| Terrain, map, bangunan, ruangan/interior, dinding, jendela, dekorasi, menaruh prop/furnitur, membuat model lampu sebagai objek | `building` |
| Modeling mesh di Blender (termasuk membuat mesh volume Plane + Array) | `mesh` |
| UI / GUI | `ui` |
| VFX skill/combat: partikel efek, slash, aura, hit/impact, projectile, beam efek | `vfx` |

Aturan:
- Satu tugas = satu skill. Jangan membangun atau menata objek dari skill ini. Aturan ini hanya untuk skill osiriskill; skill resmi Roblox Studio (`rbx-*`) tetap boleh dipakai.
- Skill lain dimuat HANYA bila user secara eksplisit meminta bidang itu juga (contoh: "buat rumah + interior + lighting" → `building` untuk bangunan/interior, `lighting` untuk cahayanya).
- Kalau permintaan hanya building/interior tanpa menyebut cahaya, skill ini tidak dipakai.
- Model lampu sebagai objek = `building`; Light object dan nilainya = `lighting`.

## Pilih preset
Aturan keras: **pakai satu preset utuh, jangan dicampur.** Jangan mengambil Ambient dari satu sumber dan Bloom dari sumber lain. Preset "perubahan dari ..." diterapkan di atas preset dasarnya yang utuh. Selalu sebut sumber (nama note + waktu video) saat melapor ke user.

| Mau | Baca | Preset (sumber, waktu) |
|---|---|---|
| Realistic sore kota | `references/realistic-outdoor.md` | A "Ice Guy Realistic" (Realistic Lighting - Ice Guy, 0:35–4:51) |
| Realistic siang hutan | `references/realistic-outdoor.md` | B "Ice Guy Hutan siang" (Master Roblox Lighting - Ice Guy, 0:00–10:52) |
| Realistic sunset rawa/desa | `references/realistic-outdoor.md` | C "HollyHollers Sixth Stop sore" (Realistic Lighting Showcase - HollyHollers, 9:27–14:30) |
| Siang cerah untuk animasi | `references/realistic-outdoor.md` | D "Zillgo Day" (Cool Lighting Day Night - Zillgo, 0:04–0:48) |
| Stylized / anime (+ outline) | `references/stylized-cartoon.md` | A "KHStudios 100X" (Lighting 100X Better - KHStudios, 0:08–0:43); B "Lenny Stylized" (Stylized Lighting Tutorial - Lenny, 0:09–1:12); C "Develuper Stylized/Anime" (Game Look 10x Better - Develuper, 0:27–2:50) |
| Retro (outline hitam) | `references/stylized-cartoon.md` | C "Develuper" + Highlight (Game Look 10x Better - Develuper, 3:04–3:26) |
| Cartoon | `references/stylized-cartoon.md` | D "Ice Guy Cartoon" (Master Roblox Lighting - Ice Guy, 32:10–34:19) |
| Interior siang/sore hangat | `references/interior-lampu.md` | A "ToastDev Interior" (Realistic Interior Lighting - ToastDevRBLX, 0:53–4:56) |
| Interior sunset | `references/interior-lampu.md` | B "ToastDev Sunset" (Realistic Interior Lighting - ToastDevRBLX, 5:00–5:14) |
| Prinsip PointLight/SpotLight/SurfaceLight, jendela, decal shading | `references/interior-lampu.md` | Ice Guy (Master Roblox Lighting - Ice Guy, 12:31–22:04) |
| Malam tetap terlihat | `references/malam.md` | A "Ice Guy Hutan malam" (Master Roblox Lighting - Ice Guy, 11:06–12:27) |
| Malam gelap total + lampu warna | `references/malam.md` | B "Zillgo Night" (Cool Lighting Day Night - Zillgo, 0:52–1:06) |
| Interior malam biru/ungu | `references/malam.md` | C "ToastDev Malam" (Realistic Interior Lighting - ToastDevRBLX, 5:15–5:51) |
| Horror (lorong gelap, lampu plafon, senter) | `references/horror.md` | "Ice Guy Horror" (Master Roblox Lighting - Ice Guy, 22:06–25:29) |
| Sinar jendela, god rays, kabut cahaya | `references/volumetric-glow.md` | resep A–F (ToastDevRBLX 2:53–3:57; Volumetrics 3 Cara - Ice Guy 1:03–16:31) |
| Glow lampu, kerucut lampu jalan | `references/volumetric-glow.md` | resep G, H (Master Roblox Lighting - Ice Guy, 25:31–32:08) |
| Hujan ringan / deras + petir | `references/cuaca.md` | A, B (Weather Lighting - Ice Guy, 0:40–8:31) |
| Salju / blizzard | `references/cuaca.md` | C, D (Weather Lighting - Ice Guy, 9:28–13:26) |
| Arti properti dan efek, nilai default place | `references/properti-dan-efek.md` | — |
| Lighting yang muncul di video terrain/building | `references/lighting-dari-video-terrain-building.md` | RKGAM3ZS, Ice Guy 5 Tips, OKI, BONES (parsial) |

Bila style yang diminta tidak cocok dengan satu baris pun, pilih preset yang paling dekat (atau tanyakan di pertanyaan awal kalau pilihannya menentukan hasil) dan sebut alasannya di laporan akhir; jangan membuat nilai sendiri.

## Alur kerja umum
Urutan dari catatan (properti dulu, lalu efek):
1. Baca file referensi preset yang dipilih sampai habis, termasuk kolom "tidak pasti".
2. Bila preset sumber mulai dari nol, kosongkan/hapus isi Lighting lama (sky dan efek) — (Realistic Lighting - Ice Guy, 0:35), (Stylized Lighting Tutorial - Lenny, 0:34), (Realistic Lighting Showcase - HollyHollers, 9:44).
3. Pilih `LightingStyle` Realistic — semua sumber memilihnya, termasuk untuk cartoon. Soft untuk performa atau banyak lampu manual (Master Roblox Lighting - Ice Guy, 0:47; Realistic Lighting Showcase - HollyHollers, 3:36).
4. Pasang Sky lebih dulu karena sky mempengaruhi cahaya ("bangun scene di sekitar sky") — (Master Roblox Lighting - Ice Guy, 3:39). Arahkan matahari dengan SkyboxOrientation atau ClockTime/GeographicLatitude sesuai preset.
5. Setel properti Lighting sesuai tabel preset.
6. Atmosphere (Density, Offset, Color, Decay, Glare, Haze) sesuai preset.
7. Efek post: ColorCorrection, Bloom, SunRays, DepthOfField (Blur hanya bila preset memakainya).
8. Light object (PointLight/SpotLight/SurfaceLight) di Attachment, Shadows on, sesuai preset.
9. Opsional: volumetric/glow, partikel cuaca, script Highlight.
10. Cek before/after; sumber mengingatkan scene tiap orang beda, jadi pakai prinsipnya bila hasil tidak cocok (Master Roblox Lighting - Ice Guy; Realistic Lighting - Ice Guy, penutup).

Ringkasan arti properti inti (`Lighting - Properti dan Efek`; detail di `references/properti-dan-efek.md`):

| Properti/efek | Arti menurut catatan |
|---|---|
| Ambient | warna bayangan / hue area yang tertutup dari langit |
| OutdoorAmbient | hanya bayangan outdoor; bedanya terlihat di interior |
| Brightness | seberapa terang matahari (hanya area yang kena matahari) |
| ColorShift_Top | warna permukaan yang menghadap matahari/bulan; kuning hangat, biru dingin |
| ColorShift_Bottom | jarang terlihat bedanya; set gelap lalu biarkan |
| EnvironmentDiffuseScale | cahaya ambient dari lingkungan/langit (meniru bounce light); biasanya rendah |
| EnvironmentSpecularScale | pantulan seperti cermin, terutama metal |
| ShadowSoftness | 0 = tajam, besar = blur |
| ClockTime / GeographicLatitude | jam (> 18 = malam) / sudut matahari |
| ExposureCompensation | naik sedikit untuk kontras/terang; turunkan bila terlalu terang |
| GlobalShadows / PrioritizeLightingQuality | mematikan bayangan / kualitas lebih baik tapi bisa lag |
| Atmosphere | "fog", kedalaman; Density rendah kecuali berkabut; Offset tinggi = siluet horizon; Glare hanya bekerja bersama Haze; Decay mewarnai bagian gelap |
| SunRays | god rays saat matahari tertutup; Intensity dan Spread rendah; SunAngularSize Sky diperkecil (5) |
| ColorCorrection | efek terpenting; Contrast naik sedikit; Saturation turun (realistis) / naik (cartoon); TintColor sangat halus |
| Bloom | Intensity (1 = maks), Size (lebar glow), Threshold (tinggi = tanpa bloom); trik halus: Threshold rendah + Intensity rendah |
| Blur | seluruh layar; hanya untuk UI terbuka atau cinematic |
| DepthOfField | mengaburkan yang jauh: FarIntensity, FocusDistance, InFocusRadius, NearIntensity |

## Eksekusi di Roblox Studio
- Kerjakan lewat Roblox Studio MCP. Panggil `list_roblox_studios` dulu untuk memilih instance (pakai `name`-nya). Tool Roblox lain dimuat lewat ToolSearch dengan kata kunci "Roblox".
- Tidak perlu minta konfirmasi lagi sebelum mengubah game: permintaan user (dan jawabannya atas pertanyaan di awal, bila ada) sudah jadi izin. Sebut di laporan akhir instance dan apa yang dibuat/diubah. Tetap tanya dulu sebelum menghapus objek atau script yang sudah ada. Langkah "kosongkan Lighting" termasuk menghapus, jadi tanya dulu. Di laporan akhir sebut juga preset (nama sumber + waktu).
- Ambil `screen_capture` sebelum dan sesudah untuk cek before/after.
- Fakta API Roblox/Blender: ikuti catatan. Kalau catatan tidak mencakup, cek docs resmi (skill Studio `rbx-docs-search` atau create.roblox.com/docs), jangan dari ingatan; kalau tetap tidak pasti, pilih yang aman dan laporkan di akhir. Nilai yang di catatan ditandai tidak pasti: biarkan nilai yang ada, lalu laporkan.

## Checklist selesai
Dari catatan:
- [ ] Hanya satu preset dipakai, utuh; sumber (nama note + waktu) disebut ke user.
- [ ] LightingStyle Realistic (kecuali preset memilih lain).
- [ ] Atmosphere tidak terlalu tebal / "menggelembung" (HollyHollers 13:42); Density rendah kecuali scene berkabut atau blizzard.
- [ ] Bloom tidak berlebihan ("bloom lebih banyak bukan berarti lebih bagus", ToastDev 1:20; HollyHollers 6:44).
- [ ] SunRays halus, tidak berlebihan (Ice Guy Master 6:01; HollyHollers 8:00).
- [ ] Contrast tidak washed out tapi tidak terlalu punchy untuk badai (Volumetrics 16:26; Weather 3:48).
- [ ] Scene tidak terlalu terang (turunkan ExposureCompensation, Volumetrics 16:13) dan malam tidak terlalu gelap sampai pemain tidak bisa melihat (Ice Guy Master 11:06).
- [ ] Blur tidak dipakai kecuali preset (ToastDev) memakainya.
- [ ] Cahaya tidak bocor menembus dinding (Ice Guy Master 12:31); bila bocor, laporkan ke user (perbaikan dinding = `building`).
- [ ] Lampu: Shadows on, ditaruh di Attachment, warna kuning tidak jenuh (Ice Guy Master 13:57, 21:38; ToastDev 4:03).
- [ ] Decal shading "be subtle" (Ice Guy Master 19:30).
- [ ] Partikel cuaca di bawah batas 400/detik PC, 100 mobile (Weather 0:40); ingat volumetric palsu selalu menambah lag (Volumetrics 3 Cara - Ice Guy).
- [ ] Screenshot before/after sudah diambil dan dibandingkan.

## Sumber
Index: *00 Index Lighting*

- `Lighting - Properti dan Efek.md`
- `Lighting - Realistic Outdoor.md`
- `Lighting - Stylized dan Cartoon.md`
- `Lighting - Interior dan Lampu.md`
- `Lighting - Malam.md`
- `Lighting - Horror.md`
- `Lighting - Volumetric dan Glow.md`
- `Lighting - Cuaca.md`

- `Master Roblox Lighting - Ice Guy.md`
- `Realistic Lighting - Ice Guy.md`
- `Cool Lighting Day Night - Zillgo.md`
- `Game Look 10x Better - Develuper.md`
- `Lighting 100X Better - KHStudios.md`
- `Stylized Lighting Tutorial - Lenny.md`
- `Realistic Lighting Showcase - HollyHollers.md`
- `Realistic Interior Lighting - ToastDevRBLX.md`
- `Volumetrics 3 Cara - Ice Guy.md`
- `Weather Lighting - Ice Guy.md`

- `Make Your Terrain Better - RKGAM3ZS.md` (08:54–10:16)
- `5 Building Tips - Ice Guy.md` (02:13–02:57)
- `Terrain AAA 2025 - OKI.md` (03:10–03:32)
- `Environmental Art Building Tutorial - BONES.md` (25:34–26:31, 29:08–29:30)

