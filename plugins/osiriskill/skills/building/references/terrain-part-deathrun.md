# Terrain - Terrain Part Gaya Deathrun

## Kapan dipakai
Untuk pulau atau tepi tanah berumput yang menggantung (overhang), dibuat **hanya dari Part** (bukan Terrain Roblox), seperti peta Roblox Deathrun. Bentuknya lengkung bersegi dan low poly. Hanya satu sumber: `Advanced Terrain Deathrun - Griffswagger` (disingkat Griffswagger; durasi 7:34, upload 2019-12-28). Video 2019: tampilan plugin bisa berbeda sekarang.

Ringkas: satu part tanah dibengkokkan menjadi lengkungan dengan Build v4, diclone dengan F3X menjadi lapisan rumput setebal 1 stud, digeser dan diputar 30° (Pivot LOCAL) agar menggantung, lalu celah ditutup dengan ResizeAlign dan GapFill. Terakhir z-fighting diperbaiki dengan mengubah Size Y menjadi 1.001, 1.002, dan seterusnya.

Hasil akhir: pulau tanah cokelat (Slate) berbentuk lengkung bersegi di atas alas, dengan lapisan rumput hijau kekuningan menggantung di seluruh tepinya, beberapa batu kecil di atas, papan "Advanced Terrain".

## Langkah membuat
1. Pasang 4 plugin (link di deskripsi video) — [Griffswagger 00:16]:
   - Build v4 (plugin "Build-v4", roblox.com/library/143383965)
   - Building Tools by F3X (144950355)
   - Stravant ResizeAlign (Fixed) (165534573)
   - Stravant GapFill & Extrude (Fixed) (165687726)
2. Spawn Part tanah — [Griffswagger 00:31–00:50]:
   - "Two studs" pada satu sumbu ("this will help us later") — 00:31.
   - Warna cokelat (nama/RGB tidak terbaca), material Slate ("so it looks like dirt") — 00:44.
   - Tinggi dinaikkan tepat 8 studs. Saat resize terbaca Size 4, 7.5, 2 (00:50).
   - Snap Studio di toolbar terlihat Rotate 5°, Move 0.25 studs (tidak dibahas).
3. Bengkokkan tanah dengan Build v4 — [Griffswagger 00:59–01:51]:
   - PLUGINS → Build v4 → klik ikon segitiga ganda "terrain" (00:59).
   - Arahkan mouse ke sisi part sampai muncul ghost block, lalu klik untuk memadatkan. Blok baru bisa "bend" dan tetap menempel.
   - Teks bantuan panel Build v4: "Click on the side of a block to place a new block off of that side…".
   - Ulangi beberapa kali dengan arah tekuk berbeda sampai jadi lengkungan.
4. Matikan Build v4, pilih semua part tanah, buka Building Tools by F3X, lalu Clone (Shift+C) — [Griffswagger 01:53–01:58].
5. Bentuk lapisan rumput — [Griffswagger 02:03–02:30]:
   - F3X Resize tool, increment default 1: geser satu sisi 1 stud ke atas dan tarik sisanya sehingga tebal clone 1 stud ("this is gonna become our grass") — 02:03.
   - Cog/Paint: material Grass, warna Bright yellowish green ("deathrun usually uses") — 02:17.
   - Properties (02:26): BrickColor Br. yellowish green, Color [164, 189, 71], Material Grass.
6. Resize: dorong part rumput ke belakang (berlawanan arah dengan sisi yang akan menggantung), lalu ujung lainnya didorong mundur 1 stud. Part saling tumpang dulu, dibereskan nanti — [Griffswagger 02:31–02:47].
7. Clone rumput lagi, pindahkan 2 studs ke depan sehingga rumput menggantung sedikit di tepi — [Griffswagger 02:47–03:04].
8. Rotate tool: increment default 15 diganti **30**; Pivot harus **LOCAL** ("extremely important"). Dengan CENTER semua part berputar bersama; dengan LOCAL tiap part berputar sendiri. Teks layar "rotated 30 degrees" (03:13) — [Griffswagger 03:05–03:27].
9. Move tool: increment 1 → **0.5** ("my secret formula"); dorong rumput ke bawah sampai menggantung di tepi — [Griffswagger 03:28–03:40].
10. ResizeAlign — [Griffswagger 03:51–04:34]:
    - Metode yang tersedia (04:26): OuterTouch, InnerTouch, ButtJoint, ExtendUpto, ExtendInto.
    - InnerTouch dulu: klik satu permukaan lalu permukaan lain untuk memperlebar lubang kecil dulu (03:51–04:13).
    - Lalu OuterTouch: klik dua permukaan untuk menutup celah. "the most tedious part" (04:20–04:34).
11. GapFill — [Griffswagger 04:35–05:03]:
    - Force direction **Normal** (default). Opsi: Normal / Negative.
    - Part thickness **OneStud** (bukan BestGuess) karena part tebal 1 stud. Opsi: BestGuess / OneStud / Thinnest (04:51).
    - Klik tepi-tepi celah untuk mengisinya.
12. Lubang tersisa: ambil part mana saja dan stretch sampai lubang tertutup. Ujung berantakan disembunyikan di dinding atau terrain berlapis — [Griffswagger 05:16–05:40].
13. Perbaiki z-fighting — [Griffswagger 05:45–06:58]:
    - Pilih part → Properties → Size (buka dropdown) → Y dari 1 menjadi **1.001**. Contoh terbaca: Size 7.75, 1.001, 18.134 (06:04).
    - Part lain yang bersinggungan memakai 1.002, 1.003, 1.004.
    - Angka boleh dipakai ulang kalau part tidak bersentuhan.
    - "you'll only need to go up to 1.005 usually".
14. Hasil: tanpa z-fighting, "smooth", "modern", siap untuk map Deathrun — [Griffswagger 06:58].

## Varian antar sumber
Hanya satu sumber (Griffswagger); tidak ada varian.

## Tidak terbaca / tidak pasti
- Warna cokelat part tanah (nama/RGB) tidak terbaca; hanya material Slate dari ucapan.
- Ukuran akhir part tanah selain tinggi 8 studs tidak terbaca; "two studs long" diucapkan, layar 00:50 menunjukkan 4, 7.5, 2 saat resize.
- Setting di panel Build v4 (Rotate Increment, sudut tekuk) tidak terbaca pasti.
- Batu kecil di hasil akhir tidak dijelaskan cara membuatnya.

## Sumber
- *Terrain - Terrain Part Gaya Deathrun*
- *Advanced Terrain Deathrun - Griffswagger*
