# osiriskill

Plugin Claude Code untuk membuat game Roblox. Isinya 5 skill, satu per bidang:

| Skill | Dipakai untuk |
|---|---|
| `osiriskill:building` | terrain, map, bangunan, interior, dekorasi, penempatan batu, pohon dan prop |
| `osiriskill:lighting` | service Lighting, Sky, Atmosphere, efek post-processing, lampu, volumetric, cuaca |
| `osiriskill:ui` | UI/GUI game: desain di Figma/Photoshop, upload aset, layout di Studio, bar, 9-slice, sprite sheet |
| `osiriskill:mesh` | model di Blender: low-poly, UV, Decimate, topologi, export FBX ke Studio |
| `osiriskill:vfx` | VFX skill/combat: ParticleEmitter, tekstur dan flipbook, beam, slash, aura, hit/impact, projectile, scripting VFX (Emit, Tween, RemoteEvent) |

Isi skill ditulis dalam bahasa Indonesia, dari catatan 45 video (daftar di bagian [Sumber](#sumber)).

## Cara kerja

Satu bidang, satu skill. Setiap kali kamu mengirim pesan, hook plugin ini membaca pesan itu.

- Pesan yang meminta satu bidang memuat satu skill saja.
  - "buat building" memuat `building`.
  - "bikin interior kamar dengan lampu meja" tetap hanya memuat `building`, karena lampu meja di sini objek, bukan pengaturan cahaya.
- Pesan yang menyebut beberapa bidang memuat skill tiap bidang itu.
  - "buat building dan interior serta design lighting" memuat `building` dan `lighting`.
  - "buat map deathrun dengan lighting cerah dan UI timer" memuat `building`, `lighting`, dan `ui`.
  - "buat map dengan lighting dan vfx hit" memuat `building`, `lighting`, dan `vfx`.
- Pesan tentang Roblox tanpa bidang yang jelas hanya mendapat daftar skill. Claude memilih sendiri skill yang cocok, atau tidak memuat skill apa pun.
- Pesan yang bukan tentang Roblox tidak disentuh, termasuk pesan tentang website dan setup Claude.

Batas antar bidang:
- **Lampu:** model lampu sebagai objek masuk `building`, sedangkan cahayanya (PointLight, Brightness, Lighting) masuk `lighting`.
- **Model:** model yang dibuat di Blender masuk `mesh`, sedangkan menyusun atau menaruh model di map masuk `building`.
- **Partikel:** partikel efek skill (slash, aura, hit, projectile) masuk `vfx`, sedangkan partikel cuaca masuk `lighting`. "bikin aura api biru" memuat `vfx`; "buat efek hujan" dan "buat partikel hujan" memuat `lighting` saja.

## Instalasi

### Lewat Claude Code (manusia)

Di sesi Claude Code:

```
/plugin marketplace add metalis3z/osiriskill
/plugin install osiriskill@osiriskill
```

Lalu nyalakan auto-update: buka `/plugin`, pilih tab **Marketplaces**, pilih `osiriskill`, lalu aktifkan auto-update. Mulai sesi baru setelahnya.

### Untuk AI agent yang memasang plugin ini

Ikuti langkah ini apa adanya.

1. Buka file setting user Claude Code: `~/.claude/settings.json` (Windows: `%USERPROFILE%\.claude\settings.json`). Kalau file belum ada, buat dengan isi `{}`.
2. **Gabungkan** dua kunci di bawah ke JSON yang sudah ada. Jangan menimpa kunci lain. Kalau `extraKnownMarketplaces` atau `enabledPlugins` sudah ada, tambahkan entrinya saja.

   ```json
   {
     "extraKnownMarketplaces": {
       "osiriskill": {
         "source": { "source": "github", "repo": "metalis3z/osiriskill" },
         "autoUpdate": true
       }
     },
     "enabledPlugins": {
       "osiriskill@osiriskill": true
     }
   }
   ```

   `"autoUpdate": true` membuat user ikut mendapat versi terbaru tiap repo ini di-update. Untuk marketplace pihak ketiga, auto-update mati kalau kunci ini tidak ada.
3. Kalau perintah `claude` ada di terminal, jalankan juga:

   ```
   claude plugin marketplace add metalis3z/osiriskill
   claude plugin install osiriskill@osiriskill -y
   ```

4. Pastikan file JSON masih valid, lalu minta user memulai sesi Claude Code baru.
5. Cek hasilnya di sesi baru: `/plugin` menampilkan `osiriskill` dalam keadaan aktif, dan daftar skill memuat `osiriskill:building`, `osiriskill:lighting`, `osiriskill:ui`, `osiriskill:mesh`, dan `osiriskill:vfx`.

### Syarat

- Claude Code dengan dukungan plugin.
- **Windows:** hook butuh Git Bash (terpasang bersama [Git for Windows](https://git-scm.com/download/win)). Tanpa Git Bash, skill tetap bisa dipakai, tetapi hook pemilih skill tidak jalan.
- macOS dan Linux tidak butuh apa-apa lagi. Hook hanya memakai `bash` dan `awk`.

## Update

- Dengan `autoUpdate: true`, Claude Code memeriksa repo ini di background setelah pesan pertama di sebuah sesi, lalu mengambil commit terbaru. Jalankan `/reload-plugins` atau mulai sesi baru untuk memakai versi barunya.
- Update manual: `/plugin marketplace update osiriskill` di sesi, atau `claude plugin update osiriskill@osiriskill` di terminal.
- Plugin ini sengaja tidak memakai nomor `version`, jadi setiap commit di branch utama langsung menjadi versi baru.

## Hapus

```
/plugin uninstall osiriskill@osiriskill
/plugin marketplace remove osiriskill
```

Kalau tadi memakai setting JSON, hapus juga entri `osiriskill` dari `extraKnownMarketplaces` dan `enabledPlugins`.

## Struktur repo

```
.claude-plugin/marketplace.json        marketplace "osiriskill"
plugins/osiriskill/
  .claude-plugin/plugin.json           manifest plugin (tanpa version: ikut commit)
  hooks/hooks.json                     hook UserPromptSubmit
  hooks/route.sh                       pemilih skill per bidang (bash + awk)
  skills/<bidang>/SKILL.md             batas bidang, pilih preset, alur kerja, checklist
  skills/<bidang>/references/*.md      langkah lengkap dan nilai per topik, dengan sumber dan waktu video
```

Menambah kata kunci pemilih bidang: ubah daftar `strong` (kata yang langsung menunjuk bidang) atau `object` (kata yang hanya dihitung bila tepat setelah kata kerja seperti buat/bikin) di `hooks/route.sh`.

## Sumber

Semua langkah dan nilai berasal dari video berikut. Nilai yang tidak terbaca di video ditulis "tidak terbaca" dan tidak ditebak.

- **Building:** SmartyRBX, RKGAM3ZS, HollyHollers, OKI, BONES, Griffswagger, Ice Guy
- **Lighting:** KHStudios, Ice Guy, Zillgo, ToastDevRBLX, Develuper, Lenny, HollyHollers
- **UI:** Kek
- **Mesh:** RoBuilder, SmartyRBX, Blender Secrets, SouthernShotty, Thomas Colin 3D, Quick Tech Tips, Karon
- **VFX:** Twist VFX, Silme, VoiceLessDev34, Meta Bella, MoldySugar, Develuper, BlenderBuilder, xander22 (showcase), Pidgey (showcase)

Judul tiap video ada di bagian Sumber setiap `SKILL.md` dan file `references/`.
