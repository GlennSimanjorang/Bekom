@echo off
title Hacker: Firewall Breach
cd /d "%~dp0"

echo Membuka game di browser...
start http://localhost:8080

where node >nul 2>nul
if %ERRORLEVEL% equ 0 (
    echo Menggunakan Node.js server...
    node server.js
    goto end
)

if exist "C:\Users\Asus\AppData\Local\Programs\Python\Python313\python.exe" (
    echo Menggunakan Python server...
    "C:\Users\Asus\AppData\Local\Programs\Python\Python313\python.exe" -m http.server 8080
    goto end
)

echo [ERROR] Node.js maupun Python tidak ditemukan.
pause

:end
