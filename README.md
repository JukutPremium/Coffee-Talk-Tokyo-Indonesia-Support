# Coffee Talk Tokyo – Indonesian Fan Translation / Terjemahan Bahasa Indonesia

[Bahasa Indonesia](#bahasa-indonesia) | [English](#english)

---

## Bahasa Indonesia

Terjemahan Indonesia **tidak resmi** untuk **Coffee Talk Tokyo**, dibuat oleh penggemar karena terjemahan resminya belum tersedia. Proyek ini tidak terafiliasi dengan pengembang atau penerbit game. Anda perlu memiliki game aslinya.

### Cara pasang

1. Download repository ini (**Code → Download ZIP**) atau ambil dari halaman [Releases](https://github.com/JukutPremium/Coffee-Talk-Tokyo-Indonesia-Support/releases), lalu **ekstrak** (jangan jalankan dari dalam ZIP).
2. Tutup game, lalu klik dua kali `install.bat`.
3. Installer mencari folder game di Steam secara otomatis. Jika tidak ditemukan, pilih folder game secara manual.
4. Buka game → **Options → Language → Indonesian**.

<img width="3199" height="1998" alt="Coffee Talk Tokyo Indonesian Language Preview" src="https://github.com/user-attachments/assets/25b8eb44-4683-4c0d-988c-89c8cc940724" />

### Pulihkan file asli

Klik dua kali `restore.bat`. Backup dibuat otomatis di folder `_backup_original_ID` di dalam folder lokalisasi game.

### Catatan

- Setelah game di-update atau di-verify melalui Steam, jalankan `install.bat` lagi jika bahasa Indonesia hilang.
- Jika installer diblokir antivirus atau SmartScreen, kode sumbernya tersedia secara terbuka. Kamu dapat memeriksa `installer.ps1` sebelum menjalankannya.

### Menemukan kesalahan terjemahan atau ingin berkontribusi?

Ada beberapa cara untuk membantu proyek ini.

**1. Melaporkan kesalahan (tanpa Git)**

Buka tab **Issues → New issue**, lalu sertakan:

- Hari atau bagian game (contoh: `Day104`, saat berbicara dengan Hendry).
- Teks saat ini.
- Usulan perbaikan.
- Key dari kolom pertama CSV (opsional) atau screenshot.

**2. Berkontribusi melalui Pull Request**

Untuk mengirim perubahan secara langsung:

1. Periksa Issues dan Pull Requests yang sudah ada agar tidak mengerjakan hal yang sama.
2. Untuk pekerjaan terjemahan berskala besar, buka Issue terlebih dahulu dan tunggu koordinasi dengan owner.
3. Fork repository ini.
4. Buat branch khusus dari `main`.
5. Edit file CSV di folder `files/`. Untuk kontribusi terjemahan, ubah **hanya kolom `Indonesian`**. Jangan mengubah Key, kolom bahasa lain, atau urutan baris.
6. Jalankan validasi:
   `python tools/validate.py files`
7. Push branch ke fork milikmu, lalu buat Pull Request ke branch `main` repository ini.
8. Jelaskan perubahan yang dilakukan dan hasil pengujiannya.

Setiap Pull Request akan ditinjau oleh owner repository. Hanya owner yang memiliki wewenang untuk melakukan merge ke `main`.

Untuk panduan lengkap mengenai alur kontribusi, aturan branch, standar terjemahan, dan proses review, baca **[CONTRIBUTING.md](CONTRIBUTING.md)**.

### Aturan penulisan

- Jaga tag dan placeholder tetap sama persis, contoh `<b>`, `{0}`.
- Jangan ubah struktur pilihan acak `[kalimat A|kalimat B]`.
- Gunakan gaya bahasa santai yang konsisten dengan Coffee Talk 1 dan 2.
- Edit dengan editor teks (VS Code) atau Excel/Sheets menggunakan encoding **UTF-8**. Jangan ubah format file.

### Struktur

- `files/` – CSV terjemahan (Day100–115, AfterCredits, uiLocalization, dll.).
- `installer.ps1`, `install.bat`, `restore.bat` – installer dan pemulih.
- `tools/validate.py` – pengecekan format terjemahan.

### Disclaimer

Coffee Talk Tokyo adalah milik pengembang dan penerbitnya. Proyek ini merupakan proyek fan translation nonkomersial dan tidak berafiliasi dengan pihak resmi.

---

## English

An **unofficial** Indonesian fan translation for **Coffee Talk Tokyo**, made by fans because no official Indonesian localization is currently available. This project is not affiliated with the game's developer or publisher. You must own the original game.

### Installation

1. Download this repository (**Code → Download ZIP**) or get it from the [Releases](https://github.com/JukutPremium/Coffee-Talk-Tokyo-Indonesia-Support/releases) page, then **extract it** (do not run it from inside the ZIP).
2. Close the game, then double-click `install.bat`.
3. The installer automatically searches for your Steam game folder. If it cannot find it, select the game folder manually.
4. Open the game → **Options → Language → Indonesian**.

<img width="3199" height="1998" alt="Coffee Talk Tokyo Indonesian Language Preview" src="https://github.com/user-attachments/assets/deeb9b5d-4c00-45d2-9ac7-828cc69156f9" />

### Restore original files

Double-click `restore.bat`. A backup is automatically created in the `_backup_original_ID` folder inside the game's localization folder.

### Notes

- After a game update or Steam file verification, run `install.bat` again if Indonesian is no longer available.
- If the installer is flagged by antivirus or SmartScreen, its source code is publicly available. You can review `installer.ps1` before running it.

### Found a translation mistake or want to contribute?

There are several ways to help this project.

**1. Report an issue (no Git required)**

Open **Issues → New issue** and include:

- Game day or section (e.g. `Day104`, while talking to Hendry).
- Current text.
- Suggested correction.
- The Key from the first CSV column (optional) or a screenshot.

**2. Contribute through a Pull Request**

To submit changes directly:

1. Check existing Issues and Pull Requests to avoid duplicate work.
2. For substantial translation work, open an Issue first and wait for coordination with the repository owner.
3. Fork this repository.
4. Create a dedicated branch from `main`.
5. Edit the CSV files in the `files/` folder. For translation contributions, change **only the `Indonesian` column**. Do not modify Keys, other language columns, or row order.
6. Run the validator:
   `python tools/validate.py files`
7. Push your branch to your fork, then open a Pull Request targeting this repository's `main` branch.
8. Explain what you changed and how you tested it.

Every Pull Request will be reviewed by the repository owner. Only the owner has permission to merge changes into `main`.

For detailed instructions on the contribution workflow, branching rules, translation standards, and review policies, read **[CONTRIBUTING.md](CONTRIBUTING.md)**.

### Writing rules

- Keep tags and placeholders exactly the same, e.g. `<b>`, `{0}`.
- Do not change the structure of random-pick lines `[sentence A|sentence B]`.
- Use a casual tone consistent with Coffee Talk 1 and 2.
- Edit with a text editor (VS Code) or Excel/Sheets using **UTF-8** encoding. Do not change the file format.

### Structure

- `files/` – translation CSVs (Day100–115, AfterCredits, uiLocalization, etc.).
- `installer.ps1`, `install.bat`, `restore.bat` – installer and restore scripts.
- `tools/validate.py` – translation format checker.

### Disclaimer

Coffee Talk Tokyo belongs to its developer and publisher. This is a non-commercial fan translation project and is not affiliated with the official rights holders.
