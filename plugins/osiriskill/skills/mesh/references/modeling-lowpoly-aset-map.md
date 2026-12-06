# Modeling Low-poly Aset Map

Disusun dari catatan: *Mesh - Modeling Low-poly Aset Map* + catatan Sumber di bawah.

## Daftar isi
1. Kapan dipakai
2. Video sumber dan style
3. A. Pohon pinus bertingkat (RoBuilder 2025: Cylinder 8 + Circle 12)
4. A2. Pohon pinus dari dua Cylinder (RoBuilder 2024)
5. B. Pohon berdaun gumpal (SmartyRBX: Cylinder 10 + Ico Sphere + Remesh)
6. C. Rumah, garasi, bunga, bintang (RoBuilder 2024)
7. D. Shading untuk low-poly
8. Varian antar sumber
9. Tidak terbaca / tidak jelas
## 1. Kapan dipakai
Membuat aset map Roblox sederhana bergaya low-poly: pohon pinus, pohon berdaun gumpal, rumah, bunga. Shortcut dasarnya di `dasar-shortcut-blender.md`. Setelah model jadi: warna di `texture-palet-uv.md`, lalu cek normal dan export di `normal-export-roblox.md`.

Catatan bidang: di sini hanya membuat model mesh di Blender. Menaruh model di map Roblox bukan bidang skill ini.

## 2. Video sumber dan style
| Alias | Catatan sumber | Link | Blender | Style |
|---|---|---|---|---|
| RoBuilder 2024 | Blender Is Easier Then You Think - RoBuilder | https://youtu.be/QTnBCUqyUX0 | 4.0 | low-poly flat-shaded (bunga, rumah, pohon) |
| RoBuilder 2025 | Absolute Beginner Basics Blender 2025 - RoBuilder | https://youtu.be/peSv5IT5Ve4 | 4.3.2 | low-poly (pohon pinus; opsi "super low poly" untuk mobile) |
| SmartyRBX | Ultimate Blender Modeling Guide for Noobs - SmartyRBX | https://youtu.be/W337AL7n3dc | 4.3.0 | low-poly stylized (daun gumpal Ico Sphere, warna solid dari palet) |

Add-on: tidak ada.

## 3. A. Pohon pinus bertingkat (Cylinder 8 + Circle 12) — RoBuilder 2025
Style: low-poly flat / Auto Smooth.
1. **Shift+A** > Cylinder; buka panel operator (panah kiri bawah), turunkan **Vertices ke 8** (narator: untuk game mobile / super low poly). Nilai: Vertices 8, Radius 1 m, Depth 2 m, Cap Fill Type N-Gon, Generate UVs on — 6:25–6:40
2. **Tab** ke Edit Mode; **S** perkecil; pilih face atas, tarik naik; **S** perkecil ujung (batang meruncing) — 6:40–6:55
3. Klik kanan > **Shade Auto Smooth**, naikkan Angle agar lebih halus. Default Angle 30°; saat digeser terlihat 57° lalu 82.4° (nilai akhir tidak pasti) — 6:55–7:00
4. **Shift+A** > Circle: **Vertices 12**, Radius 1 m, Fill Type Nothing — 7:03–7:08
5. Edit Mode, edge select, **E Z** (extrude terkunci sumbu Z) ke atas, **S** perbesar bawah jadi kerucut, **Ctrl+R** loop cut, **S** — 7:08–7:25
6. **L** pilih satu tingkat (bagian terhubung); S, R; **Shift+D** duplicate; R, S lebih kecil, G ke atas; ulangi untuk tingkat-tingkat daun — 7:25–7:45
7. Pilih semua tingkat, Shift+D, S, pindahkan; **R Z** rotasi sumbu Z agar tiap tingkat sedikit berbeda arah; Shade Auto Smooth — 7:45–8:00

Hasil: batang Cylinder 8 vertex meruncing, daun bertingkat dari Circle 12 vertex yang di-extrude dan diduplikasi, shading Auto Smooth.

