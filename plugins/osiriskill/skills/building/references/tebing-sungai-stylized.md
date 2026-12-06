# Terrain - Tebing Batu dan Sungai Stylized

Daftar isi:
1. Kapan dipakai
2. Kode sumber
3. Urutan kerja lengkap (referensi → aset → logika air → blockout → tepi sungai → jalan → greyboxing → batu → overhang → air → detail)
4. Varian antar sumber (nilai air terrain)
5. Tidak terbaca / tidak pasti
7. Sumber

## Kapan dipakai
Untuk scene lembah sungai di antara tebing gaya stylized: Terrain Roblox ditambah mesh batu, partikel air, jalan setapak, dan bangunan. Hanya satu sumber yang membahas ini: BONES.

Hasil akhir BONES: lembah sungai stylized, air biru muda dengan batu-batu dan cipratan partikel, tepi pasir kuning, tebing batu abu berlapis dengan rumput teal menggantung di atasnya, jalan tanah cokelat berpagar kayu, jembatan batu, rumah kayu dengan kincir air, banyak pohon dan tanaman berwarna.

Urutan kerja BONES secara garis besar: referensi → kumpulkan aset → blockout dari Part (wedge "double slope") → ubah ke Terrain dengan plugin Part to Terrain (Grass di atas, Rock di lereng curam, Sand di tepi sungai) → "normalization" dengan Sculpt/Smooth → path dengan material custom → greyboxing bangunan/jembatan → batu tebing berlapis → partikel air → warna → pagar, pohon, tanaman. Fokus pada logika (air datang dari mana, facade, sudut pandang pemain).

File terkait:
1. Bentuk terrain → `terrain-bentuk-dasar.md` (Cara C).
2. Warna/tekstur → `terrain-material-warna.md`.
3. Aturan menaruh batu, pohon, dan tanaman → `penempatan-detail-prop.md`.
4. Rumah/jembatan → `interior-bangunan.md`.

File ini berisi langkah khusus sungai dan tebing.

## Kode sumber
| Kode | Catatan sumber |
|---|---|
| BONES | `Environmental Art Building Tutorial - BONES` (35:00, upload 2024-10-05; suara video AI text-to-speech) |
| SmartyRBX | `Easiest Guide Amazing Terrain - SmartyRBX` (hanya untuk nilai air) |

## Langkah membuat
1. Kumpulkan referensi (Pinterest, ArtStation, Roblox, Google Images) dan pisahkan dua jenis — [BONES 00:42–01:20]:
   - form reference: bentuk;
   - style reference: gaya.
   - Taruh gambar referensi sebagai part di Studio. Referensi di video: rumah kayu dengan jembatan batu dan kolam.
2. Kumpulkan aset (batu, pohon, tanaman) ke folder rapi di Workspace ("keep a clean workspace"). Di video: pack stylized gratis dari Sketchfab, nama pack tidak disebut (aset dibagikan di Google Drive deskripsi) — [BONES 01:20–01:40].
3. Rencanakan logika air sebelum/selama blockout — [BONES 07:09–08:13]:
   - Tanya "where does the water come from?".
   - Kanal air menyempit dan berbelok untuk menutup scene (07:51–08:13).
   - Tebing menjadi facade, sehingga pemain idealnya tidak melihat "outside world" (05:39–06:23).
4. Buat blockout dan ubah ke terrain sesuai `terrain-bentuk-dasar.md` Cara C dan bagian Merapikan. Ringkasnya:
   - Part + wedge, double slope, melengkung, cliffside layer — [BONES 04:34–06:23].
   - Duplikat satu sisi untuk sisi sungai lainnya; cek ruang jalan dengan rig — [BONES 06:46–07:29].
   - Hindari union dan corner wedge (pakai wedge biasa yang dimiringkan) — [BONES 05:17, 07:29, 09:51].
   - Material: Grass permukaan atas, Rock/stone lereng curam, Sand area dangkal tepi sungai — [BONES 08:18].
   - Khusus tebing: beri ruang kerja ekstra, bentuk "squared off" dengan inset ke dalam untuk kedalaman — [BONES 08:35].
   - Normalization (Sculpt Subtract, Sphere, Brush Size 10, Strength 1) dan lip tebing — [BONES 09:57–11:05].
5. Tepi sungai — [BONES 11:13, 13:00]:
   - Sand dibuat bergelombang (erosi ombak) dengan Sculpt; nilai brush tidak terbaca.
   - Untuk tangga: buat indent lalu Smooth.
