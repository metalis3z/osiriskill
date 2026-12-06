# Subdivision Modeling

Disusun dari catatan: *Mesh - Subdivision Modeling* + catatan Sumber di bawah.

## Daftar isi
1. Kapan dipakai
2. Video sumber dan style
3. A. Double Subdiv Method (Blender Secrets)
4. B. Support loop (SouthernShotty)
5. C. Finishing hard surface: bevel + subdivision (Thomas Colin)
6. Varian antar sumber
7. Tidak terbaca / tidak jelas
## 1. Kapan dipakai
Membuat bentuk halus/organik atau hard surface dengan tepi lembut memakai **Subdivision Surface** modifier: base mesh cepat (double subdiv), mengontrol ketajaman lewat support loop, dan finishing bevel + subdivision. Topologi dasarnya harus rapi dulu, lihat `topologi-retopologi.md`.

Catatan: hasil sculpt/subdivision di video ini sangat padat (jutaan vertex); untuk menurunkannya lihat `decimate.md`.

## 2. Video sumber dan style
| Alias | Catatan sumber | Link | Blender | Style |
|---|---|---|---|---|
| Blender Secrets | Double Subdiv Method - Blender Secrets | https://youtu.be/13UN1Lju5Hs (0:46, upload 2024-09-25) | 4.2.0 | stylized / organik halus (base mesh karakter mirip robot), lalu di-sculpt dan diberi tekstur |
| SouthernShotty | Beginners Guide to Topology - SouthernShotty | https://youtu.be/HUjpeqpd53A (9:26, upload 2025-09-09) | 4.5 | stylized / cartoony karakter |
| Thomas Colin | Fastest Way to Fix Bad Topology - Thomas Colin 3D | https://youtu.be/8TEhnCSM1g4 (4:53, upload 2026-06-07) | 5.0.1 | hard surface / SubD (papan gitar) |

Add-on: Blender Secrets tidak menyebut add-on (ada overlay tombol keyboard kotak hijau di layar). SouthernShotty: F2. Thomas Colin: LoopTools.

## 3. A. Double Subdiv Method (base mesh cepat) — Blender Secrets
Style: stylized / organik halus. Kelebihan yang disebut: otomatis menghasilkan topologi all-quads.
1. Contoh hasil base mesh (robot); overlay tombol: Shift, Y — 0:00–0:06
2. Mulai dari **Cube**, klik kanan > **Shade Smooth** — 0:10 (modifier `Subdivision` (Simple) dan `Subdivision.001` (Catmull-Clark) sudah ada)
3. Add Modifier > **Subdivision Surface** #1, set **Simple**: Levels Viewport **1**, Render **2**, Optimal Display on — 0:00–0:16
4. Add Modifier > **Subdivision Surface** #2, set **Catmull-Clark**: Levels Viewport **1**, Render **2**, Optimal Display on — 0:00–0:16
5. Bila simetris: tambah **Mirror** dan letakkan **di atas** kedua Subdiv; aktifkan **Bisect**. Nilai: Axis X, **Bisect X** on, Flip off, Clipping off, Merge on **0.001 m**, Bisect Distance 0.001 m — 0:16–0:17
6. Aktifkan **On Cage** (ikon segitiga di header modifier) pada kedua Subdiv agar mudah melihat di Edit Mode (ikon On Cage menyala di Subdivision.001 di 0:21) — 0:18–0:21
7. Modeling dasar di Edit Mode, face select: **I** inset (header: Thickness **0.1388 m**, Depth 0 m) — 0:22–0:23; **E** extrude, dll. (overlay: E, G + X, Alt) — 0:25–0:29. Hasilnya otomatis all-quads.
8. Untuk detail lebih lanjut, apply modifier lalu lanjut — 0:34–0:38:
   - Subdiv modeling lanjutan: objek `Cube.003` dengan satu Subdivision **Catmull-Clark** Levels Viewport 1, Render 2; **Edge Slide** (G): Clamp on, Mirror Editing on, Correct UVs on, Factor tidak terbaca — 0:34
   - Atau **Sculpt Mode**, brush Draw dengan alpha `Alpha_103`: Radius 157 px, Strength 1.000, Normal Radius 0.500, Hardness 0.000, Auto-Smooth 0.000; statistik: Vertices **3,255,296**, Faces **2,883,584** — 0:36–0:38
