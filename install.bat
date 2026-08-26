@echo off
rem ─────────────────────────────────────────────────────────────
rem  secretverify installer v1.1.0 — Windows (cmd / PowerShell)
rem  Pasang ke %USERPROFILE%\secretverify + daftar ke PATH user.
rem  Script butuh bash (Git Bash / WSL) saat dijalankan.
rem ─────────────────────────────────────────────────────────────
setlocal EnableDelayedExpansion

set "INSTALLER_VERSION=1.1.0"
set "REPO=alb-soul/Secretverify"
set "BRANCH=main"
rem Cache-buster: CDN raw.github max-age=300 -> query acak memaksa fetch baru.
set "URL=https://raw.githubusercontent.com/%REPO%/%BRANCH%/secretverify?nocache=%RANDOM%%RANDOM%"
set "DEST=%USERPROFILE%\secretverify"

echo [i] secretverify installer v%INSTALLER_VERSION%
echo [i] Downloading dari %URL%

where curl >nul 2>nul
if errorlevel 1 (
    echo [x] curl tidak ditemukan. Alternatif manual via PowerShell:
    echo     Invoke-WebRequest "%URL%" -OutFile "%DEST%\secretverify"
    goto :fail
)

if not exist "%DEST%" mkdir "%DEST%"
if errorlevel 1 goto :fail

curl -fsSL "%URL%" -o "%DEST%\secretverify"
if errorlevel 1 goto :fail

rem ── Validasi: file non-kosong & dimulai shebang bash ──
for %%F in ("%DEST%\secretverify") do set "FSIZE=%%~zF"
if %FSIZE% LSS 100000 (
    echo [x] File terlalu kecil (%FSIZE% byte) — kemungkinan halaman error.
    goto :fail
)
powershell -NoProfile -Command "$f=[IO.File]::ReadAllBytes('%DEST%\secretverify')[0..14]; $s=[Text.Encoding]::ASCII.GetString($f); if($s -notlike '#!/bin/bash*'){exit 1}"
if errorlevel 1 (
    echo [x] File bukan script bash yang valid.
    goto :fail
)

rem ── Daftarkan ke PATH user (jika belum) ──
set "PATHKEY=HKCU\Environment"
set "CURPATH="
for /f "skip=2 tokens=2,*" %%A in ('reg query "%PATHKEY%" /v Path 2^>nul') do set "CURPATH=%%B"

echo "%CURPATH%" | findstr /i /c:"%DEST%" >nul
if errorlevel 1 (
    if defined CURPATH (
        reg add "%PATHKEY%" /v Path /t REG_EXPAND_SZ /d "%CURPATH%;%DEST%" /f >nul
    ) else (
        reg add "%PATHKEY%" /v Path /t REG_EXPAND_SZ /d "%DEST%" /f >nul
    )
    echo [i] PATH user diperbarui. BUKA TERMINAL BARU agar berlaku.
)

echo.
echo [OK] Terpasang: %DEST%\secretverify
echo      Jalankan lewat Git Bash / WSL:
echo        secretverify          ^(menu 1-190^)
echo        secretverify 17       ^(one-shot Stripe^)
echo.
echo      Catatan: python3 dibutuhkan untuk validator MongoDB (#159).
echo      Uninstall: hapus folder %DEST% + entri PATH di sysdm.cpl
exit /b 0

:fail
echo [x] Instalasi gagal.
exit /b 1
