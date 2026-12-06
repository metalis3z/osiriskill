# Terrain - Penempatan Detail, Batu, Pohon, Prop

Daftar isi:
1. Kapan dipakai
2. Kode sumber
3. Aset (repository, pohon dari Toolbox)
4. Batu (besar dulu, 4 sisi, layering, gradient)
5. Tanaman dan pohon
6. Prop, decal, sightline
7. Varian antar sumber
8. Tidak terbaca / tidak pasti
10. Sumber

## Kapan dipakai
Setelah bentuk dasar jadi. Bentuk dasarnya bisa dari:
- `terrain-bentuk-dasar.md`;
- `terrain-mesh-pbr.md`;
- `tebing-sungai-stylized.md`.

Berisi aturan menaruh batu, pohon, tanaman, decal, dan prop supaya tidak terlihat copy-paste. Aturan ini muncul di beberapa video dengan style berbeda: stylized, realistic, dan interior. Untuk interior/bangunan lihat juga `interior-bangunan.md`.

## Kode sumber
| Kode | Catatan sumber |
|---|---|
| BONES | `Environmental Art Building Tutorial - BONES` |
| Holly-Mesh | `Realistic Terrain Mesh - HollyHollers` |
| OKI | `Terrain AAA 2025 - OKI` |
| IceGuy | `5 Building Tips - Ice Guy` |
| RKGAM3ZS | `Make Your Terrain Better - RKGAM3ZS` |

## Aset
1. Kumpulkan sedikit aset yang bisa dipakai ulang di banyak scene, dalam folder atau "asset repository" (kumpulan prop di baseplate terpisah), lalu copy-paste dari sana. Jangan spam aset acak ("quickly decrease performance and look messy") — [IceGuy 00:30, 01:31–01:41]; [BONES 01:20] (folder rapi, "keep a clean workspace").
2. Pohon dari Toolbox:
   - "realistic trees" — [RKGAM3ZS 08:10]. Di video: pack dari "Chris Dev" dicek tanpa script, tetapi yang dipakai pohon dari "Sheriff Taco"; disebar dan diskalakan. Nama aset persis tidak terbaca selain "Realistic Tree…".
   - "PBR Nature" → "PBR - Nature pack" — [OKI 00:41].
   - Cek dulu apakah pack berisi script — [RKGAM3ZS 08:10].
   - Daun gugur: aset gratis di Toolbox — [Holly-Mesh 13:30].

## Batu
3. Taruh batu besar dulu, lalu detail kecil di sekitarnya — [BONES 17:52]; [Holly-Mesh 09:14] (aturan yang sama untuk grup tanaman: "I prefer doing the big groups first").
4. Satu mesh batu punya 4 sisi, jadi putar untuk mendapat 4 variasi. Jangan berulang; jangan ada duplikat berdekatan. Duplikat lalu ubah sedikit agar unik — [BONES 17:52–20:44].
5. **Layering:** beberapa batu menonjol untuk kedalaman. **Gradient:** batu pipih/pendek sebagai transisi ke permukaan bawah, tidak sejajar dengan batu di atasnya — [BONES 19:14–20:44].
6. Makin dekat tebing, batu makin besar; tepi sungai diberi formasi batu lebih kecil; batu kecil di air adalah model modular yang dipakai ulang dengan sedikit perubahan — [BONES 20:44–23:43].
7. Batu yang sama bisa diputar sedikit atau dibenamkan ke tanah supaya terasa seperti batu baru — [OKI 02:24–02:43].
8. Variasi tekstur dan rotasi itu wajib ("Texture variation is very, very important", "In nature, very few things are repeated perfectly") — [Holly-Mesh 04:13–04:28].
9. Kerikil di antara tanah dan batu: warna sama dengan batu lalu digelapkan dan dibuat lebih cokelat; batu kecil di tanah tidak boleh melayang — [Holly-Mesh 06:45–07:16, 14:09–14:21].

## Tanaman dan pohon
10. Tidak boleh ada batu atau tanaman yang melayang. Cek di akhir ("no floating foliage"); "It takes seconds to correct it" — [Holly-Mesh 07:21–07:39, 18:05]; [OKI 00:57] (contoh buruk "Floating??").
11. Tanaman — [Holly-Mesh 08:52–17:41]:
    - Mulai dari rumput di celah ("growing in between the cracks"), lalu grup besar, lalu grup kecil.
    - Tempatkan manual satu per satu (brush tool plugin "just doesn't work") — 09:40–10:01.
    - Tanaman tinggi/batang, pakis, tanaman kecil; boleh "a little messy and overgrown" — 10:09–10:33.
    - Jenis tanaman tumpang tindih; tutupi bagian bunga yang hijaunya tidak disukai; tanaman kecil di celah; detail di sudut — 12:12–13:27.
    - Nettles dan rumput tinggi: skala dari besar langsung ke kecil — 14:31–14:55.
    - Ulangi grup tanaman yang sama di beberapa titik ("bees and birds carry around seeds") — 15:00–17:41.
