@echo off
setlocal enabledelayedexpansion
title Modifikasi Backup ke SimulasiDrive_C

set "SRC=C:\SimulasiUAS\SimulasiDRive_D"
set "STAGING=C:\SimulasiUAS\SimulasiDrive_C\Staging_Backup"
set "ZIP_FILE=C:\SimulasiUAS\SimulasiDrive_C\Hasil_Backup.zip"
set "LOG_FILE=%STAGING%\log_detail.txt"
set /a JUMLAH=0

if exist "%STAGING%" rmdir /s /q "%STAGING%"
mkdir "%STAGING%"

echo Laporan Backup Terpilih (%date% %time%) > "%LOG_FILE%"
echo -------------------------------------------- >> "%LOG_FILE%"

for /R "%SRC%" %%F in (*.pdf *.txt) do (
    if exist "%%F" (
        set /a JUMLAH+=1
        set "LOKASI_REL=%%F"
        set "LOKASI_REL=!LOKASI_REL:%SRC%\=!"
        for %%P in ("%STAGING%\!LOKASI_REL!") do (
            if not exist "%%~dpP" mkdir "%%~dpP"
            copy /Y "%%F" "%%~dpP" >nul
        )
        echo [!JUMLAH!] !LOKASI_REL! ^| Ukuran: %%~zF bytes >> "%LOG_FILE%"
        echo Menyalin [!JUMLAH!]: !LOKASI_REL!
    )
)

echo -------------------------------------------- >> "%LOG_FILE%"
echo Total file berhasil disalin: %JUMLAH% >> "%LOG_FILE%"

powershell -NoProfile -Command "Compress-Archive -Path '%STAGING%\*' -DestinationPath '%ZIP_FILE%' -Force"

if exist "%ZIP_FILE%" (
    echo Selesai! File ZIP tersimpan di: %ZIP_FILE%
) else (
    echo Gagal membuat file kompresi ZIP.
)
pause