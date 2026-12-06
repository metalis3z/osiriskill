# Terrain - Material dan Warna Terrain

Daftar isi:
1. Kapan dipakai
2. Kode sumber
3. Rumput 3D dan warna dasar (MaterialColors, preset per sumber)
4. Mencat material (Paint, Sculpt material)
5. Material per fungsi
6. Tekstur sendiri dengan MaterialVariant
7. Material Generator (cartoony cepat)
8. Cek palet
9. Varian antar sumber
10. Tidak terbaca / tidak pasti
12. Sumber

## Kapan dipakai
Setelah bentuk terrain jadi (lihat `terrain-bentuk-dasar.md`). Dipakai untuk:
- menyatukan palet warna;
- mencat variasi material;
- mengganti tampilan material terrain dengan tekstur sendiri:
  - realistic gelap: RKGAM3ZS;
  - cartoony: SmartyRBX;
  - stylized: BONES.

Catatan konteks: Holly-WhyNot mengkritik Terrain Roblox "too simple and unrealistic", "doesn't give you enough materials", dan menyebut banyak orang tidak tahu properti Terrain bisa diubah — [Holly-WhyNot 00:16–00:28].

## Kode sumber
| Kode | Catatan sumber |
|---|---|
| RKGAM3ZS | `Make Your Terrain Better - RKGAM3ZS` |
| SmartyRBX | `Easiest Guide Amazing Terrain - SmartyRBX` |
| BONES | `Environmental Art Building Tutorial - BONES` |
| Holly-WhyNot | `Why Not Roblox Terrain - HollyHollers` |

## Rumput 3D dan warna dasar
1. Pastikan rumput 3D muncul: Workspace → Terrain → centang `Decoration` — [SmartyRBX 01:50], [RKGAM3ZS 00:24].
   - RKGAM3ZS juga memperlihatkan `GrassLength` 0.7 (tidak diubah) — [RKGAM3ZS 04:36].
2. Ubah warna material lewat `Terrain.MaterialColors`. Jangan campur preset; pilih satu sesuai style.

### Preset Realistic gelap — RKGAM3ZS
Tujuan: semua digelapkan agar satu palet ("realistic looking") — [RKGAM3ZS 04:36].
| Material | Awal | Akhir (05:38) |
|---|---|---|
| Grass | [111, 126, 62] | [79, 90, 44] |
| Ground | [140, 130, 104] | [91, 84, 67] |
| LeafyGrass | [106, 134, 64] | [113, 104, 39] (diberi variasi oranye) |
| Mud | — | [67, 58, 50] |
| Rock | — | [61, 62, 63] |

### Preset Cerah/cartoony — SmartyRBX
| Material | Awal | Akhir | Waktu |
|---|---|---|---|
| Basalt | [75, 74, 74] | [217, 214, 214] (Basalt terlalu gelap, dibuat lebih terang) | 02:58 |
| Grass | [111, 126, 62] | [87, 143, 42] (dibuat lebih terang) | 04:10 |
| LeafyGrass | [106, 134, 64] | [87, 143, 42] (nilai Grass ditempel ke LeafyGrass) | 04:10 |

### Preset Stylized — BONES
Terrain MaterialColors terbaca di [BONES 26:49]:
| Material | Nilai |
|---|---|
| Grass | [55, 190, 168] |
| Sand | [170, 162, 152] (diturunkan saturasinya/lebih kalem karena terlalu terang, 26:33–26:53) |
| Ground | [140, 130, 104] (terlihat) |
| LeafyGrass | [106, 134, 64] (terlihat) |
| Mud | [121, 112, 98] (terlihat) |
| Rock | [170, 171, 175] (terlihat) |

## Mencat material
3. Paint dengan Brush Size kecil dan spam-click, tidak perlu rapi ("imperfection on purpose is perfection") — [RKGAM3ZS 05:41].
   - Setting terbaca: Paint, Shape Sphere, Brush Size 1, Pivot Center, Snapping Off, Plane Lock Off.
   - Urutan yang dipakai RKGAM3ZS:
     - Rock di area sisi bukit yang kelihatan seperti "dirt" — 05:41;
     - Ground di antara dan sedikit di atas batu; jangan tutup semua, biarkan variasi warna — 06:30;
     - hanya sisi yang terlihat yang dikerjakan — 06:58;
     - bintik-bintik LeafyGrass di atas Grass untuk tekstur — 07:14;
     - Mud di bagian atas, spam — 07:34.
4. Batu "keluar dari tanah": Sculpt dengan material Rock, size kecil (angka tidak terbaca), tahan sebentar, lalu haluskan lagi dengan Sculpt — [RKGAM3ZS 07:44]. Setelah itu Add Grass untuk menambal beberapa titik — [RKGAM3ZS 07:56].
   - Prinsip yang sama di BONES: Sculpt di area bermaterial lain akan menonjolkan material yang dipilih di menu Sculpt — [BONES 11:13–11:35].
5. Paint juga dipakai untuk merapikan tepi — [BONES 11:35–12:11].

## Material per fungsi
6. - Sisi bukit Basalt "agar tampak natural" — [SmartyRBX 02:42].
   - Jalan setapak (trail) Ground — [SmartyRBX 03:09].
   - Sandstone lalu Sand di sekitar bukit untuk "whole new biome" — [SmartyRBX 03:46].
   - Grass di atas, Rock di lereng curam, Sand di tepi air dangkal — [BONES 08:18].
   - LeafyGrass (tooltip "Leafy Grass" di palet) untuk area tanpa bilah rumput 3D, untuk variasi, dan agar bilah rumput tidak menembus part — [SmartyRBX 01:35].
   - Jalan setapak stylized: Paint dengan material terrain custom (MaterialVariant), beri tikungan/cabang kecil "but not too many" — [BONES 13:29–14:15].

