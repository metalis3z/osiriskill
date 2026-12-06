# Style Cartoony dan Stud (Figma)

Disusun dari catatan:
- *UI - Style Cartoony dan Stud (Figma)* (catatan topik)
- *Cartoony UI Figma - Kek*
- *Stud UI Figma - Kek*

Nilai bertanda "tidak terbaca" atau "tidak pasti" memang tidak ada di catatan. Jangan ditebak; tanyakan ke user atau biarkan user memilih.

## Daftar isi
1. Kapan dipakai
2. Ciri bersama kedua style
3. Style CARTOONY (Figma), langkah lengkap
4. Style STUD (Figma), langkah lengkap
5. Trik Figma (per sumber)
6. Varian antar sumber
7. Tidak terbaca / tidak jelas
8. Setelah desain selesai

---

## 1. Kapan dipakai
Untuk mendesain panel UI cerah bergaya cartoony (inventory pet, tombol Equip/Delete) atau Stud UI (shop dengan tekstur stud Roblox, header gradient, outline hitam, kesan 3D tanpa blur) di **Figma**, sebelum gambar di-export ke Studio. Kedua video hanya membahas desain di Figma; export dan import ada di `export-upload-aset.md` dan `layout-scaling-studio.md`.

## 2. Ciri bersama kedua style
(dari catatan topik) Gradient vertikal terang, "layer 3D" (duplikat gelap di bawah), outline hitam hasil flatten, inner stroke terang, highlight/halftone/stud di dalam group mask dengan blend mode, teks putih ber-stroke hitam + drop shadow tanpa blur.

Nilai tiap style BERBEDA (lihat bagian 6). Saat mengerjakan satu style, pakai nilai style itu saja.

---

## 3. Style CARTOONY (Figma)

**Video:** The Greatest Cartoony UI Tutorial on Roblox (w/ Figma) — kanal Kek, 41:53, upload 2026-02-26, https://youtu.be/z16zs2v-FNI. Direkam oleh Hammody (staf UI Genesis), diunggah Kek. Tanpa dipercepat.
**Tool:** Figma. Halftone dan ikon dari situs "ResourceHub" (UI resources). Tidak ada langkah import ke Studio di video ini.
**Ciri:** outline hitam tebal, efek 3D dari layer bawah yang lebih gelap, gradient cerah, highlight miring, tekstur halftone, font bulat. Narasi: "simple yet clean cartoony UI".
**Yang dibuat:** frame inventory pet: main frame, search bar, pet frame (rarity kuning dan ungu), tombol Equip Best / Delete Mode / Filter, tombol close (X), header "INVENTORY!".

### A. Kanvas
1. Frame (F) > panel kanan > Presentation > Slide 16:9 → 1920×1080 — 00:44.
2. Fill frame diganti lebih gelap (abu-abu gelap; hex tidak terbaca) — 01:06.

### B. Main frame
3. Shape tool: rectangle base frame W 1198 H 668 (X 361 Y 206), fill FFFFFF, lalu Alignment center horizontal + vertikal — 01:52.
4. Corner radius 10 — 02:37.
5. Stroke (+) biru 16CDFF, Inside, weight 5 — 03:00.
6. Ctrl+D duplikat. Layer atas dinamai "base frame", layer bawah "white outline" — 03:45.
7. Stroke "white outline" dijadikan Outside, warna putih, weight 6 (warna masih 1F90C0 di 04:20 sebelum diganti putih) — 04:08.
8. Stroke biru base frame: ikon settings di sebelah Weight > Style Solid → **Dashed**; dua field di bawah Style: 12 dan 12 (label terpotong); Miter angle 28.96° — 04:30.
9. Warna stroke biru dibuat lebih terang: 4DB5E2 (05:03); di Selection colors terbaca 4EB4DF (10:08); weight 6 — 04:55.
10. Shift-klik kedua layer, Ctrl+G, rename group "main background" — 05:20.
11. (Finishing) Drop shadow pada white outline: X 0 Y 0, blur 11.9, 000000 (opacity 100% terlihat saat diatur; nilai akhir tidak terbaca) — 34:58.

