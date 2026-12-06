# Export dan Upload Aset UI

Disusun dari catatan:
- *UI - Export dan Upload Aset* (catatan topik)
- *Import UI ke Studio - Kek* (02:12–26:11, 1:10:18–1:14:21, 1:49:17–1:53:35)
- *Beginner Guide Roblox GUI - Kek* (09:25–13:48)
- *Sprite Sheet - Kek* (01:28, 06:30–08:05, 36:39)

## Daftar isi
- Aturan user (data pribadi di gambar)
- A. Aturan export
- B. Export per software (Photoshop, Figma, Affinity, Photopea)
- C. Ikon/glow yang akan diwarnai (grayscale putih)
- D. Ikon dengan outline (Photoshop)
- E. Upload ke Roblox
- F. Contoh export lengkap (Anime Inventory)
- Varian antar sumber
- Tidak terbaca / tidak jelas

Setelah upload, penyusunan di Studio dilanjutkan di `layout-scaling-studio.md`; aturan khusus gambar sprite sheet di `sprite-sheet-animasi.md`.

---

## Aturan user (bukan dari catatan)
Gambar yang di-upload ke Roblox **tidak boleh memuat data pribadi**: nomor telepon, nama orang, alamat. Akun user pernah kena moderasi karena ini. Cek setiap PNG sebelum upload; bila ada, hapus/ganti dulu atau tanyakan ke user.

## A. Aturan export
1. Export berbeda per software, import selalu sama: punya PNG lalu tiru struktur desain 1:1 di Studio — Import UI ke Studio 02:12.
2. **Selalu PNG**; JPG tidak mendukung transparansi (latar jadi opaque) — Import UI ke Studio 03:13.
3. **Jangan export teks**; teks dibuat di Studio (TextLabel) agar bisa diedit. Pengecualian: font tidak ada di Roblox dan teks tidak perlu diedit → rasterize lalu export — Import UI ke Studio 04:14.
4. **Ukuran maksimal 1024×1024**; lebih besar di-downsize Roblox, jadi potong UI besar menjadi beberapa bagian — Import UI ke Studio 05:40. Sprite Sheet 01:28: di atas 1024 "lose quality"; menurut Kek mungkin bisa sampai ~1.4K tanpa terlalu banyak kehilangan kualitas, tapi disarankan ≤1024.
5. **Upload memakai akun alt**, bukan akun utama (alasan: risiko moderasi) — Import UI ke Studio 05:09.

## B. Export per software

### Photoshop
6. Sembunyikan layer teks → pilih layer satu elemen (mis. header: gradient overlay, texture, dsb.) → **Ctrl+E** / Merge Layers → rename (nama layer = nama file, mis. `headerbg`) → klik kanan > **Quick Export as PNG** — Import UI ke Studio 07:40–09:20.
7. **Glow:** klik kanan efek glow pada group/layer > **Create Layer** → glow jadi layer terpisah → Quick Export as PNG (`cross button glow`); tombol di-export terpisah (`cross button`) — Import UI ke Studio 10:20–10:56.
8. **Mask:** klik kanan > **Apply Layer Mask** sebelum export (atau Delete Layer Mask bila tidak mau mask) — Import UI ke Studio 11:10–11:58.
9. Alternatif: crop kanvas tepat ke ukuran elemen lalu **File > Save a Copy** — Beginner Guide 12:12–12:30.
10. Untuk sprite sheet: File > Save a Copy (bukan Quick Export) agar seluruh kanvas tersimpan — Sprite Sheet 07:08, 36:39. Sebelum ekspor sembunyikan background dan kotak checker bantu — Sprite Sheet 06:52.

### Figma
11. Pilih main frame + header → **Ctrl+G** → sembunyikan semua layer teks → panel Export kanan bawah → **PNG, ukuran 1x** → Export — Import UI ke Studio 13:30–13:52.
12. **Glow cara 1:** duplikat frame rounded-rectangle, taruh paling bawah, Effects > Drop shadow X 0, Y 0, Blur 30, Spread 20, Color 000000 100% (14:52); lalu satu fill dihapus, fill lain diubah ke **0.1%**, stroke disembunyikan. Warna shadow lalu diganti (nilai tidak terbaca) — Import UI ke Studio 14:16–15:30.
13. **Glow cara 2 (disebut lebih baik):** duplikat, taruh paling bawah, Effects > **Layer blur 30 "atau mungkin 50"** (ucapan; panel tidak terbaca), hapus stroke & fill tertentu; duplikat glow 2× agar lebih terang, Ctrl+G, rename `glow`, export — Import UI ke Studio 15:47–16:58.

### Affinity
14. Sembunyikan teks, rename layer (`title bar`), Export PNG. Layer dengan efek (inner shadow dll.) → **Rasterize** dulu — Import UI ke Studio 17:20–18:06.
15. **Glow:** tambah glow via Effects, sembunyikan stroke, ubah fill jadi **putih** → export PNG putih, warnai nanti di Studio (ImageColor3 atau UIGradient) — Import UI ke Studio 18:52–19:39.

