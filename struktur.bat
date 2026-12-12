@echo off
setlocal enabledelayedexpansion
title 1. Setup Struktur Folder

set "BASE=%USERPROFILE%\OneDrive\Desktop\UAS sistem operasi\SimulasiDRive_D"

echo [1/2] Menyiapkan folder %BASE%...
if not exist "%BASE%" mkdir "%BASE%"

echo [2/2] Membuat 10 folder dan subfolder A, B, C...
for /L %%i in (1,1,10) do (
    for %%s in (A B C) do (
        set "SUB=%BASE%\Folder_%%i\Sub_%%s"
        if not exist "!SUB!" mkdir "!SUB!"
        echo Isi simulasi Folder_%%i Sub_%%s > "!SUB!\catatan_%%i_%%s.txt"
    )
)

echo Selesai membuat struktur folder di SimulasiDRive_D.
pause