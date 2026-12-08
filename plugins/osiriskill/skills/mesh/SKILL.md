---
name: mesh
description: "Modeling mesh 3D di Blender untuk Roblox: navigasi, mode dan shortcut Blender, aset low-poly untuk map (pohon, rumah, bunga), texture palet warna dan UV, cek normal dan export FBX lalu import ke Roblox Studio (Bulk Import), Decimate untuk mengurangi poly count, topologi bersih dan retopologi, subdivision modeling (double subdiv, hard surface). Pakai saat user minta membuat, memperbaiki, mewarnai, atau meringankan model/mesh di Blender, atau memasukkan mesh Blender ke Studio. JANGAN pakai untuk menata map, terrain, bangunan, interior, atau menempatkan prop di Studio (skill building), lighting (skill lighting), atau UI (skill ui)."
---

# Skill Mesh

Membuat dan memperbaiki mesh 3D di Blender untuk Roblox, dari primitive sampai mesh ter-import di Roblox Studio lewat Bulk Import. Semua langkah dan nilai berasal dari 8 video tutorial yang dirangkum menjadi catatan; nilai yang tidak terbaca ditulis "tidak terbaca"/"tidak pasti", jangan ditebak.

## Bidang skill ini
- Navigasi, mode (Object/Edit), dan shortcut dasar Blender.
- Modeling aset low-poly untuk map: pohon pinus, pohon berdaun gumpal, rumah dengan garasi, bunga (modelnya saja, di Blender).
- Shading low-poly (Shade Auto Smooth / Smooth by Angle, Mark Sharp).
- Texture dengan satu gambar palet warna: Material Image Texture + UV Project From View.
- Cek normal (Face Orientation, Recalculate Outside), export FBX, import ke Roblox Studio lewat Asset Manager > Bulk Import sampai aset muncul di Asset Manager.
- Menurunkan poly count dengan Decimate (Collapse, Un-Subdivide).
- Menilai dan merapikan topologi, retopologi grid quad.
- Subdivision modeling: Double Subdiv Method, support loop, finishing hard surface (bevel + Subdivision).

## Bukan bidang skill ini
| Permintaan | Skill yang benar |
|---|---|
| Menata map, terrain, bangunan, interior, menempatkan prop/model di Studio | `building` |
| Lighting | `lighting` |
| UI | `ui` |
| VFX di Studio: partikel, beam, slash, aura, hit/impact | `vfx` |

Satu tugas = satu skill. Skill lain dimuat HANYA bila user secara eksplisit meminta bidang itu juga. Aturan ini hanya untuk skill osiriskill; skill resmi Roblox Studio (`rbx-*`) tetap boleh dipakai. Membuat model rumah/pohon di Blender = mesh; menyusun rumah dari Part atau menaruh model di map = building.

## Pilih jalur
| Mau | Baca |
|---|---|
| Baru buka Blender, perlu navigasi, mode, dan shortcut inti | `references/dasar-shortcut-blender.md` |
| Membuat pohon, rumah, bunga low-poly untuk map | `references/modeling-lowpoly-aset-map.md` |
| Mewarnai mesh dengan palet warna (material + UV) | `references/texture-palet-uv.md` |
| Memeriksa normal dan memasukkan mesh ke Roblox Studio (FBX, Bulk Import) | `references/normal-export-roblox.md` |
| Mesh terlalu berat, ingin face berkurang cepat | `references/decimate.md` |
| Topologi berantakan, perlu dirapikan atau dibangun ulang | `references/topologi-retopologi.md` |
| Bentuk halus/organik atau hard surface dengan Subdivision | `references/subdivision-modeling.md` |

Baca file reference yang cocok sebelum mengerjakan. Tiap reference berisi langkah lengkap, nilai dan timestamp video.

