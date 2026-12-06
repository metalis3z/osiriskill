# Stylized, Anime, Cartoon, Retro

Sumber utama: note `Lighting - Stylized dan Cartoon` + detail note sumber. Pakai SATU preset utuh; jangan campur nilai antar preset.

Daftar isi:
1. Kapan dipakai
2. Langkah umum (dengan nilai per sumber)
3. Preset A "KHStudios 100X" (+ script Highlight)
4. Preset B "Lenny Stylized"
5. Preset C "Develuper Stylized/Anime" (+ varian retro, script Highlight)
6. Preset D "Ice Guy Cartoon"
7. Varian antar sumber
8. Sumber

---

## 1. Kapan dipakai
Game bergaya stylized, anime, cartoon, atau retro: langit biru cerah dengan awan kartun/anime, warna jenuh, kontras tinggi, bayangan cerah kebiruan. Empat sumber memberi preset; dua juga memberi script Highlight (outline hitam). Penjelasan properti: `properti-dan-efek.md`.

## 2. Langkah umum
1. `LightingStyle` → Realistic, walau style-nya kartun — (Lighting 100X Better - KHStudios, 0:13), (Stylized Lighting Tutorial - Lenny, 0:22), (Game Look 10x Better - Develuper, 0:27), (Master Roblox Lighting - Ice Guy, 32:14).
2. `Ambient` terang dan kebiruan ([124,155,184]; [185,203,239]; [84,107,156]; sekitar [0,78,194]) — (Lighting 100X Better - KHStudios, 0:09), (Stylized Lighting Tutorial - Lenny, 0:09), (Game Look 10x Better - Develuper, 0:39), (Master Roblox Lighting - Ice Guy, 32:14, "ambient tinggi, sangat biru").
3. `Brightness` 3–4.5 (4; 3.33; 3; 4.05 di panel / "4.5" di ucapan) — (Lighting 100X Better - KHStudios, 0:11), (Stylized Lighting Tutorial - Lenny, 0:12), (Game Look 10x Better - Develuper, 0:33), (Master Roblox Lighting - Ice Guy, 32:29).
4. `OutdoorAmbient` kebiruan ([157,178,255]; [117,120,145]) atau sama dengan Ambient untuk scene outdoor — (Lighting 100X Better - KHStudios, 0:15), (Game Look 10x Better - Develuper, 0:52), (Master Roblox Lighting - Ice Guy, 32:45).
5. `ColorShift_Top` kuning kuat untuk kontras dengan bayangan biru ([235,190,76]) — (Master Roblox Lighting - Ice Guy, 32:29); Lenny memakai abu terang [210,210,210] — (Stylized Lighting Tutorial - Lenny, 0:14).
6. Environment scale: Ice Guy tinggi (0.619 / 0.881) supaya bayangan tidak gelap; Lenny 0.244 / 0.902 — (Master Roblox Lighting - Ice Guy, 32:45), (Stylized Lighting Tutorial - Lenny, 0:17).
7. `ShadowSoftness`: 0 (Lenny), 0.07 (Ice Guy), 0.2 (Develuper), 1 (KHStudios) — (Stylized Lighting Tutorial - Lenny, 0:25), (Master Roblox Lighting - Ice Guy, 32:56), (Lighting 100X Better - KHStudios, 0:17).
8. `ExposureCompensation` naik sedikit (0.27; 0.25) — (Stylized Lighting Tutorial - Lenny, 0:31), (Master Roblox Lighting - Ice Guy, 33:10).
9. Waktu/sudut matahari bila perlu (ClockTime 9.6 + GeographicLatitude 7; GeographicLatitude 40) — (Game Look 10x Better - Develuper, 0:56), (Stylized Lighting Tutorial - Lenny, 0:28).
10. Sky kartun/anime dari Toolbox ("Anime Sky"; aset 8175268361; "Cartoon sky"); Ice Guy: sky "yang paling membawa scene" — (Lighting 100X Better - KHStudios, 0:33), (Stylized Lighting Tutorial - Lenny, 1:06), (Game Look 10x Better - Develuper, 2:05), (Master Roblox Lighting - Ice Guy, 33:14).
11. Atmosphere: Density 0.3–0.34 dengan Offset 0, atau Lenny Offset 0.512 dengan Color biru [156,190,216] — (Game Look 10x Better - Develuper, 1:02), (Master Roblox Lighting - Ice Guy, 33:22), (Stylized Lighting Tutorial - Lenny, 0:47).
12. Bloom: Size besar (56; 45), Threshold rendah untuk Ice Guy (0.931/0.951 kabur) dengan Intensity 0.25 — (Lighting 100X Better - KHStudios, 0:21), (Game Look 10x Better - Develuper, 1:42), (Master Roblox Lighting - Ice Guy, 33:31).
13. ColorCorrection = langkah "paling penting" (Develuper): Contrast dan Saturation naik (0.5/0.5; 0.4/0.6; 0.3/0.5; 0.2/0.2), tint biru/ungu muda ([245,234,255]; [226,238,255]; [226,240,255]) — (Lighting 100X Better - KHStudios, 0:26), (Stylized Lighting Tutorial - Lenny, 0:36), (Game Look 10x Better - Develuper, 2:17), (Master Roblox Lighting - Ice Guy, 33:48).
14. SunRays sangat rendah (0.083/1; 0.048; 0.072/0.01) — (Stylized Lighting Tutorial - Lenny, 1:04), (Game Look 10x Better - Develuper, 1:49), (Master Roblox Lighting - Ice Guy, 34:04).
15. Opsional retro/anime: Highlight outline hitam pada karakter lewat LocalScript (script di preset A dan C) — (Lighting 100X Better - KHStudios, 0:37), (Game Look 10x Better - Develuper, 3:04).