### C. Search bar
12. Rectangle putih W 415 H 65, fill FFFFFF — 05:30.
13. Effects + → ganti Drop shadow ke **Inner shadow**. Default X0 Y4 blur 4 000000 25%. Hasil: Y 0, blur 28.8 (06:43), opacity diucapkan 30% — 05:42.
14. Corner radius 10 — 06:49.
15. Text (T) "Search...", Fredoka One Regular 48; fill 000000 (07:33) lalu diterangkan (hex tidak terbaca) — 07:00.
16. Align teks ke rectangle: klik teks, Shift-klik rectangle, pakai Alignment. Tahan Alt untuk melihat jarak/padding, geser dengan arrow. Padding atas & kiri dibuat 9; rectangle diperpanjang 1 px ke bawah — 07:34.
17. (Belakangan) search bar diberi stroke abu-abu tebal, Outside (hex tidak terbaca) — 18:53.

### D. Pet frame (resep 3D inti Cartoony)
18. Rectangle tegak W 179 H 209 (X 397 Y 360) — 08:47.
19. Fill → Gradient Linear (atas ke bawah): stop 0% FFEA00 (emas); stop 100% "darker orange" (hex akhir tidak terbaca; default 737373 sebelum diganti) — 09:06.
20. Corner radius 10 — 09:47.
21. **Efek 3D:** Ctrl+D, layer bawah digeser turun dengan arrow beberapa kali, fill Solid lebih gelap C08414 (terbaca di Selection colors 10:41) — 09:50.
22. **Outline seluruh bentuk:** pilih kedua layer, Ctrl+D, klik kanan > Flatten → jadi Vector (W 179 H 217), stroke Outside 000000, hapus fill-nya, taruh di bawah. Ketebalan akhir diucapkan 3 — 10:12.
23. Duplikat outline, rename "black stroke" dan "white stroke". White stroke di bawah, warna putih, lebih tebal: weight 6, Outside (11:40–12:37) — 11:00.
24. Drop shadow pada white stroke: X 0 Y 0, blur 12.1, 000000 66% (12:37) — 11:48.

### E. Group mask, highlight, halftone
25. Group mask: duplikat layer atas, Ctrl+G, klik kanan shape di dalam group > **Use as mask**. Semua yang ditaruh di dalam group ter-clip ke shape. Nama group "group mask" — 12:38.
26. Highlight: rectangle panjang putih dimiringkan, dimasukkan ke group mask; duplikat dan diperkecil. Rotasi terbaca −10.54° (2 selected, 14:40) — 13:27.
27. Blend mode highlight (ikon tetes air di Appearance): pilihan Overlay atau Soft light; dipilih **Soft light** — 14:30.
28. Halftone dari ResourceHub (kategori Effects), copy gambar, Ctrl+V, masukkan ke group mask, resize Alt+Shift; blend mode Soft light (terbaca di 22:31 untuk image halftone) — 14:57.

### F. Teks dan ikon pet frame
29. Title "Doggy": teks putih + stroke hitam. Fredoka One Regular 40, fill FFFFFF, stroke 000000 Outside (weight awal 1, lalu ditebalkan; nilai akhir tidak terbaca) — 15:59.
30. Alt+drag untuk duplikat teks → "Level 1" — 16:32.
31. Ikon pet (dari ResourceHub atau ikon sendiri), flip horizontal, masukkan ke group pet frame — 17:15.

### G. Grid pet frame
32. Duplikat pet frame (Ctrl+D, Shift+→); Ctrl+D berikutnya otomatis mengikuti jarak. Jarak awal 41, lalu diperbesar; terbaca 58 di 36:30 — 17:41.
33. Group satu baris ("golden frames"), duplikat ke bawah dengan Shift+↓ → 2 baris × 5 — 18:51.

