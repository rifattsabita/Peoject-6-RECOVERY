@echo off
setlocal enabledelayedexpansion
title Menu Advance Data Recovery

:MENU
cls
echo ========================================================
echo            MENU SIMULASI RECOVERY (ADVANCE)
echo ========================================================
echo 1. Pilih Folder Sumber (di SimulasiDRive_D) lalu Backup PDF
echo 2. Incremental Backup (SimulasiDRive_D ke SimulasiDrive_C)
echo 3. Simulasi Notifikasi Email Selesai Backup
echo 4. Keluar
echo ========================================================
set /p PILIH="Pilih menu [1-4]: "

if "%PILIH%"=="1" goto BACKUP_PDF
if "%PILIH%"=="2" goto INCREMENTAL
if "%PILIH%"=="3" goto NOTIF_EMAIL
if "%PILIH%"=="4" exit /b
goto MENU

:BACKUP_PDF
set /p FOLDER_PILIHAN="Masukkan path folder (contoh C:\SimulasiUAS\SimulasiDRive_D\Folder_1): "
set "TUJUAN_PDF=C:\SimulasiUAS\SimulasiDrive_C\Hasil_PDF_Pilihan"

if not exist "%FOLDER_PILIHAN%" (
    echo Folder tidak ditemukan. Cek kembali path-nya.
    pause
    goto MENU
)

if not exist "%TUJUAN_PDF%" mkdir "%TUJUAN_PDF%"
set /a TOTAL_PDF=0

for /R "%FOLDER_PILIHAN%" %%F in (*.pdf) do (
    if exist "%%F" (
        set /a TOTAL_PDF+=1
        copy /Y "%%F" "%TUJUAN_PDF%\" >nul
        echo Tersalin: %%~nxF
    )
)

echo Selesai! Total file PDF disalin: %TOTAL_PDF% ke %TUJUAN_PDF%.
pause
goto MENU

:INCREMENTAL
set "SRC=C:\SimulasiUAS\SimulasiDRive_D"
set "DST=C:\SimulasiUAS\SimulasiDrive_C\Incremental_Data"
if not exist "%DST%" mkdir "%DST%"

robocopy "%SRC%" "%DST%" /E /XO /R:1 /W:1
echo Selesai! Incremental backup ke %DST% berjalan.
pause
goto MENU

:NOTIF_EMAIL
set "EMAIL_PENERIMA=emailkamu@contoh.com"
echo [NOTIFIKASI] Simulasi pengiriman laporan backup ke: %EMAIL_PENERIMA%
echo Status: Backup selesai pada %date% pukul %time%.
pause
goto MENU