# Layout dan Scaling UI di Roblox Studio

Disusun dari catatan:
- *UI - Layout dan Scaling di Studio* (catatan topik)
- *Beginner Guide Roblox GUI - Kek*
- *Import UI ke Studio - Kek*
- *Sprite Sheet - Kek* (ImageLabel ScaleType Fit + UIAspectRatioConstraint)

Tujuan: UI tampil sama di semua device. Nilai bertanda "tidak terbaca"/"ucapan" ditulis apa adanya; jangan ditebak.

## Daftar isi
- A. Persiapan (Studio, Device Emulation, ScreenGui)
- B. Posisi dan ukuran (AnchorPoint, Scale vs Offset, ZIndex)
- C. Modifier dan teks (UICorner, UIGradient, UIStroke, TextLabel, ImageLabel, UIAspectRatioConstraint, UIScale, UIPadding)
- D. Tombol dan hitbox
- E. ScrollingFrame dan layout (List/Grid/Page/Table)
- F. Plugin Kekui
- G. Referensi properti GuiObject lain (BillboardGui, SurfaceGui, Frame, TextBox, CanvasGroup, ViewportFrame)
- H. Resep 1: bar currency dari nol (tanpa plugin)
- I. Resep 2: import desain satu-ke-satu (Anime Inventory)
- Varian antar sumber
- Tidak terbaca / tidak jelas

Bar HP, round progress bar, 9-slice: `bar-roundbar-9slice.md`. Export/upload: `export-upload-aset.md`. Sprite sheet: `sprite-sheet-animasi.md`.

---

## A. Persiapan
1. Template Classic Baseplate — Beginner Guide 00:51.
2. Bila tampilan Studio berbeda dari video: Beta Features, matikan **"Next Gen Studio Preview"**, lalu Save (nama opsi dari ucapan) — Beginner Guide 01:07–01:16.
3. Nyalakan **Device Emulation** (ikon settings > aktifkan device emulation, atau Test > Device Emulator). Kerja di **"HD 1080 1920 x 1080" + Fit to Window**; cek di VGA dan "iPad 2 1024 x 768" (ada juga "Actual Resolution") — Beginner Guide 03:07–03:29. Device yang paling sering dipakai Kek: **1080p, VGA, iPhone 14 Pro** — Import UI ke Studio 22:11–23:26.
4. **StarterGui > ScreenGui** — Beginner Guide 01:20. Tiga jenis GUI: ScreenGui, BillboardGui (selalu menghadap kamera), SurfaceGui (menempel di Part).
5. Properti ScreenGui (Import UI ke Studio 26:33–28:26): hanya bekerja di StarterGui. ScreenInsets (None = full screen di mobile), DisplayOrder (seperti ZIndex antar ScreenGui), IgnoreGuiInset, ResetOnSpawn, ZIndexBehavior biarkan **Sibling**.
6. Untuk UI hasil import: **IgnoreGuiInset ON, ResetOnSpawn OFF**, ZIndexBehavior Sibling — Import UI ke Studio 26:33, 1:51:51.

## B. Posisi dan ukuran
7. **Center:** AnchorPoint `0.5, 0.5` + Position `{0.5,0},{0.5,0}`. Sumbu X/Y dijelaskan sebagai skala 0 → 0.5 → 1 — Beginner Guide 02:15–03:07. Kek: **selalu pakai AnchorPoint 0.5,0.5 kecuali benar-benar perlu** — Import UI ke Studio 1:37:46.
8. **Pakai Scale, Offset 0.** Demo: Size offset 555 membuat frame membesar relatif di VGA (contoh `{0.3,500},{0,55}` saat diedit) → jangan pakai Offset — Beginner Guide 03:36–04:43. Konversi Offset→Scale bisa dengan Kekui (bagian F).
9. **ZIndex** lebih tinggi tampil di atas; boleh negatif — Beginner Guide 04:58 (ZIndex 2 vs 1, lalu 3); Import UI ke Studio 33:17.