9. Hasil bertekstur (asset browser berisi material; nama material/tekstur tidak terbaca) — 0:42

Hasil: base mesh mirip robot dari satu Cube (dengan Mirror), seluruhnya quad. Versi lanjutannya di-sculpt sampai sekitar 3,2 juta vertex lalu diberi tekstur (jumlah poly ini dari tahap sculpt, bukan base mesh).

## 4. B. Support loop — SouthernShotty
Style: stylized / cartoony karakter.
1. Di modifier Subdivision, nyalakan tampilan di **Edit Mode** (ikon di header modifier) agar efek support loop terlihat saat mengedit — 7:28
2. Untuk mengencangkan tepi, tambah loop (**Ctrl+R**) dan geser mendekat ke tepi; makin rapat, makin tajam — 7:30
3. Jangan menambah support loop terlalu banyak (edge flow jadi berantakan) — 7:06
4. Bila bentuk hancur saat diberi Subdivision, kemungkinan edge loop kurang; tambah loop untuk mendefinisikan bentuk — 4:22
5. Contoh paus: Subdivision ada di atas Armature pada stack modifier — 7:04–7:50

## 5. C. Finishing hard surface (bevel + subdivision) — Thomas Colin
Style: hard surface SubD. Dilakukan setelah retopologi grid quad (lihat `topologi-retopologi.md` bagian C).
1. Beri sedikit ketebalan pada permukaan (nilai dan cara, extrude atau Solidify, tidak terbaca) — 4:14
2. Subdivision Surface **Catmull-Clark**, Levels Viewport **2**, Render **2**, Optimal Display on — 4:14–4:18
3. Pilih edge tajam, **Ctrl+B**, tekan **P** lalu set **Profile Shape 1**, **A** untuk mengatur ukuran — 4:19–4:25
   - Awal: Offset 0.00272 m, Segments 1, Profile Shape 0.5
   - Akhir: Offset **0.00157 m**, Segments **2**, Profile Shape **1**
   - Quick tip di layar: Bevel Ctrl+B, Profile P, Size A
4. Pilih vertex bagian bawah, klik kanan > **Smooth Vertices** untuk meratakan face — 4:25–4:30
5. Perbandingan sebelum/sesudah — 4:30–4:40

Hasil: papan gitar grid quad merata, sudut atas tajam, tepi dibevel 2 segment profile 1, di-subdivide Catmull-Clark level 2.

## 6. Varian antar sumber
- Level Subdivision: Viewport 1 / Render 2 per modifier (Blender Secrets, dua modifier bertumpuk) vs satu Catmull-Clark Viewport 2 / Render 2 (Thomas Colin).
- Ketajaman tepi: support loop rapat (SouthernShotty) vs bevel 2 segment profile 1 di bawah subdivision (Thomas Colin).
- Video pemula RoBuilder justru memperingatkan **micro bevel** pada aset low-poly dan menyarankan Shade Auto Smooth sebagai gantinya (lihat `modeling-lowpoly-aset-map.md` bagian D); teknik di catatan ini untuk style halus/high-poly.

## 7. Tidak terbaca / tidak jelas
- Blender Secrets: faktor Edge Slide di 0:34 tidak terbaca; cara apply modifier dan cara tekstur di 0:42 tidak diperlihatkan langkahnya; video tidak membahas export ke Roblox.
- SouthernShotty: nilai Subdivision level pada contoh 7:28 tidak terbaca.
- Thomas Colin: nilai ketebalan (4:14) tidak terbaca; cara memberi ketebalan (extrude atau Solidify) tidak terlihat jelas; video tidak membahas export atau Roblox.
