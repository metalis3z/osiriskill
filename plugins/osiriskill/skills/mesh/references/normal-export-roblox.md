# Normal dan Export ke Roblox

Disusun dari catatan: *Mesh - Normal dan Export ke Roblox* + catatan Sumber `Ultimate Blender Modeling Guide for Noobs - SmartyRBX.md`.

## Kapan dipakai
Tahap akhir setiap mesh sebelum masuk Roblox Studio: cek arah normal, export FBX, lalu import lewat Asset Manager. Hanya SmartyRBX yang memperlihatkan alur ini; video lain di kategori ini tidak membahas export (RoBuilder 2024, RoBuilder 2025, Blender Secrets, Thomas Colin 3D: "tidak membahas export").

Batas bidang: skill mesh berhenti saat aset sudah ter-import dan muncul di Asset Manager. Menata/menempatkan model di map adalah skill `building`.

## Video sumber
| Alias | Catatan sumber | Link | Blender |
|---|---|---|---|
| SmartyRBX | Ultimate Blender Modeling Guide for Noobs - SmartyRBX | https://youtu.be/W337AL7n3dc (34:20, upload 2025-01-12) | 4.3.0 (macOS) |

Di Roblox Studio memakai **Asset Manager > Bulk Import**.

## A. Cek dan perbaiki normal (Blender)
1. **Cek normal**: Viewport Overlays (dropdown di header viewport) > **Face Orientation** — SmartyRBX 16:20–17:52
2. Normal bisa terbalik terutama setelah **extrude dari edge** (bukan dari face). Di Roblox Studio, normal terbalik membuat permukaan terlihat terbalik/tembus pandang (contoh di Roblox Studio 17:29) — SmartyRBX 16:20–17:29
3. Perbaiki: Edit Mode, **A** pilih semua, **Alt+N** (Option+N di Mac) > **Recalculate Outside** — SmartyRBX 17:52–17:58
4. Cek lagi setelah texture (Viewport Overlays > Face Orientation). Bila masih ada bagian **merah**: Edit Mode, A, Alt+N > Recalculate Outside; bagian yang masih merah dipilih saja dan diperbaiki terpisah — SmartyRBX 29:46–30:30

## B. Persiapan sebelum export
5. Bila mesh diberi tekstur: apply semua modifier dan join dulu (lihat `texture-palet-uv.md`) — SmartyRBX 24:30–25:13 (24:50)
6. Pilih objek yang mau diekspor — SmartyRBX 30:30

## C. Export FBX (Blender)
7. **File > Export > FBX** (OBJ juga bisa) — SmartyRBX 30:30
8. Setting yang terlihat di dialog FBX (Blender 4.3.0) — SmartyRBX 31:25–31:50:
   - Path Mode **Auto**, Batch Mode **Off**
   - Include: **Limit to Selected Objects** dicentang (supaya hanya objek terpilih dari file berisi banyak model yang ikut)
   - Object Types: Empty, Camera, Lamp, Armature, Mesh, Other (semua aktif)
   - Transform: Scale **1.00**, Apply Scalings **All Local**, Forward **-Z Forward**, Up **Y Up**, Apply Unit **on**, Use Space Transform **on**
9. Alasan FBX vs OBJ menurut video: OBJ lebih sederhana, tidak membawa tekstur dengan cara yang sama, dan semua objek tergabung menjadi satu objek saat diimpor; FBX membawa tekstur dan menjaga objek tetap terpisah (cocok untuk pack model) — SmartyRBX 31:17–32:03

## D. Import ke Roblox Studio
10. Roblox Studio: **File > Publish** place dulu (di video dinamai "blender test") — SmartyRBX 32:20–32:30
11. **View > Asset Manager** > tombol **Bulk Import**, pilih file FBX — SmartyRBX 32:30
12. Dialog **Mesh Import Options** — SmartyRBX 32:43:
    - **Rescale if too large**: on
    - **Reverse inward-pointing mesh normals**: on
    - **Import file as single mesh**: off (narator: biarkan off "99% of the time"; nyalakan bila ingin FBX menjadi satu mesh)
    - Klik **Apply**
13. Aset muncul di Asset Manager, tinggal dimasukkan ke game — SmartyRBX 32:48–33:10

Hasil: pohon low-poly bertekstur (batang coklat, daun hijau dari palet) tampil di Roblox Studio (frame 33:17).

## Varian antar sumber
Tidak ada sumber kedua untuk export. Pengurangan poly sebelum export ada di `decimate.md`.

## Tidak terbaca / tidak jelas
- Nama file FBX di dialog export: "Tree Video Flipped Normals Example.fbx" (file contoh normal terbalik); export versi final tidak diperlihatkan terpisah.
- Properti MeshPart di Roblox (ukuran, CollisionFidelity, RenderFidelity) tidak dibahas.
