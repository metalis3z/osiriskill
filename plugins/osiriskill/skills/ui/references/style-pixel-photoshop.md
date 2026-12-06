# Style Pixel (Photoshop)

Disusun dari catatan:
- *UI - Style Pixel (Photoshop)* (catatan topik)
- *Pixel UI - Kek*

Nilai bertanda "tidak terbaca" atau hanya "ucapan" ditulis apa adanya. Jangan ditebak.

## Daftar isi
1. Kapan dipakai dan info video
2. Inti teknik
3. Langkah lengkap bagian (i) (dinarasikan)
4. Bagian (ii) timelapse
5. Hasil akhir
6. Varian antar sumber
7. Tidak terbaca / tidak jelas

---

## 1. Kapan dipakai dan info video
Untuk UI pixel bergaya rogue-like/gothic (acuan yang disebut: Rogue Lineage, Deepwoken): monokrom (hitam, putih, abu-abu) dengan aksen merah/biru di health bar, garis 1 px tajam, ornamen sudut simetris, background tekstur grunge. Desain di **Photoshop** (Photopea disebut juga punya pencil tool; Figma tidak cocok karena "Figma is a vector application"). Untuk paruh kedua Kek menyebut drawing tablet.

**Video:** The Greatest Pixel UI Tutorial on Roblox — kanal Kek, 1:36:54, upload 2026-02-18, https://www.youtube.com/watch?v=hx1rF9Hh0iM.
Video tidak membahas import/export ke Studio; untuk itu lihat `export-upload-aset.md`.

## 2. Inti teknik (menurut Kek)
- Gambar dengan **Pencil Tool** (bukan Brush) dan tebal **1 px**. Brush tetap lembut walau Hardness 100.
- Tambahkan **Stroke 2 px hitam** di Layer Style.
- Pakai **Symmetry** supaya ornamen simetris.
- Bagian (ii) memakai teknik yang sama: stroke dan pencil tool, ditambah outer glow, inner glow, dan drop shadow.

## 3. Langkah lengkap bagian (i) (00:00–1:02:34)

### A. Kanvas dan background grunge
1. File > New: Width 1920 px, Height 1080 px, Resolution 72 Pixels/Inch, RGB Color 8 bit — 00:19–00:22.
2. Klik kanan Background > Layer from Background — 00:24.
3. Cari "grunge texture" di Google, paste (Ctrl+V) di layer baru. Ctrl+J duplikat, Flip Vertical, merge. Duplikat lagi, Flip Horizontal, merge. Perbesar dan warp (Ctrl+klik vertex) — 00:41–01:31.
4. Filter > Sharpen, blending mode Normal > **Overlay**, opacity "30, maybe 50" (ucapan) — 01:54–02:17.
5. Vignette: Elliptical Marquee, isi warna (G), Ctrl+D, center. Ctrl+klik thumbnail, Ctrl+Shift+I (inverse), layer baru, isi hitam, Filter > Blur > Gaussian Blur. Opacity vignette "something like 60" (ucapan) — 02:22–03:10.
6. Adjustments > Brightness/Contrast pada tekstur, naikkan contrast dan brightness ("from 30, we'll keep it 40", ucapan) — 03:15–03:36.
7. Tekstur kedua dari Google di bawah vignette: Sharpen, Overlay, Ctrl+I (invert), opacity "30 maybe" (ucapan) — 04:21–05:00.
8. Merge semua jadi satu layer background. Ctrl+A, Lasso (L), klik kanan > Layer via Cut supaya isinya pas kanvas, hapus layer lama — 05:05–05:40.

### B. Pencil Tool
9. Klik kanan ikon Brush, pilih **Pencil Tool**; hasil tajam per piksel. Toolbar Pencil: Mode Normal, **Opacity 100%, Smoothing 0%** (06:20); garis 1 px — 05:44–06:33.