## C. Modifier dan teks
10. **UICorner** pakai Scale, Offset 0 (default `0, 8` → `0.1, 0` → `0.2`) — Beginner Guide 05:21–05:43. 0.2; **0.5 ke atas hasilnya sama** (lingkaran/kapsul) — Import UI ke Studio 52:45.
11. **UIGradient:** Color sequence (titik tengah di 0.5); **Rotation 90** untuk gradient vertikal (juga 45/135); **Offset** untuk efek kilau; Transparency ikut menghilangkan frame — Beginner Guide 06:00; Import UI ke Studio 59:43–1:01:59.
12. **UIStroke** (Import UI ke Studio 53:48–57:05):
    - ApplyStrokeMode **Contextual** (ke teks) vs **Border** (ke kotak).
    - BorderStrokePosition Outer/Center/Inner; Kek tetap pakai **Outer**.
    - LineJoinMode **Round** (dipakai), Bevel, Miter.
    - StrokeSizingMode **FixedSize** (px) vs **ScaledSize** (contoh 0.05/0.1).
    - Beberapa UIStroke bisa ditumpuk dengan ZIndex berbeda (0, −1, −2).
    - Default UIStroke (Beginner Guide 06:29): Thickness 1, FixedSize, Color `[0,0,0]`, LineJoinMode Round, BorderStrokePosition Outer, ApplyStrokeMode Contextual.
    - Lihat varian ukuran stroke di bawah.
13. **TextLabel:** BackgroundTransparency 1, **TextScaled ON** (selalu dinyalakan), pakai **UIStroke (bukan TextStroke)** — Beginner Guide 06:49; Import UI ke Studio 36:53–39:58. Properti lain: FontFace, Weight, LineHeight, RichText, TextWrapped, TextX/YAlignment. Font yang dipakai: **Fredoka One, Montserrat ExtraBold** (favorit Kek). RichText untuk teks berwarna sebagian: `<font color="#ff0000">…</font>`.
    - Default TextLabel sebelum diedit: Size `{0,200},{0,50}`, FontFace Source Sans Pro, TextSize 14 — Beginner Guide.
    - Tips: sumbu Y teks lebih kecil dari X — Import UI ke Studio 2:46–2:53.
14. **ImageLabel** untuk PNG: **ScaleType Fit** ("sangat ideal untuk import"), background dihapus — Beginner Guide 13:14; Import UI ke Studio 40:04; Sprite Sheet 07:16. Properti lain (Import UI ke Studio 40:04–42:13): Image, ImageColor3, ImageRectOffset/Size (flipbook/sprite sheet), ImageTransparency, ResampleMode (Pixelated = tajam kotak), ScaleType Crop, Stretch, Tile (TileSize contoh 0.5). Saat resize **tahan Shift** — Import UI ke Studio 1:57:44.
15. **UIAspectRatioConstraint** agar bentuk tidak gepeng: AspectType **FitWithinMaxSize**, DominantAxis **Width** — Beginner Guide 07:51–08:51. Masalahnya: di device lain teks tidak ikut ter-scale karena frame induk kehilangan proporsi. Nilai = **lebar/tinggi** (contoh 16/9; contoh 1.935) atau lewat Kekui **Fixed AspectRatio** agar nilainya pas — Import UI ke Studio 58:36–59:30. Tanpa plugin: coba-coba AspectRatio sampai bentuk mirip semula (contoh 3.65) — Beginner Guide 08:14.
16. **Penempatan constraint (penting, lihat varian):** jangan taruh UIAspectRatioConstraint di setiap frame atau di frame layar penuh (terkunci 16:9 = 1.781). Susun semua elemen, bungkus dengan **container frame** seukuran area UI, taruh **SATU** UIAspectRatioConstraint di container — Import UI ke Studio 1:16:04–1:18:40.
17. **UIScale** untuk animasi hover/klik (contoh Scale 1.5 / 0.5 / 2); set AnchorPoint 0.5,0.5 agar membesar dari tengah — Import UI ke Studio 57:07–58:34.
18. **UIPadding** (contoh 0.05) dan **CanvasGroup** tidak disarankan Kek (UIPadding mengganggu animasi; CanvasGroup berat sumber daya) — Import UI ke Studio 45:30, 57:07.

