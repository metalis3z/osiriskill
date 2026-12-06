# Sprite Sheet dan Animasi Gambar 2D (Flipbook)

Disusun dari catatan:
- *UI - Sprite Sheet dan Animasi Gambar* (catatan topik)
- *Sprite Sheet - Kek*
- *Import UI ke Studio - Kek* (40:04, menyebut ImageRectOffset/Size untuk flipbook)

**Video:** The Roblox Sprite Sheet Tutorial You've Been Waiting For — kanal Kek, 50:14, upload 2026-08-30, https://youtu.be/ihbM-LOUyrM.
**Tool:** Photoshop (membuat sprite sheet), Roblox Studio (Asset Manager, ImageLabel, LocalScript), plugin **Kekite v1.0** (buatan Kek, gratis, dari Discord/Creator Store), plugin Kekui v1.3 terlihat di panel kiri Studio, Lightshot (screenshot), kalkulator Google.

## Daftar isi
- Kapan dipakai dan definisi
- A. Membuat sprite sheet (Photoshop)
- B. Memasang di Studio
- C. Animasi dengan LocalScript (manual) + kode
- D. Plugin Kekite + isi script hasil plugin
- E. Contoh kedua: kubus 3x3 dari screenshot Studio
- F. Kasus khusus
- Hasil akhir, varian, tidak terbaca

---

## Kapan dipakai dan definisi
Untuk animasi 2D di UI (bola api, kubus berputar, efek berkedip) dengan satu gambar berisi banyak frame (sprite sheet) yang dibaca lewat `ImageRectSize` / `ImageRectOffset`.
- **Sprite sheet** = satu gambar statis berisi grid frame; **flipbook** = proses menganimasikannya di engine (contoh grid 4x4) — 00:45.
- Batas ukuran gambar dan upload: `export-upload-aset.md`.

## A. Membuat sprite sheet (Photoshop)
1. Kanvas **1024×1024** (batas gambar Roblox; di atas itu "lose quality"; menurut Kek mungkin sampai ~1.4K tanpa terlalu banyak kehilangan kualitas, tapi disarankan ≤1024) — 01:28.
2. Grid ditulis **RxC** (R = rows, C = columns; "3x3" = 3 baris 3 kolom). 2x2 dari 1024 = tiap frame **512×512** (diskala 50% di Photoshop) — 02:20.
3. Bantu lihat kotak grid: opacity kotak diselang-seling **20 dan 40** — 03:40.
4. Roblox membaca frame dari **kiri-atas ke kanan-bawah (zigzag per baris)**, lalu script kembali ke frame pertama — 04:57.
5. Contoh pertama: lingkaran di tengah tiap kotak, tiap frame berikutnya makin dipipihkan (resize sambil tahan Alt); 4 frame, 2x2 — 05:09.
6. Group semua frame, buat file baru 1024×1024, center group-nya — 06:30.
7. **Sembunyikan background dan kotak checker bantu** sebelum ekspor (kalau tidak, ikut tampil saat animasi) — 06:52.
8. Ekspor: **File > Save a Copy** (bukan Quick Export); contoh nama file "sprite for tutorial" — 07:08.
9. Jumlah grid tidak habis membagi 1024 (mis. 3x3): kurangi 1 px → kanvas **1023**, frame **341×341**; pakai kotak checker merah 341×341 untuk menyejajarkan tiap objek di tengah kotaknya, lalu sembunyikan — 33:28–34:12.

## B. Memasang di Studio
10. ScreenGui (properti default) → Frame (di tengah) → ImageLabel bernama **`Sprite`**: Position `{0.5,0},{0.5,0}`, Size `{0.4,0},{0.4,0}`, ScaleType **Fit**, background dihapus — 07:16.
11. **UIAspectRatioConstraint** ke ImageLabel: AspectRatio **1**, AspectType **FitWithinMaxSize**, DominantAxis **Width**. Sprite sheet persegi → ImageLabel juga harus persegi — 07:42.
12. Import gambar lewat Asset Manager, klik kanan → Copy Asset ID, tempel ke properti `Image` — 08:05.
13. **`ImageRectSize`** = ukuran potongan (crop) satu frame: **`512, 512`** (ukuran satu frame, bukan seluruh sheet). Nilai sama/lebih besar dari gambar tidak berpengaruh — 08:51.
14. **`ImageRectOffset`** = menggeser posisi gambar di dalam ImageLabel; titik acuan kiri-atas. Urutan 2x2: `0,0` → `512,0` → `0,512` → `512,512` (1024 di X tidak bekerja) — 11:33.
15. Struktur yang terlihat (18:05): StarterGui > ScreenGui > Frame > Sprite (ImageLabel) > UIAspectRatioConstraint + LocalScript; Properties: ImageRectSize `512, 512`, ImageRectOffset `0, 0`, ScaleType `Fit`, ResampleMode `Default`.

