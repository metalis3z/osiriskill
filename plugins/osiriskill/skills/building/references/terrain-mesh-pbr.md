# Terrain - Terrain Realistic dari Mesh PBR

Daftar isi:
1. Kapan dipakai
2. Kode sumber
3. Rencana biome (OKI)
4. Aset PBR dan cara kerja SurfaceAppearance
5. Membangun dari referensi (HollyHollers: lantai, tanah, batu, transisi, kerikil, decal, foliage, pohon)
6. Detail khas biome (OKI)
7. Performa mesh vs Terrain Roblox (Holly-WhyNot)
8. Varian antar sumber
9. Tidak terbaca / tidak pasti
11. Sumber

## Kapan dipakai
Untuk area realistic (hutan, salju, gurun/canyon, jalan taman) yang dibangun dari **MeshPart/Part bertekstur PBR**, bukan voxel Terrain Roblox. Terrain Roblox hanya dipakai sebagai pelengkap ("to complement my existing mesh terrain" — [Holly-WhyNot 09:57–10:21]; kreator hanya memakai "very minimal terrain" — [Holly-WhyNot 00:33–00:45]).

- Kalau ingin tetap memakai voxel dengan nuansa realistic: `terrain-bentuk-dasar.md` dan preset gelap RKGAM3ZS di `terrain-material-warna.md`.
- Aturan umum penempatan: `penempatan-detail-prop.md`.

## Kode sumber
| Kode | Catatan sumber |
|---|---|
| Holly-Mesh | `Realistic Terrain Mesh - HollyHollers` (21:16, upload 2026-01-23; subtitle tertanam, sebagian kalimat terpotong) |
| Holly-WhyNot | `Why Not Roblox Terrain - HollyHollers` (12:06, upload 2026-01-16; video opini, bukan tutorial) |
| OKI | `Terrain AAA 2025 - OKI` (6:18, upload 2025-06-14; video tips, bukan langkah demi langkah) |

## Rencana biome
1. Masalah umum yang dihindari: terrain biasa + pohon low poly (contoh buruk: cemara low poly berjajar) — [OKI 00:13–00:27]. Bagian skybox/efek di daftar masalah itu milik skill `lighting`.
2. Tentukan biome dan jenisnya sebelum menaruh apa pun — [OKI 00:28–02:00]:
   - **Hutan:** tentukan jenis (dense, small, atau hilly forest). Intinya "diversity", yaitu banyak jenis pohon (teks layar "DIVERSITY", 00:51). Pohon harus ditempatkan natural (contoh buruk di layar: "Copy and pasted trees??", "Floating??", 00:57).
   - **Salju:** pikirkan aspek lingkungan salju dulu: area berbukit, gunung, pohon mati karena iklim — 01:01–01:20.
   - **Gurun:** gurun biasa = bukit pasir polos; canyon = pasir merah dan batu. Cari referensi (Google Images "desert") — 01:47–02:00.
3. Fungsi biome untuk gameplay — [OKI 03:47–04:50]:
   - gurun → survival / wasteland / post-apocalyptic;
   - hutan → fantasy / adventure / horror;
   - salju → atmosferik, lambat, survival, eksplorasi damai.
4. Penutup OKI: "intention"; terrain harus melayani gameplay (memandu pemain, visibilitas, gerak); boleh gabung biome; latihan — [OKI 04:52–05:56].

## Aset PBR dan cara kerja SurfaceAppearance
5. Cari aset PBR di Toolbox (Models):
   - "PBR nature" — [Holly-Mesh 01:01].
   - Hutan: "PBR Nature" → "PBR - Nature pack" (pohon & semak realistic) — [OKI 00:41].
   - Salju: "Snow PBR" → "snow pbrs" (hasil lain terlihat: "PBR Tree With Snow", "PBR Snow") — [OKI 01:24].
   - Gurun: "Desert PBR" → "Desert PBR" (ground dan rocks; hasil lain terlihat: "PBR Desert Rock", "PBR Desert Plants", "PBR Desert Terrain", "DESERT PBR PACK") — [OKI 02:09–02:15].
   - Pembuat/ID pack tidak terbaca.
   - Holly-WhyNot menyimpan koleksi mesh batu, tanah, rumput, salju dengan "realistic texture maps" di "realistic nature file" — [Holly-WhyNot 00:33–00:50]. Holly-Mesh memakai koleksi aset pribadi (contoh nama di Explorer: `Meshes/PolygonNature_Prop_StoneWall…`, LargeGrassCluster, LightPurpleBush, LongFernGreen2, Milkweed 3); nama/ID tidak bisa dibagikan karena lisensi.
6. Cara kerja PBR di Roblox — [Holly-Mesh 01:24–02:16]:
   - Tekstur PBR punya beberapa map. Map yang terlihat di layar: Opacity, Displacement, Albedo, Ambient Occlusion, Roughness, Normal, Specular, Specular Level.
   - Di Roblox: masukkan `SurfaceAppearance` ke MeshPart.
   - Isi ColorMap, NormalMap, RoughnessMap (matte → glossy), dan MetalnessMap.
   - Mesh PBR "very realistic". Untuk build stylized dibutuhkan stylized PBR meshes — [Holly-Mesh 02:19–02:32].

