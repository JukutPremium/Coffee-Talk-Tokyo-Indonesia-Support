# Coffee Talk Tokyo – Indonesian Fan Translation / Terjemahan Bahasa Indonesia

[Bahasa Indonesia](#bahasa-indonesia) | [English](#english)

---

## Bahasa Indonesia

Terjemahan Indonesia **tidak resmi** untuk **Coffee Talk Tokyo**, dibuat penggemar karena terjemahan resminya belum tersedia. Belum terafiliasi dengan pengembang atau penerbit game. Anda perlu memiliki game aslinya.

### Cara pasang
1. Download repo ini (**Code → Download ZIP**) atau ambil dari halaman Releases, lalu **ekstrak** (jangan jalankan dari dalam zip).
2. Tutup game, lalu klik dua kali `install.bat`.
3. Installer mencari folder game di Steam secara otomatis. Jika tidak ketemu, pilih folder game secara manual.
4. Buka game → **Options → Language → Indonesian**.
<img width="3199" height="1998" alt="image" src="https://github.com/user-attachments/assets/25b8eb44-4683-4c0d-988c-89c8cc940724" />


### Pulihkan file asli
Klik dua kali `restore.bat`. Backup dibuat otomatis di folder `_backup_original_ID` di dalam folder lokalisasi game.

### Catatan
- Setelah game di-update atau di-verify lewat Steam, jalankan `install.bat` lagi jika bahasa Indonesia hilang.
- Jika installer diblokir antivirus atau SmartScreen, kodenya terbuka: periksa `installer.ps1`.

### Menemukan kesalahan terjemahan?
**Cara termudah (tanpa Git):** buka tab **Issues → New issue**, lalu tulis:
- Hari/bagian game (contoh: `Day104`, saat bicara dengan Hendry)
- Teks sekarang
- Usulan perbaikan
- Key di kolom pertama CSV (opsional) atau screenshot

**Lewat Pull Request:**
1. Fork repo ini, lalu edit file CSV di folder `files/`.
2. Ubah **hanya kolom `Indonesian`**. Jangan ubah Key, kolom bahasa lain, atau urutan baris.
3. Jalankan `python tools/validate.py files` dan pastikan tidak ada error (di GitHub juga berjalan otomatis).
4. Kirim Pull Request. Satu PR sebaiknya fokus pada satu atau beberapa Day.

### Aturan penulisan
- Jaga tag dan placeholder tetap sama persis, contoh `<b>`, `{0}`.
- Jangan ubah struktur pilihan acak `[kalimat A|kalimat B]`.
- Gunakan gaya bahasa santai yang konsisten dengan Coffee Talk 1 dan 2.
- Edit dengan editor teks (VS Code) atau Excel/Sheets dengan encoding **UTF-8**. Jangan ubah format file.

### Struktur
- `files/` – CSV terjemahan (Day100–115, AfterCredits, uiLocalization, dll.)
- `installer.ps1`, `install.bat`, `restore.bat` – installer dan pemulih
- `tools/validate.py` – pengecekan format terjemahan

### Disclaimer
Coffee Talk Tokyo adalah milik pengembang dan penerbitnya. Proyek ini nonkomersial.

---

## English

An **unofficial** Indonesian fan translation for **Coffee Talk Tokyo**, made because no official Indonesian localization is available. Not affiliated with the game's developer or publisher. You need to own the original game.

### Installation
1. Download this repo (**Code → Download ZIP**) or get it from the Releases page, then **extract it** (do not run from inside the zip).
2. Close the game, then double-click `install.bat`.
3. The installer finds your Steam game folder automatically. If it can't, pick the game folder manually.
4. Open the game → **Options → Language → Indonesian**.
<img width="3199" height="1998" alt="image" src="https://github.com/user-attachments/assets/deeb9b5d-4c00-45d2-9ac7-828cc69156f9" />


### Restore original files
Double-click `restore.bat`. A backup is created automatically in the `_backup_original_ID` folder inside the game's localization folder.

### Notes
- After a game update or a Steam file verification, run `install.bat` again if Indonesian disappears.
- If the installer is flagged by antivirus or SmartScreen, the code is open: review `installer.ps1`.

### Found a translation mistake?
**Easiest way (no Git needed):** open the **Issues** tab → **New issue** and include:
- Game day/section (e.g. `Day104`, while talking to Hendry)
- Current text
- Suggested fix
- The Key from the first CSV column (optional) or a screenshot

**Via Pull Request:**
1. Fork this repo and edit the CSV files in `files/`.
2. Change **only the `Indonesian` column**. Do not change Keys, other language columns, or row order.
3. Run `python tools/validate.py files` and make sure there are no errors (it also runs automatically on GitHub).
4. Open a Pull Request. Keep each PR focused on one or a few Days.

### Writing rules
- Keep tags and placeholders exactly the same, e.g. `<b>`, `{0}`.
- Do not change the structure of random-pick lines `[sentence A|sentence B]`.
- Use a casual tone consistent with Coffee Talk 1 and 2.
- Edit with a text editor (VS Code) or Excel/Sheets using **UTF-8** encoding. Do not change the file format.

### Structure
- `files/` – translation CSVs (Day100–115, AfterCredits, uiLocalization, etc.)
- `installer.ps1`, `install.bat`, `restore.bat` – installer and restore scripts
- `tools/validate.py` – translation format checker

### Disclaimer
Coffee Talk Tokyo belongs to its developer and publisher. This project is non-commercial.
