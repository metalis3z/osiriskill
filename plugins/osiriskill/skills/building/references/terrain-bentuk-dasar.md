# Terrain - Bentuk Dasar dengan Terrain Editor

Daftar isi:
1. Kapan dipakai
2. Kode sumber
3. Persiapan (buka Terrain Editor, setting brush)
4. Cara A — tumpuk cylinder lalu Sculpt (RKGAM3ZS)
5. Cara B — cylinder besar lalu Erode (SmartyRBX)
6. Cara C — blockout Part lalu Part to Terrain (BONES)
7. Merapikan (semua cara)
8. Varian antar sumber
9. Tidak terbaca / tidak pasti
11. Sumber

## Kapan dipakai
Untuk membuat bentuk bukit, tebing, dan lembah sungai memakai Terrain Roblox (voxel). File ini hanya mencakup bentuk.
- Warna/material → `terrain-material-warna.md`.
- Batu dan air di atasnya → `tebing-sungai-stylized.md`.
- Terrain realistic tanpa voxel → `terrain-mesh-pbr.md`.

Ada tiga cara membentuk yang terlihat di video:
- **A. Tumpuk cylinder + Sculpt:** untuk bukit kecil.
- **B. Cylinder besar + Erode:** untuk bukit atau gunung cepat.
- **C. Blockout Part → plugin Part to Terrain:** untuk scene terencana seperti sungai dan tebing.

## Kode sumber
| Kode | Catatan sumber |
|---|---|
| RKGAM3ZS | `Make Your Terrain Better - RKGAM3ZS` (upload 2025-10-16) |
| SmartyRBX | `Easiest Guide Amazing Terrain - SmartyRBX` (upload 2023-03-29) |
| BONES | `Environmental Art Building Tutorial - BONES` (upload 2024-10-05) |
| Holly-WhyNot | `Why Not Roblox Terrain - HollyHollers` (upload 2026-01-16) |

## Persiapan

1. Buka Terrain Editor:
   - Versi lama: tab VIEW → Terrain Editor. Panel punya tab Create / Region / Edit. Tab Edit berisi Add, Subtract, Grow, Erode, Smooth, Flatten, Paint — [SmartyRBX 00:22].
   - Versi baru: tab Edit berisi Select, Transform, Fill, Sea Level, Draw, Sculpt, Smooth, Paint, Flatten — [RKGAM3ZS 01:10], [BONES 02:39].
   - Kalau mulai dari place baru: RKGAM3ZS memakai template **Flat Terrain** (rumput sudah ada). Kalau rumput 3D tidak ada: properti `Decoration` di Terrain — [RKGAM3ZS 00:24].
2. Tur fungsi tool versi baru — [BONES 02:39–04:28]:
   - Fill: isi area dengan material.
   - Transform: ubah ukuran seleksi.
   - Draw: Brush Mode Subtract untuk menghapus.
   - Sculpt.
   - Smooth: "eases the transition", butuh terrain cukup.
   - Paint.
   - Flatten: 3 mode (top+bottom, top, bottom).
   - Plane Lock / snapping plane: mode Manual bisa diputar.
3. Setting brush yang dipakai semua sumber terrain:
   - Pivot Center.
   - Plane Lock Off. Kata RKGAM3ZS "super annoying" kalau menyala.
   - Ignore Parts dicentang, Ignore Water tidak.
   - Sumber: [RKGAM3ZS 01:33], [SmartyRBX 00:45], [BONES 10:13].
4. Contoh setting Add versi lama — [SmartyRBX 00:45]: Brush Sphere, Base Size 5, Pivot Position Cen, Plane Lock Off, Snap to Voxels off, Ignore Water off, Ignore Parts on.

## Cara A — tumpuk cylinder lalu Sculpt
Sumber: RKGAM3ZS. Hasil: bukit kecil berumput realistic.

