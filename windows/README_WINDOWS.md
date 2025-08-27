# 🤖 GTID Discord Bot - Windows

Bot Discord untuk menampilkan informasi real-time dari GTID API dengan fitur auto-update menu embed. Dibuat khusus untuk berjalan di Windows.

## 🎮 Fitur

- **Player Count**: Menampilkan jumlah pemain online
- **Price Data**: Informasi harga DL terkini
- **Mod Status**: Status mod yang tersedia
- **Real-time Updates**: Update status bot setiap 1 menit
- **Windows Compatible**: Dapat berjalan di Windows
- **Background Running**: Dapat berjalan di background
- **Easy Setup**: Script batch untuk setup otomatis

## 🖥️ Setup untuk Windows

### 1. Prerequisites
- **Python 3.8+**: Download dari [python.org](https://python.org/downloads/)
- **Windows 10/11**: Compatible dengan Windows 10 dan 11
- **Internet Connection**: Untuk download dependencies dan API access

### 2. Quick Setup
```batch
# Double click file setup_windows.bat
# Atau jalankan dari Command Prompt:
setup_windows.bat
```

### 3. Manual Setup (Alternatif)
```batch
# Install Python dependencies
pip install discord.py==2.3.2
pip install requests==2.31.0
pip install python-dotenv==1.0.0
pip install aiohttp==3.9.1

# Buat file .env
echo DISCORD_TOKEN=your_bot_token_here > .env
echo BOT_PREFIX=! >> .env
echo API_TIMEOUT=10 >> .env
```

## 🔧 Konfigurasi Bot

### 1. Buat Bot Discord
1. Kunjungi [Discord Developer Portal](https://discord.com/developers/applications)
2. Klik "New Application"
3. Beri nama aplikasi (misal: "GTID Bot")
4. Buka menu "Bot" di sidebar
5. Klik "Add Bot"
6. Copy token bot (klik "Copy" di bawah token)

### 2. Konfigurasi Token Bot
```batch
# Edit file bot.py menggunakan notepad
notepad bot.py
```

Ganti token di baris 295:
```python
token = "your_bot_token_here"  # Ganti dengan token bot Anda
```

### 3. Invite Bot ke Server
1. Di Discord Developer Portal, buka menu "OAuth2" > "URL Generator"
2. Pilih scopes: `bot`
3. Pilih permissions: `Send Messages`, `Embed Links`, `Read Message History`
4. Copy URL yang dihasilkan dan buka di browser
5. Pilih server dan authorize bot

## 🚀 Menjalankan Bot

### Mode Normal
```batch
# Double click run_bot.bat dan pilih option 1
# Atau jalankan langsung:
python bot.py
```

### Mode Background
```batch
# Double click run_bot.bat dan pilih option 2
# Atau jalankan:
start "GTID Bot" python bot.py
```

### Menggunakan Launcher
```batch
# Double click run_bot.bat
# Pilih option yang diinginkan dari menu
```

## 📋 Perintah Bot

| Perintah | Deskripsi |
|----------|-----------|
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

## 🛠️ Tools Windows

### 1. Setup Script (`setup_windows.bat`)
- Install Python dependencies otomatis
- Buat file .env
- Cek environment

### 2. Launcher (`run_bot.bat`)
- Menu interaktif untuk menjalankan bot
- Start/stop bot
- View logs
- Edit .env file
- Test API connection

### 3. Monitor (`monitor_windows.bat`)
- Cek status bot
- View logs
- Test network
- Check environment
- Restart bot

### 4. API Test (`test_api.bat`)
- Test koneksi ke GTID API
- Tampilkan response data
- Cek status API

## 📊 Monitoring

### Cek Status Bot
```batch
# Menggunakan monitor
monitor_windows.bat

# Manual check
tasklist | findstr python
```

### View Logs
```batch
# Menggunakan monitor
monitor_windows.bat

# Manual view
type bot.log
# atau
powershell "Get-Content bot.log -Tail 20"
```

### Stop Bot
```batch
# Menggunakan launcher
run_bot.bat

# Manual stop
taskkill /F /IM python.exe
```

## 🛠️ Troubleshooting

### Bot Tidak Start
1. Cek Python: `python --version`
2. Cek dependencies: `pip list | findstr discord`
3. Cek .env file: `type .env`
4. Cek error: Jalankan `python bot.py` di Command Prompt

### Bot Disconnect
1. Cek koneksi internet
2. Cek log error
3. Restart bot menggunakan launcher

### Permission Error
1. Jalankan Command Prompt sebagai Administrator
2. Cek antivirus/firewall settings
3. Pastikan Python ada di PATH

### API Connection Error
1. Test API: `test_api.bat`
2. Cek internet connection
3. Cek firewall settings

## 🔄 Auto-restart (Windows Service)

### Menggunakan Task Scheduler
1. Buka Task Scheduler
2. Create Basic Task
3. Set trigger: At startup
4. Action: Start a program
5. Program: `python.exe`
6. Arguments: `bot.py`
7. Start in: `C:\path\to\your\bot\folder`

### Menggunakan Windows Service
```batch
# Install NSSM (Non-Sucking Service Manager)
# Download dari: https://nssm.cc/

# Install service
nssm install GTIDBot "C:\Python39\python.exe" "C:\path\to\bot.py"
nssm set GTIDBot AppDirectory "C:\path\to\bot\folder"
nssm start GTIDBot
```

## 📱 Tips Windows

### Keep Bot Running
```batch
# Create startup script
echo @echo off > "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\start_gtid_bot.bat"
echo cd /d "C:\path\to\your\bot\folder" >> "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\start_gtid_bot.bat"
echo start "GTID Bot" python bot.py >> "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup\start_gtid_bot.bat"
```

### Background Service
```batch
# Install as Windows service using NSSM
nssm install GTIDBot "C:\Python39\python.exe" "C:\path\to\bot.py"
nssm set GTIDBot AppDirectory "C:\path\to\bot\folder"
nssm set GTIDBot Description "GTID Discord Bot"
nssm start GTIDBot
```

### Log Rotation
```batch
# Create log rotation script
echo @echo off > rotate_logs.bat
echo set logfile=bot.log >> rotate_logs.bat
echo if exist %logfile% ( >> rotate_logs.bat
echo   ren %logfile% bot_%date:~-4,4%%date:~-10,2%%date:~-7,2%.log >> rotate_logs.bat
echo ) >> rotate_logs.bat
```

## 🔗 API Reference

Bot menggunakan [GTID API](https://gtid.dev/api) untuk mendapatkan data:

```json
{
  "message": "Provided by discord.gg/gtid",
  "playerData": {
    "online_user": 45791
  },
  "priceDL": {
    "price": 1700,
    "times": "2025-08-27 06:53:12"
  },
  "modData": {
    "mods": [
      {
        "name": "misthios",
        "status": "Online",
        "updated": 1756252808
      }
    ]
  }
}
```

## 📄 License

MIT License - lihat file LICENSE untuk detail.

## 🤝 Contributing

1. Fork repository
2. Buat branch fitur baru
3. Commit perubahan
4. Push ke branch
5. Buat Pull Request

## 🔗 Invite Bot

**Invite GTID Bot ke server Anda:**
```
https://discord.com/api/oauth2/authorize?client_id=1279697928101040212&permissions=274877910016&scope=bot
```

**Permissions yang dibutuhkan:**
- Send Messages
- Embed Links
- Read Message History
- Use External Emojis
- Add Reactions

## 📞 Support

- Discord: [discord.gg/gtid](https://discord.gg/gtid)
- Issues: [GitHub Issues](https://github.com/your-repo/gtid-bot/issues)

---

**Dibuat dengan ❤️ untuk komunitas GTID - Windows Version**
