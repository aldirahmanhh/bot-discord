# 🤝 Contributing to GTID Discord Bot

Terima kasih atas minat Anda untuk berkontribusi pada proyek GTID Discord Bot! 

## 📋 Cara Berkontribusi

### 🐛 Melaporkan Bug
1. Cek apakah bug sudah dilaporkan di [Issues](../../issues)
2. Buat issue baru dengan label `bug`
3. Jelaskan bug dengan detail:
   - Platform (Android/Termux atau Windows)
   - Langkah-langkah untuk reproduce bug
   - Error message (jika ada)
   - Screenshot (jika diperlukan)

### 💡 Mengusulkan Fitur
1. Cek apakah fitur sudah diusulkan di [Issues](../../issues)
2. Buat issue baru dengan label `enhancement`
3. Jelaskan fitur yang diusulkan:
   - Deskripsi fitur
   - Manfaat untuk pengguna
   - Contoh penggunaan

### 🔧 Pull Request
1. Fork repository ini
2. Buat branch baru: `git checkout -b feature/nama-fitur`
3. Lakukan perubahan dengan mengikuti standar kode
4. Test perubahan di kedua platform (Android/Termux dan Windows)
5. Commit perubahan: `git commit -m "Add: deskripsi perubahan"`
6. Push ke branch: `git push origin feature/nama-fitur`
7. Buat Pull Request

## 📝 Standar Kode

### Python
- Gunakan PEP 8 style guide
- Tambahkan docstring untuk fungsi dan class
- Gunakan type hints jika memungkinkan
- Test kode sebelum commit

### Shell Scripts (Termux)
- Gunakan shebang: `#!/bin/bash`
- Tambahkan komentar untuk fungsi kompleks
- Handle error dengan baik
- Test di Termux environment

### Batch Scripts (Windows)
- Gunakan encoding UTF-8
- Tambahkan komentar untuk fungsi kompleks
- Handle error dengan baik
- Test di Windows environment

## 🏗️ Struktur Proyek

```
bot-dc/
├── 📁 shared/           # File bersama untuk semua platform
│   ├── bot.py          # Script utama bot Discord
│   ├── requirements.txt # Dependencies Python
│   ├── config.py       # Konfigurasi bot
│   └── .env            # Environment variables (opsional)
├── 📁 android-termux/  # File khusus Android/Termux
│   ├── README.md       # Panduan instalasi Termux
│   ├── setup_termux.sh # Script setup Termux
│   ├── launch.sh       # Script menjalankan bot
│   ├── monitor.sh      # Script monitoring bot
│   └── restart.sh      # Script restart otomatis
└── 📁 windows/         # File khusus Windows
    ├── README_WINDOWS.md # Panduan instalasi Windows
    ├── setup_windows.bat # Script setup Windows
    ├── run_bot.bat      # Script menjalankan bot
    ├── monitor_windows.bat # Script monitoring bot
    └── test_api.bat     # Script test API
```

## 🧪 Testing

### Sebelum Submit PR
- [ ] Test di Android/Termux
- [ ] Test di Windows
- [ ] Test semua commands bot
- [ ] Test auto-update menu
- [ ] Test error handling
- [ ] Update dokumentasi jika diperlukan

### Checklist untuk Bug Fix
- [ ] Identifikasi root cause
- [ ] Buat test case
- [ ] Fix bug
- [ ] Test fix di kedua platform
- [ ] Update dokumentasi jika diperlukan

### Checklist untuk New Feature
- [ ] Implementasi fitur
- [ ] Test di kedua platform
- [ ] Update dokumentasi
- [ ] Update README
- [ ] Test semua commands

## 📚 Dokumentasi

### Update README
- Update fitur list jika menambah fitur baru
- Update command list jika menambah command baru
- Update instalasi guide jika ada perubahan setup
- Update troubleshooting jika ada masalah baru

### Update Scripts
- Update komentar jika ada perubahan logika
- Update error messages jika diperlukan
- Test script di environment target

## 🏷️ Labels

Gunakan labels berikut untuk issue dan PR:

- `bug` - Bug report
- `enhancement` - Feature request
- `documentation` - Documentation update
- `good first issue` - Good for newcomers
- `help wanted` - Need help
- `platform: android` - Android/Termux specific
- `platform: windows` - Windows specific
- `priority: high` - High priority
- `priority: low` - Low priority

## 📞 Support

Jika ada pertanyaan tentang berkontribusi:
- Buat issue dengan label `help wanted`
- Hubungi maintainer melalui Discord
- Cek dokumentasi yang ada

## 🙏 Terima Kasih

Setiap kontribusi, baik besar maupun kecil, sangat dihargai. Terima kasih telah membantu membuat GTID Discord Bot lebih baik! 🎮
