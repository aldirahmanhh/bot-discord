@echo off
chcp 65001 >nul
title GTID Bot Monitor - Windows

echo.
echo 📊 GTID Bot Monitor - Windows
echo =============================
echo.

:: Check if we're in the right directory
if not exist "..\shared\bot.py" (
    echo ❌ Error: bot.py tidak ditemukan!
    echo 💡 Pastikan Anda berada di direktori yang benar
    pause
    exit /b 1
)

:menu
cls
echo.
echo 📊 GTID Bot Monitor - Windows
echo =============================
echo.
echo 📋 Monitoring Options:
echo ======================
echo 1. Check bot status
echo 2. View recent logs
echo 3. Check disk usage
echo 4. Test network connection
echo 5. Check environment
echo 6. Restart bot
echo 7. Full system check
echo 8. Get Invite Link
echo 9. Exit
echo.

set /p choice="Choose option (1-8): "

if "%choice%"=="1" goto check_status
if "%choice%"=="2" goto view_logs
if "%choice%"=="3" goto check_disk
if "%choice%"=="4" goto test_network
if "%choice%"=="5" goto check_environment
if "%choice%"=="6" goto restart_bot
if "%choice%"=="7" goto full_check
if "%choice%"=="8" goto invite_link
if "%choice%"=="9" goto exit
echo ❌ Invalid option
pause
goto menu

:check_status
echo.
echo 🔍 Checking bot status...
echo ========================
tasklist | findstr python
if errorlevel 1 (
    echo ❌ Bot tidak berjalan
    set bot_running=0
) else (
    echo ✅ Bot sedang berjalan
    set bot_running=1
    
    :: Get memory usage
    for /f "tokens=5" %%a in ('tasklist /fi "imagename eq python.exe" /fo table ^| findstr python') do (
        echo 💾 Memory: %%a
    )
    
    :: Get CPU usage (simplified)
    echo 🖥️ CPU: Checking...
    wmic cpu get loadpercentage /value | findstr LoadPercentage
)
echo.
pause
goto menu

:view_logs
echo.
echo 📋 Recent logs (last 20 lines):
echo ================================
if exist "bot.log" (
    powershell "Get-Content bot.log -Tail 20"
) else (
    echo ❌ No log file found
    echo 💡 Logs will appear when running in background mode
)
echo.
pause
goto menu

:check_disk
echo.
echo 💿 Disk usage:
echo ==============
for /f "tokens=3" %%a in ('dir /-c 2^>nul ^| findstr "bytes free"') do (
    echo Free space: %%a bytes
)
echo.
echo 📁 Current directory size:
powershell "Get-ChildItem -Recurse | Measure-Object -Property Length -Sum | Select-Object @{Name='Size(MB)';Expression={[math]::Round($_.Sum/1MB,2)}}"
echo.
pause
goto menu

:test_network
echo.
echo 🌐 Network test:
echo ================
echo Testing GTID API...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'https://gtid.dev/api' -TimeoutSec 5; Write-Host '✅ GTID API: Accessible' } catch { Write-Host '❌ GTID API: Not accessible' }"

echo Testing Discord...
powershell -Command "try { $response = Invoke-WebRequest -Uri 'https://discord.com' -TimeoutSec 5; Write-Host '✅ Discord: Accessible' } catch { Write-Host '❌ Discord: Not accessible' }"
echo.
pause
goto menu

:check_environment
echo.
echo ⚙️ Environment check:
echo ====================
echo Checking Python...
python --version
if errorlevel 1 (
    echo ❌ Python: Not installed
) else (
    echo ✅ Python: Installed
)

echo.
echo Checking dependencies...
pip list | findstr discord
pip list | findstr requests
pip list | findstr dotenv
pip list | findstr aiohttp

echo.
echo Checking bot.py file...
if exist "..\shared\bot.py" (
    echo ✅ bot.py file: Found
    findstr "token = " ..\shared\bot.py >nul
    if errorlevel 1 (
        echo ❌ Discord token: Not configured
    ) else (
        echo ✅ Discord token: Configured in ..\shared\bot.py
    )
) else (
    echo ❌ bot.py file: Not found
)
echo.
pause
goto menu

:restart_bot
echo.
echo 🔄 Restarting bot...
echo ===================
echo Stopping bot...
taskkill /F /IM python.exe >nul 2>&1
timeout /t 2 /nobreak >nul

echo Starting bot...
        start "GTID Bot" python ..\shared\bot.py
echo ✅ Bot restarted
echo.
pause
goto menu

:full_check
echo.
echo 🔍 Full system check...
echo ======================
echo.
echo 1. Bot Status:
echo --------------
tasklist | findstr python
if errorlevel 1 (
    echo ❌ Bot tidak berjalan
) else (
    echo ✅ Bot sedang berjalan
)

echo.
echo 2. Recent Logs:
echo ---------------
if exist "bot.log" (
    echo Last 10 lines:
    powershell "Get-Content bot.log -Tail 10"
) else (
    echo ❌ No log file found
)

echo.
echo 3. Network Test:
echo ----------------
powershell -Command "try { $response = Invoke-WebRequest -Uri 'https://gtid.dev/api' -TimeoutSec 5; Write-Host '✅ GTID API: Accessible' } catch { Write-Host '❌ GTID API: Not accessible' }"

echo.
echo 4. Environment:
echo ---------------
python --version
if exist "..\shared\bot.py" (
    echo ✅ bot.py file: Found
) else (
    echo ❌ bot.py file: Not found
)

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

