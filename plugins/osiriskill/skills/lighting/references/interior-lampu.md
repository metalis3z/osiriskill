# Interior dan Lampu (PointLight, SpotLight, SurfaceLight, cahaya jendela, decal shading, fake shadow)

Sumber utama: note `Lighting - Interior dan Lampu` + detail note sumber. Pakai SATU preset utuh; jangan campur nilai antar preset.

Batas bidang: membangun ruangan, dinding, jendela, menaruh props/furnitur, dan membuat model lampu sebagai objek = skill `building`. File ini hanya mengatur cahaya: properti Lighting, efek, Light object beserta nilainya, dan trik bayangan (decal shading, fake shadow, manual bounce).

Daftar isi:
1. Kapan dipakai
2. Langkah umum (dengan nilai per sumber)
3. Prinsip tipe lampu (Ice Guy)
4. Preset A "ToastDev Interior siang/sore hangat"
5. Preset B "ToastDev Sunset"
6. Ice Guy bab interior (tanpa set nilai)
7. Lampu sorot SurfaceLight (5 Building Tips - Ice Guy)
8. Varian antar sumber
9. Sumber

---

## 1. Kapan dipakai
Ruangan dalam (lorong, ruang tamu, kamar) yang diterangi matahari lewat jendela dan/atau lampu buatan: PointLight, SpotLight, SurfaceLight. Termasuk trik pengganti bounce light yang tidak dimiliki Roblox: decal shading, fake shadow, PointLight lembut tambahan. Berkas sinar lewat jendela: `volumetric-glow.md`. Lampu malam dan horor: `malam.md`, `horror.md`.

## 2. Langkah umum
1. Cek kebocoran cahaya: cahaya yang bocor menembus dinding berarti dinding terlalu tipis — (Master Roblox Lighting - Ice Guy, 12:31). Menebalkan dinding = pekerjaan `building`; alternatif di video: turunkan suatu nilai di Lighting (nama properti tidak terlihat di frame, 12:48).
2. Arahkan matahari agar masuk lewat jendela dengan `ClockTime` + `GeographicLatitude` (terlihat 17.3/-20, 12.4/307, akhir 11.6) — (Realistic Interior Lighting - ToastDevRBLX, 0:53).
3. `LightingStyle` Realistic ("paling penting") — (Realistic Interior Lighting - ToastDevRBLX, 2:06).
4. `Ambient` hangat kekuningan untuk vibe sunset ([76,58,36]); teks layar: matahari = merah + oranye, malam pakai biru/ungu — (Realistic Interior Lighting - ToastDevRBLX, 1:47).
5. `OutdoorAmbient` default atau hitam total ([0,0,0]) — (Realistic Interior Lighting - ToastDevRBLX, 1:47).
6. `EnvironmentDiffuseScale` rendah (biasanya 0; dipakai 0.1), `EnvironmentSpecularScale` 0 (0.5 kalau banyak metal) — (Realistic Interior Lighting - ToastDevRBLX, 2:06).
7. Jendela: karena tidak ada bounce light, naikkan Ambient sedikit atau tambah lampu dari arah jendela dengan orientasi sedikit berbeda (teks layar: "add spotlights* casting inside"); jendela harus cukup besar — (Master Roblox Lighting - Ice Guy, 17:25).
8. Atmosphere oranye dengan Glare/Haze (0.37/0.25, Color [150,111,73], Decay [170,108,55], Glare 0.93, Haze 2.22), Bloom Size 55, BlurEffect 3, SunRays 0.278/0.1 — (Realistic Interior Lighting - ToastDevRBLX, 1:16, 1:20, 1:34, 2:28, 2:49).
9. Lampu: Folder "lights" > Part Neon > Attachment > PointLight; Shadows selalu on; kuning hangat samar; brightness 0.5–0.8 (dipakai 0.8, Range 15) — (Realistic Interior Lighting - ToastDevRBLX, 4:03). Ice Guy juga menaruh lampu di Attachment, bukan Part — (Master Roblox Lighting - Ice Guy, 13:57).
10. Part pemancar cahaya (bohlam, lampu) diberi Material Neon — (Master Roblox Lighting - Ice Guy, 25:31), (Realistic Interior Lighting - ToastDevRBLX, 4:03).
11. PointLight: cahaya bola dari satu titik; untuk bohlam tanpa tutup, lilin. Falloff PointLight jelek, jadi pakai minimal dua dengan Range makin kecil dan Brightness diatur seperti gradien — (Master Roblox Lighting - Ice Guy, 12:58, 14:00).
12. SpotLight: kerucut satu arah untuk lampu bertudung, senter, lampu sorot ke bawah; `Angle` = lebar kerucut; Range sampai lantai atau sedikit kurang supaya falloff bagus — (Master Roblox Lighting - Ice Guy, 14:53, 15:29).
13. SurfaceLight: memancar dari satu face, untuk lampu tabung, panel, papan, TV; Angle 0 tajam, besar lebih lembut; hanya ikut ukuran face, bukan bentuk — (Master Roblox Lighting - Ice Guy, 16:05).
14. Gabungkan tipe lampu, bahkan dalam satu lampu (PointLight + SpotLight) — (Master Roblox Lighting - Ice Guy, 17:05).
15. Warna lampu kuning jangan jenuh; kuning pekat hanya untuk api — (Master Roblox Lighting - Ice Guy, 21:38); ToastDev: "kuning hangat samar" — (Realistic Interior Lighting - ToastDevRBLX, 4:03).
16. Decal shading: Part tipis (Transparency 1, CastShadow off) + decal "vignette" dari Toolbox; Transparency decal dinaikkan sedikit. Pasang di lantai dan plafon, gradien gelap di dinding dan sudut, bayangan blur kotak/bulat di bawah objek. "Be subtle" — (Master Roblox Lighting - Ice Guy, 18:57, 19:30).
17. Fake shadow alternatif: Part Really black [17,17,17], Plastic, Transparency 0.75 di bawah meja dan kusen; decal gelap juga bisa — (Realistic Interior Lighting - ToastDevRBLX, 5:53).
18. Manual bounce: Attachment berisi dua PointLight lembut di tempat yang logis (dekat sumber cahaya, sudut), bukan di tengah ruangan — (Master Roblox Lighting - Ice Guy, 21:13).
19. Varian waktu dengan ColorCorrection: sunset Saturation 0.1, TintColor [255,191,112] — (Realistic Interior Lighting - ToastDevRBLX, 5:00).