## 4. A2. Pohon pinus dari dua Cylinder — RoBuilder 2024
Style: low-poly flat-shaded. Cylinder default, vertex tidak diubah (status bar: Verts 64, Faces 34).
1. **Shift+A** > Cylinder, Tab, **S** perkecil, **S Z** (scale hanya sumbu Z), **Ctrl+R** loop cut, face bawah S besar, face atas S kecil — 4:26–4:40
2. Cylinder kedua untuk daun: face atas S kecil; **Shift+D** duplicate, S perkecil, ulang; **G** posisikan bertumpuk — 4:41–5:00
3. Perkecil bagian atas lagi; **R** rotasi tiap tingkat sedikit berbeda arah — 5:00–5:40
4. Pilih face bawah tiap tingkat (Shift+klik), **E lalu S** ke dalam, **Alt+E** (Extrude Faces Along Normals) ke atas, **S** ke dalam — 5:40–6:00

Hasil: pohon pinus low-poly bertingkat (batang cylinder + beberapa tingkat daun dari cylinder yang di-scale/duplikat).

## 5. B. Pohon berdaun gumpal (Cylinder 10 + Ico Sphere + Remesh) — SmartyRBX
Style: low-poly stylized gumpal.

Batang:
1. **Shift+A** > Mesh > **Cylinder**; jangan klik di tempat lain; panel operator kiri bawah: **Vertices 10**, Radius 1 m, Depth 2 m, Cap Fill Type N-Gon, Generate UVs on — 10:09–10:45
2. Tab, **3** face select, **S**, **G Z** turunkan; **E** extrude naik, **S**; **E** lagi, **S** (batang meruncing) — 10:57–11:40
3. Variasi: **2** edge select, **Shift+Z** x-ray (diucapkan), box select satu ring, **G** dan **R** sedikit — 11:40–12:30
4. Toolbar kiri: tool **Smooth** (tahan) > **Randomize**, drag sedikit saja untuk mengacak vertex (nilai tidak terbaca) — 12:30–12:55
5. **G G** edge slide untuk menggeser ring sepanjang batang — 13:10

Cabang:
6. **E** di atas untuk cabang atas. Untuk cabang samping: pilih ring edge, **Shift+D** duplicate (jangan extrude langsung dari samping, hasilnya miring), **R** dan **S** ke posisi, lalu **E** keluar — 13:30–14:25
7. Ujung extrude dari edge tidak punya face; **F** bisa membuat face, tetapi disarankan dihapus (**X > Only Faces**) agar face sesedikit mungkin; termasuk face bawah batang — 14:25–14:48
8. Duplikat cabang: face select, Shift+Z, **Shift+D**, **R Z**; cek dari atas lewat gizmo sumbu Z — 14:48–15:50
9. Opsional: **Ctrl+R** loop cut di cabang, scroll untuk jumlah — 15:57–16:20
10. Setelah extrude dari edge, **wajib cek normal** (Face Orientation, Alt+N > Recalculate Outside; detail di `normal-export-roblox.md`) — 16:20–17:58

Daun:
11. **Shift+A** > **Ico Sphere**; atur Subdivisions di panel operator (terlihat **2** di 18:14 dan **1** di 18:25, Radius 1 m; narasi "two, leave it at the default"; nilai final tidak pasti); G, S — 17:58–18:30
12. **Shift+D**, **S** untuk beberapa bola daun; atur tinggi pohon — 18:30–19:20
13. Face select, **O** proportional editing + **G**; scroll untuk memperbesar area pengaruh (nilai tidak tampil) — 19:20–20:10
14. Object Mode, Shift-pilih semua bola, **Ctrl+J** (Cmd+J) join — 20:10–20:30
15. Add Modifier > **Remesh**; mode Blocks / Smooth / Sharp / Voxel dicoba; mode akhir **Voxel**. Narator: Sharp dan sejenisnya merusak normal, hindari; voxel size terlalu kecil bisa membuat komputer berat/membeku — 20:33–22:10
    - Nilai: Voxel Size **0.682 m**, Adaptivity 0 m, Smooth Shading off
16. Apply modifier: **Ctrl+A** (Cmd+A) dengan kursor di atas modifier — 22:10
17. Add Modifier > Generate > **Triangulate**: Quad Method Shortest Diagonal, N-gon Method Beauty, Minimum Vertices 4, Keep Normals off; apply — 22:10–22:32
18. Rapikan vertex janggal: pilih, **M** merge — 22:32–22:55
19. Shading: lihat bagian D (SmartyRBX 22:55–24:30).

Hasil (setelah texture dan export): pohon low-poly bertekstur (batang coklat, daun hijau dari palet) tampil di Roblox Studio.