## Membangun dari referensi (Holly-Mesh)
Hasil Holly-Mesh: tangga batu abu kebiruan di antara semak bunga ungu, pakis, rumput, dan pohon cemara di atas tanah serpihan kayu cokelat kemerahan, berbatasan dengan lantai ubin batu; sangat mirip foto referensi.

7. Ambil satu referensi foto (Pinterest; contoh: tangga batu, semak pinus rendah, pohon cemara). Kerjakan "from what's closest to what's furthest away from me" — [Holly-Mesh 02:44]. Referensi tidak membuat kurang kreatif — [Holly-Mesh 10:42–12:05]. OKI: pakai referensi foto nyata atau game (Red Dead Redemption 2, The Long Dark, Breath of the Wild) untuk mempelajari layout dan penempatan objek — [OKI 02:43–02:58].
8. Lantai batu — [Holly-Mesh 02:59–03:11]:
   - Part dengan tekstur ubin batu. Tekstur "flexicolor": warna diatur lewat properti `Color` part.
   - Dibuat "pretty gray stone color" mengikuti referensi. Warna awal di picker [248, 245, 227] (03:15); nilai akhir tidak terbaca.
9. Tanah — [Holly-Mesh 03:20–03:40]:
   - Tambah wedge, lalu cari tekstur ground (tanah/serpihan kayu).
   - Warna tanah "deep red brown", "a little more red". Contoh terbaca saat mengatur: [108, 88, 86] / Hex #6c5856 (03:30).
   - Atur kontras tanah–lantai; brightness lantai diturunkan.
10. Batu dari koleksi mesh — [Holly-Mesh 03:44–05:17]:
    - Batu lama dibuang SurfaceAppearance-nya bila warnanya tidak cocok, lalu diberi `Color` agar sama dengan batu lain (03:44, 04:45–05:02).
    - Batu diwarnai sedikit lebih biru agar cocok dengan referensi (04:03–04:08).
    - Batu bertumpuk untuk tangga: "Texture variation is very, very important", "In nature, very few things are repeated perfectly"; pakai variasi rotasi (angka tidak terbaca) (04:13–04:28).
    - Tangga batu selesai di 05:17.
11. Transisi antar permukaan — [Holly-Mesh 05:24–08:42]:
    - Mesh moss (tanpa moss) dipakai sebagai gundukan.
    - Mesh tanah bertekstur dipakai sebagai "overflow of dirt" ke lantai batu; warnanya disalin dari tanah.
    - Mesh bertekstur di-upsize untuk sebaran detail tanah. Peringatan di layar: "it's not great for performance" (06:38).
    - Pebbles (kerikil) di antara tanah dan batu; warna sama dengan batu, lalu "darken it and make it a little bit more brown" (06:45–07:16).
    - Tidak ada satu pun batu yang melayang; "It takes seconds to correct it" (07:21–07:39).
    - Lantai ubin: tambah potongan dinding/ubin agar pola berlanjut, brightness dinaikkan, "a little bit of texture variation" (07:52–08:20).
    - Grime decals (transparansi diatur, nilai tidak terbaca), warnanya disamakan dengan tanah agar ada gradasi tanah–lantai (08:23–08:42).
12. Foliage — [Holly-Mesh 08:52–17:41], aturan lengkap di `penempatan-detail-prop.md`:
    - Mulai dari rumput "growing in between the cracks" (08:52–09:07).
    - Tanaman di sekitar batu; warna disesuaikan karena "way too green" (referensi kebiruan). "I prefer doing the big groups first", lalu grup kecil (09:14–09:35).
    - Tempatkan manual satu per satu; brush tool plugin tidak dipakai "because it just doesn't work" (hasil tidak berakhir di tempat yang dimaksud, "annoying and inefficient"). Lebih lama, hasil lebih bagus (09:40–10:01).
    - Tanaman tinggi/batang, pakis, tanaman kecil; boleh "a little messy and overgrown" (10:09–10:33).
    - Banyak jenis tanaman tumpang tindih; tutupi bagian bunga yang hijaunya tidak disukai; tanaman kecil di celah; detail di sudut (12:12–13:27).
    - Daun gugur (aset gratis di Toolbox) disebar di atas batu dan tanah (13:30–13:52).
    - Batu kecil di tanah, tidak boleh melayang (14:09–14:21).
    - Nettles dan rumput tinggi; skala dari besar langsung ke kecil (14:31–14:55).
    - Pohon (cemara) ditempatkan sesuai referensi; tanaman sama dikelompokkan berulang di beberapa titik ("bees and birds carry around seeds") (15:00–17:41).
13. Cek akhir "no floating foliage"; bandingkan hasil dengan referensi — [Holly-Mesh 18:05–18:26].

