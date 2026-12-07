# Beam dan Trail

Sumber utama: note `VFX - Beam dan Trail`. Beam slash dan beam pedang adalah bagian dari resep Twist VFX di `slash.md` (lengkap dengan script tween); beam spiral adalah bagian dari resep aura Twist VFX di `aura.md`.

## Kapan dipakai
Garis melengkung di sekitar slash, beam spiral di sekeliling karakter (aura), dan beam angin di pedang. Semua resep beam di sini dari dua video Twist VFX. Trail: tidak ada sumber yang membuat Trail (lihat bagian bawah).

## Langkah membuat
1. Taruh dua Attachment sebagai ujung beam (contoh ujung di Position -9.5, 0, 0 dan +9.5 di sisi berlawanan, Orientation 0, -90, 0), lalu Beam dengan Attachment0/Attachment1 — (Slash VFX Wind Breathing - Twist VFX, 9:48–11:38).
2. Pasang tekstur beam (TextureMode Stretch, TextureLength 1, TextureSpeed 0 untuk slash) — (Slash VFX Wind Breathing - Twist VFX, 10:40). Tekstur beam harus menyentuh kedua tepi; tekstur partikel biasa jadi terpecah — (Aura VFX dalam 1 Jam - Twist VFX, 22:10).
3. CurveSize untuk setengah lingkaran sempurna = diameter × 2/3 (diameter 19 → CurveSize0 12.667, CurveSize1 12.666); Attachment diputar 90° supaya melengkung keluar — (Slash VFX Wind Breathing - Twist VFX, 11:05).
4. Width0 besar di ujung depan, Width1 0 di ekor; FaceCamera on; Segments 50 untuk beam melengkung. Beam hanya terlihat benar dari satu sisi — (Slash VFX Wind Breathing - Twist VFX, 11:30).
5. Lapisan gelap di belakang beam terang: Brightness 0, LightEmission 0, ZOffset -0.1; ujung tekstur dipotong dengan Transparency NumberSequence — (Slash VFX Wind Breathing - Twist VFX, 13:00–13:35).
6. Satu Attachment per beam memudahkan duplikasi; untuk script, semua beam dipindah ke bawah satu Attachment "BeamSlash" supaya bisa diputar bersama dari pivot — (Slash VFX Wind Breathing - Twist VFX, 14:50, 20:40).
7. Tambah banyak beam di sekitar slash, makin jauh makin tipis (gaya Hinokami Chronicles); ukur ulang CurveSize tiap beam — (Slash VFX Wind Breathing - Twist VFX, 15:30, 18:00).
8. Beam lurus (tidak melengkung) cukup Segments 10 — (Slash VFX Wind Breathing - Twist VFX, 56:20).
9. Beam spiral aura: beam bertekstur dengan CurveSize0 5, lalu duplikat dengan CurveSize negatif sebagai mirror; FaceCamera ✓, Segments 50, Width0/Width1 5 — (Aura VFX dalam 1 Jam - Twist VFX, 20:46–23:00). CurveSize 7 terlalu tinggi, 6 pas — 35:53.
10. Beam di-animasikan lewat script (atribut Width0/Width1, tween width) — (Slash VFX Wind Breathing - Twist VFX, 28:10, 54:15). Lihat `scripting.md`.

## Resep per sumber
Resep "Twist VFX beam slash" — Slash VFX Wind Breathing - Twist VFX (Part slash > BeamSlash (Attachment) > Attachment per beam):

| Instance | Properti | Nilai |
|---|---|---|
| Attachment ujung | Position / Orientation | (-9.5, 0, 0) / (0, -90, 0); ujung satunya di sisi berlawanan (+9.5) |
| Beam (utama) | Texture | rbxassetid://73278883937284 (tekstur buatan kreator) |
| | Color | [133, 255, 111] |
| | TextureLength / TextureMode / TextureSpeed | 1 / Stretch / 0 |
| | CurveSize0 / CurveSize1 | 12.667 / 12.666 |
| | Width0 / Width1 | 20 lalu 30 / 0 |
| | FaceCamera / Segments | on / 50 |
| | Atribut | Width0 30, Width1 0 |
| Beam79 (versi gelap di belakang) | Texture | rbxassetid://128022764849916 |
| | Brightness / LightEmission | 0 / 0 |
| | Width0 / Width1 | 0 / 8 |
| | Transparency / ZOffset | NumberSequence (ujung dipotong) / -0.1 |
| Beam100 | Texture | rbxassetid://85772363699785 |
| | Brightness / Width0 / Width1 / ZOffset | 0.1 / 0 / 15 / -0.05 |
| Beam kecil | CurveSize0 / CurveSize1 / Width0 / Width1 | 3 / 3 / 3 / 0 (FaceCamera on, Segments 50) |
| BeamSlash | Orientation | (-19, 0, 0) saat diedit (15:20); di script di-set ulang |

