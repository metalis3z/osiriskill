# Volumetric, God Rays, dan Glow (Part, Mesh, Particle, Beam, script)

Sumber utama: note `Lighting - Volumetric dan Glow` + detail note sumber. Tiap resep milik satu sumber; jangan campur nilai antar resep.

Daftar isi:
1. Kapan dipakai
2. Langkah umum (semua metode)
3. Resep A "ToastDev fake light beam" (jendela)
4. Resep B "Ice Guy Part volume"
5. Resep C "Ice Guy Mesh volume"
6. Resep D "Ice Guy Particle volume"
7. Resep E "Ice Guy Beam volume"
8. Resep F "Simple Volumetric Fog script" (hutan)
9. Resep G "Ice Guy Glow particle"
10. Resep H "Ice Guy Beam lampu jalan"
11. Varian antar sumber
12. Sumber

---

## 1. Kapan dipakai
Saat cahaya harus "terlihat" di udara: sinar matahari lewat jendela, god rays di hutan berkabut, kerucut cahaya lampu jalan, glow di sekitar lampu. Roblox tidak punya volumetric asli, jadi semua sumber memalsukannya dengan lapisan transparan (Part/Mesh, Particle, Beam, script). Ucapan Ice Guy: volumetric palsu selalu menambah lag. Untuk sinar matahari halus tanpa geometri cukup SunRaysEffect (lihat `properti-dan-efek.md`).

Penjelasan (Volumetrics 3 Cara - Ice Guy, 0:26–1:03): volumetric = efek cahaya terlihat saat menembus debu/kabut/asap (paling terkenal: sun rays). Lapisan transparan bertumpuk membuat gradien yang menonjolkan bayangan dan cahaya. Teks layar: "transparent = light passes through (clear)", "opaque = light doesnt pass through".

## 2. Langkah umum
1. **Part beam sederhana (jendela)**: beberapa Part di jalur sinar jendela, Material Neon, warna Buttermilk [254,243,187], Transparency 0.98–0.99 (ucapan: sekitar 0.95); taruh efek partikel debu dari Toolbox di dalamnya — (Realistic Interior Lighting - ToastDevRBLX, 2:53, 3:46).
2. **Part volume**: banyak Part semi-transparan ditumpuk; jarak antar part = kualitas vs lag (contoh 1 stud vs 0.5 stud), cari "sweet spot" — (Volumetrics 3 Cara - Ice Guy, 1:03).
3. **Mesh volume**: mesh lapisan bidang dari Blender → `DoubleSided` on, Transparency ≥ 0.9; putar dan gabung beberapa agar terlihat dari semua sudut; paling cocok untuk cast presisi seperti jendela. Mesh tidak menangkap cahaya PointLight, Part volume menangkap — (Volumetrics 3 Cara - Ice Guy, 1:50, 2:23, 3:23, 4:49). Membuat mesh-nya di Blender = skill `mesh`.
4. **Particle volume**: ParticleEmitter di Part, LightInfluence 1, Size 5, Lifetime 15, Rate 50, Speed 2, SpreadAngle 30,30, Shape Sphere/Volume; Transparency 0 di awal-akhir dan 0.85 di tengah. Bagus untuk kabut bergerak dan cahaya lampu berwarna (lampu mobil malam: light sangat terang, Range kecil); jangan untuk interior — (Volumetrics 3 Cara - Ice Guy, 5:59, 9:43).
5. **Beam volume**: Part + dua Attachment, Beam LightInfluence 1, Width0/Width1 100, Segments 10, FaceCamera off; duplikat 32 beam berjarak 1 stud, Transparency 0.996. Menangkap bayangan pohon dan bentuk cahaya SpotLight; tiap beam = 1 draw call — (Volumetrics 3 Cara - Ice Guy, 10:47, 12:21, 13:29).
6. **Script kamera**: LocalScript "Simple Volumetric Fog" (TheDarkWinds) di StarterPlayerScripts, atribut Amount 30, Color 200,200,200, Spread 0.5, Transparency 0.996; bila terlalu terang turunkan ExposureCompensation (0.2 → -0.37) dan naikkan Contrast (0.3) — (Volumetrics 3 Cara - Ice Guy, 14:43, 16:06, 16:13).
7. **Beam kerucut lampu jalan**: Attachment "1" di lampu (atas) dan "2" di lantai (bawah); Beam Attachment0=1, Attachment1=2, TextureMode Stretch, TextureLength 1, LightInfluence 1, LightEmission 1; Transparency penuh di bawah, agak transparan di atas; Width0 sedikit lebih kecil dari Width1 (10/12) agar melengkung; SpotLight dengan Angle mendekati lengkung beam dan Range mendekati lantai — (Master Roblox Lighting - Ice Guy, 29:54, 30:22, 31:29, 31:51).
8. **Glow particle**: Attachment + ParticleEmitter + PointLight; LightInfluence 1, FacingCamera; Size awal dan akhir hampir sama dan transparan di ujung supaya tidak berkedip; Lifetime 2, Rate 2 (empat partikel sekaligus); TimeScale diturunkan (0.5) agar lambat. Flare: emitter kedua dengan texture lain, Rotation -360/360 dan sedikit RotSpeed — (Master Roblox Lighting - Ice Guy, 26:29, 27:42, 28:12, 28:50).
9. Part pemancar cahaya dibuat Material Neon; kubus Neon bisa diberi decal vignette — (Master Roblox Lighting - Ice Guy, 25:31).