## D. Tombol dan hitbox
19. **Tombol "+" tanpa gambar:** ImageButton (TextButton juga boleh; kata Kek tidak ada beda performa), Image ID dikosongkan, BackgroundColor3 `[0, 255, 0]`, UICorner, ZIndex 3, UIStroke; AnchorPoint `0.5,0.5`, Position `{1,0},{0.5,0}` (ujung kanan dan tengah vertikal frame induk); UIStroke ScaledSize Thickness **0.06**. TextLabel di dalam: AnchorPoint/Position 0.5, Size `{1,0},{1,0}` lalu dibesarkan **1.4** di kedua sisi ("maybe 1.4 works"), background dihapus, Text `+`, TextScaled, FontFace Montserrat Extra Bold, putih, UIStroke 0.04 — Beginner Guide 14:16–16:08.
20. **Tombol dari PNG:** ImageButton (image kosong) berisi ImageLabel `Texture`; ukur ImageButton ke area klik saja (contoh 216→126 px lalu di-scale / Ultra Scale) — Import UI ke Studio 2:09:38–2:11:30.
21. **Hitbox:** ImageButton di dalam ImageLabel (center, remove background, fit to parent), ukur ke area klik, rename `Hitbox` (ImageTransparency 0.65 saat demo) — Import UI ke Studio 1:14:30–1:16:00.
22. TextButton/ImageButton: **AutoButtonColor** memberi overlay gelap saat hover; matikan bila tidak mau. Ada juga Hover/Press haptic effect, HoverImage, PressedImage — Import UI ke Studio 42:16–45:15.
23. Jangan aktifkan ClipsDescendants pada tombol; tombol diperkecil agar area klik tidak tumpang tindih — Import UI ke Studio 2:11–2:53.

## E. ScrollingFrame dan layout
24. **ScrollingFrame** (Import UI ke Studio 48:47–52:39): Top/Mid/BottomImage, ScrollBarImageColor3 (bar tidak pernah opaque penuh, jadi pilih warna lebih terang), ScrollBarThickness (contoh 30 / 5), ScrollingDirection (X = battle pass, Y = shop, XY = skill tree), VerticalScrollBarPosition. **AutomaticCanvasSize Y + CanvasSize 0** supaya scroll berhenti di item terakhir.
    - Nilai di contoh import (2:22:40): ScrollBarImageColor3 **[255,102,255]**, ScrollBarImageTransparency **0.4**, ScrollBarThickness **9**. ScrollingDirection Y "untuk pemain mobile" (2:29).
25. **UIListLayout:** posisi anak dikendalikan layout (pakai frame placeholder bila perlu animasi). Padding 0.05 / 0.01, FillDirection, SortOrder (LayoutOrder/Name), Wraps, Horizontal/VerticalAlignment, Horizontal/VerticalFlex (jarang dipakai) — Import UI ke Studio 1:02:02–1:05:55. Untuk deretan tombol: Horizontal, alignment Center, **Padding 0.15**, urutan via LayoutOrder — 2:46:00.
26. **UIGridLayout:** CellSize (contoh offset 140,180), CellPadding X & Y, FillDirectionMaxCells (0 = tak terbatas), Wraps selalu aktif, StartCorner — Import UI ke Studio 1:06:02–1:08:11. **CellSize dalam Scale** (contoh `{0.38,0},{0.38,0}`) + UIAspectRatioConstraint **1** di grid agar sel persegi; CellPadding boleh negatif (contoh `{0,0},{−0.025,0}`) — 2:44:23 (2:45:22).
27. **UIPageLayout** (Animated, Circular) jarang dipakai; **UITableLayout** usang — Import UI ke Studio 1:08:17–1:10:02.
28. **Glow kartu jangan keluar dari kotak sel** (akan terpotong ScrollingFrame): kecilkan isi, glow di dalam frame unit, ClipsDescendants frame unit ON; jangan pakai UIPadding/border — Import UI ke Studio 2:27:06–2:28:31.
29. **Fade di tepi ScrollingFrame:** Frame baru di dalam holder (di celah antara holder dan scrolling frame), center, fit to parent lalu ukur **0.99**, jangan menutupi scroll bar; UIGradient Transparency, **Rotation −90**, warna gradient = **Pick Screen Color** dari latar. Jangan pakai CanvasGroup — Import UI ke Studio 1:18:44–1:21:01.