## Detail khas biome (OKI)
14. - Salju: aturan "very important": salju menumpuk, jadi beri patch/tumpukan salju di sudut dan area tertentu (contoh: mobil/benda tertimbun salju) — [OKI 01:32–01:47].
    - Canyon: buat retakan kecil atau tikungan di tempat yang "awkward" — [OKI 02:17–02:22].
    - Decal dan tekstur untuk jalan tanah, tumpukan salju, moss, retakan, erosi tanpa modeling ("lightweight"). Jangan spam ("very chopped") — [OKI 02:59–03:10].
    - Tips umum: jangan baris rapi/jarak sama; pakai rotasi, skala, randomness; batu yang sama diputar sedikit atau dibenamkan ke tanah terasa baru — [OKI 02:24–02:43].
15. Jangan detailkan area yang tidak terlihat pemain. Detail untuk jalur, landmark, dan area yang dilalui; latar boleh lebih longgar (alasan: optimasi) — [OKI 03:32–03:47].

## Performa mesh vs Terrain Roblox (Holly-WhyNot)
Klaim di bawah adalah pendapat kreator. Tidak ada angka FPS atau benchmark di video.
16. Bantahan terhadap anggapan "PBR meshes WAY more laggy than Roblox's terrain tools" — [Holly-WhyNot 03:12–03:23]. "using meshes to terrain" lebih ringan? "Yes!", tetapi terrain sangat realistic tetap akan lebih lag — [Holly-WhyNot 05:58–06:08].
17. Alasan utama: **LOD**, yang mengubah detail mesh berdasarkan jarak. Contoh di layar: 69,451 / 2,502 / 251 / 76 triangles — [Holly-WhyNot 06:34–06:49].
18. Atur di properti MeshPart: `RenderFidelity` → Automatic / Performance / Precise; dipilih **Performance** ("less detail = less lag"). Untuk terrain "you DON'T have any control over this" — [Holly-WhyNot 06:53–07:21]. Contoh MeshPart: RenderFidelity Performance (07:19); MeshSize 88.673, 179.13, 87.301.
19. Terrain juga punya LOD, tapi "objectively worse"; satu-satunya kontrol adalah Graphics Quality di sisi pemain ("user-end") — [Holly-WhyNot 07:24–07:41].
20. Collision/physics terrain membuat lag (contoh postingan DevForum "Roblox terrain brings extreme lag to server sided physics") — [Holly-WhyNot 07:46–08:07].
21. Dengan mesh, collision bisa dimatikan: "Turn CanCollide off on meshes" yang tidak perlu diinjak. Contoh MeshPart "Snow Road1": CanCollide off, CanTouch on, CollisionFidelity Default, Anchored on — [Holly-WhyNot 08:10–08:33].
22. Bidang datar terrain "has thousands" segitiga, padahal "literally only needs two triangles". Contoh kubus: "about 112 triangles" vs ribuan di terrain — [Holly-WhyNot 08:43–09:12].
23. Terrain dibuat untuk dinaikkan/diturunkan sehingga segitiga ekstra ada di mana-mana; fisika dihitung untuk tiap segitiga; tetap dirender walau tidak dilihat — [Holly-WhyNot 09:14–09:43].
24. "Roblox Mesh Terraining" vs "Roblox Studio Terraining": mesh "looks better and performs better"; peta besar yang memakai terrain saja "so memory-intensive" — [Holly-WhyNot 10:30–10:42].

## Varian antar sumber
| Hal | Sumber A | Sumber B |
|---|---|---|
| Lag mesh vs Terrain Roblox | "Is it more laggy? Probably." [Holly-Mesh 20:23] | Mesh lebih ringan karena LOD bisa diatur, collision bisa dimatikan, dan bidang terrain datar punya ribuan segitiga; terrain sangat realistic tetap lebih lag [Holly-WhyNot 05:58–09:43] |
| Menaruh foliage | Manual satu per satu; brush tool plugin "doesn't work" [Holly-Mesh 09:40] | Tidak dibahas cara menaruh; hanya hasil acak/natural [OKI 02:24] |
| Tanah biome | Part/wedge flexicolor [Holly-Mesh 02:59] | Tidak jelas apakah Terrain Roblox atau mesh pack [OKI] |
| Brush terrain | — | Holly-WhyNot mengakui memakai "floating ball" untuk grow terrain, lebih mudah daripada ratusan mesh manual; "is it worth it?" [Holly-WhyNot 02:42–02:57] |

## Tidak terbaca / tidak pasti
- Nilai warna akhir lantai batu, batu, kerikil, dan transparansi decal tidak terbaca (hanya angka saat picker digeser).
- Nama/ID aset mesh, tekstur, dan decal Holly-Mesh tidak ditampilkan (aset pribadi, sebagian dibeli).
- OKI tidak memperlihatkan proses build; tidak ada nilai brush, material, atau ukuran. Pembuat/ID pack PBR tidak terbaca.
- Apakah tanah di biome OKI memakai Terrain Roblox atau mesh dari pack tidak dijelaskan.
- Holly-WhyNot: nilai properti Terrain (00:28) dan setting brush Terrain Editor (09:57) tidak terbaca.

## Sumber
- *Terrain - Terrain Realistic dari Mesh PBR*
- *Realistic Terrain Mesh - HollyHollers*
- *Why Not Roblox Terrain - HollyHollers*
- *Terrain AAA 2025 - OKI*