## 3. Prinsip tipe lampu (Master Roblox Lighting - Ice Guy)

| Waktu | Isi |
|---|---|
| 12:58–14:45 | PointLight: cahaya dari satu titik berbentuk bola; atur Brightness, Range, aktifkan Shadows "untuk semua lampu", Color. Taruh lampu di Attachment (bukan Part). Selalu minimal dua PointLight: falloff jelek, tumpuk beberapa dengan Range makin kecil dan Brightness seperti gradien. Cocok untuk lampu tidak tertutup (bohlam, lilin). Angka di panel tidak terbaca. |
| 14:53–16:01 | SpotLight: kerucut satu arah; Angle = lebar kerucut (45 = tajam). Range kira-kira sampai lantai atau sedikit kurang supaya falloff bagus. Untuk senter, lampu sorot ke bawah, lampu bertudung. Angka tidak terbaca. |
| 16:05–17:03 | SurfaceLight (favorit kreator): memancar dari satu face; Angle 0 = tajam, besar = falloff lebih lembut. Untuk lampu tabung, panel, papan, TV. Hanya mengikuti ukuran, bukan bentuk part. |
| 17:05–17:25 | Kombinasi: campur tipe lampu, bahkan satu lampu berisi PointLight + SpotLight. |
| 17:25–18:32 | Window lighting: Roblox tidak punya bounce light → naikkan Ambient sedikit, atau tambah lampu dari jendela dengan orientasi sedikit berbeda. Angka tidak terbaca. |
| 18:32–19:30 | Decal shading: Part → Toolbox Decals (2D assets) cari "vignette" → seret ke part; Part Transparency 1, CastShadow off, dibuat tipis/rata; naikkan Transparency decal sedikit (decal hitam; ganti warna tidak berpengaruh). |
| 19:30–21:11 | Vignette di lantai dan langit-langit, gradien hitam di dinding dan setiap sudut, bayangan kotak/bulat blur di bawah objek. "Be subtle", jangan buang waktu men-shade semua objek di map besar. |
| 21:13–22:04 | Manual bounce: Attachment berisi dua PointLight lembut di tempat logis (sumber cahaya), bukan tengah ruangan. Lampu kuning jangan jenuh; kuning pekat hanya untuk api. |