### H. Tombol Equip Best, Delete Mode, Filter
34. Equip Best: rectangle W 229 H 66, gradient diputar (Rotate gradient) dari atas ke bawah: 0% 66FF47 → 100% 1AC511 (20:24) — 19:32.
35. Corner radius 10, layer 3D lebih gelap, outline flatten Outside "3" — 20:26.
36. Group mask + highlight miring, blend **Overlay**; halftone di pojok, di-flip horizontal & vertikal — 21:16.
37. Teks "Equip Best" + stroke; efek 3D teks: Ctrl+D, layer bawah digeser turun (fill hitam bila ingin lebih kuat) — 23:18.
38. Duplikat tombol → "Delete Mode", gradient diganti merah (hex tidak terbaca) — 23:40.
39. Tombol Filter: duplikat, hapus teks dan vector outline, resize shape, buat ulang outline (flatten): stroke Outside 3; warna putih ke abu-abu — 25:39.

### I. Tombol close (X)
40. Kotak (Shift saat drag) W 83 H 83, radius 10, gradient merah, inner stroke pink FF8383 Inside 3 (29:50) — 29:03.
41. Layer 3D bawah: hapus stroke, fill solid gelap; outline flatten Outside hitam; teks "X" + stroke 3 — 29:52.
42. Close juga diberi group mask + highlight (copy-paste dari elemen lain) — 37:06.

### J. Header "INVENTORY!"
43. Rectangle W 620 H 115 (31:55), radius 10, gradient biru diputar (hex biru tidak terbaca) — 31:27.
44. Layer 3D biru gelap, outline flatten, teks "INVENTORY!" + stroke, efek 3D pakai layer bawah — 32:23.
45. Group mask header: highlight (Alt+drag duplikat), blend Soft light, halftone di dua sisi — 33:23.

### K. Finishing
46. Variasi rarity: pilih group baris, ubah lewat Selection colors. Ungu: gradient 0% D556FF → 100% DD2DE0 (sedang diatur 36:30); layer 3D A414C0 (36:45) — 35:37.
47. Inner stroke di shape atas setiap pet frame, lalu duplikat ulang: kuning FFE658 Inside, weight diucapkan 4 — 37:30.
48. Inner stroke ungu terang untuk baris ungu, weight 4; hex tidak terbaca — 38:16.
49. Copy property stroke: klik area kosong properti Stroke, Ctrl+C, pilih shape lain, Ctrl+V. **Warna ikut, weight tidak.** Equip Best stroke hijau 4 Inside; Delete Mode FF676A Inside 4 (39:42); Filter stroke lebih terang — 39:04.
50. Pet frame yang turun 1 px: pilih semua frame satu baris, Alignment vertical center — 40:16.

### Hasil akhir Cartoony
Panel inventory putih dengan outline biru dashed dan outline putih tebal di luar, plus drop shadow. Kiri atas: header biru miring "INVENTORY!" dengan highlight dan halftone. Kanan atas: tombol close merah. Di bawah header: search bar dengan inner shadow, lalu tombol hijau "Equip Best", merah "Delete Mode", abu-abu "Filter". Isi: grid 2×5 pet frame, baris atas kuning (legendary), baris bawah ungu (epic). Tiap frame punya outline hitam + putih, efek 3D, highlight miring, halftone, inner stroke terang, ikon anjing, teks "Doggy" / "Level 1".

---

## 4. Style STUD (Figma)

