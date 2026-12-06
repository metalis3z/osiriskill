# Style Anime (Photoshop)

Disusun dari catatan:
- *UI - Style Anime (Photoshop)* (catatan topik)
- *Anime UI Photoshop - Kek*
- *Import UI ke Studio - Kek* (import desain anime ini, bagian 1:49–3:32)

Nilai bertanda "tidak terbaca" memang tidak ada di catatan. Jangan ditebak.

## Daftar isi
1. Kapan dipakai dan info video
2. Langkah lengkap (Photoshop)
3. Hasil akhir
4. Varian antar sumber
5. Tidak terbaca / tidak jelas
6. Import desain anime ke Studio

---

## 1. Kapan dipakai dan info video
Untuk UI game anime/TD (inventory unit): panel ungu-hitam, outline ungu/pink bercahaya, header berbentuk sapuan tajam, tombol pastel glossy, slot unit berwarna per rarity. Desain dibuat di **Photoshop** (Kek bilang Figma, Affinity, atau software lain juga bisa).

**Video:** The Greatest Anime UI Tutorial on Roblox — kanal Kek, 31:13, upload 2025-12-30, https://youtu.be/BeNTYzzQVcA.
**Bahan:** tekstur dari "free UI pack" milik Kek (link di deskripsi), vektor buatan sendiri, render karakter dari Google. Kek menyebut efek vektor yang lebih besar dari kotaknya sebagai "cartoony dynamic look" (21:59).
**Catatan:** video ini time-lapse; narasi hanya garis besar teknik. Di 25:46 PC Kek crash (file .psd "not compatible with this version of Photoshop"); sisa UI diselesaikan di atas screenshot. Kek menyarankan selalu autosave. Video tidak membahas export atau pemasangan di Studio.

## 2. Langkah lengkap (Photoshop)

### A. Kanvas dan panel dasar
1. Kanvas **1920×1080 px, 72 ppi** (dokumen `5UIsTUT.psd`, status bar 05:30) — 00:48.
2. Fondasi: bentuk acak (rectangle hitam), coba-coba komposisi. Rectangle contoh: W 374 px, H 215 px, X 1291, Y 670, fill hitam, stroke 1 px, corner 0 px — 01:09.

### B. Layer Style panel utama
3. Panel utama diberi Layer Style: inner glow, outer glow, gradient. Blend mode yang disarankan untuk glow: **Overlay, Color Dodge, Linear Dodge** (berlaku di dalam Photoshop sebelum export; lihat varian bagian 4) — 01:12–01:56.
   - 01:27: "Rectangle 2" dengan Stroke, Inner Shadow, Inner Glow, Color Overlay (Blend Normal, Opacity 100, warna merah sementara), dan Gradient Overlay aktif.
   - 01:29: **Outer Glow** Blend Normal, Opacity 100, Noise 0, warna ungu (hex tidak terbaca).
4. Efek dipisah jadi layer sendiri ("Rectangle 2's Inner Shadow"), lalu diberi **Gradient Overlay kilap**: Blend **Overlay**, Opacity 100, gradient putih→hitam, **Reverse** dicentang, Style **Reflected**, Align with Layer dicentang, Angle **55°**, Scale **37%**, Method Perceptual — 01:43–02:01.
5. Dua kotak kanan (panel info unit) dengan gaya outline yang sama: outline putih/pink tebal dengan sudut membulat (zoom 02:45, 03:44). Ukuran tidak terbaca — 02:33–03:45.

### C. Search bar
6. Rectangle hitam W 477 px, H 62 px, X 269, Y 268, corner radius **12 px**, opacity diturunkan (nilai tidak terbaca), teks placeholder "Search..." — 03:47–04:20 (03:57).
7. Ikon search dibuat sendiri: lingkaran + batang membulat, tengah lingkaran dilubangi, lalu dirotasi; putih, di kiri teks "Search..." — 04:06–04:12.
8. Render karakter (dari Google; menurut Kek mungkin dari Anime Last Stand) — 04:22.