---

## 3. Preset A "KHStudios 100X"
Sumber: Lighting 100X Better - KHStudios (https://youtube.com/shorts/MTTIxXUUP6c, short 0:46). Hanya nilai yang terlihat; properti lain dibiarkan default place. Resolusi video 360x640; angka dibaca dari crop + zoom.

Langkah di video:

| Waktu | Langkah | Nilai |
|---|---|---|
| 0:08 | Kondisi awal | lihat default KHStudios di `properti-dan-efek.md` |
| 0:09 | `Ambient` | [124,155,184] |
| 0:11 | `Brightness` | 3 → 4 |
| 0:13 | `LightingStyle` | Soft → Realistic |
| 0:15–0:17 | `OutdoorAmbient` | [157,178,255] |
| 0:17–0:19 | `ShadowSoftness` | 0.2 → 1 |
| 0:20–0:22 | Lighting sudah berisi Atmosphere, Sky, Bloom, DepthOfField, SunRays; Bloom Size dinaikkan | Intensity 1, Size 24 → 56, Threshold 2 |
| 0:23–0:31 | Insert ColorCorrectionEffect | Brightness 0, Contrast 0 → 0.5, Saturation 0 → 0.5, TintColor [255,255,255] → [245,234,255] |
| 0:33–0:35 | Toolbox → Creator Store → cari "sky" | "Anime Sky" (kreator Aschorking, FREE) |
| 0:37–0:41 | StarterPlayer → StarterPlayerScripts → tambah LocalScript, tempel script | lihat di bawah |

Preset akhir:

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Ambient | [124, 155, 184] |
| Lighting | Brightness | 4 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [0,0,0] / [0,0,0] (tidak diubah) |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 1 / 1 (tidak diubah) |
| Lighting | GlobalShadows / PrioritizeLightingQuality | on / on |
| Lighting | LightingStyle | Realistic |
| Lighting | OutdoorAmbient | [157, 178, 255] |
| Lighting | ShadowSoftness | 1 |
| Lighting | ClockTime / GeographicLatitude / ExposureCompensation | 14.5 / 0 / 0 (tidak diubah) |
| BloomEffect | Intensity / Size / Threshold | 1 / 56 / 2 |
| ColorCorrectionEffect | Brightness / Contrast / Saturation | 0 / 0.5 / 0.5 |
| ColorCorrectionEffect | TintColor | [245, 234, 255] |
| Sky | aset Toolbox | "Anime Sky" (Aschorking) |
| Highlight (LocalScript per karakter) | FillTransparency / FillColor / OutlineColor / DepthMode | 0.8 / [0,0,0] / [0,0,0] / Occluded |

Script (LocalScript di StarterPlayerScripts, terlihat di layar 0:41):
```lua
local Player = game.Players.LocalPlayer

Player.CharacterAdded:Connect(function(Character)
	local Highlight = Instance.new("Highlight")
	Highlight.Parent = Character
	Highlight.FillTransparency = 0.8
	Highlight.FillColor = Color3.fromRGB(0, 0, 0)
	Highlight.OutlineColor = Color3.fromRGB(0, 0, 0)
	Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
	Highlight.Enabled = true
	Highlight.Adornee = Character
end)
```

Tidak terbaca: nilai Atmosphere, DepthOfField, SunRays yang sudah ada (tidak dibuka); klik pada "Anime Sky" tidak terlihat jelas (dipastikan dari kursor di thumbnail, 0:35).
Hasil: langit biru cerah dengan awan anime, lantai dan bangunan bernuansa biru, bayangan karakter lebih lembut, karakter ber-outline hitam.

## 4. Preset B "Lenny Stylized"
Sumber: Stylized Lighting Tutorial - Lenny (https://youtu.be/lpjsjFOs9oY, 1:20). Tanpa narasi; semua dibaca dari panel Properties. Urutan: ubah properti Lighting → hapus 5 anak Lighting bawaan (Atmosphere, Sky, Bloom, DepthOfField, SunRays) (0:34) → tambah ColorCorrection → tambah Atmosphere → tambah SunRays → insert Sky dari Toolbox (https://create.roblox.com/store/asset/8175268361/Sky).

Langkah di video:

| Waktu | Langkah | Nilai |
|---|---|---|
| 0:09–0:12 | `Ambient` | [185,203,239] |
| 0:12–0:14 | `Brightness` | 3 → 3.33 |
| 0:14–0:16 | `ColorShift_Top` | [0,0,0] → [210,210,210] |
| 0:17–0:19 | `EnvironmentDiffuseScale` | 1 → 0.244 |
| 0:19–0:22 | `EnvironmentSpecularScale` | 1 → 0.902 |
| 0:22–0:23 | `LightingStyle` | Soft → Realistic |
| 0:23 | `OutdoorAmbient` tidak diubah | [70,70,70] |
| 0:25–0:28 | `ShadowSoftness` | 0.2 → 0 |
| 0:25 | `ClockTime` dibiarkan | 14.5 |
| 0:28–0:30 | `GeographicLatitude` | 0 → 40 |
| 0:31–0:33 | `ExposureCompensation` | 0 → 0.27 |
| 0:34–0:35 | Hapus Atmosphere, Sky, Bloom, DepthOfField, SunRays | — |
| 0:36–0:45 | Insert ColorCorrectionEffect | 0.1 / 0.4 / 0.6 / [255,255,255] |
| 0:46 | Fog tidak diubah | FogColor [192,192,192], FogEnd 100000, FogStart 0 |
| 0:47–0:51 | Insert Atmosphere | Density 0.336 (sempat 0.395), Offset 0.512 |
| 0:53–1:02 | Atmosphere warna | Color [199,170,107] → [156,190,216]; Decay diketik ulang, tetap [92,60,13]; Glare 0, Haze 0 |
| 1:04–1:07 | Insert SunRaysEffect | Intensity 0.083, Spread 1 |
| 1:06–1:10 | Toolbox → insert Sky | objek "Sky" |

Preset akhir:

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Ambient | [185, 203, 239] |
| Lighting | Brightness | 3.33 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [0,0,0] / [210, 210, 210] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 0.244 / 0.902 |
| Lighting | GlobalShadows / PrioritizeLightingQuality | on / on |
| Lighting | LightingStyle | Realistic |
| Lighting | OutdoorAmbient | [70, 70, 70] (tidak diubah) |
| Lighting | ShadowSoftness | 0 |
| Lighting | ClockTime / GeographicLatitude | 14.5 / 40 |
| Lighting | ExposureCompensation | 0.27 |
| Lighting | FogColor / FogEnd / FogStart | [192,192,192] / 100000 / 0 |
| (Bloom, DepthOfField, Sky, Atmosphere, SunRays bawaan) | — | dihapus |
| ColorCorrectionEffect | Brightness / Contrast / Saturation | 0.1 / 0.4 / 0.6 |
| ColorCorrectionEffect | TintColor | [255, 255, 255] |
| Atmosphere | Density / Offset | 0.336 / 0.512 |
| Atmosphere | Color / Decay / Glare / Haze | [156,190,216] / [92,60,13] / 0 / 0 |
| SunRaysEffect | Intensity / Spread | 0.083 / 1 |
| Sky | aset | Toolbox 8175268361 ("Sky") |

Tidak terbaca: alasan tiap nilai (tanpa narasi); properti Sky setelah insert.
Hasil: langit biru terang dengan awan putih tebal, ambient kebiruan sehingga bayangan cerah dan tajam, saturasi tinggi.

## 5. Preset C "Develuper Stylized/Anime" (pagi, tint biru muda)
Sumber: Game Look 10x Better - Develuper (https://youtu.be/vkEXLmRAQgs, 4:37). Deskripsi: cocok untuk stylized, anime-style, retro. Urutan: Basic Setup (0:27) → Atmosphere (1:02) → Bloom, SunRays & Skybox (1:42) → Color Correction "paling penting" (2:16) → Result (2:50) → Highlight retro (3:04).

Langkah di video:

| Waktu | Langkah | Nilai |
|---|---|---|
| 0:27–0:31 | Selalu `LightingStyle` Realistic | Soft → Realistic (awal: Ambient [70,70,70], Brightness 2.5, ClockTime 14.5, Exposure 0) |
| 0:33–0:42 | `Brightness` naik sedikit | 2.5 → 3 |
| 0:39–0:52 | `Ambient` = nada bayangan | dicoba [183,114,149], [75,95,139]; akhir [84,107,156] |
| 0:52–0:56 | `OutdoorAmbient` | dicoba [77,77,77], [168,168,168]; akhir [117,120,145] |
| 0:56–1:02 | `ClockTime` dan `GeographicLatitude` | 14.5 → 9.6 (TimeOfDay 09:36:00); 0 → 7 |
| 1:02–1:12 | Atmosphere Density 0.3–0.4, Offset 0 | awal 0.3 / 0.25 → 0.34 / 0 |
| 1:21–1:38 | Glare + Haze dicoba | Glare 2.86, Haze 1.27–1.31; Color [199,199,199] → [208,208,208], Decay [106,112,125] → [119,126,141] |
| 1:38–1:40 | "Tidak mau fog" → dikembalikan | Glare 0, Haze 0 |
| 1:42–1:49 | Bloom naik | Intensity 1, Size 56, Threshold digeser (1.562 / 1.814 / 2.477), akhir tidak pasti |
| 1:49–1:55 | Selalu sedikit SunRays | Intensity 0.048 (sempat 0.02); Spread digeser (0.1 / 0.28 / 0.39), akhir tidak pasti |
| 2:05–2:13 | Skybox di Toolbox | skybox awan anime (nama tidak terbaca) |
| 2:17–2:27 | ColorCorrection tint biru sangat muda | [220,222,255] → [226,238,255] |
| 2:29–2:32 | Saturation | 0 → 0.5 |
| 2:32–2:40 | Contrast (paling penting) | 0 → 0.3; Brightness 0 |
| 3:04–3:26 | Highlight untuk look retro; bisa ke semua pemain lewat script, atur supaya tidak tembus dinding | DepthMode Occluded |

Preset akhir:

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Ambient | [84, 107, 156] |
| Lighting | Brightness | 3 |
| Lighting | ColorShift_Bottom / ColorShift_Top | [0,0,0] / [0,0,0] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 1 / 1 |
| Lighting | GlobalShadows / PrioritizeLightingQuality | on / on |
| Lighting | LightingStyle | Realistic |
| Lighting | OutdoorAmbient | [117, 120, 145] |
| Lighting | ShadowSoftness | 0.2 |
| Lighting | ClockTime / GeographicLatitude | 9.6 / 7 |
| Lighting | ExposureCompensation | 0 |
| Atmosphere | Density / Offset | 0.34 / 0 |
| Atmosphere | Color / Decay / Glare / Haze | [208,208,208] / [119,126,141] / 0 / 0 |
| BloomEffect | Intensity / Size / Threshold | 1 / 56 / tidak pasti (±1.5–2.5) |
| SunRaysEffect | Intensity / Spread | 0.048 / tidak pasti (0.1–0.39) |
| ColorCorrectionEffect | Brightness / Contrast / Saturation | 0 / 0.3 / 0.5 |
| ColorCorrectionEffect | TintColor | [226, 238, 255] |
| Sky | aset | skybox awan anime dari Toolbox (nama tidak terbaca) |
| Baseplate | MaterialVariant | Studs (material part, bukan bidang lighting; abaikan kecuali user minta) |
| Highlight (opsional, retro) | FillTransparency / OutlineColor / OutlineTransparency / DepthMode | 1 / [0,0,0] / 0 / Occluded |

Script Highlight (LocalScript, terlihat di 3:24; `script.Parent` = karakter; lokasi script tidak ditunjukkan):
```lua
local char = script.Parent
local hl = Instance.new("Highlight", char)

hl.FillTransparency = 1
hl.OutlineColor = Color3.new(0,0,0)
hl.OutlineTransparency = 0
hl.DepthMode = Enum.HighlightDepthMode.Occluded
```

Varian retro di video juga memakai script "RandomizedLook" (tekstur dan variasi warna acak per part, 3:27–4:04). Itu mengubah tekstur/warna part map, bukan cahaya; tidak dimuat di skill ini. Isinya ada di note sumber `Game Look 10x Better - Develuper.md`.

Deskripsi video menautkan preset https://create.roblox.com/store/asset/134178212685196/Develupers-Lighting-Presets (isi tidak dibuka di video, tidak dicatat).
Hasil: nuansa biru-ungu, langit biru cerah dengan awan anime putih, kontras dan saturasi tinggi, bayangan kebiruan; varian retro menambah outline hitam.

## 6. Preset D "Ice Guy Cartoon"
Sumber: Master Roblox Lighting - Ice Guy (https://www.youtube.com/watch?v=j2ZhZv_L38M), 32:10–34:19. Ucapan: Ambient tinggi dan sangat biru, Brightness ("4.5"), ColorShift_Top sangat kuning, EnvDiffuse dan EnvSpecular tinggi, OutdoorAmbient = Ambient, Exposure naik sedikit; sky cartoon "yang paling membawa scene"; Atmosphere cukup padat, Offset 0; Bloom: Threshold turun banyak, Size naik, Intensity turun; CC: brightness sedikit, contrast, saturation naik, tint sedikit biru; SunRays Spread dan Intensity sangat rendah.

| Objek | Properti | Nilai |
|---|---|---|
| Lighting | Ambient | sekitar [0, 78, 194] (biru kuat; panel kecil) |
| Lighting | Brightness | 4.05 di panel (ucapan "4.5") |
| Lighting | ColorShift_Bottom / ColorShift_Top | [0,0,0] / [235,190,76] |
| Lighting | EnvironmentDiffuseScale / EnvironmentSpecularScale | 0.619 / 0.881 |
| Lighting | LightingStyle | Realistic |
| Lighting | OutdoorAmbient | sama dengan Ambient (sekitar [0,78,194]) |
| Lighting | ShadowSoftness | 0.07 |
| Lighting | ClockTime / GeographicLatitude | 14.5 / 0 |
| Lighting | ExposureCompensation | 0.25 |
| Sky | nama | "Cartoon sky" |
| Atmosphere | Density / Offset | 0.325 (sedang diedit) / 0 |
| Atmosphere | Color / Decay / Glare / Haze | [199,199,199] / [106,112,125] / 0 / 0 (tidak diubah) |
| BloomEffect | Intensity / Size / Threshold | 0.25 / 45 / 0.931 atau 0.951 (kabur) |
| ColorCorrectionEffect | Brightness / Contrast / Saturation | 0.05 / 0.2 / 0.2 |
| ColorCorrectionEffect | TintColor | [226, 240, 255] |
| SunRaysEffect | Intensity / Spread | 0.072 (sedang diedit) / 0.01 |
| DepthOfField, LightingPreset | — | ada di Explorer, nilai tidak ditampilkan |

Hasil: warna cerah jenuh, bayangan biru, sky cartoon berawan.

---

## 7. Varian antar sumber
- ShadowSoftness: 0 (Lenny), 0.07 (Ice Guy), 0.2 (Develuper), 1 (KHStudios). Ucapan Ice Guy berbunyi "increase the shadow softness ... to get sharper shadows" padahal panelnya 0.07 (rendah); ia menambahkan ada orang yang suka menaikkan nilai ini untuk cartoon, tetapi ia tidak.
- Contrast/Saturation ColorCorrection: KHStudios 0.5/0.5, Lenny 0.4/0.6, Develuper 0.3/0.5, Ice Guy 0.2/0.2.
- Tint: KHStudios ungu muda [245,234,255]; Develuper dan Ice Guy biru muda; Lenny tanpa tint.
- Bloom: KHStudios dan Develuper Intensity 1 / Size 56; Ice Guy Intensity 0.25 / Size 45 / Threshold rendah; Lenny menghapus Bloom.
- Atmosphere: Lenny Offset 0.512 dan Color biru; Develuper ("tidak suka offset") dan Ice Guy Offset 0. KHStudios tidak membuka Atmosphere.
- Environment scale: Ice Guy tinggi (0.619/0.881) agar bayangan tidak "dark and moody"; Lenny Diffuse rendah 0.244; Develuper/KHStudios membiarkan 1.
- Highlight: KHStudios FillTransparency 0.8 (fill hitam tipis), Develuper FillTransparency 1 (hanya outline).

## 8. Sumber
- `Lighting - Stylized dan Cartoon.md`
- `Sumber\Lighting 100X Better - KHStudios.md`
- `Sumber\Stylized Lighting Tutorial - Lenny.md`
- `Sumber\Game Look 10x Better - Develuper.md`
- `Sumber\Master Roblox Lighting - Ice Guy.md`