## F. Plugin Kekui (gratis, buatan Kek; di layar "Kekui v1.2.5"/"Kekui v1.2", di video Sprite Sheet terlihat "Kekui v1.3")
30. **Transform:** pilih properti (Size, Position, Thickness UIStroke, CornerRadius, Padding, CellSize, CanvasSize) lalu tombol **Scale**/Offset mengonversi nilai tanpa mengubah bentuk. Contoh: UIStroke 5 px → 0.01; CanvasSize 1500 px → 2.906 — Import UI ke Studio 1:29:14–1:37:40.
31. **Grid 9 arah:** set posisi dan/atau anchor sekaligus. Uncheck Position, klik tengah → hanya AnchorPoint jadi 0.5,0.5 tanpa memindah — 1:37:46–1:40:06.
32. **Quick Actions:** Fit to Parent Size, Remove Background, Fixed AspectRatio (menambah UIAspectRatioConstraint sesuai ukuran saat ini), Enable TextScaled — 1:40:06–1:44:03.
33. **Ultra Scale:** ubah semua properti semua turunan dari offset ke scale (posisi, ukuran, CanvasSize, UIStroke, UICorner) — 1:44:03–1:45:47.
34. **Reclass:** konversi kelas (Frame, ScrollingFrame, ImageLabel, ImageButton, TextLabel, TextButton, TextBox, ViewportFrame) dengan properti & anak tetap. Untuk membatalkan, **reclass balik, jangan Ctrl+Z** — 1:45:49–1:47:20.
35. **UIGradients preset:** frame harus putih dulu; klik preset (mis. merah untuk tombol close); preset baru menggantikan gradient lama — 1:47:20–1:49:14.

## G. Referensi properti GuiObject lain (Import UI ke Studio)
- **BillboardGui** (28:28–30:21): Active, AlwaysOnTop, LightInfluence, MaxDistance, StudsOffset (contoh 10 di Y = naik 10 stud), ClipsDescendants.
- **SurfaceGui** (30:31–32:15): taruh di StarterGui, set Adornee ke Part; Face, AlwaysOnTop, LightInfluence, MaxDistance, PixelsPerStud.
- **Frame** (33:17–36:51): Active, AnchorPoint, AutomaticSize (ukuran harus 0,0 bila dipakai), BackgroundColor3/Transparency (0.5 = semi), border tidak dipakai (pakai UIStroke), LayoutOrder (untuk layout), Rotation (contoh 45), ZIndex (lebih tinggi = di atas, boleh negatif), ClipsDescendants.
- **TextBox** (42:16): ClearTextOnFocus, MultiLine, TextEditable, PlaceholderText.
- **CanvasGroup** (45:30–46:22): bisa memotong sudut rounded anak, tapi berat sumber daya; Kek tidak menyarankan.
- **ViewportFrame** (46:25–48:36): rig + Camera duplikat dimasukkan ke ViewportFrame, CurrentCamera = kamera kedua. Outline putih di sekitar karakter saat background disembunyikan → ubah BackgroundColor ke nilai "100" (abu; ucapan). Ambient/LightColor, ImageColor3, ImageTransparency. Plugin "Load Character" (disebut buatan "already pro") dipakai untuk rig.

---

## H. Resep 1: bar currency dari nol (tanpa plugin) — Beginner Guide Roblox GUI
Video: The Ultimate Beginner's Guide to Roblox GUI — kanal Kek, 18:16, upload 2025-12-23, https://youtu.be/lmNWskz9cEI. Style: sederhana/cartoony (bar biru sudut membulat, stroke hitam, teks putih Fredoka One, ikon permata outline hitam, tombol "+" hijau). Plugin "UI tools" hanya disebut, sengaja tidak dipakai.