Hasil (Ice Guy): ruang tamu dengan lampu kuning lembut, lilin, bayangan sudut dari decal.

---

## 4. Preset A "ToastDev Interior siang/sore hangat"
Sumber: Realistic Interior Lighting - ToastDevRBLX (https://youtu.be/Xkj6zKI4VFI, 8:05), kondisi sekitar 2:44–4:56. Ucapan: tanpa mesh dan tanpa script, hanya part, texture, particle.

Langkah lighting di video (bagian membangun lorong 0:22–0:47 dan menaruh props 4:40–4:56 = `building`, tidak dimuat):

| Waktu | Langkah | Nilai |
|---|---|---|
| 0:53–1:07 | `ClockTime` + `GeographicLatitude` sampai matahari masuk lewat jendela | awal: Ambient [70,70,70], Brightness 3, LightingStyle sudah Realistic, OutdoorAmbient [70,70,70], ShadowSoftness 0.2. Di 1:06: ClockTime 17.3, GeographicLatitude -20 |
| 1:16 | Atmosphere | Density 0.426 (saat digeser), Offset 0.25, Color [199,199,199], Decay [106,112,125] |
| 1:20–1:30 | Bloom: Size naik, Threshold turun ("bloom lebih banyak bukan berarti lebih bagus") | 1/24/2 → Intensity 1, Size 55, Threshold terlihat 0.918 saat digeser (akhir tidak pasti) |
| 1:34 | BlurEffect | Size 3 (ucapan: 3–5) |
| 1:38 | Posisi matahari lain | ClockTime 12.4, GeographicLatitude 307, TimeOfDay 12:24:00 |
| 1:47–2:06 | `Ambient` kekuningan (teks "☀ = RED + ORANGE"; malam biru/ungu) | terlihat [65,63,35] (1:52), [56,53,43] (2:03) |
| 1:47–2:06 | `OutdoorAmbient` "biarkan default atau hitam total" | [52,48,41] → [52,51,43] → [0,0,0] |
| 2:06–2:26 | EnvironmentDiffuseScale (biasanya 0), EnvironmentSpecularScale (0.5 kalau banyak metal); Realistic "paling penting" | 0.1 / 0 |
| 2:28–2:30 | Atmosphere Glare naik, oranye | Density 0.37, Offset 0.25, Color [150,111,73], Decay [170,108,55], Glare 0.93, Haze 2.22 |
| 2:44–2:47 | Lighting diatur lagi | Ambient [76,58,36], ClockTime 11.6 (TimeOfDay 11:36:00), GeographicLatitude digeser 293 → 313 (akhir tidak pasti) |
| 2:49 | SunRaysEffect | Intensity 0.278, Spread 0.1 |
| 2:53–3:57 | Fake light beam + partikel debu | lihat `volumetric-glow.md` |
| 4:03–4:37 | Lampu: Folder "lights" > Part > Attachment > PointLight; selalu Shadows on; kuning hangat samar; brightness 0.5–0.8 kadang lebih bagus | Part: Neon, BrickColor Cashmere, Color [211,190,150]. PointLight: Color [251,255,181], Brightness 1 → 0.8, Range 8 → 18 → 15, Shadows on |
| 5:53–6:47 | Fake shadow: Part hitam transparan di bawah meja dan kusen jendela (decal gelap juga bisa) | Really black [17,17,17], Plastic, Transparency 0.75 |

Preset akhir:

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Ambient | [76, 58, 36] |
| Lighting | Brightness | 3 (tidak terlihat diubah) |
| Lighting | OutdoorAmbient | [0, 0, 0] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 0.1 / 0 |
| Lighting | LightingStyle | Realistic |
| Lighting | ShadowSoftness | 0.2 (tidak diubah) |
| Lighting | ClockTime | 11.6 (TimeOfDay 11:36:00) |
| Lighting | GeographicLatitude | tidak pasti (digeser 293–313) |
| Atmosphere | Density / Offset | 0.37 / 0.25 |
| Atmosphere | Color / Decay | [150,111,73] / [170,108,55] |
| Atmosphere | Glare / Haze | 0.93 / 2.22 |
| BloomEffect | Intensity / Size / Threshold | 1 / 55 / tidak pasti (terlihat 0.918 saat digeser) |
| BlurEffect | Size | 3 |
| SunRaysEffect | Intensity / Spread | 0.278 / 0.1 |
| Part light beam (×4) | BrickColor / Color / Material / Transparency | Buttermilk / [254,243,187] / Neon / 0.98–0.99 |
| Partikel debu | — | dari Toolbox, di dalam beam |
| Part lampu | Material / BrickColor / Color | Neon / Cashmere / [211,190,150] |
| PointLight (di Attachment dalam Part lampu) | Color / Brightness / Range / Shadows | [251,255,181] / 0.8 / 15 / on |
| Part fake shadow | BrickColor / Color / Material / Transparency | Really black / [17,17,17] / Plastic / 0.75 |

Tidak terbaca: nama/ID partikel debu; ukuran dan posisi persis part beam, lampu, fake shadow; Brightness Lighting tidak terlihat diubah dari 3.
Hasil: lorong dengan sinar matahari hangat menembus jendela, berkas cahaya samar berisi debu, lampu dinding kuning hangat, bayangan tajam.

## 5. Preset B "ToastDev Sunset" (= preset A + ColorCorrection berikut)
Sumber: Realistic Interior Lighting - ToastDevRBLX, 5:00–5:14. Proses: Brightness 0 (sempat -0.1), Contrast 0 (sempat 0.1), Saturation 0.1; TintColor [255,241,171] (5:08) → [255,191,112] (5:10, oranye).

| Objek | Properti | Nilai |
|---|---|---|
| ColorCorrectionEffect | Brightness / Contrast / Saturation | 0 / 0 / 0.1 |
| ColorCorrectionEffect | TintColor | [255, 191, 112] |

Hasil: semua bernuansa oranye pekat. Varian malam ToastDev: `malam.md`.

## 6. Ice Guy bab interior
Master Roblox Lighting - Ice Guy: tidak ada set nilai yang terbaca untuk PointLight/SpotLight/SurfaceLight interior dan lampu jendela; hanya prinsip di bagian 3. Setting lampu horor yang terbaca ada di `horror.md`.

## 7. Lampu sorot SurfaceLight (5 Building Tips - Ice Guy, 02:13–02:57)
Lihat juga `lighting-dari-video-terrain-building.md`. Spotlight harus memancarkan cahaya lurus: Insert Part, drag ke depan lampu, scale kecil, buat transparan, tambahkan SurfaceLight, naikkan Brightness; copy-paste ke semua lampu. Fokus pada bayangan saat menaruh lampu.

| Objek | Properti | Nilai |
|---|---|---|
| SurfaceLight | Angle / Brightness / Color / Face / Range / Shadows | 90 / 1.2 (saat digeser) / [255,255,255] / Right / 16 / on |
| Part pembawa SurfaceLight | Transparency | transparan (nilai tidak terbaca) |

---

## 8. Varian antar sumber
- Tempat lampu: ToastDev Part Neon > Attachment > PointLight; Ice Guy menyarankan Attachment supaya mudah dipindah.
- Jumlah PointLight: ToastDev satu per lampu (Brightness 0.8, Range 15); Ice Guy minimal dua per lampu untuk falloff bergradien.
- Bayangan manual: ToastDev Part hitam Transparency 0.75; Ice Guy decal vignette/gradien dari Toolbox. ToastDev menyebut decal gelap juga bisa.
- Cahaya jendela: ToastDev mengandalkan matahari + Part Neon transparan sebagai beam; Ice Guy menaikkan Ambient atau menambah lampu dari jendela.
- Blur: ToastDev BlurEffect Size 3; Ice Guy tidak memakai Blur.

## 9. Sumber
- *Lighting - Interior dan Lampu*
- *Realistic Interior Lighting - ToastDevRBLX*
- *Master Roblox Lighting - Ice Guy*
- *5 Building Tips - Ice Guy*