6. Dasar sungai: Fill untuk menambah dasar terrain (kotak seleksi di dasar sungai). Fill sempat crash di video — [BONES 12:25–12:55].
7. Jalan setapak — [BONES 13:29–14:15]:
   - Paint dengan material custom (MaterialVariant, lihat `terrain-material-warna.md`).
   - Beri tikungan dan cabang kecil, "but not too many".
8. Sculpt lagi (jangan datar), lihat dari sudut pandang pemain (rendah), pakai foto tebing nyata, rig untuk skala. Terrain luar diberi bentuk bukit agar tebing "oversee the map" — [BONES 14:15–15:46].
9. Tes pohon; warna daun disamakan dengan rumput — [BONES 16:08–16:31].
10. Greyboxing: blok Part abu untuk posisi rumah dan jembatan, detail menyusul — [BONES 16:52–17:45, 31:41].
11. Batu di tepi tebing dan sungai — [BONES 17:52–23:43]:
    - Batu tebing: skala besar, sedikit batu kecil; batu besar dulu, detail kecil di sekitar. Folder aset: Stones (Stone_1_Low dst.) — 17:52–18:52.
    - Teknik layering dan gradient; satu batu punya 4 sisi → 4 variasi dengan rotasi; jangan ada duplikat berdekatan — 17:52–20:44. Detail di `penempatan-detail-prop.md`.
    - Makin dekat tebing, batu makin besar. Tepi sungai diberi formasi batu lebih kecil — 20:44–21:50.
    - Batu kecil di air adalah model modular yang dipakai ulang dengan sedikit perubahan; buat transisi pasir ke batu — 22:56–23:43.
12. Rumput menggantung di atas batu ("overhang") dengan Sculpt; brush dan strength sangat kecil, angka tidak terbaca (opsional). Terrain boleh menutup atas batu sebagai ilusi rumput. Flatten untuk puncak bukit — [BONES 20:44–21:50, 22:13–22:35].
13. Air:
    - Air dibuat dengan Part to Terrain (setelah Fill crash) — [BONES 12:25].
    - Pasang partikel cipratan: Toolbox "Water particles" → "[FREE] Stylized Water Particles" (LilacBrush). Pakai hanya splash particle, tanpa wave — [BONES 23:43].
    - Ukuran lewat `Size` NumberSequence. Ucapan menyebut "10 is the highest" (maksimal 10 tanpa mengubah tekstur); angka di layar tidak terbaca.
14. Set `Terrain.WaterWaveSize` = 0. Alasannya, air Roblox seperti kaca sehingga partikel di bawah permukaan hilang — [BONES 23:43–24:39].
15. Taruh splash particle di sekeliling batu di air, jangan berlebihan — [BONES 24:39–25:02].
16. Bangunan: BONES memakai bangunan lamanya sendiri (tidak dioptimasi) — [BONES 25:02–25:25]. Jembatan hasil blockout diberi detail dinding batu — [BONES 31:41–32:21].
17. Cek palet dan koreksi MaterialColors (Sand terlalu terang → [170, 162, 152]) — [BONES 25:25–26:53], lihat `terrain-material-warna.md`.
18. Detail akhir: pagar, batu kecil di jalan, pohon, tanaman. Lihat `penempatan-detail-prop.md` — [BONES 26:58–33:36].
19. Recap BONES: efek **parallax** (objek dekat bergerak lebih cepat) — [BONES 30:22–30:47].
20. Playtest hasil akhir — [BONES 33:36–34:46].

Batas bidang: skybox, Atmosphere, dan waktu hari yang dibahas BONES (25:34–26:31, 29:08–29:30) adalah bidang skill `lighting`, tidak ditulis di sini.

## Varian antar sumber
| Hal | Sumber A | Sumber B |
|---|---|---|
| Pengaturan air terrain | Stylized: WaterWaveSize 0 agar partikel terlihat [BONES 23:43–24:39] | Hanya terlihat di Properties, tidak dibahas: WaterWaveSize 0.15, WaterWaveSpeed 10, WaterTransparency 0.3, WaterReflectance 1, WaterColor [12, 84, 92] [SmartyRBX 01:50] |

## Tidak terbaca / tidak pasti
- Nilai brush Sculpt untuk lip, sand, dan overhang rumput (kecuali 10:13) tidak terbaca.
- Nilai Size NumberSequence partikel tidak terbaca (hanya ucapan "10 is the highest").
- Nama/ID pack Sketchfab tidak disebut.

## Sumber
- *Terrain - Tebing Batu dan Sungai Stylized*
- *Environmental Art Building Tutorial - BONES*
- *Easiest Guide Amazing Terrain - SmartyRBX* (hanya untuk nilai air)