5. Draw default "creates turd-shaped objects", jadi setting diubah — [RKGAM3ZS 01:10].
6. Setting Draw — [RKGAM3ZS 01:33]:
   - Brush Mode Add, Brush Shape Cylinder, Pivot Position Center, Snapping Off, Plane Lock Off, Ignore Water tidak dicentang, Ignore Parts dicentang, material Grass.
   - Ukuran "doesn't really matter". Terbaca R 6/H 6 di 01:35, R 11/H 11 di 01:53.
7. Klik beberapa cylinder besar di beberapa titik, lalu cylinder lebih kecil di sisi cylinder besar. Tidak perlu rapi — [RKGAM3ZS 01:53–02:09].
8. Tutup celah antar cylinder ("fill in these cracks") dengan Sculpt, material Grass — [RKGAM3ZS 02:18]:
   - Brush Mode Add, Shape Sphere (kata video: "circle"), Brush Size 6, Strength 1, Plane Lock off.
   - Kata video: size kecil, strength tinggi.
   - Jangan diratakan total.
9. Turunkan tonjolan aneh dan ratakan sedikit (kata video "subtract tool", size naik, strength turun) — [RKGAM3ZS 03:22]:
   - Sculpt, Brush Mode Subtract, Shape Sphere, Brush Size 10, Strength 0.61.
10. Lapisi lagi bagian atas dengan Add (Grass) dan brush kecil untuk menutup lubang kecil. Lubang yang disengaja boleh dibiarkan — [RKGAM3ZS 03:46].
11. Tambal beberapa titik lagi dengan Add Grass setelah mencat — [RKGAM3ZS 07:56].

## Cara B — cylinder besar lalu Erode
Sumber: SmartyRBX.

12. Add dengan brush Cylinder ukuran besar untuk blok bukit: Base Size 54, Pivot Cen, Plane Lock Off, Ignore Parts on — [SmartyRBX 03:23].
13. Erode ukuran besar untuk mengikis cylinder menjadi bukit/gunung: Erode Base Size 47, Strength 1 (terbaca di 04:24) — [SmartyRBX 03:36].
    - Erode "pushes terrain in"; Grow adalah kebalikannya — [SmartyRBX 02:16].
14. Flatten untuk meratakan gundukan/puncak, size dinaikkan (angka tidak terbaca) — [SmartyRBX 01:24].
15. Sisi bukit dicat Basalt (lihat `terrain-material-warna.md`) — [SmartyRBX 02:42].

## Cara C — blockout Part lalu Part to Terrain
Sumber utama: BONES. SmartyRBX merekomendasikan plugin yang sama.

16. Pasang plugin **Part to Terrain** dari Toolbox:
    - Link dari deskripsi SmartyRBX: create.roblox.com/marketplace/asset/261634767 — [SmartyRBX 00:59].
    - Panel plugin berupa grid/palet material — [BONES 02:23].
    - Bekerja untuk part CSG. Tidak bekerja untuk union (dites di [BONES 05:17–05:36]) dan corner wedge ([BONES 07:29]).
    - Pengganti corner wedge: wedge biasa yang dimiringkan — [BONES 09:51].
    - SmartyRBX memakainya untuk mengubah baseplate menjadi terrain Grass — [SmartyRBX 00:59].
17. Blockout dengan Part dan wedge — [BONES 04:34–06:23]:
    - "Modularity".
    - Pakai **double slope** (wedge berlapis) supaya lereng halus, "like subdividing in a mesh".
    - Buat melengkung; tidak ada garis lurus di alam.
    - Tambah **cliffside layer** (wedge curam) sebagai facade. Nanti ada objek di latar agar dunia terasa lebih luas. Idealnya pemain tidak bisa melihat "outside world".
18. Clipping antar part tidak masalah (plugin mengisi celah). Cek ukuran dengan rig: cukup ruang untuk pemain berjalan. Duplikat satu sisi untuk sisi sungai seberang — [BONES 06:46–07:09, 14:59].
19. Ubah part menjadi terrain dengan material per bagian — [BONES 08:18–08:35]:
    - Permukaan atas: Grass.
    - Lereng curam: Rock/stone.
    - Area dangkal di tepi sungai: Sand. Sand punya "curving modifier" (sisi lebih lembut).
