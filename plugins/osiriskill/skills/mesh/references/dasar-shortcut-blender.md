# Dasar dan Shortcut Blender

Disusun dari catatan: *Mesh - Dasar dan Shortcut Blender* + catatan Sumber di bawah.

## Daftar isi
1. Kapan dipakai
2. Video sumber
3. Persiapan dan antarmuka (SmartyRBX)
4. Navigasi viewport
5. Mode dan seleksi
6. Spawn primitive (Shift+A)
7. Transform dan kunci sumbu
8. Tombol inti modeling (E, S, R, Ctrl+B, Alt+E, Ctrl+R)
9. Shortcut lain
10. Varian antar sumber
11. Tidak terbaca / tidak jelas
## 1. Kapan dipakai
Sebelum membuat aset apa pun: navigasi viewport, mode, dan set shortcut kecil yang menurut tiga video pemula sudah cukup untuk membuat aset starter map Roblox. Resep aset ada di `modeling-lowpoly-aset-map.md`. Shortcut perapian topologi (Knife, Merge, Dissolve, Grid Fill, Bridge) ada di `topologi-retopologi.md`.

## 2. Video sumber
| Alias | Catatan sumber | Link | Versi Blender |
|---|---|---|---|
| RoBuilder 2024 | Blender Is Easier Then You Think - RoBuilder | https://youtu.be/QTnBCUqyUX0 (6:52, upload 2024-11-10) | 4.0 |
| RoBuilder 2025 | Absolute Beginner Basics Blender 2025 - RoBuilder | https://youtu.be/peSv5IT5Ve4 (8:27, upload 2025-08-13) | 4.3.2 |
| SmartyRBX | Ultimate Blender Modeling Guide for Noobs - SmartyRBX | https://youtu.be/W337AL7n3dc (34:20, upload 2025-01-12) | 4.3.0 (macOS) |

Add-on: tidak ada di ketiga video.

## 3. Persiapan dan antarmuka (SmartyRBX)
| Waktu | Langkah |
|---|---|
| 1:36–2:45 | Download dari blender.org, install. Versi di situs: Blender 4.3 |
| 2:48–3:00 | Splash: klik Save, lalu New File > General |
| 3:09–3:59 | Area: 3D Viewport, Outliner (seperti Explorer di Roblox Studio), Properties (material, modifier), Timeline |
| 9:46–10:09 | Object Mode, **X** > Delete cube (hapus cube default) |

## 4. Navigasi viewport
- Scroll = zoom; klik tengah + drag = orbit; Shift + klik tengah = pan — RoBuilder 2025 0:25–1:10
- Numpad **1** depan, **3** kanan, **7** atas, **9** bawah — RoBuilder 2025 0:25–1:10
- Tanpa numpad: **Alt + klik tengah + drag** untuk snap ke view — RoBuilder 2025 0:25–1:10
- Klik tengah = orbit; di trackpad: dua jari — SmartyRBX 3:59–6:43
- Lihat dari atas lewat gizmo sumbu Z — SmartyRBX 14:48–15:50
- X-ray: **Shift+Z** (diucapkan di video; tombol yang ditekan tidak terlihat di layar) — SmartyRBX 11:40–12:30

## 5. Mode dan seleksi
1. Cukup **Object Mode** (objek utuh) dan **Edit Mode** (vertex/edge/face). Object Mode menggerakkan mesh utuh (G); Edit Mode mengedit vertex/edge/face — RoBuilder 2025 1:10–2:20
2. **Tab** berpindah mode — RoBuilder 2025 1:10, SmartyRBX 7:05; RoBuilder 2024 0:52–1:07: Tab ke Edit Mode, pilih mode vertex/edge/face, biasanya **face select**.
3. Di Edit Mode, **1 / 2 / 3** = vertex / edge / face select; **Shift**+klik untuk multi-select — SmartyRBX 7:05–9:20 (8:34)
4. **A** pilih semua (Edit Mode, face select) — RoBuilder 2025 2:44–3:09
5. **Alt+klik** pada edge untuk memilih satu loop — RoBuilder 2025 5:00
6. **L** pilih satu bagian terhubung — RoBuilder 2025 7:25
7. **Ctrl+I** (Cmd+I di Mac) select inverse — SmartyRBX 28:30
8. Box select satu ring (dengan x-ray) — SmartyRBX 11:40–12:30

## 6. Spawn primitive (Shift+A)
- **Shift+A** > Mesh: Plane, Cube, Circle, UV Sphere, Ico Sphere, Cylinder, Cone, Torus, Grid, Monkey, ... — RoBuilder 2024 0:46–0:52, RoBuilder 2025 6:00–6:09
- Jangan klik di tempat lain dulu setelah spawn: buka **panel operator kiri bawah** (panah kiri bawah) untuk mengatur jumlah vertex/subdivision — RoBuilder 2024 0:46, SmartyRBX 10:09–10:45, RoBuilder 2025 6:25
- Contoh nilai panel operator yang terbaca (detail di `modeling-lowpoly-aset-map.md`):
  - Add Cylinder (RoBuilder 2025 6:25): Vertices 8, Radius 1 m, Depth 2 m, Cap Fill Type N-Gon, Generate UVs on
  - Add Cylinder (SmartyRBX 10:45): Vertices 10, Radius 1 m, Depth 2 m, Cap Fill Type N-Gon, Generate UVs on
  - Add Circle (RoBuilder 2025 7:03): Vertices 12, Radius 1 m, Fill Type Nothing
  - Add Ico Sphere (SmartyRBX 18:14, 18:25): Subdivisions terlihat 2 dan 1, Radius 1 m (tidak pasti)