---

## 3. Resep A "ToastDev fake light beam" (jendela)
Sumber: Realistic Interior Lighting - ToastDevRBLX, 2:53–3:57. Ucapan: mirip volumetric lighting tapi tanpa lag. Part awal Plastic, Color [163,162,165], Transparency 0 lalu diubah.

| Objek | Properti | Nilai |
|---|---|---|
| Part light beam (×4) | BrickColor / Color | Buttermilk / [254,243,187] (malam: Cyan [4,175,236]) |
| Part light beam | Material / Transparency | Neon / 0.98–0.99 (ucapan sekitar 0.95; malam 0.993) |
| Partikel debu | — | dari Toolbox, di dalam beam (nama/ID tidak terbaca) |

Tidak terbaca: ukuran dan posisi persis part beam.

## 4. Resep B "Ice Guy Part volume"
Sumber: Volumetrics 3 Cara - Ice Guy (https://www.youtube.com/watch?v=GbVhFtF_3wQ), 1:03–1:50. Banyak part semi-transparan ditumpuk. Jarak antar part mengatur kualitas/lag; terlalu padat malah aneh dan lag, "sweet spot" di tengah. Contoh jarak di layar: "1 stud" vs "0.5 stud". Ukuran dan jumlah part tidak terbaca. Part volume menangkap bayangan dan cahaya PointLight (4:49–5:34).

## 5. Resep C "Ice Guy Mesh volume"
Sumber: Volumetrics 3 Cara - Ice Guy, 1:50–5:34. Langkah modeling di Blender (1:50–2:23) milik skill `mesh`; lihat note sumber. Bagian Studio:
- 2:23–2:47 Import 3D → pilih FBX → Ctrl+U ungroup → `DoubleSided` on → Transparency tinggi, "minimal 0.9, mungkin lebih".
- 2:47–3:00 Volume hanya bagus dari satu arah; putar dan gabungkan beberapa supaya bekerja dari semua sudut.
- 3:12–3:21 Warna menentukan hasil: lebih gelap = lebih jernih/memudar, terlalu gelap = efek "void".
- 3:23–4:20 Paling cocok untuk cast presisi (cahaya jendela): bawa mesh ke jendela, lihat di mana cahaya berakhir, putar agar volume mengisi jalur cahaya tanpa terbuang.
- 4:20–4:49 Kekurangan: scene luar besar (bayangan tidak ter-cast benar), banyak triangle/draw call. Untuk kabut rata, pakai Atmosphere saja. Teks: "creates precise volume shapes" (+), "shadows dont cast", "lots of triangles" (−).
- 4:49–5:34 Mesh volume tidak menangkap cahaya PointLight ("doesnt capture custom lights"); part volume menangkap.

| Objek | Properti | Nilai |
|---|---|---|
| Blender Plane | Modifier Array | Relative Offset 0 kecuali sumbu Z; Count tidak terbaca (skill `mesh`) |
| MeshPart "Plane" | Material / DoubleSided / Transparency | Plastic / on / ≥ 0.9 (diketik 0.9) |
| MeshPart | Color | contoh [163,162,165]; lebih gelap = lebih memudar, terlalu gelap = "void" |

## 6. Resep D "Ice Guy Particle volume"
Sumber: Volumetrics 3 Cara - Ice Guy, 5:44–10:28.
- 5:59–6:21 ParticleEmitter di dalam Part; `LightInfluence` = 1, sisanya kebanyakan default.
- 6:21–7:04 Transparency (NumberSequence): awal dan akhir 0 supaya tidak berkedip; titik tengah transparan. Ucapan: 0.5 terlalu padat; dipakai 0.85, titik kedua juga 0.85.
- 7:04–7:49 Kepadatan lewat `Size` (partikel lebih besar saling bertumpuk lebih banyak) dan `Lifetime` (contoh 15 vs 1).
- 7:49–8:12 `Rate` = partikel per detik; `Speed` menentukan luas volume, sarankan di bawah 10 (terlalu cepat terlihat bergerak); `SpreadAngle` naik sedikit.
- 8:19 Perbandingan di layar: "5 size, 15 lifetime, 50 rate, 750 particles" vs "10 size, 12 lifetime, …" (sisanya tidak terbaca).
- 8:28–9:43 ±5.000 triangle dan 1 draw call untuk contoh kecil; scene besar banyak triangle; bayangan jelek ("ugly shadows"); "clipping issues in large scenes"; partikel butuh waktu spawn (despawn kalau lama tidak dilihat); bisa dianimasikan ("custom & moving textures"); jangan untuk interior.
- 9:43–10:28 Kelebihan utama: partikel mengambil warna cahaya. Cocok untuk lampu mobil malam: light sangat terang dengan Range kecil, jangan melewati batas volume (demo PointLight cyan dan merah; Brightness/Range tidak ditampilkan).

| Objek | Properti | Nilai |
|---|---|---|
| ParticleEmitter (di Part) | LightInfluence / LightEmission | 1 / 0 |
| ParticleEmitter | Color / Orientation | [255,255,255] / FacingCamera |
| ParticleEmitter | Size | 5 |
| ParticleEmitter | Texture | …5538771868 (awal ID terpotong) |
| ParticleEmitter | Transparency | awal 0, tengah 0.85 (dua titik), akhir 0 |
| ParticleEmitter | Lifetime / Rate | 15 / 50 |
| ParticleEmitter | Speed / SpreadAngle | 2 / 30,30 |
| ParticleEmitter | Shape / ShapeStyle / ShapeInOut | Sphere / Volume / Outward |
| ParticleEmitter | ZOffset / EmissionDirection | 1 / Top |

## 7. Resep E "Ice Guy Beam volume"
Sumber: Volumetrics 3 Cara - Ice Guy, 10:44–14:43.
- 10:47–11:36 Part (boleh transparan) → Attachment "Attachment1", duplikat → "Attachment0", geser ke bawah → Beam dengan Attachment0/1 → putar attachment 90° supaya beam terlihat. Gear icon → Constraints untuk melihat attachment.
- 11:36–12:21 LightInfluence 1; Transparency 0.5 saat setup; FaceCamera boleh, tapi dibiarkan flat; Width0/Width1 besar; atur tinggi attachment atas.
- 12:21–12:37 Duplikat dan geser dengan jarak sama tiap kali (contoh 1 stud) sampai cukup besar; pilih semua beam ("Beam - 32 items") lalu Transparency sangat tinggi.
- 12:37–13:29 Hanya efektif dari depan; duplikat & putar untuk sumbu lain (lebih lag). Bagus untuk jendela interior; paling bagus menangkap bayangan pohon di luar. Teks: "highlights light in any scene", "captures shadows" (+), "draw call count" (−).
- 13:29–14:43 Beam menangkap PointLight: brightness lebih tinggi = efek lebih kuat; light lebih besar = tepi lebih halus; terpotong di batas volume; bisa menangkap bayangan di dalam volume; SpotLight/SurfaceLight mengikuti arah cahaya ("interacts with custom lights").

| Objek | Properti | Nilai |
|---|---|---|
| Part | Transparency | transparan (nilai tidak terlihat) |
| Attachment0 / Attachment1 | posisi / rotasi | bawah / atas, diputar 90° |
| Beam | Color | [255,255,255] |
| Beam | LightInfluence / LightEmission | 1 / 0 |
| Beam | Width0 / Width1 | 100 / 100 |
| Beam | FaceCamera / Segments / TextureMode / TextureSpeed | off / 10 / Stretch / 1 |
| Beam | CurveSize0 / CurveSize1 | 0 / 0 |
| Beam | Transparency | 0.5 saat setup → 0.996 |
| Beam (duplikat) | jumlah / jarak | 32 / 1 stud |

## 8. Resep F "Simple Volumetric Fog script" (hutan)
Sumber: Volumetrics 3 Cara - Ice Guy, 14:43–16:31.
- 14:43–15:30 Script "Simple Volumetric Fog" (dibuat TheDarkWinds): banyak beam menempel ke kamera seperti viewmodel, diskalakan ke viewport/FOV. Atribut: Amount (jumlah beam), Color, Spread (jarak antar beam; lebih rapat lebih halus), Transparency.
- 15:30–16:04 Cara ambil: Discord kanal → public resources → simple volumetric fog → link Creator Store → Get item → Toolbox My Models → masukkan, pindahkan script ke StarterPlayerScripts. LocalScript bernama "Fog". Isi kode tidak dibaca di video.
- 16:06–16:11 Atribut: Amount 30, Color 150,150,150 → 200,200,200, Spread 0.5, Transparency 0.996.
- 16:13–16:23 Terlalu terang → turunkan ExposureCompensation 0.2 → -0.37.
- 16:26–16:31 Naikkan Contrast sedikit agar tidak washed out (0.3 terlihat saat slider dipegang, 16:29, dan sama di 16:31).

| Objek | Properti | Nilai |
|---|---|---|
| LocalScript "Fog" (StarterPlayerScripts) | Amount / Color / Spread / Transparency | 30 / 200,200,200 / 0.5 / 0.996 |
| Lighting | ExposureCompensation | -0.37 |
| Lighting | ClockTime / GeographicLatitude | 14.53 / 2.951 (tidak diubah di video) |
| Lighting | ColorShift_Top | [212, 200, 143] |
| Lighting | Environment…Scale (Diffuse / Specular) | 1 / 0.828 (nama terpotong; urutan panel Diffuse lalu Specular) |
| Lighting | LightingStyle / OutdoorAmbient / ShadowSoftness | Realistic / [120,179,255] / 0.02 |
| ColorCorrectionEffect | Brightness / Contrast / Saturation / TintColor | 0 / 0.3 / -0.1 / [255,251,244] |

Hasil: hutan pinus berkabut kehijauan dengan sinar matahari samar.

## 9. Resep G "Ice Guy Glow particle"
Sumber: Master Roblox Lighting - Ice Guy, 25:31–29:30.
- 26:29–28:50 Attachment + ParticleEmitter + PointLight. LightInfluence 1, Orientation FacingCamera. Size awal dan akhir hampir sama (naik lalu turun) agar tidak berkedip; envelope sedikit untuk variasi. Transparency transparan di awal/akhir. TimeScale diturunkan agar lebih lambat.
- 28:50–29:30 Flare: dua emitter (flare + glow latar); sama, hanya beda texture; tambah Rotation -360/360 dan sedikit RotSpeed.

| Objek | Properti | Nilai |
|---|---|---|
| ParticleEmitter (di Attachment) | Color / LightEmission / LightInfluence | [255,255,255] / 0 / 1 |
| ParticleEmitter | Orientation / Squash / ZOffset | FacingCamera / 0 / 0 |
| ParticleEmitter | Texture | rbxassetid://5538771868 |
| ParticleEmitter | Size / Transparency | NumberSequence (angka tidak terbaca) |
| ParticleEmitter | EmissionDirection / Lifetime / Rate | Top / 2 / 2 |
| ParticleEmitter | Rotation / RotSpeed / Speed / SpreadAngle | 0 / 0 / 0 / 0,0 |
| ParticleEmitter | Shape / ShapeInOut / ShapeStyle / FlipbookLayout | Box / Outward / Volume / None |
| ParticleEmitter | Acceleration / Drag / TimeScale | 0,0,0 / 0 / 0.5 |
| ParticleEmitter flare | Rotation | -360, 360 (texture lain, ID tidak terbaca jelas) |
| PointLight (di Attachment yang sama) | Brightness / Color / Range / Shadows | 5 / [255,255,255] / 12 / on |
| Part kubus | BrickColor / Color / Material / Size | Oyster / [187,185,189] / Neon / 2,2,2 (+ Decal vignette) |

Hasil: kubus neon dengan glow lembut, flare bintang.

## 10. Resep H "Ice Guy Beam lampu jalan"
Sumber: Master Roblox Lighting - Ice Guy, 29:30–32:08. Beam bagus untuk spotlight ke bawah. SpotLight: Angle 45 → 108 agar mendekati lengkung beam, Range mendekati lantai.

| Objek | Properti | Nilai |
|---|---|---|
| Attachment "1" | Position (lokal) | 0.1, 0.4, -0.1 (atas, di lampu) |
| Attachment "2" | Position (lokal) | 0.1, -18.1, -0.1 → 0.1, -22.8, -0.1 (bawah, lantai) |
| Beam | Attachment0 / Attachment1 | 1 / 2 |
| Beam | Color | [255, 242, 211] |
| Beam | LightEmission / LightInfluence | 1 / 1 |
| Beam | Texture | rbxassetid://83328365460049 |
| Beam | TextureLength / TextureMode / TextureSpeed / ZOffset | 1 / Stretch / 0 / 0 |
| Beam | CurveSize0 / CurveSize1 / FaceCamera / Segments | 0 / 0 / on / 10 |
| Beam | Width0 / Width1 | 10 (sedang diketik) / 12 |
| Beam | Transparency | NumberSequence: transparan penuh di bawah, agak transparan di atas (angka tidak terbaca) |
| SpotLight | Angle / Brightness / Color / Face / Range / Shadows | 108 / 3 / [255,242,193] / Bottom / 26 / off |

Hasil: lampu jalan dengan kerucut beam.

---

## 11. Varian antar sumber
- Transparency lapisan: ToastDev Part Neon 0.98–0.99; Ice Guy mesh ≥ 0.9, beam volume 0.996, script 0.996.
- Material: ToastDev Neon untuk part beam; Ice Guy volume memakai Plastic/mesh biasa dan beam.
- Beam: video volumetric memakai banyak beam lebar (Width 100), FaceCamera off, LightEmission 0; video Master untuk kerucut lampu jalan memakai satu beam bertexture, FaceCamera on, LightEmission 1, Width 10/12.
- Particle: volume kabut Size 5, Lifetime 15, Rate 50; glow Lifetime 2, Rate 2, TimeScale 0.5. Keduanya LightInfluence 1 dan texture …5538771868.
- Transparency partikel volume: awal-akhir 0 (agar tidak berkedip) dengan tengah 0.85; partikel glow: transparan di awal-akhir. Alasan sama (menghindari kedip), arah kurva berbeda.

## 12. Sumber
- `Lighting - Volumetric dan Glow.md`
- `Sumber\Volumetrics 3 Cara - Ice Guy.md`
- `Sumber\Master Roblox Lighting - Ice Guy.md`
- `Sumber\Realistic Interior Lighting - ToastDevRBLX.md`