1. StarterGui > ScreenGui > Frame (default `{0,100},{0,100}`). Center: AnchorPoint `0.5,0.5`, Position `{0.5,0},{0.5,0}` — 02:11–03:07.
2. Size Scale, Offset 0: `{0.286,0},{0.1,0}` (ucapan "0.2 and 0.025", panel 04:43 menunjukkan 0.286 / 0.1) — 04:13–04:43.
3. UICorner `0.2` — 05:43.
4. UIGradient: dua warna (merah lalu biru), **Rotation 90**, lalu diganti warna "lebih simpel" (biru). Warna ColorSequence tidak terbaca — 06:00–06:26.
5. UIStroke: StrokeSizingMode **ScaledSize**, Thickness **0.04** (ucapan "0.4... 0.04, sorry") — 06:29–06:45.
6. TextLabel di dalam Frame: AnchorPoint `0.5,0.5`, Position `{0.5,0},{0.5,0}`, Size `{1,0},{1,0}`, BackgroundTransparency 1, TextScaled, Text `999.9K`, FontFace **Fredoka One**, putih — 06:49–07:24.
7. Salin UIStroke dari Frame ke TextLabel — 07:26.
8. UIGradient di TextLabel, putih ke hitam (ucapan), Rotation `90` — 07:37–07:45.
9. UIAspectRatioConstraint di frame: **AspectRatio 3.65** (cari dengan coba-coba), AspectType FitWithinMaxSize, DominantAxis Width — 08:14–08:51.
10. Ikon (PNG dari `export-upload-aset.md` bagian D/E): ImageLabel di dalam Frame, ukuran Scale, ScaleType **Fit**, background dihapus, Image = ID. Ikon menonjol keluar dari kiri bar: Position `{-0.202,0},{-0.164,0}`, Size `{0.396,0},{1.319,0}` (13:50) — 13:14–13:48.
11. ZIndex ikon dinaikkan supaya di atas TextLabel — 13:55–14:02.
12. Tombol "+" (langkah 19 di atas), dinamai **BuyMore**, Size `{0.2,0},{0.4,0}` lalu Y disesuaikan (ucapan 0.4/0.6, lalu 0.17/0.18; nilai akhir tidak terbaca) — 16:16–16:27.
13. Cek di beberapa device lewat emulator: tetap ter-scale — 16:56–17:13.
14. Currency kedua: duplikat frame, ubah posisi, gradien hijau-pink, ikon ganti lewat Asset Manager. Frame Size `{0.148,0},{0.072,0}`, Position sedang diedit `{0.15,0},{0.5,0}` (17:20; ucapan "0.12, 0.13") — 17:15–17:41.
15. Playtest — 17:46.

Hasil: di kiri layar dua bar currency ditumpuk vertikal (biru dan hijau-pink), sudut membulat, stroke hitam, teks "999.9K" putih Fredoka One ber-stroke, ikon permata menonjol di kiri, tombol "+" hijau di ujung kanan. Konsisten di 1920x1080, iPad, dan ponsel di emulator.

## I. Resep 2: import desain satu-ke-satu — Import UI ke Studio 1:51:51–3:32
Video: Roblox UI Importing Masterclass — kanal Kek, 3:32:50, upload 2026-01-27, https://www.youtube.com/watch?v=_6v86vc-9Xc. Contoh: Anime Inventory UI (desain di `style-anime-photoshop.md`).