### C. Toolbar 5 slot
10. Rectangular Marquee + Shift (persegi), isi hitam dengan Paint Bucket, Ctrl+D, Ctrl+A, V lalu center. Alt+drag vertex ke bawah — 06:54–07:25.
11. Layer baru > Blending Options > **Stroke**: Size **2 px**, Position **Outside**, Blend Mode Normal, Opacity 100%, Fill Type Color, hitam — 07:37–07:47. Stroke disebar ke elemen lain dengan Copy/Paste Layer Style (07:44).
12. Pencil (B), tahan Shift, garis 1 px mengelilingi kotak — 07:54–08:03.
13. **Symmetry** (ikon kupu-kupu di toolbar Pencil/Brush) > **Dual Axis**, kotak di tengah kanvas; apa pun yang digambar tercermin ke 4 sisi (garis guide biru di tengah, 08:44). Vertical/Horizontal untuk ornamen satu sisi — 08:23–08:48.
14. Desain ornamen terdiri dari 3 layer; satu layer di atas untuk bentuk tambahan — 09:33.
15. Layer ornamen > **Gradient Overlay**. Inner Shadow dicoba (11:20: Multiply, Opacity 32%, Angle −90, Use Global Light off, Distance 5 px, Choke 100%, Size 0 px) lalu dimatikan. Gradient Overlay akhir: opacity **46** (ucapan 11:24, terbaca 46 di dialog 14:28), Linear, Reverse on, Angle 90, Scale 124% (14:28) — 10:08–11:27.
16. Symmetry dimatikan. Kosongkan ruang untuk angka dengan Marquee lalu Pencil hitam — 11:46–12:08.
17. Text (T), font **Alagard**, angka "6". Stroke teks 2. Size awal 24, lalu "28 maybe or 30" (ucapan) — 12:26–12:48.
18. Duplikat slot, jarak **5 px** (panah ditekan 5 kali), total 5 slot, group, center (Ctrl+A). Nomor 1–5 — 13:09–14:06.
19. Gradient Overlay kotak slot: scale dinaikkan, reverse, opacity 15 ("something like 15", ucapan). Stroke layer bawah dihapus. Copy/Paste Layer Style ke semua slot — 14:22–14:52.
20. Bayangan di belakang toolbar: Marquee, isi hitam, Filter > Blur > **Motion Blur** angle 0, opacity 50 (tombol 5), Gaussian Blur — 15:14–16:01.
21. Gradient overlay slot diturunkan ke 10. **Outer Glow blend Normal** "cuz Roblox doesn't support any other blend mode". Dialog awal (16:30): Normal, Opacity 100%, Spread 3%, Size 5 px, Range 12%, putih; lalu size dan range dinaikkan, opacity "something like 10" (ucapan). Nilai akhir size/range tidak terbaca — 16:20–16:51.

### D. Frame Inventory
22. Main frame Inventory: kotak hitam besar, opacity **60**. Layer baru dengan Stroke 2, Pencil size 1 — 17:05–17:52.
23. Ornamen hanya di sudut frame ("better practice… so people can focus on the contents") — 18:08–19:30.
24. Ornamen tanpa symmetry diperbaiki: potong, Ctrl+J, Flip Horizontal/Vertical ke 4 sisi. Merge layer hitam, Copy layer style, Clear layer style, merge, Paste layer style. Ruler Ctrl+R di tengah — 19:51–21:51.
25. Title bar: persegi putih 1 px. Cara lain: Marquee, isi putih, Ctrl+klik, Select > Modify > **Contract 1 px**, Delete — 22:09–22:43.
26. Isi kotak, ubah ke putih, opacity **20**. Teks "INVENTORY" kapital putih, di-center. Font diganti beberapa kali (nama akhir tidak terbaca) — 22:58–23:52.
27. Efek pencil putih di title bar dengan **vertical symmetry**. Layer mask berisi kilau sangat transparan — 24:06–25:59.

### E. Search bar dan grid item
28. Search bar: kotak hitam opacity 50. Teks "Search..." size "30 maybe", opacity "50 40". Kek: sebaiknya pakai font yang ada di Roblox Studio (cek daftar FontFace di TextLabel); di sini ia memakai custom font karena tidak di-import — 26:43–27:31.
29. Garis stroke search bar diredam dengan Gradient Overlay. Terbaca (28:08): Normal, **Opacity 61%**, gradient hitam > abu-abu, Reverse on, Style **Reflected**, Angle **100**, Scale **150%**. Ucapan: "darker… something like 92 maybe" — 27:53–28:16.
30. Container item: jarak dari search bar dihitung dengan Shift+panah (10 px per tekan) = **23 px**, sama di bawah. Ukuran dicek dengan selection marquee, kurang 8 px lalu ditarik. Opacity box 50. Preferences > General > "Use Legacy Free Transform" **dinonaktifkan** (31:00) — 28:39–31:22.
31. Lebar title bar diperpanjang: ruler di tengah, Layer via Cut, geser masing-masing sisi **22 px**, hapus kelebihan — 31:32–32:58.
32. Slot item: kotak putih di kiri-atas, padding 14 px, opacity 12 ("20 … 12 works for me"). Duplikat dengan jarak 14 px (10+4), grid 4 kolom. Layer mask untuk efek scroll — 33:00–34:34.

### F. Leaderstats
33. Leaderstats kanan atas, **tidak menempel ke tepi atas** karena "Roblox has a GUI that is going to cover the top right". Motion blur, mask dengan Brush lembut untuk fade bawah, lalu Sharpen — 35:00–36:30.
34. Scrolling bar 1 px dengan Dual Axis symmetry di tengah, lalu dipindahkan — 36:51–37:23.
35. Nama pemain: text size 20, Regular lalu Bold, stroke. Box putih opacity 20 dengan fade kiri. Jarak antar nama 4–5 px. Kek menyarankan **CanvasGroup** agar daftar terpotong rapi — 37:34–41:50.
36. Leaderstats atas: garis bersih, garis kedua dengan padding 5 dan opacity 50 — 57:53–59:40.

