# 🤖 GTID Discord Bot - Android/Termux

Bot Discord untuk menampilkan informasi real-time dari GTID API dengan fitur auto-update menu embed. Dibuat khusus untuk berjalan di Termux Android.

## 🎮 Fitur

- **Player Count**: Menampilkan jumlah pemain online
- **Price Data**: Informasi harga DL terkini
- **Mod Status**: Status mod yang tersedia
- **Real-time Updates**: Update status bot setiap 1 menit
- **Termux Compatible**: Dapat berjalan di Termux Android
- **Background Running**: Dapat berjalan di background

## 📱 Setup untuk Termux Android

### 1. Install Termux
Download dan install Termux dari F-Droid atau Google Play Store.

### 2. Copy Bot Files
```bash
# Copy semua file bot ke direktori yang diinginkan
./copy_files.sh
```

### 3. Jalankan Setup Script
```bash
# Berikan permission execute
chmod +x *.sh

# Jalankan setup
./setup_termux.sh
```

### 4. Manual Setup (Alternatif)
```bash
# Update package list
pkg update -y

# Install Python
pkg install python -y

# Install git dan nano
pkg install git nano -y

# Install dependencies
pip install discord.py==2.3.2 requests==2.31.0 aiohttp==3.9.1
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
```bash
# Edit file bot.py
nano bot.py
```

Ganti token di baris yang berisi:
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
```bash
python bot.py
```

### Mode Background
```bash
# Jalankan di background
nohup python bot.py > bot.log 2>&1 &

# Cek status
ps aux | grep python

# Lihat log
tail -f bot.log

# Stop bot
kill [PID]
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

## 🔄 Auto-restart Script

Buat script untuk auto-restart bot:

```bash
# Buat file restart.sh
nano restart.sh
```

Isi dengan:
```bash
#!/bin/bash
while true; do
    echo "Starting GTID Bot..."
    python bot.py
    echo "Bot stopped. Restarting in 5 seconds..."
    sleep 5
done
```

Berikan permission dan jalankan:
```bash
chmod +x restart.sh
./restart.sh
```

## 📊 Monitoring

### Cek Status Bot
```bash
# Cek apakah bot berjalan
ps aux | grep python

# Lihat log real-time
tail -f bot.log

# Cek penggunaan memory
top -p $(pgrep -f bot.py)
```

### Log Management
```bash
# Rotate log setiap hari
logrotate -f /etc/logrotate.d/gtid-bot

# Archive log lama
tar -czf bot_logs_$(date +%Y%m%d).tar.gz *.log
```

## 🛠️ Troubleshooting

### Bot Tidak Start
1. Cek token bot: `cat .env`
2. Cek dependencies: `pip list | grep discord`
3. Cek permission: `ls -la bot.py`

### Bot Disconnect
1. Cek koneksi internet
2. Cek log error: `tail -f bot.log`
3. Restart bot: `pkill -f bot.py && python bot.py`

### Permission Error
```bash
# Berikan permission execute
chmod +x bot.py
chmod +x setup_termux.sh
```

## 📱 Tips Termux

### Keep Screen On
```bash
# Install termux-api
pkg install termux-api

# Keep screen on
termux-wake-lock
```

### Background Service
```bash
# Install termux-services
pkg install termux-services

# Start service
sv-enable bot
```

### Auto-start on Boot
```bash
# Buat file ~/.bashrc
echo "cd ~/gtid-bot && python bot.py &" >> ~/.bashrc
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

**Dibuat dengan ❤️ untuk komunitas GTID**