1. **Import:** akun alt → Asset Manager > Bulk Import → Ctrl+A → Enter. ScreenGui: IgnoreGuiInset ON, ResetOnSpawn OFF — 1:51:51.
2. Frame **`HolderFrame`**: center, fit to parent, remove background — 1:51:51–1:53:35.
3. ImageLabel **`Overview`** (gambar UI utuh dari software): center, fit to parent, remove background → **ZIndex −50** → Fixed AspectRatio. Saat membangun: **ImageTransparency 0.6, ZIndex dinaikkan ke 50** untuk membandingkan — 1:53:35–1:54:43.
4. **`ContainerFrame`** seukuran area UI (termasuk shadow) dengan satu UIAspectRatioConstraint (di ContainerFrame, bukan di HolderFrame); di dalamnya `MainInventory` (kiri) & `InventoryDetails` (kanan), anchor dipindah ke tengah (AnchorPoint 0.5,0.5) via Kekui tanpa menggeser posisi — 1:54:43–1:57:44.
5. **Header:** ImageLabel center, Copy ID, ScaleType Stretch → **Fit**, tahan Left Shift saat resize. TextLabel `HeaderText` (TextScaled, Fredoka One) + UIStroke putih: Contextual, Round, **Thickness 5 FixedSize, Transparency 0.5**, lalu di-scale — 1:57:44–2:01:54.
6. Header **ZIndex 10**. `Background` (ImageLabel holder) **ZIndex −10**, ScaleType Fit. CloseButton — 2:02:00–2:03:46.
7. **`SearchBar`** Frame: posisi ±0.35/0.3, **UICorner 0.15**, hitam murni, UIStroke warna dari Pick Screen Color (ungu-kebiruan), **Thickness 3**. Search icon 50×50 lalu scale, ImageTransparency 0.5–0.6. TextBox: Montserrat ExtraBold, putih, TextTransparency 0.5, PlaceholderText "Search", TextXAlignment Left. Ultra Scale — 2:03:47–2:09:16.
8. **CloseButton** harus tombol: ImageButton (reclass duplikat), image dihapus, ImageLabel `Texture` di dalamnya; ukuran tombol 216→**126 px** agar area klik kecil, lalu Ultra Scale — 2:09:38–2:11:30.
9. **`ExtraButtons`** Frame + UIListLayout (Horizontal, HorizontalAlignment Left, VerticalAlignment Center); ImageButton berisi `Texture` + glow (ZIndex −1), ImageTransparency tombol 1, Padding ≈**0.08**. Jangan aktifkan ClipsDescendants pada tombol — 2:11:30–2:15:21.
10. **Capacity:** TextLabel "49/100" Montserrat ExtraBold, RichText `<font color="#…">…</font>` untuk bagian berwarna (hex dari Pick Screen Color, tidak terbaca) — 2:15:21–2:17:51.
11. **`UnitsHolder`** = duplikat SearchBar: UICorner **0.03**, UIStroke 3 FixedSize. ScrollingFrame di dalamnya: Size 0.98/0.96, ScrollBarImageColor3 [255,102,255], ScrollBarImageTransparency 0.4, ScrollBarThickness 9 (2:22:40) — 2:18:06–2:21:21.
12. UIGridLayout: CellSize 150 (offset) awalnya; AutomaticCanvasSize Y, CanvasSize Y dari 2 → 0; CellPadding 0.06. Baris ternyata 6 unit, bukan 5 — 2:21:41–2:23:20.
13. **Kartu `Unit`:** ImageLabel `CardBG` (ZIndex 0), ViewportFrame Size 0.8 ZIndex 1 (bukan PNG, karena game memakai viewport), `CardGlow` Size 1.3, ZIndex −1, ScaleType Fit, ImageColor3 diwarnai, ImageTransparency 0.5 — 2:24:20–2:26:57.
14. Glow terpotong ScrollingFrame → glow harus di dalam kotak frame unit (lihat langkah 28) — 2:27:06.
15. Scrolling frame Size 0.985/0.97, CellPadding akhirnya negatif (−0.01…−0.03), ScrollingDirection Y "untuk pemain mobile" — 2:29:08–2:31:04.
16. Isi kartu: TextLabel level & nama (Montserrat ExtraBold, UIStroke 2 lalu scale, ZIndex 3), `Traits` Frame + UIListLayout vertikal (trait ikon + Fixed AspectRatio, Padding −0.2), `Access` (ikon equipped/locked, ukuran boleh di-hardcode), favorite icon, `CardSelected` (warna Pick Screen Color). Kartu di-reclass jadi ImageButton — 2:31:23–2:41:57.
17. Variasi kartu (kuning/hijau): ganti ID CardBG & warna glow; LayoutOrder −1/0/1 untuk urutan — 2:42:00–2:44:23.
18. Kesalahan sengaja: CellSize masih offset → Kekui CellSize > Scale, lalu atur ulang ke **0.38**. Plugin menambah UIAspectRatioConstraint (AspectRatio 1) di UIGridLayout agar sel tetap persegi. CellPadding `{0,0},{−0.025,0}`; CellSize `{0.38,0},{0.38,0}` (2:45:22) — 2:44:23–2:46:00.
19. **`MainButtons`** (Equip Best, Teams, Sell Mode): UIListLayout Horizontal Center, ImageLabel texture (layar mengoreksi "ImageLabel not Text"), LayoutOrder 0/1/2 (hijau/pink/kuning), TextLabel Montserrat ExtraBold size ±0.46 + UIStroke; tombol diperkecil agar area klik tidak tumpang tindih; **Padding 0.15**. Tips: sumbu Y teks lebih kecil dari X — 2:46:00–2:53:41.
20. Panel kanan **`InventoryDetails`**: top right container (nama unit, rarity, level dengan RichText, "Tradable Unit", warna rarity dari Pick Screen Color), stat bar dengan UIGradient (rotation 135/45/180), ViewportFrame **ZIndex −5** di bawah texture tetapi di atas shadow, tombol Equip/Lock/Feed/Upgrade/Merge/Sell memakai UIListLayout (bukan Grid) — 2:53:41–3:30:00.
21. **Ultra Scale**, lalu uji di beberapa resolusi (termasuk iPhone 14 Pro): UI tetap pada skala — 3:30:00–3:32:11.

