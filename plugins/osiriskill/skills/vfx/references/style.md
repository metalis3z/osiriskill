# Style

Sumber utama: note `VFX - Style`. Catatan showcase Pidgey (tanpa nilai, hanya yang terlihat) ada utuh di bagian akhir file ini; showcase xander22 di `projectile.md`.

## Kapan dipakai
Saat user meminta gaya tertentu (anime, Demon Slayer, RNG aura, cartoony, glow, gelap) dan perlu tahu sumber mana yang paling dekat. Catatan ini hanya berisi ciri yang disebut atau terlihat di video; resepnya ada di note topik yang ditunjuk.

## Langkah membuat
1. Cocokkan permintaan dengan tabel style di bawah, lalu pakai satu resep utuh dari note topik yang ditunjuk.
2. Pakai referensi (adegan anime atau video slash orang lain) — (Aura VFX dalam 1 Jam - Twist VFX, 8:28); (Slash VFX Wind Breathing - Twist VFX, 49:30).
3. Buat dan cek efek di lighting terang; efek hampir selalu terlihat lebih bagus di gelap, jadi gelap hanya untuk showcase — (Aura VFX dalam 1 Jam - Twist VFX, 23:20).
4. Glow vs gelap dengan tekstur yang sama: LightEmission 1 + warna terang ([85, 170, 255]) untuk aura bercahaya, LightEmission 0 + warna gelap ([85, 0, 0]) untuk aura gelap — (How to make VFX Part 3 - VoiceLessDev34, 13:36–18:19).
5. Warna: merah terlihat pink bila Brightness tinggi — (Combat Hit VFX - Meta Bella, 5:55); pilih warna di sekitar tengah color wheel — (Anime Particles Dasar - BlenderBuilder, 0:33).
6. Garis hitam pada tekstur dihilangkan dengan LightEmission 1 — (Slash VFX Wind Breathing - Twist VFX, 35:36–37:25).
7. Campur tekstur stylized dengan asap semi-realistis tipis sebagai jembatan — (Slash VFX Wind Breathing - Twist VFX, 39:25–39:48).
8. Satu set bentuk bisa dipakai ulang dengan beberapa palet warna (emas, biru es, oranye api), asap tetap abu netral — (Projectiles VFX Pack - xander22, 1.0–54.0 detik).

## Resep per sumber
Tabel style (ciri dari video; resep di note topik):

| Style | Ciri yang disebut/terlihat | Note topik | Sumber |
|---|---|---|---|
| Anime slash "wind breathing" (Demon Slayer) | slash hijau berlapis, banyak beam melengkung di sekitar slash (acuan Hinokami Chronicles), spek bintang, angin dan debris daun | `slash.md` | Slash VFX Wind Breathing - Twist VFX |
| Aura RNG (gaya Souls RNG) | biru es, banyak tekstur spec bercahaya, lens flare tipis, efek tanah, snowfall, Highlight biru | `aura.md` | Aura VFX dalam 1 Jam - Twist VFX |
| Aura api anime glow vs gelap | flipbook api biru bercahaya + titik-titik + angin di kaki; versi merah gelap tanpa cahaya | `aura.md` | How to make VFX Part 3 - VoiceLessDev34 |
| Transformasi anime | burst putih-ungu dengan petir/beam, api ungu di tubuh, partikel bulat hitam, cincin ungu di tanah | `aura.md` | How to ACTUALLY Use VFX - Develuper |
| Slash anime ungu | slash melingkar ungu-putih dengan garis angin | `slash.md` | How to make VFX Part 2 - VoiceLessDev34 |
| Slash bulan sabit | slash merah dengan tepi hitam dari tekstur flipbook, Color putih | `slash.md` | Sword Slash VFX - Silme |
| Hit cartoony sederhana | garis-garis tipis putih lalu merah-pink memancar ke segala arah | `hit-impact.md` | Combat Hit VFX - Meta Bella |
| Ledakan anime | ledakan oranye-kuning dengan flash, shockwave melingkar, spike kuning, crater batu, camera shake, flash layar ungu | `hit-impact.md` | VFX Scripting Tutorial 2025 - MoldySugar |
| Stylized glow projectile (showcase) | star flare tajam, slash melengkung bercahaya, tiga palet emas/biru es/oranye api | `projectile.md` | Projectiles VFX Pack - xander22 |
| Anime cinematic Fate (showcase) | palet merah-magenta-ungu-hitam-putih, impact frame penuh layar, close-up kamera, outline hitam tebal pada bentuk merah, beam besar | `hit-impact.md` | Excalibur Morgan Showcase - Pidgey |
| Partikel dasar ungu | semburan partikel ungu kecil terkunci ke part | `dasar-particleemitter.md` | How to make VFX Part 1 - VoiceLessDev34 |