## Tekstur sendiri dengan MaterialVariant
7. Buat MaterialVariant:
   - Isi `BaseMaterial` dengan material terrain yang mau diganti, misalnya Grass (BONES: mis. dirt untuk jalan).
   - Isi ColorMap, NormalMap, RoughnessMap (di SmartyRBX terisi otomatis rbxassetid dari Material Generator).
   - `MaterialPattern` Organic.
   - `StudsPerTile` 10 — [SmartyRBX 05:39]; atau 15 — [BONES 13:48].
8. Aktifkan lewat MaterialService → Material Overrides: pilih variant di dropdown material terrain tersebut — [SmartyRBX 05:26], [BONES 13:29].
9. Untuk material lain: duplikat variant (Ctrl+D), ganti BaseMaterial (LeafyGrass, Ground), lalu set override masing-masing — [SmartyRBX 05:39–06:40].
10. Contoh susunan folder BONES: MaterialService → folder "BONES TEXTURE" berisi Grass, Grass2, Ground, Road, Roof2, Wood. MaterialVariant "Grass": BaseMaterial Grass, MaterialPattern Organic, StudsPerTile 15 — [BONES 13:48]. Tekstur PBR diimpor sendiri.

## Material Generator (cartoony cepat)
Sumber: SmartyRBX (fitur beta saat video dibuat, 2023).
11. Buka HOME → Material Generator. Kalau tidak ada: FILE → Beta Features → aktifkan Material Generator, lalu restart Studio — [SmartyRBX 04:32].
12. Pilih part, ketik prompt, Generate — [SmartyRBX 04:50]. Prompt: "simple smooth cartoon grass shaded".
13. Pilih hasil, atur Base Material = Grass, klik Save & Apply Variant — [SmartyRBX 05:09].
    - Panel berisi: Studs Per Tile (slider, angka tidak terbaca), Pattern [ ] Organic, Name "SimpleS…", Base Material.
    - Pattern Organic "smooths out different textures and blends them"; untuk tile kemungkinan tidak dipakai — [SmartyRBX 05:19].
14. MaterialService → Material Overrides: Grass → SimpleSmooth… — [SmartyRBX 05:26].
15. Duplikat variant (Ctrl+D), BaseMaterial diganti LeafyGrass, override LeafyGrass diset ke variant itu. Properti variant: BaseMaterial Grass, ColorMap/NormalMap/RoughnessMap rbxassetid (terisi otomatis), MaterialPattern Organic, StudsPerTile 10 — [SmartyRBX 05:39].
16. Prompt "simple smooth cartoon mud shaded", Organic, Base Material Mud, override Mud; duplikat untuk Ground — [SmartyRBX 05:59].
17. Prompt "simple smooth cartoon rock shaded", Base Material Basalt, override Basalt — [SmartyRBX 06:40].

Hasil SmartyRBX: padang rumput hijau terang bergaya cartoony, jalan tanah Ground/Mud bertekstur cartoon, bukit batu Basalt bertekstur batu kartun pecah-pecah, tebing Sandstone di latar.

## Cek palet
18. Opsional: cek palet scene dengan palette maker berbasis gambar ("Image picker"). Palet BONES: kuning pasir, abu, teal, cokelat, hijau; kesimpulan: kuning terlalu terang, lalu diperbaiki di MaterialColors (Sand) — [BONES 25:25–25:32, 26:33–26:53].
19. Warna daun pohon disamakan dengan rumput ("good sense of color gradient") — [BONES 16:08–16:31].

## Varian antar sumber
| Hal | Sumber A | Sumber B |
|---|---|---|
| Arah MaterialColors | Semua digelapkan untuk realistic [RKGAM3ZS 04:36] | Grass dicerahkan, Basalt diterangkan [SmartyRBX 02:58, 04:10] |
| LeafyGrass | Diberi variasi oranye [113, 104, 39] [RKGAM3ZS 05:38] | Disamakan dengan Grass [87, 143, 42] [SmartyRBX 04:10] |
| StudsPerTile MaterialVariant | 10 [SmartyRBX 05:41] | 15 [BONES 13:48] |
| Sumber tekstur | AI Material Generator [SmartyRBX] | Tekstur PBR impor sendiri, folder "BONES TEXTURE" [BONES] |

## Tidak terbaca / tidak pasti
- Nilai warna di color picker SmartyRBX 04:24 kabur (Red 110, Green/Blue tidak pasti); nilai akhir di daftar MaterialColors terbaca [87, 143, 42].
- Nilai Studs Per Tile di panel Material Generator hanya slider (tidak terbaca); di Properties MaterialVariant grass terbaca 10.
- Ukuran brush Paint Ground/LeafyGrass/Mud dan Sculpt Rock di RKGAM3ZS tidak terbaca.

## Sumber
- *Terrain - Material dan Warna Terrain*
- *Make Your Terrain Better - RKGAM3ZS*
- *Easiest Guide Amazing Terrain - SmartyRBX*
- *Environmental Art Building Tutorial - BONES*
- *Why Not Roblox Terrain - HollyHollers*