### Photopea
16. Merge layer → **Convert to Smart Object** → double-click → File > Export as PNG. Alternatif File > Export Layers (filter nama `-e-`). Glow: klik efek > Create Layers; matikan Auto Select bila tidak bisa memilih. **Kek tidak menyarankan Photopea** — Import UI ke Studio 20:03–21:59.

## C. Ikon/glow yang akan diwarnai (grayscale putih)
17. Upload ikon/glow berwarna **putih murni**, warnai di Studio (ImageColor3 / UIGradient). Desaturate saja salah (jadi abu, warna terang tidak tercapai) — Import UI ke Studio 1:10:18–1:14:21.
18. Photoshop: Image > Adjustments > **Levels**, geser sampai putih penuh; contoh input **3 / 1.00 / 148** (terbaca 1:13:29).
19. Roblox mewarnai dengan blend **multiply**.

## D. Ikon dengan outline (Photoshop) — Beginner Guide
20. (Contoh demo efek, 09:25–10:14) Photoshop UI Essentials gratis: rectangle dengan gradien kuning-pink, rasterize, tempel halftone, rasterize, clipping mask, sharpen 2x, blend Overlay (warna gradien tidak terbaca).
21. File > New, rasio 16:9 → **1920×1080** — 10:31–10:45.
22. Cari ikon permata di Pinterest, Copy Image, tempel ke Photoshop — 10:51–11:13.
23. Hapus background dengan **Magic Wand Tool + Delete**, haluskan tepi sedikit — 11:15–11:29.
24. Layer Style > **Stroke**: Size sekitar **20** (ucapan "something like 20 maybe"; angka di layar terlalu kecil), Position **Outside**, Blend Mode Normal, Opacity 100%, Fill Type Color, hitam — 11:33–11:41.
25. Cek ukuran: duplikat layer sebagai cadangan, rasterize, tempel screenshot game, kecilkan ikon ke ukuran sebenarnya untuk menilai tampilannya — 11:44–12:04.
26. Ekspor: klik kanan > Quick Export as PNG, atau File > Save a Copy setelah crop kanvas tepat ke ukuran ikon — 12:12–12:30.

(Untuk ikon bitmap di Figma, lihat `style-cartoony-stud-figma.md` bagian Stud langkah 23–26: plugin "Vectorize Bitmap - Trace Image".)

## E. Upload ke Roblox
27. Game harus sudah disimpan ke Roblox dulu (contoh nama "UI tutorial") — Beginner Guide 12:33–12:50.
28. **Home > Asset Manager > Images > ikon Bulk Import** → pilih banyak file → klik kanan gambar > **Copy ID to Clipboard** → tempel ke properti `Image` — Import UI ke Studio 23:27–24:39; Beginner Guide 12:56–13:08; Sprite Sheet 08:05 ("Copy Asset ID").
29. Bulk Import banyak file sekaligus: Asset Manager > Bulk Import → Ctrl+A → Enter (pakai akun alt) — Import UI ke Studio 1:51:51.
30. Alternatif: **create.roblox.com > Creations > Development Items > Decals > Upload Asset** → titik tiga > **Copy Asset ID** — Import UI ke Studio 25:02–26:11.
31. Contoh hasil di properti Image: `rbxassetid://75269150866624` — Beginner Guide 13:14–13:48.

## F. Contoh export lengkap (Anime Inventory) — Import UI ke Studio 1:49:17–1:51:51
Timelapse: ikon & trait dikelompokkan untuk export; glow diwarnai putih (grayscale); semua teks dilewati. Langkah per layer tidak terbaca. Lanjutan import ada di `layout-scaling-studio.md` Resep 2.

## Varian antar sumber
| Hal | Import UI ke Studio | Sprite Sheet | Beginner Guide |
|---|---|---|---|
| Cara export Photoshop | Quick Export as PNG (07:40) | File > Save a Copy; Quick Export As tidak dipakai (06:30, 36:39) | Quick Export as PNG atau crop + Save a Copy (10:31–12:30) |
| Batas ukuran | 1024×1024, lebih besar di-downsize (05:40) | 1024×1024 disarankan; menurut Kek mungkin ~1.4K masih tanpa banyak kehilangan kualitas (01:28) | – |

Blend mode glow antar style (lihat juga file style):
| Anime UI Photoshop | Pixel UI | Import UI ke Studio |
|---|---|---|
| Overlay / Color Dodge / Linear Dodge di Photoshop (01:12) | Outer Glow Normal karena "Roblox doesn't support any other blend mode" (16:20) | Glow layer terpisah, fill putih, diwarnai di Studio (10:20, 18:52) |

## Tidak terbaca / tidak jelas
- Nilai Layer blur Figma (glow cara 2) hanya diucapkan "30 atau mungkin 50".
- Warna drop shadow Figma setelah diganti tidak terbaca (awalnya 000000 100%).
- Size stroke ikon Photoshop (Beginner Guide): hanya ucapan "something like 20 maybe".
- Bagian 1:49:17–1:51:51 timelapse; langkah per layer tidak terbaca.