12. Pohon berdampingan: rescale, atau putar **90° atau lebih**; campur bentuk dan ukuran — [BONES 28:16, 30:47–31:17].
13. Hutan butuh "diversity" (banyak jenis pohon), dan pohon tidak boleh berbaris rapi atau berjarak sama; pakai rotasi, skala, randomness — [OKI 00:51, 02:24].
14. Daun pohon bisa dipakai sebagai semak. Taruh semak di sekitar batu kecil. Jangan terlalu padat sampai menutup cahaya. Taruh pohon di luar peta agar dunia terasa ada — [BONES 28:16–28:46].
15. Warna daun disamakan dengan rumput untuk gradasi warna ("good sense of color gradient") — [BONES 16:08]. Tanaman yang "way too green" disesuaikan ke warna referensi — [Holly-Mesh 09:14].
16. Tanaman kecil ditaruh di tempat yang butuh warna / di sekitar batu dan tanaman lain. Kurangi jumlahnya untuk game sungguhan karena lag — [BONES 32:24–33:36].
17. Pohon cemara ditempatkan sesuai referensi — [Holly-Mesh 15:00]. Kerjakan dari yang terdekat ke terjauh — [Holly-Mesh 02:44].

## Prop, decal, sightline
18. Prop seperti pagar dan crate diberi jarak dan variasi. Saat menaruh, ubah sedikit rotasi dan skala: "slightly tweak the rotation and scale so nothing looks too uniform" (angka tidak terbaca). Detailnya harus "make sense" secara fisik — [BONES 26:58–27:55]; [IceGuy 00:58–01:09].
    - Pagar di sepanjang jalan: jangan berlebihan; batu kecil di jalan — [BONES 26:58–27:55].
    - Jangan biarkan rak kosong; taruh beberapa item di atasnya — [IceGuy 01:15–01:29].
19. Sudut dan percabangan jalan adalah tempat paling aman untuk detail; percabangan jalan membuat ruang detail — [BONES 28:01–28:16]; [Holly-Mesh 12:12].
20. Decal memecah material (noda, moss, retakan, jalan tanah, tumpukan salju, erosi) dengan murah ("lightweight", "a great way for breaking up materials"). Warna decal diatur lewat Color (color picker). Jangan di-spam ("very chopped") — [IceGuy 04:38–05:06]; [OKI 02:59–03:10]; [Holly-Mesh 08:23] (grime decal, transparansi diatur, warna disamakan dengan tanah).
    - Decal pack dari deskripsi IceGuy: create.roblox.com/store/asset/96311356672389/Decal-Pack.
21. Ganti sebagian material yang berulang dengan material lain lewat Material Manager — [IceGuy 03:01–03:25].
22. Pecah sightline dengan dinding atau tumpukan prop (crate), supaya pemain tidak melihat seluruh area sekaligus dan harus menjelajah — [IceGuy 03:43–04:26]. Untuk outdoor, tebing berfungsi sebagai facade — `tebing-sungai-stylized.md` [BONES 05:39–06:23].
23. Area yang tidak terlihat tidak perlu didetailkan. Detail untuk jalur, landmark, dan area yang dilalui — [OKI 03:32–03:47].
24. Efek parallax: objek dekat bergerak lebih cepat — [BONES 30:22–30:47].

## Varian antar sumber
| Hal | Sumber A | Sumber B |
|---|---|---|
| Urutan kerja | Dari yang terdekat ke terjauh [Holly-Mesh 02:44] | Blockout → terrain → batu → air → detail [BONES] |
| Rotasi pohon berdampingan | Minimal 90° atau rescale [BONES 30:47] | "Slightly tweak" rotasi dan skala prop [IceGuy 00:58] |
| Kepadatan tanaman | Boleh "messy and overgrown" [Holly-Mesh 10:09] | Jangan terlalu padat, kurangi karena lag [BONES 28:16, 32:24] |
| Cara menaruh foliage | Manual satu per satu [Holly-Mesh 09:40] | Tidak dibahas, hanya hasil acak/natural [OKI 02:24] |

## Tidak terbaca / tidak pasti
- Angka rotasi/skala saat menaruh prop (IceGuy 00:58) tidak terbaca.
- Angka rotasi batu Holly-Mesh tidak terbaca.
- Warna decal (IceGuy) dan transparansi grime decal (Holly-Mesh) tidak terbaca.

## Sumber
- *Terrain - Penempatan Detail, Batu, Pohon, Prop*
- *Environmental Art Building Tutorial - BONES*
- *Realistic Terrain Mesh - HollyHollers*
- *Terrain AAA 2025 - OKI*
- *5 Building Tips - Ice Guy*
- *Make Your Terrain Better - RKGAM3ZS*