## 6. C. Rumah, garasi, bunga, bintang (dari Cube) — RoBuilder 2024
Style: low-poly flat-shaded.
1. Bintang/salib (latihan): pilih face, **E** extrude ke beberapa arah sampai jadi salib; **S** scale face ujung (bisa semua sekaligus) jadi bintang; **R** rotate; **A** pilih semua, **Ctrl+B** bevel tepi — 1:10–1:58 (nilai bevel tidak terlihat)
2. Rumah: Cube, Tab, **Ctrl+R** satu loop cut di tengah, pilih edge atas, gerakkan naik (G) jadi atap — 3:22–3:37
3. Atap menonjol: pilih face atap, **Alt+E** > **Extrude Faces Along Normals**, diulang untuk kedalaman — 3:37–3:52
4. Garasi: **E** extrude samping, extrude atas, **Alt+E** along normals, extrude ke bawah; pintu garasi: **E lalu S** (inset) lalu **E** ke dalam — 3:52–4:11
5. Bunga: Cube baru, pilih semua face, **Ctrl+B** — 2:18–2:22
6. **Alt+E** > **Extrude Individual Faces** — 2:28–2:33
7. **Ctrl+B** lagi, **R** untuk rotasi kelopak; pilih face belakang, **E** berkali-kali jadi batang; R; Ctrl+B di atas — 2:33–3:04

Hasil: rumah dengan atap dan garasi, bunga, bintang; semua dari primitive dengan beberapa shortcut.

## 7. D. Shading untuk low-poly
1. Klik kanan > **Shade Smooth** dinilai "kurang bagus"; klik kanan > **Shade Auto Smooth** "lebih baik" — RoBuilder 2025 4:54–5:00
2. Di Blender 4.3, Shade Auto Smooth menambah modifier **Smooth by Angle**: terlihat Angle **29.2°** pada daun (Icosphere.002, Ignore Sharpness off) — SmartyRBX 22:55–23:15; Angle **31.6°** pada batang (Cylinder) — SmartyRBX 23:40–24:30 (frame 24:15)
3. Alternatif (dipakai SmartyRBX untuk daun): **Shade Smooth** + tandai tepi tajam manual: Edit Mode, pilih edge, **Ctrl+E** > **Mark Sharp** — SmartyRBX 23:15–23:40
4. Batang SmartyRBX: Shade Auto Smooth — 23:40–24:30
5. Hindari **micro bevel**: daripada menambah geometri dengan bevel kecil (Alt+klik loop, Ctrl+B, scroll segment), cukup Shade Smooth / Auto Smooth — RoBuilder 2025 5:00–5:45
6. Untuk gaya "super low poly" tanpa smoothing, langkah shading boleh dilewati — SmartyRBX 23:40
7. Auto Smooth Angle dapat dinaikkan (default 30°, terlihat 57° dan 82.4°) — RoBuilder 2025 6:55

## 8. Varian antar sumber
- Jumlah vertex batang: **8** (RoBuilder 2025), **10** (SmartyRBX), default tanpa diubah (RoBuilder 2024; status bar Verts 64, Faces 34).
- Daun pohon: tingkat-tingkat dari Circle 12 vertex (RoBuilder 2025), tingkat dari Cylinder (RoBuilder 2024), atau gumpal Ico Sphere + Remesh Voxel + Triangulate (SmartyRBX).
- Shading: Auto Smooth dengan angle dinaikkan (RoBuilder 2025) vs Shade Smooth + Mark Sharp untuk daun (SmartyRBX).
- Ketiga video tidak memakai add-on.

## 9. Tidak terbaca / tidak jelas
- Nilai akhir Auto Smooth Angle untuk batang (RoBuilder 2025) tidak pasti (terlihat 57° dan 82.4° selama digeser).
- Jumlah segment bevel di RoBuilder 2025 5:00–5:20 tidak tampil.
- Nilai bevel (width, segments) dan nilai extrude di RoBuilder 2024 tidak tampil.
- Subdivisions Ico Sphere final tidak pasti (2 dan 1 sama-sama terlihat) — SmartyRBX.
- Nilai tool Randomize dan proportional size tidak tampil — SmartyRBX.
- Shortcut x-ray diucapkan "Shift+Z"; tombol tidak terlihat di layar — SmartyRBX.
- RoBuilder 2024 dan RoBuilder 2025 tidak membahas material, UV, atau export ke Roblox.
