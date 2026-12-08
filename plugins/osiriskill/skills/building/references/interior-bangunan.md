# Interior dan Bangunan

Daftar isi:
1. Kapan dipakai
2. Kode sumber
3. Interior: 5 tips Ice Guy (tanpa bagian lighting)
4. Bangunan di scene outdoor (BONES: referensi, greyboxing, jembatan, bangunan lama)
5. Aturan detail yang juga berlaku untuk bangunan
6. Tidak terbaca / tidak pasti
7. Sumber

## Kapan dipakai
Untuk membuat atau memperbaiki bangunan dan interior: ruangan, gudang/tambang, rak, peti, dekorasi lantai/plafon, serta posisi rumah dan jembatan di scene terrain. Isi dikumpulkan dari catatan Terrain & Building; tidak ada catatan khusus interior selain `5 Building Tips - Ice Guy`.

Batas bidang: lampu sebagai **objek/model** (mis. floodlight, part lampu) = bidang skill ini. Mengatur cahayanya (SurfaceLight, Brightness, Range, Shadows, bayangan) = skill `lighting`.

## Kode sumber
| Kode | Catatan sumber |
|---|---|
| IceGuy | `5 Building Tips - Ice Guy` (5:46, upload 2026-07-28; link youtu.be/7kqghm8oqa8) |
| BONES | `Environmental Art Building Tutorial - BONES` (35:00, upload 2024-10-05) |
| Holly-Mesh | `Realistic Terrain Mesh - HollyHollers` |
| OKI | `Terrain AAA 2025 - OKI` |

## Interior: 5 tips Ice Guy
Style: realistic, interior gelap (tambang/gudang bawah tanah dengan rak berkarat, peti kayu, kain terpal, batu dinding bertekstur). Video tidak memakai Terrain Roblox sama sekali (build part/mesh interior).

Tool: Roblox Studio biasa (Move/Rotate/Scale, Explorer/Properties, Material Manager, Toolbox untuk decal), decal pack (link di deskripsi: create.roblox.com/store/asset/96311356672389/Decal-Pack). Aset dari Ko-fi store kreator; rak dibuat temannya.

Bab di deskripsi: 0:00 Assets, 2:13 Lighting, 3:00 Materials, 3:44 Sightlines, 4:37 Floor & Ceiling.

### Tip #1 Assets (00:08–01:41)
1. Masalah build awal: hanya pakai 3–4 prop (crate, shelf, floodlight) — [IceGuy 00:08].
2. Simpan "asset repository": kumpulan prop di baseplate terpisah, lalu copy-paste dari sana. Di layar terlihat rak, loker, kursi, kardus, palet — [IceGuy 00:30].
3. Tambah rak, crate, kotak. Saat menaruh prop: "slightly tweak the rotation and scale so nothing looks too uniform". Angka rotasi/skala tidak terbaca — [IceGuy 00:58–01:09].
4. Jangan biarkan rak kosong: taruh beberapa item di atasnya — [IceGuy 01:15–01:29].
5. Jangan spam aset acak ("quickly decrease performance and look messy"). Buat sedikit aset yang bisa dipakai di banyak scene (box, crate) — [IceGuy 01:31–01:41].

### Tip #2 Lighting (02:13–02:57)
Bidang skill `lighting`. Tidak ditulis di sini. Yang termasuk building hanya menaruh model lampu sebagai objek.

### Tip #3 Materials (03:01–03:25)
6. Layar menulis "tip #2 - materials". Masalah: terlalu banyak material rust yang sama. Ganti sebagian dengan material lain lewat **Material Manager** agar tidak dull. Nama material pengganti tidak terbaca — [IceGuy 03:01–03:25].

### Tip #4 Sightlines (03:43–04:26)
7. Tambah dinding atau tumpukan crate untuk memecah ruangan kotak/lorong terbuka, supaya pemain tidak melihat seluruh ruangan sekaligus dan harus menjelajah — [IceGuy 03:43–04:26].

### Tip #5 Floor & Ceiling (04:38–05:21)
8. Lantai: tambah part kecil, pipa, decal noda. Decal "a great way for breaking up materials"; warna decal diubah lewat color picker (warna tidak terbaca). Decal pack di deskripsi — [IceGuy 04:38–05:06].
9. Plafon: pipa dengan sedikit tonjolan (extrusion) — [IceGuy 05:12–05:21].

### Hasil akhir Ice Guy (05:36)
Ruang tambang gelap penuh rak berisi barang, tumpukan peti, kain terpal, lampu sorot, noda di lantai, pipa di plafon.

## Bangunan di scene outdoor (BONES)
10. Referensi: bedakan **form reference** (bentuk) dan **style reference** (gaya); sumber Pinterest, ArtStation, Roblox, Google Images; gambar referensi ditaruh sebagai part di Studio. Referensi BONES: rumah kayu dengan jembatan batu dan kolam — [BONES 00:42–01:20].
11. Aset disortir dalam folder ("keep a clean workspace") — [BONES 01:20–01:40].
12. Blockout memakai prinsip "modularity" — [BONES 04:34].
13. **Greyboxing:** blok Part abu biasa untuk posisi rumah dan jembatan; detail menyusul — [BONES 16:52–17:45].
14. BONES memakai bangunan lamanya sendiri (tidak dioptimasi) — [BONES 25:02–25:25]. Hasil akhir: rumah kayu bergaya fantasi dengan kincir air.
15. Jembatan hasil blockout diberi detail dinding batu — [BONES 31:41–32:21].
16. Folder MaterialVariant BONES di MaterialService, "BONES TEXTURE", berisi Grass, Grass2, Ground, Road, Roof2, Wood — [BONES 13:29–14:15]. Cara membuat MaterialVariant: `terrain-material-warna.md`.
17. Pakai rig untuk skala; cek cukup ruang untuk pemain berjalan — [BONES 06:46–07:29, 14:15–15:46].

## Aturan detail yang juga berlaku untuk bangunan
18. Detail harus "make sense" secara fisik; pagar diberi jarak dan variasi, jangan berlebihan — [BONES 26:58–27:55].
19. Sudut adalah tempat paling aman untuk detail — [BONES 28:01–28:16]; detail di sudut — [Holly-Mesh 12:12–13:27].
20. Decal secukupnya, jangan spam ("very chopped") — [OKI 02:59–03:10].
21. Jangan detailkan area yang tidak terlihat pemain; detail di jalur, landmark, area yang dilalui — [OKI 03:32–03:47].
22. Lantai ubin dari Part bertekstur "flexicolor" (warna lewat `Color`); tambah potongan dinding/ubin agar pola berlanjut dan beri "a little bit of texture variation" — [Holly-Mesh 02:59–03:11, 07:52–08:20].
23. Aturan penempatan prop lengkap: `penempatan-detail-prop.md`.

## Tidak terbaca / tidak pasti
- Angka rotasi/skala prop (IceGuy 00:58) tidak terbaca.
- Nama material pengganti rust dan warna decal (IceGuy) tidak terbaca.
- Detail cara membangun rumah BONES tidak diperlihatkan (bangunan lama dipakai).

## Sumber
- *5 Building Tips - Ice Guy*
- *Environmental Art Building Tutorial - BONES*
- *Terrain - Penempatan Detail, Batu, Pohon, Prop*
- *Realistic Terrain Mesh - HollyHollers*
- *Terrain AAA 2025 - OKI*
