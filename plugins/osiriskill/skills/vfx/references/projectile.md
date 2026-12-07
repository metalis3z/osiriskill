# Projectile dan tembakan

Sumber utama: note `VFX - Projectile`. Tidak ada sumber yang membuat proyektil yang terbang; yang ada showcase xander22 (lengkap di bagian akhir file ini) dan tembakan dari lengan Develuper (script utuh di `scripting.md`).

## Kapan dipakai
Skill tembak: panah (biasa, es, api), peluru, muzzle flash, dan tembakan energi dari lengan. Catatan penting: **tidak ada sumber yang menunjukkan cara membuat proyektil yang terbang.** Bahan yang ada: showcase visual 16 projectile (Projectiles VFX Pack - xander22) dan tutorial tembakan dari lengan dengan efek muzzle + impact di titik raycast (How to ACTUALLY Use VFX - Develuper). Beam besar di showcase Pidgey hanya referensi visual.

## Langkah membuat
1. Pecah efek per fase: Charge → Release → Projectile → Impact; tiap fase efek terpisah, lalu digabung menjadi satu rangkaian (charge di titik awal, release, projectile terbang, impact di kejauhan) — (Projectiles VFX Pack - xander22, 1.0–15.5 detik) (referensi visual, tanpa cara membuat).
2. Simpan efek muzzle di folder `ReplicatedStorage > CharVFX` (Star, smoke, smoke_2) dan efek impact di folder `ImpactVFX` — (How to ACTUALLY Use VFX - Develuper, 4:15).
3. Buat animasi tembak dengan Animation Event bernama `shoot` di frame tembakan, lalu publish — (How to ACTUALLY Use VFX - Develuper, 3:02–3:24).
4. LocalScript di StarterCharacterScripts: buat Attachment "VFX_Attachment" di lengan (`RightHand` atau `Right Arm`, Position 0, -1.35, 0), clone isi CharVFX ke situ dengan Enabled false, putar animasi saat F — (How to ACTUALLY Use VFX - Develuper, 3:40–4:05).
5. Saat marker `shoot`: putar suara dengan pitch acak (`math.random(120, 190) / 100`), `vfx:Emit(vfx.Rate)` untuk tiap efek, kirim `mouse.Hit.Position` ke server lewat RemoteEvent `ShootProjectile` — (How to ACTUALLY Use VFX - Develuper, 3:51–4:05). Efek lengan diputar di client karena terasa lebih responsif — 3:31.
6. Server: raycast dari lengan ke target, clone impact ke titik kena (lihat `hit-impact.md`) — (How to ACTUALLY Use VFX - Develuper, 4:30–5:30).
7. Karakter berputar mengikuti mouse saat menembak (RenderStepped, Lerp 0.2) — (How to ACTUALLY Use VFX - Develuper, 5:36).
8. Hapus keyframe kaki dari animasi supaya Roblox mencampurnya dengan animasi jalan — (How to ACTUALLY Use VFX - Develuper, 5:39).

## Resep per sumber
Resep A "Develuper arm shoot" — (How to ACTUALLY Use VFX - Develuper, 2:57–5:45). Script ArmShootLocal dan ArmShootServer lengkap ada di `scripting.md`.

| Instance | Properti | Nilai |
|---|---|---|
| CharVFX (Folder, ReplicatedStorage) | isi | Star, smoke, smoke_2 (ParticleEmitter; properti tidak ditunjukkan) |
| ShootProjectile | jenis | RemoteEvent di ReplicatedStorage |
| VFX_Attachment (dibuat script) | Parent / Position | `RightHand` atau `Right Arm` / `Vector3.new(0, -1.35, 0)` |
| Clone CharVFX | Enabled | false (hanya di-Emit dengan `vfx.Rate`) |
| Sound tembak | SoundId / PlaybackSpeed | `rbxassetid://130315587754040` / `math.random(120, 190) / 100` |
| Animation tembak | AnimationId / Looped / marker | `rbxassetid://116820094621868` / false / `shoot` |
| Tombol | KeyCode | F |

Resep B "xander22 Projectiles VFX Pack" (showcase, tanpa nilai properti) — Projectiles VFX Pack - xander22:

| Efek | Elemen yang terlihat | Warna | Durasi kasar |
|---|---|---|---|
| Charge (Arrow/Ice/Fire) | star flare 4 arah di tengah, slash melengkung tipis menyebar keluar, (Ice: kabut/asap berputar dulu) | emas / biru-putih / oranye | sekitar 1 detik |
| Release (Arrow/Ice/Fire) | flare lebar berbentuk panah mengarah ke belakang, cincin bergerigi, garis speed, cincin asap abu, sparkle (Ice) atau ember (Fire) | sama dengan palet + asap abu | sekitar 0.5–1 detik |
| Impact (Arrow/Ice/Fire) | flash besar dengan sinar horizontal, cincin shockwave abu/putih tipis, slash pendek melengkung, sparkle/ember | sama dengan palet | sekitar 1 detik |
| Projectile (Arrow/Ice/Fire) | kepala berupa titik/bola glow, trail tipis lurus | sama dengan palet | terbang kurang dari 0.5 detik |
| Muzzle Flash | flash bulat + bentuk chevron + flame streak, percikan, asap tipis | emas | flash 1–2 frame, asap sekitar 0.3 detik |
| Suppressed Muzzle Flash | bulatan asap + streak asap | abu | sekitar 0.3 detik |
| Bullet Impact | percikan titik kuning, cincin abu tipis | kuning | sekitar 0.2 detik |
| Bullet | tracer garis emas tipis dengan kepala bercahaya | emas | sekitar 0.2 detik |

