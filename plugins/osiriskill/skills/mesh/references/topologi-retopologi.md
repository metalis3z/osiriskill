# Topologi Bersih dan Retopologi

Disusun dari catatan: *Mesh - Topologi Bersih dan Retopologi* + catatan Sumber di bawah.

## Daftar isi
1. Kapan dipakai
2. Video sumber dan style
3. Istilah dan alasan topologi penting (SouthernShotty)
4. A. Aturan menilai mesh
5. B. Tool perbaikan (10 tips SouthernShotty + tambahan Thomas Colin)
6. C. Retopologi permukaan datar dengan lubang (Thomas Colin, papan gitar)
7. Varian antar sumber
8. Tidak terbaca / tidak jelas
## 1. Kapan dipakai
Mesh punya face panjang-tipis, n-gon, tris berlebih, pole di area tekuk, atau rusak saat diberi Subdivision; atau model kiriman perlu dibangun ulang dengan grid quad rapi. Untuk sekadar menurunkan jumlah face secara otomatis, lihat `decimate.md`. Untuk modeling halus berbasis Subdivision, lihat `subdivision-modeling.md`.

## 2. Video sumber dan style
| Alias | Catatan sumber | Link | Blender | Style | Add-on |
|---|---|---|---|---|---|
| SouthernShotty | Beginners Guide to Topology - SouthernShotty | https://youtu.be/HUjpeqpd53A (9:26, upload 2025-09-09) | 4.5 (deskripsi; status bar 4.5.x) | stylized / cartoony (karakter lucu: paus, kucing, robot, flamingo) dan beberapa karakter realistic (kepala, lengan) | **F2** (Edit > Preferences; path terlihat dari extensions.blender.org) |
| Thomas Colin | Fastest Way to Fix Bad Topology - Thomas Colin 3D | https://youtu.be/8TEhnCSM1g4 (4:53, upload 2026-06-07) | 5.0.1 | hard surface / SubD (papan depan gitar akustik, mesh putih tanpa tekstur) | **LoopTools** (Space, Circle); banner add-on "Multi Grid Fill" milik kreator muncul tetapi tidak terlihat dipakai |

## 3. Istilah dan alasan topologi penting (SouthernShotty)
Alasan topologi penting (0:23–0:45): (1) animasi butuh edge loop di sendi (siku, mulut), (2) hasil Subdivision modifier jadi aneh bila bentuk dasarnya jelek, (3) performa: geometri bersih = lebih sedikit polygon, render dan viewport lebih cepat.

Istilah (0:52–2:28):
- **Tris**: stabil dan biasanya datar, tetapi tidak ter-subdivide dengan mulus. Sedikit masih oke; terlalu banyak bisa bikin masalah shading/deformasi. Game engine memakai tris, tetapi engine biasanya mengonversi quad otomatis, jadi tidak perlu memodel dengan tris.
- **Quads**: standar emas; subdivide bersih dan edge loop mengalir.
- **N-gons** (5+ sisi): hindari kecuali di permukaan datar yang tidak berdeformasi (contoh: telinga robot).
- **Edge flow**: edge mengikuti bentuk alami (contoh loop di sekitar mulut).
- **Pole**: vertex dengan 3, 5, atau lebih edge (normalnya 4). Aman di area datar (punggung tangan), buruk di area tekuk (siku).

Ciri baik dan buruk (2:59–4:27):
- Baik: mayoritas quad, spasi merata (tidak ada yang terlalu memanjang/kecil, sebagian besar face kotak), loop mengikuti bentuk, pole di tempat aman, ramah subdivision, efisien (tanpa vertex/edge/face tak perlu).
- Buruk: banyak tris/n-gon, face panjang tipis, edge loop berantakan atau saling tumpang tindih, loop dari detail kecil yang melingkari seluruh model, pole di sendi, bentuk hancur saat diberi Subdivision, geometri tersembunyi (face ekstra, lubang).

Penutup SouthernShotty: pemula sebaiknya tetap memodel walau topologinya belum bagus.

