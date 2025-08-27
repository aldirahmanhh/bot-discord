@echo off
chcp 65001 >nul
title GTID Discord Bot Setup - Windows

echo.
echo 🚀 GTID Discord Bot Setup untuk Windows
echo ======================================
echo.

:: Check if Python is installed
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python tidak ditemukan!
    echo 💡 Silakan install Python dari: https://python.org/downloads/
    echo    Pastikan untuk mencentang "Add Python to PATH" saat instalasi
    pause
    exit /b 1
)

echo ✅ Python ditemukan
python --version

:: Check if pip is available
pip --version >nul 2>&1
if errorlevel 1 (
    echo ❌ pip tidak ditemukan!
    echo 💡 Silakan reinstall Python dengan pip
    pause
    exit /b 1
)

echo ✅ pip ditemukan
pip --version

:: Check if shared directory exists
if not exist "..\shared" (
    echo ❌ Error: shared directory tidak ditemukan!
    echo 💡 Pastikan struktur folder sudah benar
    pause
    exit /b 1
)

:: Install Python dependencies
echo.
echo 🔧 Installing Python dependencies...
echo ===================================

pip install -r ..\shared\requirements.txt
if errorlevel 1 (
    echo ❌ Gagal install dependencies
    pause
    exit /b 1
)

echo ✅ Semua dependencies berhasil diinstall!

:: Check if bot.py exists and has token
if exist "..\shared\bot.py" (
    echo ✅ File bot.py ditemukan
    findstr "token = " ..\shared\bot.py >nul
    if errorlevel 1 (
        echo ⚠️ Token bot belum dikonfigurasi
        echo 💡 Silakan edit ..\shared\bot.py dan ganti token
    ) else (
        echo ✅ Token bot sudah dikonfigurasi
    )
) else (
    echo ❌ File bot.py tidak ditemukan
    echo 💡 Pastikan semua file bot ada di direktori shared
)

echo.
echo ✅ Setup selesai!
echo.
echo 📝 Langkah selanjutnya:
echo 1. Edit file ..\shared\bot.py dan ganti token bot Discord Anda
echo 2. Jalankan bot dengan perintah: python ..\shared\bot.py
echo 3. Atau gunakan: run_bot.bat
echo.
echo 💡 Tips:
echo - Gunakan notepad ..\shared\bot.py untuk edit file bot.py
echo - Gunakan tasklist ^| findstr python untuk cek bot berjalan
echo - Gunakan taskkill /F /IM python.exe untuk stop bot
echo.
echo 🔗 Dokumentasi: https://discord.com/developers/applications
echo.
echo 🔗 Invite Bot Link:
echo https://discord.com/api/oauth2/authorize?client_id=1279697928101040212&permissions=274877910016&scope=bot
echo.
pause