## C. Animasi dengan LocalScript (manual) — 13:52
LocalScript di dalam ImageLabel. Kode dibaca dari layar 18:24:

```lua
local image = script.Parent
local Width = 512
local Height = 512
local columns = 2
local Frames = 4
local fps = 12

image.ImageRectSize = Vector2.new(Width, Height)

while 1 + 1 == 2 do
	for i = 0, Frames - 1 do
		local x = (i % columns) * Width
		local y = math.floor(i/columns) * Height
		image.ImageRectOffset = Vector2.new(x, y)
		task.wait(1/fps)
	end
end
```

Penjelasan Kek: `i` mulai dari 0 (0,1,2,3); `%` (sisa bagi) menentukan kolom lalu dikali lebar; `math.floor(i/columns)` menentukan baris lalu dikali tinggi. Awalnya ditulis `while task.wait() do`, lalu diganti (autocomplete memasukkan `task.wait(1/fps)` di dalam loop).

16. Play → saat runtime, di Players > PlayerGui > ScreenGui terlihat ImageRectOffset berganti: kiri-atas, kanan-atas, kiri-bawah, kanan-bawah — 18:28.

## D. Plugin Kekite (gratis, buatan Kek)
17. Ambil dari Discord "UI Genesis" (channel kekite di bawah kekui) → link Creator Store → Install; di Studio: Toolbox > Inventory, atau Plugins > Manage Plugins → enable. Nama di panel: "Kekite v1.0" — 19:01.
18. Isi panel: **Image Asset ID, Total Frames, Image Size, Single Frame Size, Grid Layout (Rows, Columns), Mods, Frames Per Second**. Contoh 1: 4 frame, 1024x1024, 512x512, 2x2 — 20:43.
19. Mods: **Play Only Once** (tidak loop), **Play Backwards** (dari frame terakhir ke pertama, tetap loop), **Ping-Pong** (1-2-3-4-3-2-1…, loop). Bisa dikombinasikan. Default loop; FPS kosong → default **12** — 21:33.
20. Saat Create Sprite mungkin muncul permintaan izin **script injection**. Kalau terlanjur ditolak: Plugins > Manage Plugins > Kekite > Script Injection → nyalakan — 23:20.
21. Hasil Create Sprite: ScreenGui berisi ImageLabel + LocalScript otomatis di StarterGui; tombol **Reset** mengosongkan form. Demo: Backwards + Ping-Pong, FPS 24 — 24:04.
22. Variabel `FPS`, `PingPong`, `PlayOnce`, `Backwards` bisa diubah langsung di LocalScript hasil plugin (dicoba FPS 90, lalu PingPong dan Backwards `true`) — 38:55.

Isi LocalScript buatan Kekite (bagian awal yang terbaca, 38:57; sisa script tidak terlihat): variabel `FPS = 24`, `PingPong = false`, `PlayOnce = false`, `Backwards = false`, `columns = 3`, `totalFrames = 9`, `frameWidth = 341`, `frameHeight = 341`, `currentFrame = Backwards and (totalFrames - 1) or 0`, `direction = Backwards and -1 or 1`, `isPlaying = true`, `bounces = 0`; jika `totalFrames <= 1` offset `(0,0)` dan berhenti; loop `while isPlaying do` menghitung `col = currentFrame % columns`, `row = math.floor(currentFrame / columns)`, lalu `ImageRectOffset = Vector2.new(col * frameWidth, row * frameHeight)`, lalu cabang `if PingPong then` membalik `direction` dan menambah `bounces`.

