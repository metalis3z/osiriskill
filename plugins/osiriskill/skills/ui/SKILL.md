---
name: ui
description: "Membuat UI/GUI game Roblox: desain panel dan tombol style Cartoony dan Stud (Figma), Anime dan Pixel (Photoshop), export PNG dan upload aset ke Roblox, menyusun ScreenGui di Studio agar sama di semua device (Scale, AnchorPoint, UIAspectRatioConstraint, UIStroke, ScrollingFrame, grid, import satu-ke-satu), bar HP, bar currency, round/progress bar melingkar, 9-slice, sprite sheet dan flipbook. Pakai saat user minta UI, GUI, HUD, menu, shop, inventory, tombol, panel, bar, atau animasi gambar 2D di game Roblox. JANGAN pakai untuk website/web app, membangun map/terrain/bangunan/interior (skill building), lighting (skill lighting), atau modeling 3D Blender (skill mesh)."
---

# Skill UI

Skill ini memandu pembuatan UI game Roblox dari desain 2D (Figma/Photoshop) sampai tersusun di Roblox Studio dan tampil sama di semua device. Semua langkah dan nilai berasal dari catatan 7 video tutorial UI dari kanal Kek; detail lengkap ada di folder `references/`.

## Bidang skill ini
- Desain panel, tombol, header, slot, stat pill untuk UI game Roblox di Figma (Cartoony, Stud) dan Photoshop (Anime, Pixel).
- Export bagian desain jadi PNG (Photoshop, Figma, Affinity, Photopea), termasuk glow dan ikon putih yang diwarnai di Studio.
- Upload gambar ke Roblox (Asset Manager Bulk Import, create.roblox.com Decals).
- Menyusun UI di Studio: ScreenGui, AnchorPoint, Scale vs Offset, ZIndex, UICorner, UIStroke, UIGradient, UIAspectRatioConstraint, UIScale, TextLabel, ImageLabel, tombol/hitbox, ScrollingFrame, UIListLayout, UIGridLayout, plugin Kekui, import desain satu-ke-satu.
- Bar currency, bar HP dari PNG, round progress bar, 9-slice.
- Sprite sheet dan flipbook (ImageRectSize/ImageRectOffset, LocalScript, plugin Kekite).

## Bukan bidang skill ini
| Permintaan | Skill yang benar |
|---|---|
| Map, terrain, bangunan, interior | `building` |
| Lighting, cahaya, sky | `lighting` |
| Model 3D / mesh Blender | `mesh` |
| VFX partikel: slash, aura, hit, projectile, flipbook tekstur partikel | `vfx` |
| Website / web app | Bukan skill ini (bukan UI game Roblox) |

**Satu tugas = satu skill.** Skill lain dimuat HANYA bila user secara eksplisit meminta bidang itu juga dalam permintaannya. Aturan ini hanya untuk skill osiriskill; skill resmi Roblox Studio (`rbx-*`) tetap boleh dipakai. Untuk UI game Roblox, skill ini cukup sendiri; jangan ikut memuat skill desain web.

## Pilih jalur
| Mau | Baca |
|---|---|
| Desain panel/tombol cerah cartoony atau stud di Figma | `references/style-cartoony-stud-figma.md` |
| Desain UI anime (panel ungu-hitam, glow, tombol glossy) di Photoshop | `references/style-anime-photoshop.md` |
| Desain UI pixel/rogue-like (garis 1 px, ornamen simetris) di Photoshop | `references/style-pixel-photoshop.md` |
| Export desain jadi PNG dan upload ke Roblox (glow, ikon putih yang diwarnai) | `references/export-upload-aset.md` |
| Menyusun UI di Studio agar sama di semua device (Scale, AnchorPoint, UIStroke, AspectRatio, ScrollingFrame, grid, Kekui, import satu-ke-satu, bar currency dari nol) | `references/layout-scaling-studio.md` |
| Bar HP, progress bar melingkar, panel 9-slice | `references/bar-roundbar-9slice.md` |
| Animasi gambar 2D di UI (sprite sheet, flipbook, plugin Kekite) | `references/sprite-sheet-animasi.md` |

| Style | Software | Reference | Video sumber |
|---|---|---|---|
| Cartoony | Figma | `style-cartoony-stud-figma.md` bagian 3 | Cartoony UI Figma - Kek |
| Stud | Figma | `style-cartoony-stud-figma.md` bagian 4 | Stud UI Figma - Kek |
| Anime | Photoshop | `style-anime-photoshop.md` (+ import: `layout-scaling-studio.md` Resep 2) | Anime UI Photoshop - Kek, Import UI ke Studio - Kek |
| Pixel (rogue-like/gothic) | Photoshop | `style-pixel-photoshop.md` | Pixel UI - Kek |
| Sederhana/cartoony (bar currency) | Studio langsung | `layout-scaling-studio.md` Resep 1 | Beginner Guide Roblox GUI - Kek |