### Style
| Style | Inti metode | Sumber + timestamp | Reference |
|---|---|---|---|
| Low-poly flat / Auto Smooth | Primitive vertex sedikit (Cylinder 8 atau 10, Circle 12), extrude/scale, Shade Auto Smooth; hindari micro bevel | RoBuilder 2025 6:25–8:00; RoBuilder 2024 1:10–6:00; SmartyRBX 10:09–16:20 | `modeling-lowpoly-aset-map.md` A, A2, C, D |
| Low-poly stylized gumpal | Ico Sphere digabung (Ctrl+J), Remesh Voxel 0.682 m, Triangulate, warna dari palet | SmartyRBX 17:58–22:55, 24:30–29:46 | `modeling-lowpoly-aset-map.md` B, `texture-palet-uv.md` |
| Stylized organik halus (double subdiv) | Subdiv Simple + Subdiv Catmull-Clark (Viewport 1 / Render 2), Mirror Bisect X di atasnya, On Cage, lalu sculpt | Blender Secrets 0:00–0:42 | `subdivision-modeling.md` A |
| Cartoony karakter (topologi) | Aturan quad, edge flow, pole di area datar, support loop | SouthernShotty 0:52–8:55 | `topologi-retopologi.md` A–B, `subdivision-modeling.md` B |
| Hard surface SubD | Retopologi grid quad, bevel Segments 2 Profile Shape 1, Subdivision Catmull-Clark level 2 | Thomas Colin 0:00–4:40 | `topologi-retopologi.md` C, `subdivision-modeling.md` C |
| Realistic high-poly → Decimate | Decimate Collapse Ratio 0.5, atau Un-Subdivide Iterations 6 | Karon 0:23–1:12; Quick Tech Tips 0:02–0:11 | `decimate.md` |

Tiap style di atas adalah metode terpisah dari video berbeda; jangan dicampur kecuali user minta.

## Alur kerja umum
Urutan yang tergambar dari video: **Dasar → Modeling low-poly → (Topologi bila perlu) → Texture → Normal dan Export**.

1. **Dasar** (`dasar-shortcut-blender.md`)
   - Tab = Object/Edit Mode; 1/2/3 = vertex/edge/face; A pilih semua.
   - Shift+A > Mesh, lalu atur jumlah vertex di panel operator kiri bawah sebelum klik di tempat lain.
   - G/S/R + sumbu (R Z, S Z, E Z); angka untuk nilai persis (R X 180).
   - Tombol inti: E extrude, S scale, R rotate, Ctrl+B bevel, Ctrl+R loop cut, Alt+E menu extrude.
2. **Modeling low-poly** (`modeling-lowpoly-aset-map.md`)
   - Batang: Cylinder Vertices 8 (RoBuilder 2025) atau 10 (SmartyRBX), Radius 1 m, Depth 2 m.
   - Daun pinus: Circle Vertices 12, Fill Type Nothing, E Z, S, Ctrl+R, Shift+D bertingkat, R Z.
   - Daun gumpal: Ico Sphere (Subdivisions 2 atau 1, tidak pasti), O proportional editing, Ctrl+J, Remesh **Voxel** Voxel Size **0.682 m** Adaptivity 0 m, Triangulate (Shortest Diagonal, Beauty, Minimum Vertices 4), M merge vertex janggal.
   - Cabang samping: Shift+D ring edge lalu E (jangan extrude langsung dari samping); hapus face ujung (X > Only Faces).
   - Shading: Shade Auto Smooth (default 30°; Smooth by Angle terlihat 29.2° daun, 31.6° batang) atau Shade Smooth + Ctrl+E > Mark Sharp; hindari micro bevel; "super low poly" boleh tanpa smoothing.
3. **Topologi bila perlu** (`topologi-retopologi.md`, `subdivision-modeling.md`)
   - Mayoritas quad, n-gon hanya di permukaan datar, pole di area datar.
   - Tool: Ctrl+R, G G, M, X > Dissolve, Ctrl+X > Limited Dissolve, K (Shift midpoint, A kunci sumbu), Grid Fill Span 3 Offset 0, Ctrl+E > Bridge Edge Loops, F / add-on F2, LoopTools Circle/Space.
4. **Texture** (`texture-palet-uv.md`)
   - Apply semua modifier, Ctrl+J join.
   - Workspace UV Editing; Material > New > Base Color > Image Texture > Open `Color_palette_2.png` (Linear, Flat, Repeat, Single Image, sRGB).
   - Material Preview; pilih bagian, U > Project From View, UV diperkecil sangat kecil di satu kotak warna; Ctrl+I untuk bagian lain.
5. **Normal dan Export** (`normal-export-roblox.md`)
   - Viewport Overlays > Face Orientation; Edit Mode, A, Alt+N > Recalculate Outside; bagian yang masih merah diperbaiki terpisah.
   - File > Export > FBX: Limit to Selected Objects on, Scale 1.00, Apply Scalings All Local, -Z Forward, Y Up, Apply Unit on, Use Space Transform on, Path Mode Auto, Batch Mode Off.
   - Studio: File > Publish dulu; View > Asset Manager > Bulk Import; Mesh Import Options: Rescale if too large on, Reverse inward-pointing mesh normals on, Import file as single mesh off; Apply.

