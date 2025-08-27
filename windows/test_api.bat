@echo off
chcp 65001 >nul
title GTID API Test - Windows

echo.
echo 🌐 GTID API Test - Windows
echo ==========================
echo.

echo Testing connection to GTID API...
echo URL: https://gtid.dev/api
echo.

:: Test API connection using PowerShell
powershell -Command "try { 
    Write-Host '🔄 Connecting to GTID API...' -ForegroundColor Yellow
    $response = Invoke-WebRequest -Uri 'https://gtid.dev/api' -TimeoutSec 10
    Write-Host '✅ Connection successful!' -ForegroundColor Green
    Write-Host '📊 Status Code:' $response.StatusCode -ForegroundColor Cyan
    Write-Host '⏱️ Response Time:' $response.BaseResponse.ResponseTime 'ms' -ForegroundColor Cyan
    Write-Host ''
    Write-Host '📋 Response Data:' -ForegroundColor Yellow
    Write-Host '================' -ForegroundColor Yellow
    
    $data = $response.Content | ConvertFrom-Json
    
    Write-Host '👥 Player Data:' -ForegroundColor White
    Write-Host '   Online Users:' $data.playerData.online_user -ForegroundColor Green
    
    Write-Host ''
    Write-Host '💰 Price Data:' -ForegroundColor White
    Write-Host '   Price:' $data.priceDL.price -ForegroundColor Green
    Write-Host '   Update Time:' $data.priceDL.times -ForegroundColor Green
    
    Write-Host ''
    Write-Host '🔧 Mod Data:' -ForegroundColor White
    foreach ($mod in $data.modData.mods) {
        $statusColor = if ($mod.status -eq 'Online') { 'Green' } else { 'Red' }
        Write-Host '   Mod:' $mod.name 'Status:' $mod.status -ForegroundColor $statusColor
        Write-Host '   Updated:' (Get-Date -UnixTimeSeconds $mod.updated) -ForegroundColor Gray
    }
    
    Write-Host ''
    Write-Host '📝 Message:' $data.message -ForegroundColor Gray
    Write-Host '🕒 Last Updated:' $data.lastUpdated -ForegroundColor Gray
    
} catch { 
    Write-Host '❌ Connection failed!' -ForegroundColor Red
    Write-Host 'Error:' $_.Exception.Message -ForegroundColor Red
}"

echo.
echo Press any key to exit...
pause >nul