## E. Contoh kedua: kubus 3x3 dari screenshot Studio (25:27–38:22)
23. Part Size 5, CastShadow off, Baseplate tanpa texture warna hitam, Lighting dihapus kecuali Sky (posisi part "10", ucapan; sumbu tidak jelas) — 25:27.
24. Frame panduan di ScreenGui: AnchorPoint `0.5, 0.5`, BackgroundTransparency `1`, UIAspectRatioConstraint (AspectRatio "0.5", ucapan, tidak terverifikasi) + UIStroke putih (Color `[255,255,255]`, Thickness `3`, StrokeSizingMode `FixedSize`, LineJoinMode `Round`) untuk menandai pusat gambar — 26:20.
25. Screenshot (Lightshot, Print Screen) tiap rotasi **10°**, 0° sampai 90° = 10 gambar, tempel ke Photoshop — 26:44.
26. Samakan posisi outline UIStroke di semua layer (opacity diturunkan 20 atau 10 untuk cek) — 27:55.
27. Grayscale: group, adjustment Hue/Saturation saturation 0, lalu Levels (terang dibuat sangat terang, gelap sangat gelap); merge per layer, nama urut 1–10 — 29:27.
28. Seleksi persegi (tahan Shift) di dalam outline, Shift+Ctrl+I, hapus luar di tiap layer — 30:42.
29. Pindah ke file 1024x1024, susun frame 1–9 kiri-atas → kanan-bawah (3x3). Frame ke-10 dibuang karena sama dengan frame 1 — 31:29.
30. Hapus kotak hitam di sekitar kubus dengan Magic Wand — 32:41.
31. Kanvas 1023, frame 341×341, checker merah untuk align (lihat langkah 9) — 33:28–34:12.
32. Tambah stroke ke semua kubus (layer style; nilai tidak terbaca) — 36:21.
33. Jangan "Quick Export As"; pakai File > Save a Copy agar seluruh kanvas tersimpan (nama "cube sprite for 22") — 36:39.
34. Import via Asset Manager, isi Kekite: Total Frames **9**, Image Size **1023x1023**, Single Frame **341x341**, Grid **3x3**, FPS **24** — 37:15.
35. Hasil: kubus tampak naik-turun karena disejajarkan ke kotak, bukan ke anchor alami kubus — 38:22.

## F. Kasus khusus
36. **Shape terlalu besar** untuk 1024 → kalau diperkecil lalu diperbesar di Studio jadi blur/bergerigi (ukuran natural satu frame 3x3 = 341x341) — 39:41. Solusi: jangan pakai sprite sheet; import tiap frame sebagai **ImageLabel terpisah**, script men-toggle `Visible` satu per satu (posisi tiap label boleh digeser; contoh 4 ImageLabel) — 41:54.
37. **Jumlah frame ganjil / kotak terakhir kosong:** script mengabaikan frame terakhir (`if i == <frame terakhir> then return end`) — 43:28. (Hanya dijelaskan lisan, tidak ditulis di layar.)
38. **Efek kedip:** biarkan kotak kosong (tetap dihitung sebagai frame). **Rotasi/transparansi:** atur di script per iterasi (mis. ImageTransparency 0.5 pada frame ke-5), bukan di gambar — 46:02–46:46.
39. Contoh ketiga (bola api): digambar di Photoshop tanpa narasi, grid 3x3 dengan checker merah, diwarnai oranye-pink, diimport dengan Kekite; di Studio diduplikasi dengan transparansi lebih rendah dan satu salinan diberi warna hitam (nilai warna tidak terbaca) — 47:15.

## Hasil akhir
Tiga flipbook: (1) lingkaran 2x2 yang memipih seperti mata berkedip; (2) kubus putih berputar 3x3 (1023 px, frame 341) yang tampak sedikit memantul (Kek: "looks very cartoony", 38:51); (3) bola api oranye dengan lidah api pink, dua salinan dengan efek bayangan dari duplikat transparan.

## Varian antar sumber
| Hal | Sprite Sheet | Import UI ke Studio |
|---|---|---|
| Batas ukuran | 1024 disarankan, mungkin ~1.4K masih aman (01:28) | Di atas 1024 di-downsize (05:40) |
| ImageRectOffset/Size | Dibahas lengkap | Hanya disebut untuk flipbook/sprite sheet (40:04) |
| Export Photoshop | File > Save a Copy (bukan Quick Export) | Quick Export as PNG (untuk elemen UI biasa) |

## Tidak terbaca / tidak jelas
- AspectRatio frame panduan kubus: ucapan "something like 0.5".
- Posisi Part kubus: ucapan "10" (sumbu tidak jelas).
- Ukuran/warna stroke kubus (36:21) dan warna bola api (48:43).
- Isi lengkap LocalScript Kekite setelah baris ~32.
- Pembuatan bola api (47:15–49:27) tanpa narasi; ada "recording error".
- Script untuk mengabaikan frame terakhir / efek rotasi hanya dijelaskan lisan.