## Perbedaan antar sumber
- LightInfluence 0 dipakai Twist VFX dan Meta Bella untuk efek bercahaya; Silme dan VoiceLessDev34 (slash, aura api) membiarkan LightInfluence 1.
- Detail: Twist VFX menumpuk belasan emitter dan beam per efek; Silme dan Meta Bella memakai satu emitter.

## Tidak terbaca / tidak pasti
- Judul BlenderBuilder menyebut "anime particles", tetapi isinya hanya properti dasar; contoh efek kuning, bola putih, api biru di 0:18 tidak dijelaskan.
- Showcase MoldySugar 9:40–10:35 (ledakan kubah ungu-pink, efek es, bola api kecil) dan intro VoiceLessDev34 Part 1 (bola api ungu, efek es) hanya hasil, tanpa cara membuat.

## Resep lengkap per sumber
Isi note sumber apa adanya (langkah, resep, script, nilai yang tidak pasti). Pakai satu sumber utuh, jangan dicampur.

### Excalibur Morgan Showcase - Pidgey
Judul video: Saber's Excalibur Morgan in ROBLOX
- **Link:** https://www.youtube.com/watch?v=QTtSiu-RsNM
- **Kanal:** Pidgey · **Durasi:** 0:23 · **Upload:** 2024-08-10
- **Style yang terlihat:** anime (cinematic skill Fate/Saber "Excalibur Morgan"), warna utama merah, magenta/ungu, hitam, putih
- **Tool/plugin/script yang dipakai:** tidak ditunjukkan. Yang terlihat hanya Roblox Studio dalam mode Play (tab "Showcase Baseplate", tombol Stop merah aktif), baseplate abu-abu gelap dengan grid garis putih.

#### Isi singkat
Video showcase tanpa suara dan tanpa subtitle, berisi satu skill sinematik pedang "Excalibur Morgan" dengan kamera yang bergerak (close-up wajah, pusaran, wide shot). Video tidak menunjukkan cara membuat; catatan ini hanya berisi apa yang terlihat, dari frame tiap 0.5 detik.

#### Langkah demi langkah
Urutan efek yang terlihat (bukan langkah pembuatan):