Aturan style: pakai satu style per pekerjaan dan ambil nilainya dari bagian style itu saja. Jangan mencampur nilai antar style (mis. outline Cartoony 3 dengan outline Stud 5). Kalau user tidak menyebut style dan pilihannya menentukan hasil, tanyakan di pertanyaan awal; kalau tidak sempat ditanyakan, pilih style yang paling cocok dengan permintaan dan sebut di laporan akhir.

## Alur kerja umum
Alur lengkap: **desain (file style) → export/upload → layout dan scaling di Studio.** Baca reference yang cocok sebelum mengerjakan; nilai di bawah hanya yang terpenting.

### 1. Desain
- Kanvas 1920×1080 (Figma: Frame > Presentation > Slide 16:9; Photoshop Anime/Pixel: 1920×1080, 72 ppi).
- Cartoony (Figma) — Cartoony UI Figma - Kek: panel FFFFFF radius 10, stroke biru dashed (12/12) weight 6 + "white outline" Outside 6; kotak radius 10 dengan gradient Linear atas→bawah, layer 3D (Ctrl+D, geser turun, fill lebih gelap), outline flatten Outside hitam 3 + white stroke 6 dengan drop shadow X0 Y0 blur 12.1 000000 66%; group mask berisi highlight miring (−10.54°) dan halftone blend Soft light (tombol: Overlay); inner stroke Inside 4; font Fredoka One.
- Stud (Figma) — Stud UI Figma - Kek: background game Layer blur Uniform 12.2; main frame 000000 opacity 50% stroke Outside 5; header gradient 66FF47 → 3EE216; outline flatten Outside 5; stud texture Tile 12.19% blend Overlay; inner stroke Inside 4; teks Montserrat ExtraBold 64 FFFFFF stroke 000000 Outside 4 + drop shadow X0 Y4 Blur0 100%; tebal 3D 7 px.
- Anime (Photoshop) — Anime UI Photoshop - Kek: panel hitam + Outer Glow ungu (hex tidak terbaca); kilap Gradient Overlay Overlay 100% Reflected Angle 55° Scale 37%; header Pen tool + Drop Shadow Distance 4 Spread 100% Size 0; tombol Gradient Overlay Overlay 94% Angle 90° Scale 150%; teks tombol glossy (Gradient, Satin, Drop Shadow Size 21, Bevel & Emboss Depth 1000% Size 18).
- Pixel (Photoshop) — Pixel UI - Kek: Pencil Tool (Opacity 100%, Smoothing 0%) garis 1 px, Layer Style Stroke 2 px Outside hitam, Symmetry Dual Axis, Outer Glow blend Normal (Roblox tidak mendukung blend mode lain), Sharpen berulang.

### 2. Export dan upload — Import UI ke Studio - Kek, Beginner Guide, Sprite Sheet
- Selalu PNG (JPG tanpa transparansi). Jangan export teks (buat di Studio), kecuali font tidak ada di Roblox dan teks tidak perlu diedit.
- Maksimal 1024×1024; lebih besar di-downsize, jadi potong UI besar.
- Upload pakai akun alt (risiko moderasi), kecuali game milik grup: upload atas nama grup itu (Open Cloud dengan `creator.groupId`), karena aset milik akun pribadi tidak bisa dipakai game grup. Game harus sudah disimpan ke Roblox.
- Photoshop: sembunyikan teks → Ctrl+E → rename → Quick Export as PNG; glow: Create Layer, export terpisah; mask: Apply Layer Mask. Figma: Ctrl+G → sembunyikan teks → Export PNG 1x.
- Ikon/glow yang mau diwarnai di Studio: putih murni (Levels, contoh 3 / 1.00 / 148), bukan desaturate; Roblox mewarnai dengan blend multiply.
- Home > Asset Manager > Images > Bulk Import → klik kanan > Copy ID to Clipboard → properti `Image`.

### 3. Layout dan scaling di Studio — Beginner Guide, Import UI ke Studio
- Device Emulation: kerja di 1920×1080 Fit to Window; cek VGA, iPad 2 1024×768, iPhone 14 Pro.
- ScreenGui di StarterGui; untuk UI import: IgnoreGuiInset ON, ResetOnSpawn OFF, ZIndexBehavior Sibling.
- AnchorPoint 0.5,0.5 + Position {0.5,0},{0.5,0} untuk center; selalu AnchorPoint 0.5,0.5 kecuali benar-benar perlu.
- Pakai Scale, Offset 0. Konversi Offset→Scale dengan Kekui (Transform / Ultra Scale).
- UICorner pakai Scale (0.1–0.2; 0.5 ke atas = kapsul/lingkaran). UIStroke Outer, LineJoinMode Round; ScaledSize (Beginner: 0.04 frame, 0.06 tombol) atau FixedSize lalu dikonversi (Import UI).
- TextLabel: BackgroundTransparency 1, TextScaled ON, UIStroke (bukan TextStroke).
- ImageLabel untuk PNG: ScaleType Fit, background dihapus.
- UIAspectRatioConstraint (FitWithinMaxSize, Width; nilai = lebar/tinggi): satu saja di container frame seukuran area UI, jangan di setiap frame atau frame layar penuh (Import UI). Beginner Guide memasangnya langsung di frame bar (3.65); lihat varian di reference.
- ScrollingFrame: AutomaticCanvasSize Y + CanvasSize 0. UIGridLayout CellSize Scale + UIAspectRatioConstraint 1.
- UIPadding dan CanvasGroup tidak disarankan (Import UI). Pixel UI menyarankan CanvasGroup untuk list leaderstats; lihat varian.
- Uji di beberapa resolusi sebelum selesai.