## 7. Transform dan kunci sumbu
- **G** move, **S** scale, **R** rotate. Klik kiri konfirmasi, klik kanan batal — SmartyRBX 3:59–6:43 (4:24)
- **Ctrl+Z** (Cmd+Z di Mac) undo — SmartyRBX 3:59–6:43
- Tambah huruf sumbu untuk mengunci: **R Z**, **S Z**, **S Y**, **R Y**, **S X**, **E Z**, **G Z** (berlaku di semua shortcut) — SmartyRBX 3:59–6:43, RoBuilder 2025 3:54–4:16
- Ketik angka untuk nilai persis, contoh **R X 180** (putar 180 derajat di sumbu X) — SmartyRBX 26:18
- **S** scale berlaku untuk apa pun yang dipilih — RoBuilder 2025 3:09–3:32

## 8. Tombol inti modeling
1. Empat tombol inti: **E** extrude, **S** scale, **R** rotate, **Ctrl+B** bevel — RoBuilder 2024 1:10
2. **E** extrude, paling cocok untuk face — RoBuilder 2025 3:32–3:54. Demo RoBuilder 2024 1:10–1:30: pilih face, E ke beberapa arah sampai jadi salib; S scale face ujung (bisa semua sekaligus) jadi bintang; 1:33 R rotate; 1:52–1:58 A pilih semua, Ctrl+B bevel tepi (nilai bevel tidak terlihat).
3. **Ctrl+B** bevel; scroll menambah segment agar sisi halus — RoBuilder 2025 5:00–5:20 (jumlah segment tidak terbaca). Peringatan micro bevel: lihat `modeling-lowpoly-aset-map.md` bagian D.
4. **Alt+E**: menu Extrude Faces / Extrude Faces Along Normals / **Extrude Individual Faces** / Extrude Manifold / Extrude Repeat — RoBuilder 2024 2:28
5. **E lalu S** = inset sederhana (extrude lalu scale ke dalam) — RoBuilder 2024 3:52–4:11, 5:40–6:00
6. **Ctrl+R** loop cut: scroll untuk jumlah cut, klik untuk menaruh di tengah, lalu S untuk membesarkan bagian tengah — RoBuilder 2025 4:16–4:40. Panel Loop Cut and Slide (terlihat di 7:25): Number of Cuts 1, Smoothness 0.000, Falloff Inverse Square, Factor 0.000, Clamp on, Mirror Editing on, Correct UVs on.

## 9. Shortcut lain
| Shortcut | Fungsi | Sumber |
|---|---|---|
| **Shift+D** | duplicate | RoBuilder 2025 7:25, RoBuilder 2024 4:41 |
| **L** | pilih bagian terhubung | RoBuilder 2025 7:25 |
| **Ctrl+J** (Cmd+J) | join objek (Object Mode) | SmartyRBX 20:10 |
| **Ctrl+I** (Cmd+I) | select inverse | SmartyRBX 28:30 |
| **X** | delete (mis. X > Only Faces) | SmartyRBX 9:46, 14:25 |
| **F** | buat face dari edge | SmartyRBX 14:25 |
| **M** | merge vertex | SmartyRBX 22:32 |
| **G G** | edge slide (geser ring sepanjang batang) | SmartyRBX 13:10 |
| **O** | proportional editing; scroll untuk radius area pengaruh | SmartyRBX 19:20–20:10 |
| **Ctrl+A** (Cmd+A) | apply modifier dengan kursor di atas modifier | SmartyRBX 22:10 |
| **Alt+N** (Option+N) | menu normal > Recalculate Outside | SmartyRBX 17:52 |
| **Ctrl+E** | menu edge > Mark Sharp | SmartyRBX 23:15 |
| **U** | menu UV > Project From View | SmartyRBX 27:50 |
| **Shift+Z** | x-ray (diucapkan, tidak terlihat di layar) | SmartyRBX 11:40 |
| Klik kanan | Shade Smooth / Shade Auto Smooth | RoBuilder 2025 4:54 |

Shortcut perapian topologi (Knife K, Merge M, Dissolve X/Ctrl+X, Grid Fill, Bridge Ctrl+E, Shift+G Coplanar, Shift+E crease, Shift+S, J) ada di `topologi-retopologi.md`.

## 10. Varian antar sumber
- Set "tombol minimal": RoBuilder 2024 menyebut E/S/R/Ctrl+B + Ctrl+R + Alt+E; RoBuilder 2025 menyebut A/S/E/R + sumbu + Ctrl+R + Ctrl+B; SmartyRBX menambah G/S/R + sumbu, 1/2/3, Tab.
- Versi Blender di video: 4.0 (RoBuilder 2024), 4.3.2 (RoBuilder 2025), 4.3.0 (SmartyRBX).

## 11. Tidak terbaca / tidak jelas
- Jumlah segment bevel di RoBuilder 2025 5:00–5:20 tidak tampil.
- Nilai bevel (width, segments) dan nilai extrude di RoBuilder 2024 tidak tampil; panel operator dalam keadaan tertutup.
- Shortcut x-ray diucapkan "Shift+Z"; tombol yang ditekan tidak terlihat di layar (SmartyRBX).