**Video:** The Greatest Stud UI Tutorial on Roblox (w/ Figma) — kanal Kek, 1:01:51, upload 2026-06-12, https://youtu.be/gnIKtS3nUqo. Dibuka Kek, dibawakan tamu Hammody.
**Tool:** Figma (frame preset Presentation > Slide 16:9), situs aset "UI resources" (di layar "ResourceHub") untuk background, stud texture, gem icon, Robux icon, sunburst, halftone; plugin Figma "Vectorize Bitmap - Trace Image" (kata narator plugin ini memakai Photopea). Photopea dan Photoshop disebut sebagai alternatif untuk outline icon. Tidak ada langkah import ke Studio.
**Ciri:** tekstur stud ala bata Roblox, warna cerah dengan gradient, outline hitam tebal, efek 3D dari lapisan bawah lebih gelap, drop shadow tanpa blur.
**Yang dibuat:** panel Shop (header, tombol X, kotak Bundle, tiga produk currency), tombol teleport atas (Sell/Base/Shop), empat tombol kotak kiri (Shop/Rebirth/Index/Settings), teks uang kiri bawah dengan tombol +, tombol "Slow mode: ON".

### A. Dasar Figma dan kanvas
1. Panel kanan = properti, panel kiri = layer, toolbar di bawah. Geser kanvas Space + klik kiri, zoom Ctrl + scroll — 00:47.
2. Frame dari preset Presentation: Slide 16:9 = **1920×1080** — 01:07.
3. Background: Copy image dari UI resources, Ctrl+V di Figma, perbesar sampai menutupi kanvas (Image W 1920, H 1080, X 0, Y 0), lalu lock — 01:30.
4. Effects background diubah dari Drop shadow ke **Layer blur**: Uniform, Blur **12.2** — 01:58.

### B. Main frame
5. Rectangle di tengah; alignment center **horizontal saja** (vertikal memberi ruang untuk header). Fill **000000**, opacity awalnya 95%, akhirnya **50%** (03:40) — 02:33.
6. Stroke main frame weight **5** (default 1, Inside); di 05:32 Position diubah ke **Outside** — 03:31.

### C. Header (resep 3D inti Stud)
7. Rectangle selebar main frame, fill Linear atas→bawah: 0% **66FF47** → 100% **3EE216** (05:10). Ukuran awal W 875 H 112 — 03:50.
8. **Efek 3D:** Ctrl+D, layer bawah digeser turun dengan arrow key sampai menyentuh main frame, fill diganti solid hijau lebih gelap (hex tidak terbaca) — 04:41.
9. **Outline luar:** pilih header + layer bawahnya, Ctrl+D, flatten (Ctrl+E), taruh paling bawah, hapus fill, stroke **Outside** weight sama dengan main frame: **5** — 05:45.
10. Ctrl+G, beri nama "Header" — 06:58.

### D. Tombol X
11. Duplikat grup header, geser Shift+Arrow, perkecil. Ctrl+klik untuk memilih layer di dalam grup, ganti gradient ke merah; layer bawah merah lebih gelap (hex tidak terbaca). Rectangle X: W 107, H 105 (11:50) — 07:30.
12. Kesan 3D terlalu tebal: shape atas header dan tombol X dipilih bersama (Ctrl+Shift+klik) lalu ditarik ke bawah — 09:04.

### E. Stud texture dan inner stroke
13. Stud texture dari UI resources (cari "stud"), Copy image, tempel ke shape. Image fill diubah dari **Fill** ke **Tile**: **12.19%** (10:05). Image W 763 H 105 — 09:29.
14. Tombol X juga diberi stud; ukurannya pas 4×4, tile tidak perlu diubah — 10:13.
15. Stud terlalu menonjol → blend mode layer image di Appearance (ikon tetes): **Overlay**. Di 12:15 header sempat dikembalikan ke Normal ("not sure") — 10:36.
16. Inner stroke tombol X: **FF8181**, Inside, weight **4** (dicoba 3 dulu) — 11:23.
17. Inner stroke header: hijau terang, Inside, weight **4** (hex tidak terbaca) — 11:49.