Showcase Pidgey — (Excalibur Morgan Showcase - Pidgey, 0:17.5–0:19): beam putih besar dengan tepi merah/pink bergerigi keluar dari pedang ke kanan, memenuhi separuh layar, dengan asap gelap dan debris batu.

## Perbedaan antar sumber
Hanya Develuper yang memberi langkah dan script; isinya efek muzzle di lengan dan impact di titik raycast, tanpa objek yang terbang. xander22 dan Pidgey hanya bentuk visual.

## Tidak terbaca / tidak pasti
- Instance yang dipakai xander22 (ParticleEmitter, Beam, Trail, mesh) tidak bisa dipastikan; projectile sangat kecil di layar.
- Properti emitter CharVFX Develuper tidak ditunjukkan; posisi frame marker `shoot` tidak terbaca.
- Script ArmShootServer di layar menulis `RaycastParams.FilterDescendantsInstance` dan `RaycastParams.FilterType` (huruf R besar), bukan variabel `raycastParams`.

## Resep lengkap per sumber
Isi note sumber apa adanya (langkah, resep, script, nilai yang tidak pasti). Pakai satu sumber utuh, jangan dicampur.

### Projectiles VFX Pack - xander22
Judul video: Projectiles - Roblox VFX Pack
- **Link:** https://www.youtube.com/watch?v=qbF1YPQFcEg
- **Kanal:** xander22 · **Durasi:** 0:56 · **Upload:** 2024-10-01
- **Style yang terlihat:** stylized/anime glow (star flare tajam, slash melengkung bercahaya), tiga palet: emas, biru es, oranye api
- **Tool/plugin/script yang dipakai:** tidak terlihat (video showcase)

#### Isi singkat
Showcase 16 VFX projectile (deskripsi: "A collection of 16 projectile VFX"), dijual terpisah. Latar baseplate abu gelap, kamera diam, nama efek muncul sebagai teks di bawah. Setiap efek diputar sekitar dua kali. Video tidak menunjukkan cara membuat, tidak ada properti, Explorer, atau script; catatan di bawah hanya apa yang terlihat dari frame tiap 0.05–0.5 detik.