## 4. A. Aturan menilai mesh
1. Mayoritas **quad**; spasi edge merata, sebagian besar face mendekati kotak; tidak ada face terlalu memanjang atau terlalu kecil — SouthernShotty 2:59
2. **Tris** boleh sedikit (stabil, datar) tetapi tidak subdivide mulus; engine memakai tris tetapi mengonversi quad otomatis, jadi tidak perlu memodel dengan tris — SouthernShotty 0:52
3. **N-gon** hanya di permukaan datar yang tidak berdeformasi — SouthernShotty 1:30
4. **Pole** (vertex dengan 3 atau 5+ edge) taruh di area datar, bukan di sendi — SouthernShotty 2:15
5. Edge loop mengikuti bentuk; jangan ada loop dari detail kecil yang melingkari seluruh model; tidak ada geometri tersembunyi (face ekstra, lubang) — SouthernShotty 3:43
6. Efisien: tanpa vertex/edge/face yang tidak perlu. "Makin sedikit vertex, makin mudah memodel rapi"; vertex berjarak sama membuat topologi seragam — SouthernShotty 3:22, Thomas Colin 2:17

## 5. B. Tool perbaikan (10 tips)
1. **Ctrl+R** loop cut (atau tool panel kiri); klik = loop di tengah, lalu geser sebelum konfirmasi; untuk memecah face panjang jadi quad merata — SouthernShotty 4:45
2. **G G** (G dua kali) edge slide untuk meratakan spasi tanpa mengubah bentuk — SouthernShotty 5:03; Thomas Colin 3:01 (quick tip: "GG to slide a vertex along an edge")
3. **M** merge pada vertex terpilih (At First / At Last / At Center), misalnya setelah boolean yang menyisakan n-gon — SouthernShotty 5:10
4. **X** > **Dissolve Edges** (atau Dissolve Vertices/Faces) untuk membuang loop berlebih tanpa merusak bentuk — SouthernShotty 5:33. Menu Delete terlihat: Vertices, Edges, Faces, Only Edges & Faces, Only Faces, Dissolve Vertices, Dissolve Edges, Dissolve Faces, Limited Dissolve, Collapse Edges & Faces, Edge Loops. **Ctrl+X** > **Limited Dissolve** untuk membuang edge dalam permukaan datar — Thomas Colin 0:41
5. **Alt+klik** pada sisi face untuk memilih face loop / edge loop — SouthernShotty 5:56
6. **K** Knife untuk memotong edge baru, mengarahkan loop, memperbaiki pole, mengubah quad/tri — SouthernShotty 6:17. Tahan **Shift** = snap ke midpoint; tekan **A** = kunci sumbu (garis lurus) — Thomas Colin 2:48
7. **Grid Fill** (Ctrl+F > Grid Fill) pada border lubang; nilai terlihat Span **3**, Offset **0**, Simple Blending off — SouthernShotty 6:36
8. **Ctrl+E** > **Bridge Edge Loops** untuk dua loop terbuka dengan jumlah face mirip — SouthernShotty 6:53
9. Support loop untuk Subdivision; jangan terlalu banyak; aktifkan tampilan Subdivision di Edit Mode (ikon di header modifier) agar efek terlihat; rapatkan loop untuk mengencangkan tepi. Contoh paus: Subdivision ada di atas Armature pada stack — SouthernShotty 7:04–7:50 (detail di `subdivision-modeling.md` bagian B)
10. Bila bagian terlalu rusak: hapus face jelek, kerja dari topologi bagus ke dalam, isi lubang dengan **F** satu per satu — SouthernShotty 7:52–8:14. Add-on **F2**: Edit > Preferences, aktifkan F2; lalu F dengan satu vertex terpilih mengisi lubang lebih mudah (narator: "gratis, ikut Blender"; layar menunjukkan path extensions blender_org\f2) — SouthernShotty 8:14–8:30
11. Transisi kepadatan: panduan transisi quad ke tri/n-gon memakai dissolve dan knife; diagram **1 to 1, 3 to 1, 4 to 2, 5 to 3** — SouthernShotty 8:35–8:55

Shortcut tambahan dari Thomas Colin (quick tip di layar):
- Grow selection **Ctrl +** (Ctrl+Numpad +), Shrink selection **Ctrl -**
- Crease **Shift + E + Numpad 1**; Remove crease **Shift + E + Numpad -1**
- Bevel **Ctrl+B**, Profile **P**, Size **A**
- **Shift+G** > Coplanar; **Shift+S** > Cursor to Selected / Selection to Cursor (Keep Offset); **J** sambungkan vertex; **I** inset
- Menu LoopTools: Bridge, Circle, Curve, Flatten, Gstretch, Loft, Relax, Space