### G. Party (avatar bulat, health bar, mana bar)
37. Elliptical + Shift (lingkaran) hitam opacity 55–60. Dua rectangle dengan motion blur sebagai tempat nama, opacity 60 — 42:16–43:49.
38. Ring lingkaran: isi putih, Contract 1 px, Delete, Filter > Sharpen, Stroke. Ornamen pencil dengan Dual Axis, lalu Horizontal symmetry. Ditambah titik warna — 44:12–45:59.
39. **Bevel & Emboss** pada titik warna (47:00): Inner Bevel, Smooth, Depth **948%**, Up, Angle **90**, Use Global Light on, Altitude **4**, Highlight Screen putih 100%, Shadow Multiply 0%. Size sedang diketik ("let's try 10" diucapkan; layar "1") — 46:24–47:26.
40. Nama pemain size 24. Rectangle bawah dikecilkan 5 px per sisi — 47:52–48:42.
41. **Health bar:** Marquee, isi putih, Contract 1 px, Delete, Stroke, paste gradient overlay dari search bar (putih ke hitam), isi merah. Duplikat dengan jarak **6 px**. Bar kedua diwarnai biru lewat Hue/Saturation (hex tidak terbaca) — 48:57–51:56.
42. Ikon avatar diperkecil ke 75%. **Sharpen berkali-kali** ("this is where the main juice is"). Label "100%" — 53:19–54:30.
43. Tab party diduplikat 4 kali; warna diganti dengan Hue/Saturation: teal, hijau, pink — 54:52–55:44.
44. Detail pencil di health bar, diduplikat ke bar lain — 1:01:04–1:02:27.

### H. Tombol Close dan finishing
45. Tombol Close di bawah Inventory: rectangle motion blur, teks "Press "G" to Close", size 20 — 55:59–57:53.
46. Drop shadow di belakang party. Kilau inventory: dua rectangle putih diputar, opacity **7**, mask + soft brush. Toolbar diubah ke opacity **70** — 59:42–1:00:41.

## 4. Bagian (ii) timelapse (1:02:34–1:36:36)
Tanpa narasi: lineart frame inventory, coloring, header, gambar karakter, rantai, darah, inventory boxes, scrolling bar, tombol Equip/Upgrade/Sell/Lock, health bar tengkorak, status effect, toolbar 7 slot, leaderstats, party, trade offer Accept/Reject. Nilai Layer Style tidak terlihat.

## 5. Hasil akhir
- **UI pertama (1:02:27):** background grunge gelap. Inventory di tengah dengan title bar "INVENTORY" (kotak putih transparan, ornamen pixel di sudut), "Search...", grid slot abu transparan. "Press "G" to Close" di bawahnya. Toolbar 5 slot hitam bernomor 1–5 berornamen pixel putih di bawah. Party di kiri: 4 lingkaran berornamen pixel, nama, bar merah dan biru dengan label 100%. Leaderstats kanan atas.
- **UI kedua (1:36:36):** mockup pixel art merah-hitam di atas screenshot Roblox: frame "Inventory" berhias tengkorak, darah, rantai, karakter bertanduk bermata merah; tab Defense/Offense/Utility/Other, Search "420 / 512", grid item dengan centang hijau; panel item "Frostwalker Chestplate" dengan tombol Equip/Upgrade/Sell/Drop; health bar tengkorak kiri atas; party dan leaderstats di kanan, toolbar 7 slot; notifikasi trade "Accept/Reject".

## 6. Varian antar sumber
| Hal | Pixel UI | Import UI ke Studio |
|---|---|---|
| CanvasGroup | Disarankan untuk memotong list leaderstats (35:20) | Tidak disarankan, berat sumber daya (45:30) |
| Blend mode glow | Outer Glow Normal (16:20) | Glow putih, diwarnai di Studio (18:52) |
| (dengan Anime UI) | Outer Glow Normal | Anime: Overlay / Color Dodge / Linear Dodge di Photoshop (01:12) |

## 7. Tidak terbaca / tidak jelas
- Video hanya 720p; teks kecil di panel Layers dan Character tidak terbaca.
- Nilai akhir Outer Glow (size, range, opacity); hanya terdengar "opacity something like 10".
- Opacity akhir gradient overlay search bar: dialog 61%, ucapan "92 maybe".
- Size Bevel & Emboss (layar "1", ucapan "let's try 10").
- Nama font "INVENTORY", "Search...", nama pemain. Hanya angka toolbar yang disebut: Alagard.
- Hex merah dan biru health bar, serta teal/hijau/pink.
- Seluruh paruh kedua tanpa narasi.
- Video tidak menunjukkan export/import ke Studio, slicing, ResampleMode, atau ScaleType.
