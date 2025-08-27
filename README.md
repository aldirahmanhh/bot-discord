# 🤖 GTID Discord Bot

Bot Discord untuk menampilkan informasi real-time dari GTID API dengan fitur auto-update menu embed.

## 📁 Struktur Proyek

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

## 🚀 Fitur Utama

- **🎮 GTID API Integration**: Mengambil data real-time dari GTID API
- **📊 Player Statistics**: Informasi jumlah pemain online
- **💰 Price Tracking**: Harga DL terkini
- **🔧 Mod Status**: Status mod yang tersedia
- **🔄 Auto-update Menu**: Menu embed yang auto-update setiap 1 menit
- **📱 Multi-platform**: Dapat berjalan di Android/Termux dan Windows
- **🛡️ Error Handling**: Penanganan error yang robust
- **⚡ Background Running**: Dapat berjalan di background

## 🎯 Commands Bot

| Command | Deskripsi |
|---------|-----------|
| `!gtid` | Menampilkan informasi lengkap GTID |
| `!players` | Menampilkan jumlah pemain online |
| `!price` | Menampilkan harga DL terkini |
| `!mods` | Menampilkan status mod |
| `!ping` | Cek latency bot |
| `!invite` | Dapatkan link invite bot |
| `!menu` | Buat menu embed auto-update |
| `!updatemenu` | Update menu manual |
| `!removemenu` | Hapus menu dari channel |
| `!gtidhelp` | Menampilkan bantuan lengkap |
| `!help` | Menampilkan bantuan singkat |

## 🛠️ Instalasi

### 📱 Android/Termux
Lihat panduan lengkap di: [📁 android-termux/README.md](android-termux/README.md)

### 🖥️ Windows
Lihat panduan lengkap di: [📁 windows/README_WINDOWS.md](windows/README_WINDOWS.md)

## ⚙️ Konfigurasi

1. **Edit Token**: Buka file `shared/bot.py` dan ganti `YOUR_BOT_TOKEN_HERE` dengan token bot Discord Anda
2. **Install Dependencies**: Jalankan `pip install -r shared/requirements.txt`
3. **Run Bot**: Ikuti panduan sesuai platform Anda

## 🔗 Link Berguna

- **GTID API**: https://gtid.dev/api
- **Discord Developer Portal**: https://discord.com/developers/applications
- **Discord.py Documentation**: https://discordpy.readthedocs.io/

## 📝 License

Proyek ini dibuat untuk komunitas GTID. Silakan gunakan dan modifikasi sesuai kebutuhan.

## 🤝 Support

Jika ada pertanyaan atau masalah, silakan buat issue di repository ini atau hubungi developer.

---

**🎮 Happy Gaming! 🎮**
