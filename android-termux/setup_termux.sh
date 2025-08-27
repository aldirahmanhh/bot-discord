#!/bin/bash

echo "🚀 GTID Discord Bot Setup untuk Termux Android"
echo "=============================================="

# Update package list
echo "📦 Updating package list..."
pkg update -y

# Install Python and pip
echo "🐍 Installing Python..."
pkg install python -y

# Install required packages
echo "📚 Installing required packages..."
pkg install git -y
pkg install nano -y

# Install Python dependencies
echo "🔧 Installing Python dependencies..."
pip install discord.py==2.3.2
pip install requests==2.31.0
pip install aiohttp==3.9.1

echo "✅ Setup selesai!"
echo ""
echo "📝 Langkah selanjutnya:"
echo "1. Copy semua file bot ke direktori yang diinginkan"
echo "2. Edit file bot.py dan masukkan token bot Discord Anda"
echo "3. Jalankan bot dengan perintah: python bot.py"
echo "4. Untuk menjalankan di background: nohup python bot.py &"
echo ""
echo "💡 Tips:"
echo "- Gunakan 'nano bot.py' untuk edit file bot"
echo "- Gunakan 'ps aux | grep python' untuk cek bot berjalan"
echo "- Gunakan 'kill [PID]' untuk stop bot"
echo ""
echo "🔗 Dokumentasi: https://discord.com/developers/applications"
echo ""
echo "🔗 Invite Bot Link:"
echo "https://discord.com/api/oauth2/authorize?client_id=1279697928101040212&permissions=274877910016&scope=bot"

