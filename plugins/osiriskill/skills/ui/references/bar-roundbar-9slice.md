# Bar HP, Round Progress Bar, dan 9-Slice

Disusun dari catatan:
- *UI - Bar, Round Bar dan 9-Slice* (catatan topik)
- *Import UI ke Studio - Kek* (1:21:07–1:28:59)
- Bar currency (frame + ikon + tombol "+") ada di `layout-scaling-studio.md` Resep 1 (Beginner Guide Roblox GUI - Kek).
- Desain bar bergaya pixel di Photoshop ada di `style-pixel-photoshop.md` langkah 41 (Pixel UI - Kek 48:57).

## Kapan dipakai
Untuk bar HP/progress dari PNG, progress bar melingkar, dan gambar panel yang bisa di-resize tanpa sudutnya melar (9-slice). Dasar penempatan (container, AspectRatio, ScaleType) ada di `layout-scaling-studio.md`.

## A. Bar HP dari PNG — Import UI ke Studio 1:21:07–1:22:52
1. Container + UIAspectRatioConstraint + Ultra Scale (Kekui); di dalamnya ImageLabel **`Base`** dan **`HP`**, ScaleType **Fit** (bukan Stretch) — 1:21:07.
2. **Jangan menggeser/men-scale ImageLabel `HP`.** Tambahkan **UIGradient** dengan **Transparency** (titik di ujung kanan), lalu atur **Offset X** ke negatif untuk mengosongkan bar (Offset −0.1 … −1). Teks di layar mengoreksi nilai penuh kosong: **"-1 not -0.1"** — 1:22:52.
3. Tidak terbaca: titik-titik NumberSequence Transparency bar HP tidak terbaca persis (hanya terlihat Time 0.999, Value 0 saat diedit); Offset akhir di layar −1.

## B. Round progress bar — Import UI ke Studio 1:25:03–1:28:59
4. **`RoundProgressBar`**: frame persegi, center, + UIAspectRatioConstraint — 1:25:03.
5. **`Bottom`**: frame kotak dengan **UICorner 1** + UIStroke. **ZIndex 0**.
6. **`Left`** dan **`Right`**: AnchorPoint **0,0.5** (untuk kiri), Size **0.501,1** (bukan 0.5 agar tidak ada celah), **ClipsDescendants ON**; masing-masing berisi Frame setengah lingkaran dengan **UIGradient Transparency "1,1,0,0"**. **ZIndex 1**.
7. **Animasi = ubah Rotation UIGradient** (contoh Rotation **180** terlihat di 1:26:52).
8. **`Top`**: frame bulat + UIStroke, **ZIndex 2**. Teks persen sebagai placeholder.

Ringkasan ZIndex: Bottom 0, Left/Right 1, Top 2.

## C. 9-Slice — Import UI ke Studio 1:22:55–1:24:47
9. ImageLabel **ScaleType Slice** → SliceCenter "…" → **9-Slice Editor** — 1:22:55.
10. Contoh gambar **443×195 px** (frame 1:24:34):
    - Hanya kiri/kanan dikunci (Left/Right): **SliceCenter 52, 0, 391, 195**.
    - Hanya atas/bawah: Top 55, Bottom 55 → **SliceCenter 0, 55, 443, 140**.

## D. Bar di Photoshop (style pixel) — Pixel UI - Kek 48:57–51:56
11. Marquee, isi putih, Contract 1 px, Delete, Stroke, paste gradient overlay dari search bar (putih ke hitam), isi merah. Duplikat dengan jarak 6 px. Bar kedua diwarnai biru lewat Hue/Saturation (hex tidak terbaca). Tidak ada langkah Studio di video ini.

## Varian antar sumber
Hanya satu sumber Studio untuk teknik bar HP, round bar, dan 9-slice (Import UI ke Studio - Kek). Pixel UI - Kek membuat bar sebagai gambar di Photoshop tanpa langkah Studio.