Resep "Twist VFX beam angin pedang" — (Slash VFX Wind Breathing - Twist VFX, 52:12–56:30) (Right Arm > Cylinder_Cylinder > Attachment > Beam ×4):

| Instance | Properti | Nilai |
|---|---|---|
| Beam ×4 | Texture | rbxassetid://124265501747047 |
| | Color / Brightness | [220, 255, 210] / 1.5 |
| | TextureLength / TextureMode / TextureSpeed | 0.4 / Stretch / 1.5 |
| | CurveSize0 / CurveSize1 | 0 / 0 |
| | FaceCamera / Segments | on / 10 |
| | Transparency | NumberSequence, ujung dipotong melengkung |

Resep "Twist VFX beam spiral aura" — (Aura VFX dalam 1 Jam - Twist VFX, 20:46–35:53) (Attachment "beams" di Part body; Attachment beam Position -3.689, -3.479, 0, Orientation 0, -86, 0):

| Instance | Properti | Nilai |
|---|---|---|
| BeamFilled wavey | Texture / Brightness / LightEmission | rbxassetid://18925205019 / 0.05 / 1 |
| | TextureMode / TextureLength / TextureSpeed | Stretch / 1 / 1 |
| | Transparency / CurveSize0 | NumberSequence / 5 |
| Multiple Specs 30 | Texture / Brightness / TextureSpeed | rbxassetid://106778694074587 / 10 / 0.2 |
| BeamSmoke beam 3 | Texture / Brightness / TextureSpeed | rbxassetid://12823611043 / 10 / 0.2 |
| Beam (pasangan mirror) | CurveSize0 / CurveSize1 | -6 / -6 (sempat -5) |
| | FaceCamera / Segments / Width0 / Width1 | ✓ / 50 / 5 / 5 |

## Trail
Tidak ada sumber yang membuat atau mengatur Trail. Yang ada: Trail disebut sebagai salah satu jenis VFX yang bergantung pada Attachment — (How to ACTUALLY Use VFX - Develuper, 0:23); fungsi `enableParticles` juga menyalakan/mematikan Trail — (VFX Scripting Tutorial 2025 - MoldySugar, 8:17); projectile di showcase terlihat punya trail tipis lurus (instance tidak bisa dipastikan) — (Projectiles VFX Pack - xander22, 11.7–11.8 detik). Twist VFX menjanjikan Trail di video lain (tidak ada di catatan).

## Perbedaan antar sumber
- Beam slash: TextureSpeed 0, Segments 50, CurveSize positif dari rumus diameter × 2/3, ditween lewat script (Slash VFX Wind Breathing - Twist VFX).
- Beam aura: TextureSpeed 0.2–1, CurveSize ±5/±6 berpasangan mirror, Width 5 konstan, dibiarkan menyala (Aura VFX dalam 1 Jam - Twist VFX).

## Tidak terbaca / tidak pasti
- Posisi/rotasi Attachment, CurveSize, dan Width belasan beam slash tidak semuanya terlihat; contoh posisi lain: (-0.814, -2.847, 0.725) ori (-9.559, 17.247, -2.951) dan (-9.196, 0, 3.474) ori (0, -73, -0) — (Slash VFX Wind Breathing - Twist VFX, 15:50, 16:25). Suara: CurveSize 55 untuk beam yang bukan setengah lingkaran, CurveSize 5 untuk beam kecil.
- Keypoint Transparency beam tidak dibuka di layar.
- Isi lengkap Attachment beam aura dan pasangan Attachment0/Attachment1 tidak terbaca.

## Sumber
Note topik: *VFX - Beam dan Trail* (index: *00 Index VFX*)

- *Slash VFX Wind Breathing - Twist VFX*
- *Aura VFX dalam 1 Jam - Twist VFX*
- *How to ACTUALLY Use VFX - Develuper*
- *VFX Scripting Tutorial 2025 - MoldySugar*
- *Projectiles VFX Pack - xander22*