20. Tebing diberi ruang kerja ekstra, bentuk "squared off" agar mudah diatur, inset ke dalam untuk kedalaman. Wireframe view untuk melihat poligon ("not much we can do with Roblox terrain") — [BONES 08:35–09:41].
21. Tambah dasar terrain dengan Fill. Ukuran diatur lewat koordinat atau dragger (kotak seleksi di dasar sungai). Di video bagian ini crash; air akhirnya dibuat dengan Part to Terrain — [BONES 12:25–12:55].

## Merapikan (semua cara)
22. **Normalization** dengan Sculpt: ubah permukaan lurus/kaku menjadi organik — [BONES 09:57–10:23]:
    - Setting terbaca (10:13): Brush Mode Subtract, Shape Sphere, Brush Size 10, Strength 1, Pivot Center, Plane Lock Off, Ignore Water off, Ignore Parts on.
    - "No real tips", latihan.
    - Lihat hasilnya dari sudut pandang pemain — [BONES 14:37].
23. Beri tebing **lip**, yaitu sedikit overhang/benjolan di sudut atas, seperti tebing nyata — [BONES 10:23–11:05]. Nilai brush tidak terbaca.
24. Paint untuk merapikan tepi. LOD terrain terlihat (poligon berkurang jika jauh) — [BONES 11:35–12:11].
25. Indent untuk tangga, lalu dihaluskan dengan Smooth — [BONES 13:00–13:29].
26. Smooth untuk transisi antar permukaan. Butuh terrain cukup tebal; kalau tipis, terrain bisa hancur — [BONES 03:20].
27. Sculpt lagi (jangan datar), lihat dari sudut pandang pemain (rendah), pakai foto tebing nyata, rig untuk skala — [BONES 14:15–15:46].
28. Flatten untuk puncak bukit — [BONES 22:13–22:35].
29. Terrain di luar area main cukup dibentuk bukit kasar agar tebing "oversee the map" dan dunia terasa lebih besar — [BONES 15:22–15:46].
30. Hanya sisi yang terlihat yang perlu dikerjakan ("you guys aren't really even going to see that") — [RKGAM3ZS 06:58].

## Varian antar sumber
| Hal | Sumber A | Sumber B |
|---|---|---|
| Alat membuat massa awal | Draw Cylinder ditumpuk, R6–R11 [RKGAM3ZS 01:33] | Add Cylinder Base Size 54 lalu Erode 47 [SmartyRBX 03:23] |
| Pendapat tentang brush Add | Dipakai langsung [RKGAM3ZS] | "not that good", lebih baik Part to Terrain [SmartyRBX 00:59]; [BONES 02:13] |
| Sculpt Subtract | Size 10, Strength 0.61 [RKGAM3ZS 03:22] | Size 10, Strength 1 [BONES 10:13] |
| Versi Terrain Editor | Lama: Add/Subtract/Grow/Erode, "Base Size" [SmartyRBX] | Baru: Draw/Sculpt, "Brush Size" [RKGAM3ZS], [BONES] |

Catatan terkait: Holly-WhyNot mengakui memakai brush terrain ("floating ball") untuk grow terrain karena lebih mudah daripada menaruh ratusan mesh manual, lalu bertanya "is it worth it?" — [Holly-WhyNot 02:42–02:57]. Setting brush Terrain Editor di video itu (09:57) tidak terbaca.

## Tidak terbaca / tidak pasti
- Base Size/Strength untuk Flatten, Paint, Grow di SmartyRBX tidak terbaca.
- Ukuran brush saat Sculpt Rock (RKGAM3ZS 07:44) tidak terbaca.
- Nilai brush Sculpt untuk lip, sand, dan overhang rumput di BONES (kecuali 10:13) tidak terbaca.

## Sumber
- *Terrain - Bentuk Dasar dengan Terrain Editor*
- *Make Your Terrain Better - RKGAM3ZS*
- *Easiest Guide Amazing Terrain - SmartyRBX*
- *Environmental Art Building Tutorial - BONES*
- *Why Not Roblox Terrain - HollyHollers*