### D. Header
9. Bentuk acak di-warp/distort, siluet tajam digambar dengan **Pen tool**, diisi bentuk dalam, gradient, dan shine. Warna isi ungu muda dengan outline hitam — 04:37–06:07.
10. **Drop Shadow** outline header: Blend Normal, hitam, Opacity 100, Angle **90°** (Use Global Light mati), Distance **4 px**, Spread **100%**, Size **0 px** — 05:29–05:31.
11. Tekstur dari UI pack (halftone, pola titik) di-clip ke header (clipping mask), duplikat jadi refleksi dan bayangan; tambah garis kilap ("claw") — 06:40–07:47.
12. Header bisa diimpor terpisah dan ditumpuk di atas search bar lewat ZIndex di Studio ("z-index thing in studio") — 07:45.
13. Coba warna lain di header (aksen kuning/hijau kiri-kanan) dengan Hue/Saturation; belakangan sebagian dihapus — 08:07–08:30.

### E. Judul dan panel info unit
14. Judul "Inventory": dibalik dari teks putih ber-stroke hitam menjadi **teks hitam ber-stroke putih**. Warna teks "hampir sama" dengan background panel utama, tidak murni hitam (hex tidak terbaca) — 08:48–09:31.
15. Panel info unit: "Executioner" (putih), "Mythical" (ungu, lalu pink), "Lv. 25", "Tradable Unit" (hijau), ikon tetes darah dan piala. Vektor buatan sendiri atau dari free vector pack (Pinterest). Ukuran font tidak terbaca — 09:34–11:25.

### F. Tombol close, filter, lock
16. Tombol close: kotak merah → bentuk bergerigi → ikon X putih, ditambah glow. Warna merah-pink (hex tidak terbaca) — 11:43–14:16.
17. Tombol filter dan lock di sebelah search bar. **Ikon hitam diberi stroke dengan mode Overlay** agar menyatu dengan tombol. Kapasitas "49/100": "49" putih, "/100" ungu — 14:21–16:00 (14:44).
18. Edit fondasi: stripe dan shine di kiri, area bawah panel diberi pola belah ketupat (diamond) ungu — 16:07–18:31.

### G. Tombol utama (Equip Best, Teams, Sell Mode)
19. Urutan: bentuk dasar → teks → Gradient Overlay + Inner Glow → kilap → Outer Glow — 18:44–20:14.
20. **Kotak tombol:** Gradient Overlay Blend **Overlay**, Opacity **94%**, hitam→putih, Style Linear, Angle **90°**, Scale **150%** — 18:56.
21. **Teks tombol (glossy, "Layer 41"):**
    - Gradient Overlay: Overlay 100%, Linear, Angle **147°**, Scale **10%** — 19:33.
    - Satin: Normal, hitam, Opacity **47%**, Angle 90°, Distance **6 px**, Size 0, Invert dicentang — 19:37.
    - Drop Shadow: Normal, warna gelap, Opacity 100, Angle 90°, Distance 0, Spread 0, Size **21 px** — 19:41.
    - Bevel & Emboss: Inner Bevel, Smooth, Depth **1000%**, Direction Down, Size **18 px**, Soften 0, Angle 102°, Altitude 37° — 19:44.
22. Varian warna tombol: duplikat lalu **Hue/Saturation** — 20:00.
23. Tombol yang lebih glowy/terang lebih sering diklik; yang gelap dan kontras cocok untuk hal dramatis — 19:14.
24. Grid tombol aksi unit (Equip, Lock/Favorite, Feed, Upgrade, Merge/Lock, Sell) dengan warna berbeda (hijau, biru, merah, pink, hijau-tosca, kuning) — 20:28–21:08.