Hasil: inventory anime satu-ke-satu (header ungu-pink "Inventory", "49/100", close X pink, search bar hitam stroke ungu, dua tombol filter/lock, grid unit 6 kolom kartu merah/kuning/hijau dengan glow, tiga tombol Equip Best/Teams/Sell Mode, panel kanan detail unit dengan stat dan tombol aksi). Semua nilai sudah scale dan diuji di 1080p dan iPhone 14 Pro.

---

## Varian antar sumber
| Hal | Beginner Guide | Import UI ke Studio |
|---|---|---|
| Ukuran UIStroke | ScaledSize, Thickness 0.04 (frame), 0.06 (tombol) | FixedSize dulu (mis. 5, 3), lalu dikonversi ke scale dengan Kekui/Ultra Scale |
| Letak UIAspectRatioConstraint | Di frame bar currency itu sendiri (3.65) | Satu saja, di container frame; jangan di setiap frame |
| Plugin | Sengaja tanpa plugin | Kekui untuk konversi scale, anchor, aspect ratio |
| Font | Fredoka One (angka), Montserrat ExtraBold (tanda +) | Montserrat ExtraBold favorit; Fredoka One untuk header |

| Hal | Pixel UI | Import UI ke Studio |
|---|---|---|
| CanvasGroup | Disarankan untuk memotong list leaderstats (35:20) | Tidak disarankan, berat sumber daya (45:30) |

Catatan Pixel UI (35:20): leaderstats jangan di tepi kanan atas karena tertutup GUI Roblox.

## Tidak terbaca / tidak jelas
- Beginner Guide: warna ColorSequence UIGradient (frame biru, teks, varian hijau-pink) tidak terbaca (overlay "FOOTAGE ERROR" di 06:12, 06:26, 07:37); Thickness akhir UIStroke frame hanya dari ucapan (0.04; panel sempat 0.4); Size akhir tombol BuyMore tidak terbaca (ucapan 0.17/0.18); posisi akhir frame currency hanya sebagian; ucapan "99.9k" tapi layar `999.9K`; nama persis opsi Beta Features dari ucapan.
- Import UI ke Studio: nilai BackgroundColor ViewportFrame hanya diucapkan "100"; hex RichText kapasitas, warna rarity, stroke search bar dipilih dengan Pick Screen Color (tidak terbaca; kecuali satu ucapan "F168FF" di 3:00:04, konteks warna teks di panel kanan); banyak posisi/ukuran di bagian import diatur "secukupnya" sambil membandingkan overlay; hanya nilai yang diucapkan/terlihat yang dicatat.