#### Langkah demi langkah
| Waktu | Langkah | Nilai / setting yang terbaca |
|---|---|---|
| 1.0–4.3 | 1. Arrow Charge (emas) | Titik star kecil muncul (1.0), lalu meledak: star flare 4 arah + 8–10 slash/percikan melengkung ke segala arah (1.3–1.6), menyisakan star flare besar dengan sinar horizontal (1.9), hilang (2.2). Diulang 3.1–4.0 |
| 4.9–7.1 | 2. Arrow Release (emas) | Cincin/shockwave emas bergerigi + garis speed ke kiri + star di tengah (4.9), lalu tersisa asap abu tipis berbentuk cincin dan garis putih melengkung (5.1–5.3). Diulang 6.3 (ledakan flare emas lebar berbentuk panah ke kiri) sampai 6.9 |
| 7.8–10.0 | 3. Arrow Impact (emas) | Flash emas besar dengan sinar horizontal dan vertikal (7.8), lalu cincin shockwave putih tipis + 3–4 slash emas pendek berputar + star kecil (8.0–8.4), memudar. Diulang 9.2–10.0 (2 cincin putih) |
| 10.3–15.5 | 4. Arrow (emas, rangkaian lengkap) | Charge di kiri (10.4–11.5), lalu release: flare berbentuk panah (11.6), projectile berupa titik bercahaya dengan trail emas lurus terbang ke kanan-belakang (11.7–11.8), cincin asap tertinggal di titik awal; impact di kejauhan (12.0, cincin kecil). Diulang 13.0–15.0 |
| 15.7–17.5 | 5. Muzzle Flash (emas) | Satu frame flash: bola glow + flame streak memanjang ke kanan (15.8), lalu star + bentuk panah/chevron + api (15.9), tersisa 4–5 percikan kecil oranye dan asap abu tipis memanjang (15.95–16.2) |
| 17.7–19.5 | 6. Suppressed Muzzle Flash (abu) | Versi tanpa warna: bulatan asap abu dengan cincin terbuka + streak asap ke kanan (17.9), lalu hanya asap abu tipis memanjang yang memudar (18.0–18.2) |
| 19.8–21.8 | 7. Bullet Impact | Sekitar 6 percikan titik kuning terang menyebar + cincin abu tipis (20.0), hilang cepat (20.2–20.4). Diulang 21.0 |
| 21.9–23.5 | 8. Bullet | Flash kecil di kiri, tracer berupa garis emas tipis lurus dengan kepala titik bercahaya melesat ke kanan-atas (21.9–22.1), sisa asap tipis; hilang sekitar 22.2. Diulang 23.0 |
| 24.1–27.7 | 9. Ice Arrow Charge (biru es) | Asap/kabut biru berputar (24.5), lalu bola glow biru-putih dengan slash melengkung biru ke segala arah (24.7–25.3), tersisa star flare biru (25.5), hilang (25.7). Diulang 26.5–27.5 |
| 28.2–30.5 | 10. Ice Arrow Release | Flare biru lebar berbentuk panah ke kiri (28.4), lalu belasan sparkle star biru kecil + cincin asap abu + garis putih melengkung (28.6–29.2), memudar. Diulang 30.0 (cincin biru + sparkle) |
| 31.2–33.5 | 11. Ice Arrow Impact | Flash biru-putih besar dengan sinar horizontal (31.4), cincin shockwave abu + sparkle star biru + slash biru pendek (31.6–32.0), memudar. Diulang 32.8–33.4 |
| 33.8–38.6 | 12. Ice Arrow (rangkaian) | Charge biru di kiri (34.0–35.0), release flare biru (35.1), projectile bola biru dengan trail tipis ke kanan-belakang (35.3–35.5), cincin asap dan sparkle tertinggal di titik awal, impact kecil di kejauhan (35.6). Diulang 36.5–38.5 |
| 38.9–41.9 | 13. Fire Arrow Charge (oranye) | Sama pola dengan Arrow Charge, warna oranye-jingga: star kecil (39.1), ledakan slash melengkung (39.3–39.9), star (40.1), hilang (40.3). Diulang 41.1–42.0 |
| 42.6–45.5 | 14. Fire Arrow Release | Cincin oranye bergerigi + garis speed oranye ke kiri + cincin asap abu (43.0), lalu banyak ember/bara oranye kecil naik dan menyebar (43.2–44.2). Diulang 44.4 (flare oranye lebar berbentuk panah) sampai 44.8 |
| 45.6–48.0 | 15. Fire Arrow Impact | Ledakan oranye: cincin api + slash + star + sinar horizontal, dikelilingi cincin asap abu (46.0), lalu ember oranye menyebar + slash pendek (46.2–47.0). Diulang 47.2 (flash besar) sampai 47.8 |
| 48.3–54.0 | 16. Fire Arrow (rangkaian) | Charge oranye (48.6–49.5), release flare (49.6), projectile bola oranye dengan trail tipis (49.8–50.0), ember dan cincin asap tertinggal, impact kecil di kejauhan (50.1). Diulang 51.0–53.5 |

#### Resep lengkap (untuk membuat ulang 1:1)
Video tidak menunjukkan cara membuat. Elemen yang terlihat per efek (tanpa nilai properti):

| Efek | Elemen yang terlihat | Warna | Durasi kasar |
|---|---|---|---|
| Charge (Arrow/Ice/Fire) | star flare 4 arah di tengah, slash melengkung tipis menyebar keluar, (Ice: kabut/asap berputar dulu) | emas / biru-putih / oranye | sekitar 1 detik |
| Release (Arrow/Ice/Fire) | flare lebar berbentuk panah mengarah ke belakang, cincin bergerigi, garis speed, cincin asap abu, sparkle (Ice) atau ember (Fire) | sama dengan palet + asap abu | sekitar 0.5–1 detik |
| Impact (Arrow/Ice/Fire) | flash besar dengan sinar horizontal, cincin shockwave abu/putih tipis, slash pendek melengkung, sparkle/ember | sama dengan palet | sekitar 1 detik |
| Projectile (Arrow/Ice/Fire) | kepala berupa titik/bola glow, trail tipis lurus | sama dengan palet | terbang kurang dari 0.5 detik |
| Muzzle Flash | flash bulat + bentuk chevron + flame streak, percikan, asap tipis | emas | flash 1–2 frame, asap sekitar 0.3 detik |
| Suppressed Muzzle Flash | bulatan asap + streak asap | abu | sekitar 0.3 detik |
| Bullet Impact | percikan titik kuning, cincin abu tipis | kuning | sekitar 0.2 detik |
| Bullet | tracer garis emas tipis dengan kepala bercahaya | emas | sekitar 0.2 detik |

#### Tidak terbaca / tidak pasti
- Semua tipe instance (ParticleEmitter, Beam, Trail, mesh) tidak bisa dipastikan dari video; hanya bentuk yang terlihat.
- Projectile sangat kecil di layar (jauh dari kamera); bentuk kepala dan trail kurang jelas.
- Muzzle Flash dan Bullet Impact hanya beberapa piksel; jumlah percikan perkiraan.
- Waktu di tabel dalam detik (video 60 fps, frame diambil tiap 0.05–0.5 detik).

## Sumber
Note topik: *VFX - Projectile* (index: *00 Index VFX*)

- *Projectiles VFX Pack - xander22*
- *How to ACTUALLY Use VFX - Develuper*
- *Excalibur Morgan Showcase - Pidgey*