### H. Statistik unit (stat pill)
25. Ikon vektor + angka ("256.2K", "18.5s", "144"), font **Montserrat ExtraBold** (21:30). Box tidak transparan, diberi stroke, gradient di warna bawah dan gradient di stroke. **Vektor dibuat lebih besar dari box.** Label tier ("SSS+", "A+", "B+") di atas — 21:15–23:05.
26. Gradient Overlay stat hijau: Blend Normal, Opacity 100, gradient hijau muda→hijau, Linear, Angle **145°**, Scale **150%** — 22:13. Box kedua pink-kuning, ketiga biru-ungu.
27. Ikon bintang (favorite) dan gembok kuning di samping render; ikon gembok tombol diperbaiki — 23:17–24:18.

### I. Grid slot unit
28. Kotak putih disusun lalu diubah jadi slot gelap. Slot terpilih merah-pink dengan garis diagonal dan outline putih (seleksi/hover); outline putih muncul saat hover/klik agar terasa "bouncy" — 24:20–25:45 (24:43).
29. Slot berisi render unit, ikon (darah, bintang, centang, gembok, piala), teks "Lv. 24" + nama ("X Assassin") — 26:17–29:58.
30. Warna slot per rarity: **merah = mythical, oranye = legendary, hijau = uncommon** — 28:55 / 29:00.
31. Saran UX (27:44): beri ruang teks untuk nama unit panjang; kurangi kolom dari 6 ke 5 agar kotak dan teks bisa lebih besar; atur vektor agar tidak menabrak teks.

## 3. Hasil akhir
Panel Inventory gelap (ungu-hitam) dengan outline ungu muda bercahaya. Header "Inventory" berbentuk sapuan tajam ungu-pink dengan garis kilap; di sudut kanannya tombol close X merah bergerigi. Di bawahnya search bar, tombol filter dan lock pink, serta "49/100". Grid unit 6 kolom berwarna per rarity (merah, oranye, hijau); bagian bawah tombol "Equip Best" (hijau), "Teams" (pink), "Sell Mode" (kuning). Panel kanan: info unit (nama, rarity, level, tradable), render karakter, bintang dan gembok, tiga stat pill berwarna dengan label tier, grid 2x3 tombol aksi berwarna. (Kek menjual file UI ini 4.99$, 30:40.)

## 4. Varian antar sumber
| Hal | Anime UI Photoshop | Pixel UI | Import UI ke Studio |
|---|---|---|---|
| Blend mode glow | Overlay / Color Dodge / Linear Dodge disarankan di Photoshop (01:12) | Outer Glow Normal karena "Roblox doesn't support any other blend mode" (16:20) | Glow di-export sebagai layer terpisah, diberi fill putih, diwarnai di Studio (10:20, 18:52) |
| Jumlah kolom grid unit | Disarankan 5 (27:44) | – | Hasil import 6 per baris (2:21) |

## 5. Tidak terbaca / tidak jelas
- Hex warna semua elemen (ungu panel, outline, header, merah close, warna teks judul); hanya terlihat dari color picker.
- Nilai Stroke, Inner Shadow, Inner Glow panel utama (dialog terbuka di tab lain).
- Ukuran dan opacity search bar, ukuran font, ukuran tombol.
- Sebagian besar video time-lapse tanpa narasi (mis. 06:06–07:23, 12:05–14:21, 22:21–24:43); urutan klik detail tidak pasti.

## 6. Import desain anime ke Studio
Cara memecah, export, dan meng-import desain anime ini dicontohkan di video "Roblox UI Importing Masterclass" (Import UI ke Studio - Kek) bagian 1:49–3:32:
- Export (timelapse 1:49:17–1:51:51): ikon & trait dikelompokkan untuk export; glow diwarnai putih (grayscale); semua teks dilewati. Detail export ada di `export-upload-aset.md`.
- Import satu-ke-satu (HolderFrame, Overview, ContainerFrame, grid kartu, tombol): `layout-scaling-studio.md` bagian "Resep 2".