| Waktu | Yang terlihat | Warna / bentuk |
|---|---|---|
| 0:00–0:01 | Karakter berdiri diam di baseplate, kamera jauh | Tanpa efek |
| 0:01.5 | Kamera close-up, karakter mulai menarik pedang | Bentuk hitam masuk dari kiri bawah |
| 0:02 | Bilah pedang hitam besar dengan sisi merah menyala melintas | Gradien merah ke putih di tepi bilah |
| 0:02.5 | Pedang tegak di depan karakter | Bilah hitam, garis tepi merah neon, pola rantai/lingkaran merah-putih bercahaya di tengah bilah, pelindung tangan juga bergaris merah neon |
| 0:03–0:03.5 | Close-up wajah, pola rantai merah neon di kiri; wajah mulai tertutup cahaya | Flash putih-ungu di sisi kanan wajah |
| 0:04 | Frame penuh layar (impact frame) | Latar magenta/pink, bentuk gelap radial seperti ledakan, garis putih horizontal |
| 0:04.5–0:05.5 | Ledakan aura membungkus karakter | Garis lengkung magenta-putih (seperti slash/angin) berputar di sekeliling karakter, petir pink-putih, pecahan hitam, kilatan putih terang |
| 0:06–0:08 | Kamera di depan pusaran | Spiral/vortex magenta-putih, garis lengkung hitam dan merah, petir pink, pecahan kecil |
| 0:08.5 | Transisi | Layar hitam dengan garis merah tajam horizontal (bentuk tombak/slash) dan bias merah di kanan |
| 0:09–0:09.5 | Karakter memegang pedang, aura gelap | Aura hitam bertepi ungu-biru seperti api runcing, sinar merah diagonal besar, kobaran merah-putih di kiri, asap abu-abu di tanah |
| 0:10–0:11 | Close-up cepat pada karakter | Bentuk merah besar dengan garis hitam (outline tebal), sedikit magenta |
| 0:11.5–0:12.5 | Pedang dengan aura ungu-hitam; wide shot karakter memegang katana | Bilah merah, aura ungu/hitam keluar dari pedang, kobaran merah-putih di kiri |
| 0:13–0:13.5 | Shot tanah | Asap abu-abu bergulung, batu kecil (debris) terlempar |
| 0:14–0:15.5 | Close-up dinamis kamera berputar | Garis putih panjang (speed lines/streak) lewat, aura ungu-hitam, bilah merah |
| 0:16 | Karakter menunduk, pedang ditarik ke belakang (charge) | Aura magenta panjang horizontal di belakang dengan inti merah, streak putih ke arah depan |
| 0:16.5 | Tebasan | Slash merah besar bentuk V/lengkung, garis ungu tipis lurus horizontal dengan flare putih, titik-titik partikel ungu |
| 0:17 | Lanjutan tebasan | Lengkung slash merah-putih, star flare 4 sudut merah-putih besar di atas, garis ungu lurus (beam tipis), titik ungu melayang |
| 0:17.5–0:19 | Beam besar keluar dari pedang ke kanan | Beam putih dengan tepi merah/pink bergerigi, memenuhi separuh layar; asap gelap dan debris batu; aura ungu di belakang karakter tetap ada |
| 0:19.5–0:22 | Sisa ledakan di tanah (kamera wide) | Starburst merah-putih-pink, lengkungan ungu berdiri (seperti arc/mesh melengkung), petir biru muda, percikan kecil kuning/oranye, asap gelap, shockwave abu-abu setengah lingkaran di tanah, debris hitam terlempar |
| 0:22.5 | Selesai | Layar hitam |

#### Resep lengkap (untuk membuat ulang 1:1)
Video tidak menunjukkan Explorer, Properties, tekstur, atau script, jadi tidak ada nilai yang bisa dibaca. Elemen yang terlihat (dari bentuknya saja):
- Pedang: model bilah hitam dengan garis/pola merah neon yang bercahaya.
- Partikel/flipbook aura gelap bertepi ungu, petir pink/putih/biru muda, percikan kecil, asap abu-abu, debris batu.
- Garis lengkung (slash/angin) magenta-putih dan pusaran spiral.
- Impact frame penuh layar (latar magenta dengan bentuk gelap radial) di 0:04 dan layar hitam dengan garis merah di 0:08.5.
- Star flare 4 sudut, slash merah lengkung, beam putih-merah besar, starburst, lengkungan ungu berdiri, shockwave tanah.
- Kamera sinematik dengan banyak close-up dan pergerakan cepat.

#### Tidak terbaca / tidak pasti
- Semua nilai properti, tekstur, mesh, dan script: tidak ditunjukkan di video.
- Apakah lengkungan ungu, beam, dan shockwave dibuat dengan Beam, MeshPart, atau ParticleEmitter: tidak bisa dipastikan dari video.
- Gerak kamera: tidak diketahui apakah memakai animasi kamera khusus.
- Waktu di tabel memakai format m:ss.d (mis. 0:16.5 = detik 16,5); frame diambil tiap 0,5 detik.

## Sumber
Note topik: *VFX - Style* (index: *00 Index VFX*)

- *Slash VFX Wind Breathing - Twist VFX*
- *Aura VFX dalam 1 Jam - Twist VFX*
- *How to make VFX Part 1 - VoiceLessDev34*
- *How to make VFX Part 2 - VoiceLessDev34*
- *How to make VFX Part 3 - VoiceLessDev34*
- *How to ACTUALLY Use VFX - Develuper*
- *Sword Slash VFX - Silme*
- *Combat Hit VFX - Meta Bella*
- *VFX Scripting Tutorial 2025 - MoldySugar*
- *Projectiles VFX Pack - xander22*
- *Excalibur Morgan Showcase - Pidgey*
- *Anime Particles Dasar - BlenderBuilder*