### F. Teks judul
18. Teks "SHOP!" (T): **Montserrat ExtraBold**, size **64**, fill **FFFFFF** (default awal Inter Regular) — 12:15.
19. Stroke teks **000000**, **Outside**, weight 5 (13:47), di 13:32 diturunkan ke **4** — 13:04.
20. Drop shadow teks (kesan 3D): X **0**, Y **4**, Blur **0**, Spread 0, Color **000000**, opacity dinaikkan dari 25% ke **100%** — 13:28.
21. Duplikat teks ke tombol X, isi jadi "X", center. Layer dinamai "Exit Button" — 13:55.

### G. Footage hilang (14:27–14:57), dijelaskan kartu teks
22. Header diganti hijau → biru; kotak kuning ditambahkan di tengah frame; stud texture dan inner stroke dengan teknik yang sama; efek Shine dan Halftone (merujuk timestamp 12:39 video Cartoony UI Figma Kek); teks "Bundle" kiri atas (Montserrat); kotak hijau kanan bawah di atas 3D shadow dengan teknik yang sama. Kotak kuning (28:23): Linear **FFC300** → … (stop kedua tidak terbaca), inner stroke **FFEC59** Inside **4**, W 255 H 312.5 (sesudah diubah ukurannya).

### H. Ikon bitmap dengan outline
23. Figma tidak bisa memberi outline mengikuti bentuk bitmap (stroke mengelilingi kotak gambar). Solusi: pilih Robux icon (216×216, 15:45) → Actions di toolbar → Plugins & widgets → cari "vectorize" → **Vectorize Bitmap - Trace Image** → OK → Ctrl+S, vector otomatis masuk ke Figma — 14:44.
24. Keluarkan vector dari grupnya, fill putih, stroke Outside **3**. Opacity stroke awalnya 0, harus dinaikkan ke 100 — 16:24.
25. Drop shadow icon: Y **3**, Blur **0**, opacity **100** — 17:10.
26. Catatan narator: cara plugin ini bukan yang terbaik; hasil lebih baik dengan outline di Photopea atau Photoshop lalu import ke Figma — 17:34.

### I. Hero frame dan produk
27. Rapikan layer: icon masuk grup Button, icon + harga digrup "price", tombol dipindah ke kiri — 18:23.
28. Teks "Short Description" dua baris (Ctrl+D), stroke **2** (teks kecil) — 18:59.
29. Gem icon dimasukkan ke "Group mask" yang sudah ada agar terpotong rapi di kotak. Bisa ditambah duplikat gem yang diputar, diperbesar, opacity diturunkan — 20:06.
30. Kotak produk kecil: duplikat hero frame, geser Shift+Arrow ke bawah. Untuk resize, pilih main shape dan layer pertama di group mask bersamaan, unlock vector outline, lalu tarik — 22:00.
31. Judul produk di-center, size **36**. Short description dihapus — 23:36.
32. Tool Move diganti ke **Scale** supaya stroke dan efek ikut terskala tanpa bentuk aneh — 23:58. (Lihat peringatan di bagian 5.)
33. Tahan **Alt** sambil drag untuk resize dua sisi; Alt + hover menampilkan jarak piksel untuk cek padding (20/23 → 21) — 24:45.
34. Stud texture bisa di-resize di mode edit image (Enter, resize, Enter lagi) — 27:33.
35. Kotak produk biru: gradient layer atas **00D0FF** → **0095FF** (46:33), inner stroke **76E6FF**, layer bawah biru gelap — 28:23.
36. Cek outline luar sesudah resize, kadang tebalnya jadi tidak sama — 28:48.
37. Teks produk "+50 Cash" putih. Produk diduplikat 3× (Ctrl+D, Shift+Right) lalu disejajarkan. Jarak antar produk 23 → **24** — 29:11.
38. Grup produk "dev products". Padding sama di semua sisi: kiri 32 → **30**, kanan 30, bawah 30; main frame 31 → **30** — 30:43.
39. Rapikan grup: main frame = "base background", header + exit button = "top", ditambah "hero frame", "dev products"; semua digrup "shop frame" — 33:41.

