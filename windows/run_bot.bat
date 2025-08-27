@echo off
chcp 65001 >nul
title GTID Discord Bot Launcher - Windows

echo.
echo 🚀 GTID Bot Launcher - Windows
echo ==============================
echo.

:: Check if we're in the right directory
if not exist "..\shared\bot.py" (
    echo ❌ Error: bot.py tidak ditemukan!
    echo 💡 Pastikan Anda berada di direktori yang benar
    echo    atau jalankan setup_windows.bat terlebih dahulu
    pause
    exit /b 1
)

:menu
cls
echo.
echo 🚀 GTID Bot Launcher - Windows
echo ==============================
echo.
echo 📋 Launch Options:
echo ==================
echo 1. Start bot (normal mode)
echo 2. Start bot (background mode)
echo 3. Check bot status
echo 4. Stop bot
echo 5. View logs
echo 6. Edit bot.py file
echo 7. Test GTID API
echo 8. Get Invite Link
echo 9. Exit
echo.

set /p choice="Choose option (1-8): "

if "%choice%"=="1" goto start_normal
if "%choice%"=="2" goto start_background
if "%choice%"=="3" goto check_status
if "%choice%"=="4" goto stop_bot
if "%choice%"=="5" goto view_logs
if "%choice%"=="6" goto edit_env
if "%choice%"=="7" goto test_api
if "%choice%"=="8" goto invite_link
if "%choice%"=="9" goto exit
echo ❌ Invalid option
pause
goto menu

:start_normal
echo.
echo 🚀 Starting bot in normal mode...
echo ================================
        python ..\shared\bot.py
echo.
echo ⚠️ Bot stopped. Press any key to return to menu...
pause >nul
goto menu

:start_background
echo.
echo 🚀 Starting bot in background mode...
echo ====================================
        start "GTID Bot" python ..\shared\bot.py
echo ✅ Bot started in background
echo 📋 Commands:
echo   - Check status: tasklist ^| findstr python
echo   - Stop bot: taskkill /F /IM python.exe
echo.
pause
goto menu

:check_status
echo.
echo 🔍 Checking bot status...
echo ========================
tasklist | findstr python
if errorlevel 1 (
    echo ❌ Bot tidak berjalan
) else (
    echo ✅ Bot sedang berjalan
)
echo.
pause
goto menu

:stop_bot
echo.
echo 🛑 Stopping bot...
echo =================
taskkill /F /IM python.exe >nul 2>&1
if errorlevel 1 (
    echo ❌ Tidak ada bot yang berjalan
) else (
    echo ✅ Bot berhasil dihentikan
)
echo.
pause
goto menu

:view_logs
echo.
echo 📋 Recent logs (if available):
echo ==============================
if exist "bot.log" (
    echo Last 20 lines of bot.log:
    echo -------------------------
    powershell "Get-Content bot.log -Tail 20"
) else (
    echo ❌ No log file found
    echo 💡 Logs will appear when running in background mode
)
echo.
pause
goto menu

:edit_env
echo.
echo ⚙️ Opening bot.py for editing...
echo ===================================
notepad ..\shared\bot.py
echo ✅ bot.py file edited
echo.
pause
goto menu

:test_api
echo.
echo 🌐 Testing GTID API connection...
echo ================================
echo Testing connection to https://gtid.dev/api...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'https://gtid.dev/api' -TimeoutSec 10; Write-Host '✅ GTID API: Accessible'; Write-Host 'Response:' $response.Content } catch { Write-Host '❌ GTID API: Not accessible' }"
echo.
pause
goto menu

:invite_link
echo.
echo 🔗 GTID Bot Invite Link
echo ======================
echo.
echo 📋 Bot Information:
echo - Name: GTID Bot
echo - Description: Bot untuk menampilkan informasi GTID real-time
echo.
echo 🔗 Invite Link:
echo https://discord.com/api/oauth2/authorize?client_id=1279697928101040212&permissions=274877910016&scope=bot
echo.
echo 📋 Required Permissions:
echo - Send Messages
echo - Embed Links
echo - Read Message History
echo - Use External Emojis
echo - Add Reactions
echo.
echo 💡 Cara invite:
echo 1. Copy link di atas
echo 2. Paste di browser
echo 3. Pilih server yang ingin diinvite
echo 4. Authorize bot
echo.
pause
goto menu

:exit
echo.
echo 👋 Goodbye!
echo.
exit /b 0

