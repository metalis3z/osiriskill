---
name: building
description: "Membangun map di Roblox Studio: terrain (Terrain Editor, bukit, gunung, lembah), material dan warna terrain (MaterialColors, Paint, MaterialVariant, Material Generator), tebing batu dan sungai stylized, terrain realistic dari mesh PBR, terrain Part gaya Deathrun, penempatan batu, pohon, tanaman, decal dan prop, serta menyusun bangunan dan interior (ruangan, dekorasi, furnitur). Pakai saat user minta membuat, menata, atau memperbaiki building, map, terrain, rumah, ruangan, atau interior. JANGAN pakai untuk setting Lighting, Atmosphere, Sky, lampu, efek cahaya atau cuaca (itu skill lighting), modeling mesh di Blender (skill mesh), atau UI/GUI (skill ui)."
---

# Skill Building

Skill ini memandu membangun map di Roblox Studio: membentuk terrain, memberi material dan warna, menaruh batu/pohon/tanaman/prop, serta menyusun bangunan dan interior. Semua langkah dan nilai berasal dari catatan 8 video tutorial YouTube tentang terrain dan building; detail lengkap ada di folder `references\`.

## Bidang skill ini
- Membentuk terrain voxel dengan Terrain Editor: bukit, gunung, tebing, lembah sungai, dasar sungai, tangga terrain.
- Blockout Part/wedge lalu mengubahnya menjadi terrain dengan plugin Part to Terrain.
- Material dan warna terrain: `Decoration`, `Terrain.MaterialColors`, Paint, Sculpt material, MaterialVariant, MaterialService override, Material Generator.
- Air terrain sebagai bagian map (properti Water* terrain, partikel cipratan di sungai).
- Terrain realistic dari MeshPart/Part PBR (SurfaceAppearance, flexicolor), biome hutan/salju/gurun, setting performa mesh (RenderFidelity, CanCollide).
- Terrain dari Part gaya Deathrun (Build v4, F3X, ResizeAlign, GapFill, perbaikan z-fighting).
- Penempatan batu, pohon, tanaman, decal, dan prop; memecah sightline.
- Bangunan dan interior: greyboxing rumah/jembatan, asset repository, menata rak/peti/prop, variasi material, detail lantai dan plafon.
- Meletakkan model lampu/props sebagai objek.

## Bukan bidang skill ini
| Permintaan | Skill yang benar |
|---|---|
| Lighting service, ClockTime/waktu hari, Atmosphere, Sky/skybox, ColorCorrection, Bloom, SunRays, DepthOfField, lampu, PointLight, SurfaceLight, efek cahaya, bayangan, kabut, cuaca | `lighting` |
| Modeling/edit mesh di Blender, decimate, UV, export FBX | `mesh` |
| UI, GUI, HUD | `ui` |
| VFX: partikel efek, slash, aura, hit/impact, projectile, beam efek | `vfx` |

Aturan:
- Satu tugas = satu skill. Jangan memuat atau mengerjakan bidang skill lain hanya karena terkait. Aturan ini hanya untuk skill osiriskill; skill resmi Roblox Studio (`rbx-*`) tetap boleh dipakai.
- Skill lain dimuat HANYA bila user secara eksplisit meminta bidang itu juga dalam permintaannya (contoh: "buat rumah + interior + lighting" → building lalu lighting).
- Meletakkan model lampu/props sebagai objek = building; mengatur cahayanya (Light object, nilai Brightness/Range, Lighting service) = lighting.
- Isi lighting yang muncul di catatan Terrain & Building (ClockTime, Atmosphere, skybox, ColorCorrection, Bloom, SunRays, DepthOfField, SurfaceLight, setting Studio Editor Quality/Direct3D11) milik skill `lighting`; nilainya tidak ditulis di skill ini.

## Pilih jalur
| Mau membuat X | Baca |
|---|---|
| Bukit/gunung dengan Terrain Editor (Cara A tumpuk cylinder + Sculpt, Cara B cylinder + Erode) | `references/terrain-bentuk-dasar.md` |
| Blockout Part lalu jadikan terrain (plugin Part to Terrain, Cara C) | `references/terrain-bentuk-dasar.md` |
| Warna terrain (MaterialColors), Paint, tekstur custom MaterialVariant / Material Generator | `references/terrain-material-warna.md` |
| Lembah sungai dengan tebing, batu, partikel air (stylized) | `references/tebing-sungai-stylized.md` |
| Terrain realistic dari mesh PBR, biome hutan/salju/gurun, performa mesh vs terrain | `references/terrain-mesh-pbr.md` |
| Tanah berumput menggantung dari Part (gaya Deathrun), z-fighting | `references/terrain-part-deathrun.md` |
| Menaruh batu, pohon, tanaman, decal, prop, sightline | `references/penempatan-detail-prop.md` |
| Rumah, ruangan, interior, gudang, rak/peti, lantai/plafon, greyboxing bangunan/jembatan | `references/interior-bangunan.md` |

| Style | Reference | Sumber (catatan) |
|---|---|---|
| Cartoony (Terrain Roblox + Material Generator) | `terrain-bentuk-dasar.md` (Cara B), `terrain-material-warna.md` (preset cerah + Material Generator) | Easiest Guide Amazing Terrain - SmartyRBX |
| Realistic Terrain Roblox (palet gelap) | `terrain-bentuk-dasar.md` (Cara A), `terrain-material-warna.md` (preset gelap) | Make Your Terrain Better - RKGAM3ZS |
| Realistic mesh PBR | `terrain-mesh-pbr.md`, `penempatan-detail-prop.md` | Realistic Terrain Mesh - HollyHollers; Why Not Roblox Terrain - HollyHollers; Terrain AAA 2025 - OKI |
| Stylized (terrain + mesh stylized) | `tebing-sungai-stylized.md`, `terrain-bentuk-dasar.md` (Cara C), `terrain-material-warna.md` (preset stylized), `penempatan-detail-prop.md` | Environmental Art Building Tutorial - BONES |
| Part-based Deathrun | `terrain-part-deathrun.md` | Advanced Terrain Deathrun - Griffswagger |
| Interior realistic (tanpa terrain) | `interior-bangunan.md`, `penempatan-detail-prop.md` | 5 Building Tips - Ice Guy |

Kalau user tidak menyebut style dan pilihannya menentukan hasil, tanyakan di pertanyaan awal; kalau tidak sempat ditanyakan, pilih style yang paling cocok dengan permintaan dan sebut di laporan akhir. Jangan mencampur nilai antar preset.

## Alur kerja umum
Urutan dari catatan: referensi & aset → blockout/bentuk dasar → material/warna → detail (batu, air) → penempatan prop/tanaman/sightline → cek performa. Varian urutan: BONES blockout → terrain → batu → air → detail; Holly-Mesh dari yang terdekat ke terjauh (02:44).

### 1. Referensi dan aset
- Kumpulkan referensi; bedakan form reference (bentuk) dan style reference (gaya); taruh gambar referensi sebagai part — BONES 00:42.
- Simpan sedikit aset yang bisa dipakai ulang di folder/"asset repository" (baseplate terpisah); jangan spam aset acak — IceGuy 00:30, 01:31; BONES 01:20.
- Rencanakan logika: "where does the water come from?", tebing sebagai facade — BONES 05:39–08:13. Untuk biome realistic tentukan jenis biome dulu — OKI 00:28–02:00.

### 2. Blockout / bentuk dasar
- Setting brush semua sumber: Pivot Center, Plane Lock Off, Ignore Parts dicentang, Ignore Water tidak — RKGAM3ZS 01:33, SmartyRBX 00:45, BONES 10:13.
- Cara A: Draw Add Cylinder (R6–R11), tutup celah Sculpt Add Sphere Size 6 Strength 1, turunkan tonjolan Sculpt Subtract Size 10 Strength 0.61 — RKGAM3ZS 01:33–03:46.
- Cara B: Add Cylinder Base Size 54, Erode Base Size 47 Strength 1, Flatten (angka tidak terbaca) — SmartyRBX 03:23–03:36, 01:24.
- Cara C: blockout Part + wedge double slope, melengkung, cliffside layer; plugin Part to Terrain (tidak bekerja untuk union dan corner wedge); Grass atas, Rock lereng curam, Sand tepi sungai — BONES 04:34–08:18.
- Normalization: Sculpt Subtract Sphere Size 10 Strength 1; beri lip tebing; Smooth butuh terrain cukup tebal — BONES 09:57–10:23, 03:20.
- Part Deathrun: tinggi 8 studs Slate, rumput 1 stud Grass [164, 189, 71], Rotate 30 Pivot LOCAL, Move 0.5 — Griffswagger 00:44–03:40.
- Greyboxing bangunan/jembatan dengan blok Part abu — BONES 16:52.

### 3. Material dan warna
- Rumput 3D: Terrain → `Decoration` — SmartyRBX 01:50, RKGAM3ZS 00:24.
- `Terrain.MaterialColors`, pilih SATU preset:
  - Realistic gelap — RKGAM3ZS 05:38: Grass [79, 90, 44], Ground [91, 84, 67], LeafyGrass [113, 104, 39], Mud [67, 58, 50], Rock [61, 62, 63].
  - Cartoony — SmartyRBX 02:58, 04:10: Grass dan LeafyGrass [87, 143, 42], Basalt [217, 214, 214].
  - Stylized — BONES 26:49: Grass [55, 190, 168], Sand [170, 162, 152].
- Paint Brush Size 1, spam-click, "imperfection on purpose is perfection": Rock → Ground → bintik LeafyGrass → Mud — RKGAM3ZS 05:41–07:34.
- MaterialVariant: BaseMaterial, ColorMap/NormalMap/RoughnessMap, MaterialPattern Organic, StudsPerTile 10 (SmartyRBX 05:39) atau 15 (BONES 13:48); aktifkan di MaterialService → Material Overrides.
- Mesh PBR: `SurfaceAppearance` di MeshPart (ColorMap, NormalMap, RoughnessMap, MetalnessMap); tekstur flexicolor diwarnai lewat `Color` — Holly-Mesh 01:24–03:40.
- Interior: ganti sebagian material yang berulang lewat Material Manager — IceGuy 03:01.

### 4. Detail
- Batu besar dulu lalu detail kecil; 1 batu = 4 sisi → 4 variasi rotasi; layering + gradient; jangan duplikat berdekatan — BONES 17:52–20:44.
- Variasi tekstur dan rotasi wajib — Holly-Mesh 04:13.
- Air stylized: partikel "[FREE] Stylized Water Particles" (LilacBrush), splash saja; `Terrain.WaterWaveSize` 0 — BONES 23:43–24:39.
- Transisi: moss mesh, tanah "meluber", kerikil, grime decal — Holly-Mesh 05:24–08:42.
- Z-fighting Part: Size Y 1.001, 1.002, …, biasanya sampai 1.005 — Griffswagger 05:45–06:58.

### 5. Penempatan prop, tanaman, sightline
- Tanaman: rumput di celah → grup besar → grup kecil; manual satu per satu — Holly-Mesh 08:52–10:01.
- Pohon berdampingan: rescale atau putar 90° atau lebih — BONES 30:47; tidak berbaris rapi/berjarak sama, "diversity" — OKI 00:51, 02:24.
- Prop: "slightly tweak the rotation and scale"; rak jangan kosong; detail "make sense" — IceGuy 00:58–01:29, BONES 26:58.
- Sudut dan percabangan jalan = tempat paling aman untuk detail — BONES 28:01.
- Decal untuk memecah material, jangan di-spam — IceGuy 04:38, OKI 02:59.
- Pecah sightline dengan dinding/tumpukan crate — IceGuy 03:43.

### 6. Cek performa
- Jangan detailkan area yang tidak terlihat — OKI 03:32; RKGAM3ZS 06:58.
- MeshPart: `RenderFidelity` Performance; `CanCollide` off untuk mesh yang tidak diinjak — Holly-WhyNot 06:53–08:33.
- Mesh bertekstur yang di-upsize "not great for performance" — Holly-Mesh 06:38.
- Kurangi tanaman kecil untuk game sungguhan karena lag — BONES 32:24.
- Klaim performa mesh vs terrain adalah pendapat kreator (tanpa benchmark); lihat tabel varian di `terrain-mesh-pbr.md`.

## Eksekusi di Roblox Studio
- Kerjakan lewat Roblox Studio MCP. Panggil `list_roblox_studios` untuk memilih instance Studio yang benar (lihat `name`, `mode`, `placeId`). Tool lain dimuat lewat ToolSearch dengan kata kunci "Roblox". Ikuti instruksi server MCP itu (mis. memanggil `list_roblox_skills` sebelum tugas Roblox).
- Tidak perlu minta konfirmasi lagi sebelum mengubah game: permintaan user (dan jawabannya atas pertanyaan di awal, bila ada) sudah jadi izin. Sebut di laporan akhir instance dan apa yang dibuat/diubah. Tetap tanya dulu sebelum menghapus objek atau script yang sudah ada.
- Setelah membangun, ambil screenshot (`screen_capture`) untuk mengecek hasil terhadap checklist di bawah.
- Plugin dari catatan (Part to Terrain, Build v4, F3X, ResizeAlign, GapFill, Material Generator) adalah alat yang dipakai manual di video. Jangan menganggap ada fungsi API untuk plugin itu, dan jangan menyebut fungsi API yang tidak ada di catatan sebagai fakta. Kalau sebuah langkah butuh plugin yang tidak bisa dijalankan lewat MCP, beri tahu user.
- Pack Toolbox: cek dulu apakah berisi script — RKGAM3ZS 08:10.

## Checklist selesai
- [ ] Tidak ada batu, tanaman, atau pohon yang melayang ("no floating foliage") — Holly-Mesh 07:21, 18:05; OKI 00:57.
- [ ] Tidak ada duplikat berdekatan; pohon tidak berbaris rapi/berjarak sama; pohon berdampingan di-rescale/diputar ≥90° — BONES 19:14, 30:47; OKI 02:24, 05:00 ("The same trees???", "gap", "Floating???").
- [ ] Variasi tekstur dan rotasi batu ada — Holly-Mesh 04:13.
- [ ] Part Deathrun: tidak ada z-fighting (Size Y 1.001–1.005 untuk part bersinggungan) dan celah sudah ditutup (ResizeAlign, GapFill, stretch part) — Griffswagger 03:51–06:58.
- [ ] Part to Terrain: tidak memakai union atau corner wedge — BONES 05:17, 07:29.
- [ ] Permukaan terrain tidak lurus/kaku (normalization); dilihat dari sudut pandang pemain (rendah); rig cukup ruang berjalan — BONES 09:57, 14:15–15:46, 06:46.
- [ ] Pemain tidak melihat "outside world": tebing jadi facade, terrain luar dibentuk bukit kasar, pohon di luar peta — BONES 05:39, 15:22, 28:16.
- [ ] Sightline ruangan/lorong sudah dipecah — IceGuy 03:43.
- [ ] Palet satu: MaterialColors dari satu preset; warna daun selaras dengan rumput; tidak ada warna terlalu terang (cek palette maker opsional) — BONES 16:08, 25:25; RKGAM3ZS 04:36.
- [ ] Decal tidak di-spam; rak tidak kosong; prop tidak seragam — OKI 02:59; IceGuy 01:15, 00:58.
- [ ] Air stylized dengan partikel: WaterWaveSize 0, splash tidak berlebihan — BONES 23:43–25:02.
- [ ] Performa: area tak terlihat tidak didetailkan; RenderFidelity Performance dan CanCollide off pada mesh yang tidak diinjak; tidak spam aset; tanaman kecil dikurangi untuk game sungguhan — OKI 03:32; Holly-WhyNot 06:53–08:33; IceGuy 01:31; BONES 32:24.
- [ ] Screenshot hasil sudah dicek; lighting tidak disentuh kecuali user memintanya (skill `lighting`).

## Sumber
Kode sumber yang dipakai di skill ini dan di `references\`:
| Kode | Catatan |
|---|---|
| SmartyRBX | Easiest Guide Amazing Terrain - SmartyRBX |
| RKGAM3ZS | Make Your Terrain Better - RKGAM3ZS |
| Holly-Mesh | Realistic Terrain Mesh - HollyHollers |
| Holly-WhyNot | Why Not Roblox Terrain - HollyHollers |
| OKI | Terrain AAA 2025 - OKI |
| BONES | Environmental Art Building Tutorial - BONES |
| Griffswagger | Advanced Terrain Deathrun - Griffswagger |
| IceGuy | 5 Building Tips - Ice Guy |

Index:
- *00 Index Terrain & Building*

Catatan topik:
- *Terrain - Bentuk Dasar dengan Terrain Editor*
- *Terrain - Material dan Warna Terrain*
- *Terrain - Tebing Batu dan Sungai Stylized*
- *Terrain - Terrain Realistic dari Mesh PBR*
- *Terrain - Terrain Part Gaya Deathrun*
- *Terrain - Penempatan Detail, Batu, Pohon, Prop*

Catatan sumber:
- *Easiest Guide Amazing Terrain - SmartyRBX*
- *Make Your Terrain Better - RKGAM3ZS*
- *Realistic Terrain Mesh - HollyHollers*
- *Why Not Roblox Terrain - HollyHollers*
- *Terrain AAA 2025 - OKI*
- *Environmental Art Building Tutorial - BONES*
- *Advanced Terrain Deathrun - Griffswagger*
- *5 Building Tips - Ice Guy*