## 6. C. Retopologi permukaan datar dengan lubang (Thomas Colin, papan gitar)
Style: hard surface / SubD. Prinsip: kurangi jumlah vertex sebanyak mungkin; vertex berjarak sama membuat topologi seragam.
1. Model kiriman dengan face panjang; hapus modifier yang tidak berguna — 0:00–0:07
2. Hapus ketebalan, sisakan permukaan datar — 0:07–0:11
3. Pilih satu face (belakang), **Shift+G** > **Coplanar** (pilih face datar satu sumbu), **Ctrl+Numpad +** untuk memperluas seleksi, hapus face yang tidak perlu — 0:11–0:25
4. Edge pink = ada crease. Reset: pilih edge, **Shift+E** lalu **-1**, atau sidebar **N** > Mean Crease = 0 (terlihat Mean Crease 0.00) — 0:25–0:37
5. Pilih face, **Ctrl+X** > **Limited Dissolve** sampai tinggal siluet. Dua edge tersisa karena lubang; tidak bisa dihapus — 0:41–0:49
6. Kerapatan vertex lingkaran terlalu tinggi: Select > **Checker Deselect**, hapus vertex; diulang sekali lagi — 1:09–1:31 (1:14)
7. Rapikan lingkaran: pilih edge lingkaran, **Shift+S** > **Cursor to Selected**; lingkaran punya **19** vertex: hapus 1 (jadi **18**), lalu **LoopTools > Circle** — 1:31–1:46
8. Lubang bergeser: **Shift+S** > **Selection to Cursor (Keep Offset)** — 1:46–1:52
9. Mulai bangun topologi: sambungkan vertex yang jelas dengan **J**, hapus vertex tengah yang tidak berguna, **LoopTools > Space** untuk kurva rata (vertex berjarak sama); ulangi kanan dan kiri — 1:54–2:20
10. **I** inset di tepi untuk menjaga bentuk (nilai inset tidak terbaca) — 2:20–2:36
11. Sudut atas tajam: **K** knife, tambah dua edge berdekatan (makin dekat makin tajam); edge di antaranya **Ctrl+X** > Limited Dissolve — 2:36–2:48
12. Edge vertikal di tengah: **K**, tahan **Shift** (snap ke midpoint), tekan **A** (kunci sumbu, garis lurus vertikal) — 2:48–3:01
13. Putar sedikit lubang agar vertex sejajar; vertex terlalu dekat ke lingkaran: **G G** edge slide — 3:01–3:07
14. Bawah gitar: hapus beberapa edge ekstra, klik kanan > LoopTools **Space** agar berjarak sama; sambungkan edge — 3:07–3:21
15. **Ctrl+R** tambah **4 edge loop** (disebut lisan), sambungkan vertex dengan **J** — 3:21–3:30
16. Ada triangle: tambah edge loop + **G G** edge slide agar jadi quad; tambah 2 loop di tengah supaya ukuran polygon seragam — 3:30–3:53
17. **Space** lagi untuk merapikan kurva — 4:06–4:14
18. Lanjut finishing: beri sedikit ketebalan, Subdivision Surface Catmull-Clark Viewport 2 / Render 2, bevel tepi tajam (Segments 2, Profile Shape 1), klik kanan > **Smooth Vertices** — 4:14–4:30. Detail di `subdivision-modeling.md` bagian C.
19. Perbandingan sebelum/sesudah — 4:30–4:40

Hasil: papan gitar dengan grid quad merata di sekeliling lubang, sudut atas tetap tajam, tepi dibevel 2 segment profile 1, di-subdivide Catmull-Clark level 2.

## 7. Varian antar sumber
- Membuang edge: SouthernShotty memakai **X > Dissolve** per loop; Thomas Colin memakai **Ctrl+X > Limited Dissolve** untuk seluruh area datar.
- Mengisi lubang: Grid Fill / F / F2 (SouthernShotty) vs membangun manual dengan J, Knife, LoopTools Space (Thomas Colin).
- Add-on: F2 (SouthernShotty), LoopTools (Thomas Colin).

## 8. Tidak terbaca / tidak jelas
- SouthernShotty: pilihan merge (At First/Last/Center) hanya disebut lisan; menu di layar kecil.
- SouthernShotty: nilai Subdivision level pada contoh 7:28 tidak terbaca.
- SouthernShotty: deskripsi menyebut Shrinkwrap untuk retopology, tetapi di video tidak terlihat dibahas.
- Thomas Colin: nilai inset (2:20) dan nilai ketebalan (4:14) tidak terbaca; cara memberi ketebalan (extrude atau Solidify) tidak terlihat jelas.
- Thomas Colin: cara mengaktifkan add-on LoopTools tidak ditunjukkan.
- Kedua video tidak membahas export atau Roblox.