### J. Tombol atas (Sell/Base/Shop)
40. Disebut mirip Grow a Garden. Salin grup Button, hapus Robux icon, ganti teks — 34:04.
41. Salin gradient: Ctrl+klik layer sumber, klik area kosong di baris Fill, Ctrl+C; di layer target hapus fill lalu Ctrl+V. Shop = biru seperti produk, Sell = gradient merah — 35:45.
42. Teks tombol atas diperkecil ke **45** — 36:53.

### K. Tombol kiri (Shop/Rebirth/Index/Settings)
43. Salin tombol, buat persegi: diucapkan **70×70** (panel 40:05 saat 3 layer terpilih: W 63) — 39:15.
44. Tool Scale membuat stroke ikut membesar (vector jadi 7), lalu dikembalikan: outline **5**, stroke teks **3**, shadow teks **3** — 41:21.
45. Tombol Shop kiri biru (copy-paste gradient dari produk), stroke **3** — 42:27.
46. Highlight dibuat lebih redup lewat opacity. Icon toko diambil yang sudah punya outline — 43:43.
47. Sunburst dari UI resources ditempel ke group mask tombol, diperbesar, di-center; blend **Overlay**; image 380×380 (44:50) — 44:24.
48. Tombol dipersempit dengan Alt+drag. Inner stroke dinaikkan ke **5** — 45:40.
49. Tombol Rebirth pink/ungu: Linear **DB35BD** → **892FD8** (46:58), lalu gradient di-reverse. Layer bawah ungu gelap — 46:21.
50. Tombol Index hijau, Settings abu-abu ke hampir putih; layer bawah abu-abu gelap. Stroke Index **3** — 48:34.
51. Teks semua tombol kiri diperkecil sekaligus dengan Ctrl+Shift+klik — 50:34.
52. Main frame yang di-lock memudahkan drag-select. Tombol kiri digrup "left side buttons", di-center vertikal — 58:36.
53. Teks tombol kiri diperkecil supaya tidak menyentuh sisi: 30 → 28 → **25** — 59:05.

### L. Teks uang dan tombol +
54. Teks "$999,999,999" (lalu digit dikurangi jadi $9,999,999). Panel 52:46: Montserrat ExtraBold **64**, fill **00FF09**, stroke **000000 Outside 4**. Ucapan auto-sub "46 is good" tidak cocok dengan panel — 51:25.
55. Drop shadow teks uang: Blur 0, opacity 100. Stroke join diubah dari sharp ke **round** (diucapkan, popup tidak terlihat) — 52:36.
56. Tombol + kecil: rectangle persegi (Shift+drag) hijau solid. Duplikat jadi layer bawah lebih gelap, inner stroke hijau terang, outline flatten. Teks "+" putih. Inner stroke **3** Inside, outline **3** Outside, teks stroke 3 → **2**, shadow Y 3 → **2**. Teks uang: stroke **3**, shadow **3** — 53:05.

### M. Tombol "Slow mode: ON"
57. Duplikat tombol Index hijau, panjang dibuat 3 stud, sunburst dihapus, warna dibuat lebih terang — 56:30.
58. Tebal 3D tombol Slow mode disamakan dengan tombol lain dengan menghitung piksel: **7 px** — 1:00:27. (Catatan topik mencantumkan "tebal 3D disamakan 7 px — 56:30".)

### Struktur layer yang terlihat (frame 15:45)
HeroFrame > Button (999, StudTexture, GroupMask, MainShape), BUNDLE, StudTexture, GroupMask, MainShape.

### Hasil akhir Stud
Layar 1920×1080 dengan background game di-blur. Tengah: panel "SHOP!" dengan header biru ber-stud dan tombol X merah, main frame hitam transparan, kotak "BUNDLE" kuning berisi gem, dua baris Short Description, tombol hijau "999" dengan icon Robux, tiga kartu biru "+50 Cash" dengan gem dan harga. Di atas panel: tombol Sell (merah), Base (hijau), Shop (biru). Kiri: tombol Slow mode: ON (hijau) dan grid 2×2 Shop (biru), Rebirth (pink), Index (hijau), Settings (abu-abu). Kiri bawah: teks hijau "$9,999,999" dengan tombol + kecil. Semua elemen: outline hitam, stud texture Overlay, inner stroke terang, shadow 3D tanpa blur.

