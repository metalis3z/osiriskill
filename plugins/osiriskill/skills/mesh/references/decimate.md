# Mengurangi Poly Count (Decimate)

Disusun dari catatan: *Mesh - Mengurangi Poly Count (Decimate)* + catatan Sumber di bawah.

## Kapan dipakai
Model terlalu berat (hasil sculpt/scan/aset jadi) dan perlu diturunkan jumlah face-nya dengan cepat tanpa memodel ulang. Untuk memodel ulang topologi dengan rapi, lihat `topologi-retopologi.md`. Untuk aset baru, menurunkan vertex primitive sejak awal dibahas di `modeling-lowpoly-aset-map.md`.

Style: realistic (high-poly), model detail ratusan ribu face diturunkan dengan Decimate.

## Video sumber
| Alias | Catatan sumber | Link | Blender | Model |
|---|---|---|---|---|
| Quick Tech Tips | Decimate Mesh To Lower Poly Count - Quick Tech Tips | https://youtu.be/GrD71-wXrIA (0:11, upload 2022-09-21) | 3.3 | lampu meja bertekstur marmer (`Lamp_Body`), bukan dibuat di video |
| Karon | How to Decimate a Mesh - Karon | https://youtu.be/OcVwRm_cuaA (1:32, upload 2025-04-14) | 4.3.2 (deskripsi menyebut "tools available in Blender 4.2") | anjing high-poly hasil scan/sculpt (objek `Plane` di collection `dog`) |

Add-on: tidak ada.

## Langkah umum
1. (Opsional) tampilkan statistik viewport agar jumlah Vertices/Edges/Faces/Triangles terlihat; video tidak menunjukkan cara mengaktifkannya — Karon 0:00
2. Lihat model dalam **wireframe** sebelum decimate (mesh sangat padat) — Karon 0:09–0:11
3. Pilih objek > Properties > **Modifier** (ikon kunci pas) > **Add Modifier** > kolom Generate > **Decimate** — Quick Tech Tips 0:02, Karon 0:23–0:28
4. Pilih algoritma: **Collapse / Un-Subdivide / Planar** ("cari yang paling cocok untuk mesh-mu") — Quick Tech Tips 0:04–0:05
5. Jalankan salah satu metode di bawah (A atau B).
6. Cek hasil di **wireframe** dan bandingkan sebelum/sesudah — Karon 0:51, 1:18
7. Bila puas, **Apply**: panah dropdown (v) di header modifier > Apply — Quick Tech Tips 0:09–0:11; Karon 1:05–1:12

## Metode A: Collapse + Ratio (Karon)
- Mode **Collapse**, ketik/geser **Ratio** di bawah 1.0 — 0:30–0:45
- Ratio diketik **0.5**; Symmetry off, Triangulate off — 0:30–0:45
- Statistik awal (0:00–0:09): Vertices 401,226; Edges 1,201,987; Faces **801,121**; Triangles 801,732
- Saat nilai sedang diedit, Face Count 520864 — 0:45
- Hasil Ratio 0.5 (1:01–1:03): Face Count **400347**; statistik Vertices 200,793, Edges 600,780, Faces 400,347, Triangles 400,866
- Bentuk anjing tetap terlihat sama di viewport (face turun sekitar separuh)
- Peringatan narator: jangan turunkan terlalu rendah, nanti modelnya "seperti game PS1"
- Apply — 1:05–1:12

## Metode B: Un-Subdivide + Iterations (Quick Tech Tips)
- Default Collapse terlihat (0:04–0:05): Ratio 1.0000, Symmetry off (X), Triangulate off, Factor 1.0000, Face Count **15680**
- Ganti ke **Un-Subdivide**: Iterations 3 → Face Count **3968** (angka samar, bisa juga 1968) — 0:07
- Iterations dinaikkan ke **6** → Face Count **252** — 0:09
- Apply lewat panah dropdown (v) di header modifier > Apply — 0:09–0:11

## Metode C: Planar
Disebut tetapi tidak dicoba di kedua video; nilai Angle Limit tidak terlihat.

## Varian antar sumber
- Algoritma: Karon memakai **Collapse** Ratio 0.5; Quick Tech Tips menunjukkan **Un-Subdivide** Iterations 6. Planar disebut tetapi tidak dicoba.
- Versi Blender: 3.3 (Quick Tech Tips) dan 4.3.2 (Karon); panel Decimate terlihat sama.
- Pendekatan lain: Thomas Colin 3D tidak memakai Decimate tetapi mengurangi vertex manual (Checker Deselect, Limited Dissolve) lalu membangun ulang topologi (lihat `topologi-retopologi.md`).
- Hasil sculpt/subdivision di Double Subdiv Method (Blender Secrets) sangat padat: Vertices 3,255,296, Faces 2,883,584 (lihat `subdivision-modeling.md`); catatan Subdivision Modeling merujuk ke Decimate untuk menurunkannya.

## Tidak terbaca / tidak jelas
- Face Count Quick Tech Tips 0:07 samar (terbaca 3968, bisa juga 1968).
- Mode Planar tidak dicoba; nilai Angle Limit tidak terlihat.
- Tampilan mesh setelah Apply tidak terlihat di Quick Tech Tips (frame terakhir hitam).
- Karon: narasi menyebut "lebih dari 80,000 faces" dan "sekitar setengah"; angka di layar 801,121 menjadi 400,347. Yang dicatat angka layar.
- Karon: cara mengaktifkan statistik viewport tidak ditunjukkan; cara klik Apply tidak terlihat jelas (frame melompat).