Bila mesh terlalu berat (hasil sculpt/scan), sisipkan **Decimate** (`decimate.md`) sebelum export: Collapse Ratio 0.5 (801,121 → 400,347 faces) atau Un-Subdivide Iterations 6 (15680 → 252 faces); jangan terlalu rendah ("seperti game PS1"); cek wireframe; Apply lewat dropdown header modifier.

## Eksekusi di Blender dan Studio
- Kerjakan di Blender lewat **Blender MCP**: mulai dengan `get_addon_status` dan `get_scene_info`; jalankan langkah lewat `execute_blender_code` (bpy); pakai `look` untuk melihat hasil setelah tiap tahap penting (bentuk, Face Orientation, wireframe, Material Preview).
- Terjemahkan langkah dari reference ke bpy apa adanya: jumlah vertex, nilai modifier, dan setting export diambil dari reference, bukan dikarang.
- Import ke Studio lewat **Roblox Studio MCP** hanya bila perlu. Tidak perlu konfirmasi lagi sebelum import (permintaan user sudah jadi izin); sebut di laporan akhir. Berhenti saat aset sudah ter-import; menempatkan di map = skill `building`.
- Fakta API Roblox/Blender: ikuti catatan. Kalau catatan tidak mencakup, cek docs resmi (skill Studio `rbx-docs-search` atau create.roblox.com/docs), jangan dari ingatan; kalau tetap tidak pasti, pilih yang aman dan laporkan di akhir.

## Checklist selesai
- [ ] Normal benar: Face Orientation tanpa bagian merah; sudah Alt+N > Recalculate Outside, bagian merah sisa diperbaiki terpisah (wajib setelah extrude dari edge).
- [ ] Face sesedikit mungkin: primitive vertex rendah, face ujung/bawah yang tak perlu dihapus (X > Only Faces), tanpa micro bevel.
- [ ] Topologi: mayoritas quad, spasi merata, n-gon hanya di permukaan datar, pole tidak di area tekuk, tidak ada geometri tersembunyi.
- [ ] Remesh memakai Voxel (bukan Sharp dkk. yang merusak normal); vertex janggal sudah di-merge (M).
- [ ] Decimate (bila dipakai): dicek di wireframe, tidak terlalu rendah, sudah Apply.
- [ ] Shading sesuai style: Shade Auto Smooth / Smooth by Angle, atau Shade Smooth + Mark Sharp, atau tanpa smoothing untuk super low poly.
- [ ] Bila bertekstur: semua modifier di-apply, bagian di-join (Ctrl+J), UV di kotak warna yang benar, dicek di Material Preview tanpa wireframe.
- [ ] Export FBX: objek terpilih, Limit to Selected Objects on, Scale 1.00, Apply Scalings All Local, -Z Forward, Y Up.
- [ ] Studio: place sudah di-Publish; Bulk Import dengan Rescale if too large on, Reverse inward-pointing mesh normals on, Import file as single mesh off (kecuali ingin satu mesh); aset muncul di Asset Manager.

## Sumber
Index:
- *00 Index Mesh Blender*

Catatan topik:
- *Mesh - Dasar dan Shortcut Blender*
- *Mesh - Modeling Low-poly Aset Map*
- *Mesh - Texture Palet Warna dan UV*
- *Mesh - Normal dan Export ke Roblox*
- *Mesh - Mengurangi Poly Count (Decimate)*
- *Mesh - Topologi Bersih dan Retopologi*
- *Mesh - Subdivision Modeling*

Catatan sumber (video):
- *Blender Is Easier Then You Think - RoBuilder* (RoBuilder 2024, https://youtu.be/QTnBCUqyUX0)
- *Absolute Beginner Basics Blender 2025 - RoBuilder* (RoBuilder 2025, https://youtu.be/peSv5IT5Ve4)
- *Ultimate Blender Modeling Guide for Noobs - SmartyRBX* (SmartyRBX, https://youtu.be/W337AL7n3dc)
- *Double Subdiv Method - Blender Secrets* (Blender Secrets, https://youtu.be/13UN1Lju5Hs)
- *Beginners Guide to Topology - SouthernShotty* (SouthernShotty, https://youtu.be/HUjpeqpd53A)
- *Fastest Way to Fix Bad Topology - Thomas Colin 3D* (Thomas Colin, https://youtu.be/8TEhnCSM1g4)
- *Decimate Mesh To Lower Poly Count - Quick Tech Tips* (Quick Tech Tips, https://youtu.be/GrD71-wXrIA)
- *How to Decimate a Mesh - Karon* (Karon, https://youtu.be/OcVwRm_cuaA)