---

## 5. Trik Figma (per sumber)
- Tahan Alt saat hover untuk membaca padding; Alt+drag untuk duplikat/resize dua sisi — Cartoony 07:40; Stud 24:45. Padding Stud: antar produk 24, semua sisi 30.
- Duplikat berulang: Ctrl+D + Shift+arrow, Ctrl+D berikutnya mengikuti jarak otomatis; grid pet 2×5 dengan jarak akhir 58 — Cartoony 18:53.
- Salin gradient: Ctrl+klik layer sumber, klik area kosong baris Fill, Ctrl+C, hapus fill target, Ctrl+V — Stud 35:45.
- Salin Stroke: warna ikut, weight tidak — Cartoony 37:30 / 39:04.
- Hati-hati tool Scale (K): stroke dan efek ikut terskala (stroke 5 jadi 7, harus dikembalikan) — Stud 23:58, 41:46.
- Elemen meleset 1 px: pilih semua, Alignment vertical center — Cartoony 40:16.

## 6. Varian antar sumber
| Hal | Cartoony UI Figma | Stud UI Figma |
|---|---|---|
| Kanvas | Fill frame abu-abu gelap | Background game + Layer blur Uniform 12.2, di-lock |
| Panel dasar | Putih FFFFFF, radius 10, stroke dashed biru 6 + outline putih 6 | Hitam 50% opacity, stroke Outside 5 |
| Outline luar elemen | Hitam Outside 3 + white stroke 6 dengan drop shadow blur 12.1 | Hitam Outside 5 (tombol + : 3) |
| Inner stroke | Inside 4 (kuning FFE658, Delete FF676A); close FF8383 Inside 3 | Inside 4 (X FF8181, header, produk 76E6FF, kuning FFEC59); tombol kiri Inside 5 |
| Tekstur di mask | Highlight miring + halftone, Soft light (tombol: Overlay) | Stud tile + sunburst, Overlay |
| Font | Fredoka One (search 48, judul pet 40) | Montserrat ExtraBold (64, produk 36, tombol atas 45, kiri 25) |
| Shadow teks | Teks 3D (duplikat digeser) | Drop shadow Y4 Blur0 100% |

## 7. Tidak terbaca / tidak jelas
Cartoony:
- Hex fill frame 1920×1080 (abu-abu gelap).
- Stop bawah gradient kuning ("darker orange"); hex gradient merah (Delete Mode, close), abu-abu (Filter), biru (header).
- Ketebalan akhir stroke teks (title, tombol); hanya diucapkan "thicker" atau "3".
- Opacity akhir drop shadow main frame (34:58) dan pet frame tidak pasti.
- Label dua field "12" di Stroke settings dashed terpotong.

Stud:
- Hex hijau gelap (layer bawah header), merah tombol X (gradient dan layer bawah), hijau inner stroke header, stop kedua kotak kuning, merah tombol Sell, abu-abu Settings, hijau Slow mode.
- Nilai tile stud final sesudah 10:05 (yang terlihat hanya 12.19%).
- Popup stroke join "round" teks uang tidak tertangkap.
- Ukuran font teks uang: auto-sub "46", panel 52:46 menunjukkan 64.
- Ukuran tombol kiri: diucapkan 70×70, panel W 63 saat beberapa layer terpilih.
- Footage 14:27–14:57 hilang.

## 8. Setelah desain selesai
Kedua video tidak membahas export/import. Lanjut ke `export-upload-aset.md` (Figma: Ctrl+G, sembunyikan teks, Export PNG 1x; glow Figma) lalu `layout-scaling-studio.md`.
