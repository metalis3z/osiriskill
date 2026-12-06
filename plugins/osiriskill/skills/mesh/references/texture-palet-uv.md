# Texture Palet Warna dan UV

Disusun dari catatan: *Mesh - Texture Palet Warna dan UV* + catatan Sumber `Ultimate Blender Modeling Guide for Noobs - SmartyRBX.md`.

## Kapan dipakai
Mewarnai mesh low-poly di Blender dengan satu gambar palet warna (warna solid atau gradien), sehingga satu mesh gabungan membawa warnanya sendiri ke Roblox. Hanya satu video yang membahas ini. Model dibuat dulu di `modeling-lowpoly-aset-map.md`; export di `normal-export-roblox.md`.

## Video sumber
| Alias | Catatan sumber | Link | Blender |
|---|---|---|---|
| SmartyRBX | Ultimate Blender Modeling Guide for Noobs - SmartyRBX | https://youtu.be/W337AL7n3dc (34:20, upload 2025-01-12) | 4.3.0 (macOS) |

Add-on: tidak ada add-on Blender. File palet warna dari link deskripsi video: `Color_palette_2.png` (berisi warna solid dan gradien).

Style: low-poly stylized, warna solid dari palet (contoh: pohon batang coklat, daun hijau muda).

## Langkah (SmartyRBX)
1. Tentukan jalur — 24:30–25:13:
   - (a) export bagian terpisah lalu warnai di Roblox Studio seperti Part biasa, atau
   - (b) tekstur di Blender. Untuk (b): **apply semua modifier** dulu, lalu pilih semua bagian (batang + daun) dan **Ctrl+J** join jadi satu.
2. Pindah ke workspace **UV Editing** — 25:13
3. Siapkan gambar palet warna (`Color_palette_2.png` dari deskripsi video; ada warna solid dan gradien) — 25:13–26:41 (25:35)
4. Bila model terbalik di view, putar: **R X 180** (ketik angka derajat) — 26:18–26:41
5. Properties > **Material** > **New**; di Surface (**Principled BSDF**) klik titik kuning **Base Color** > **Image Texture** > **Open**, pilih palet — 27:04–27:27
   - Setting node gambar yang terlihat: **Linear, Flat, Repeat, Single Image, Color Space sRGB**; Base Color `Color_palette_2.png` — 28:11
6. **Tab** ke Edit Mode; viewport shading ke **Material Preview** (ikon shading ke-3) — 27:27–27:50
7. Face select, pilih bagian pertama saja (batang). Tekan **U** > **Project From View** — 27:50
8. Di panel UV, pindahkan dan **perkecil UV sangat kecil** di atas satu kotak warna (coklat untuk batang) supaya warnanya solid, bukan gradien — 27:50–28:30 (28:12)
9. **Ctrl+I** (Cmd+I) select inverse untuk bagian lain (daun), perkecil dan taruh di hijau muda — 28:30–29:20
10. Matikan wireframe dan cek hasil — 29:20–29:46
11. Setelah itu cek normal lagi sebelum export (Face Orientation; Alt+N > Recalculate Outside) — 29:46–30:30; detail di `normal-export-roblox.md`.

## Gaya gradien
Bila ingin gaya gradien, UV dibiarkan lebih besar melintasi gradien palet. Narator menyebut RoBuilder suka gaya ini; tidak didemokan — SmartyRBX 25:55.

## Varian antar sumber
Tidak ada; hanya SmartyRBX yang membahas material dan UV. Video lain tidak memakai tekstur (RoBuilder 2024, RoBuilder 2025) atau hanya memperlihatkan hasil bertekstur tanpa langkah (Double Subdiv Method - Blender Secrets 0:42; nama material/tekstur tidak terbaca, cara tekstur tidak diperlihatkan).

## Tidak terbaca / tidak jelas
- Cara membuat tekstur pada hasil Blender Secrets 0:42 tidak diperlihatkan.
- Langkah gradien tidak didemokan.