## Eksekusi di Roblox Studio
- Kerjakan lewat Roblox Studio MCP. Mulai dengan `list_roblox_studios` untuk memilih instance yang benar (lihat nama/place); tool Studio lain dimuat lewat ToolSearch dengan kata kunci "Roblox".
- Tidak perlu minta konfirmasi lagi sebelum mengubah game: permintaan user (dan jawabannya atas pertanyaan di awal, bila ada) sudah jadi izin. Sebut di laporan akhir instance dan apa yang dibuat/diubah. Tetap tanya dulu sebelum menghapus objek atau script yang sudah ada.
- Pakai `screen_capture` untuk mengecek hasil tampilan.
- Properti, nilai, dan langkah tetap mengikuti `references/`. Fakta API Roblox/Blender: ikuti catatan. Kalau catatan tidak mencakup, cek docs resmi (skill Studio `rbx-docs-search` atau create.roblox.com/docs), jangan dari ingatan; kalau tetap tidak pasti, pilih yang aman dan laporkan di akhir.

## Checklist selesai
- [ ] Satu style dipakai konsisten; nilai diambil dari bagian style itu saja.
- [ ] PNG (bukan JPG), teks tidak di-export (dibuat sebagai TextLabel di Studio), tiap gambar ≤ 1024×1024.
- [ ] Ikon/glow yang diwarnai di Studio di-upload putih murni.
- [ ] **Aturan user:** gambar yang di-upload ke Roblox tidak memuat data pribadi (nomor telepon, nama orang, alamat); akun pernah kena moderasi karena ini.
- [ ] Upload memakai akun alt (atau grup pemilik game); ID sudah ditempel ke properti `Image`.
- [ ] Ukuran dan posisi pakai Scale, Offset 0 (atau sudah di-Ultra Scale); AnchorPoint 0.5,0.5 kecuali benar-benar perlu.
- [ ] UIAspectRatioConstraint terpasang sehingga bentuk tidak gepeng (sesuai varian yang dipakai).
- [ ] TextLabel TextScaled ON, BackgroundTransparency 1, pakai UIStroke.
- [ ] ImageLabel PNG ScaleType Fit (Slice untuk 9-slice).
- [ ] Tombol punya area klik yang pas (ImageButton/hitbox), tidak tumpang tindih; AutoButtonColor dimatikan bila overlay gelap tidak diinginkan.
- [ ] ScrollingFrame berhenti di item terakhir (AutomaticCanvasSize Y + CanvasSize 0); glow kartu tidak terpotong.
- [ ] Leaderstats/UI tidak di tepi kanan atas yang tertutup GUI Roblox (Pixel UI 35:20).
- [ ] Dicek di Device Emulation (1080p, VGA, iPad 2 / iPhone 14 Pro): UI tetap pada skala dan tampil sama.
- [ ] Nilai yang "tidak terbaca" di catatan tidak dikarang; sudah disebut di laporan akhir.

## Sumber
Index:
- *00 Index UI*

Catatan topik:
- *UI - Style Cartoony dan Stud (Figma)*
- *UI - Style Anime (Photoshop)*
- *UI - Style Pixel (Photoshop)*
- *UI - Export dan Upload Aset*
- *UI - Layout dan Scaling di Studio*
- *UI - Bar, Round Bar dan 9-Slice*
- *UI - Sprite Sheet dan Animasi Gambar*

Catatan sumber (video kanal Kek):
- *Anime UI Photoshop - Kek* — The Greatest Anime UI Tutorial on Roblox (31:13)
- *Beginner Guide Roblox GUI - Kek* — The Ultimate Beginner's Guide to Roblox GUI (18:16)
- *Cartoony UI Figma - Kek* — The Greatest Cartoony UI Tutorial on Roblox (w/ Figma) (41:53)
- *Import UI ke Studio - Kek* — Roblox UI Importing Masterclass (3:32:50)
- *Pixel UI - Kek* — The Greatest Pixel UI Tutorial on Roblox (1:36:54)
- *Sprite Sheet - Kek* — The Roblox Sprite Sheet Tutorial You've Been Waiting For (50:14)
- *Stud UI Figma - Kek* — The Greatest Stud UI Tutorial on Roblox (w/ Figma) (1:01:51)

Aturan user (bukan dari catatan): preferensi user tersimpan di memory, "Gambar Roblox tanpa data pribadi".
