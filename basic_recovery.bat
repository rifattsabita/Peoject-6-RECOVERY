@echo off
title Basic Data Recovery ke SimulasiDrive_C

set "SRC=C:\SimulasiUAS\SimulasiDRive_D"
set "TGL=%date:~-4%%date:~-7,2%%date:~-10,2%"
set "JAM=%time:~0,2%%time:~3,2%%time:~6,2%"
set "JAM=%JAM: =0%"
set "DST=C:\SimulasiUAS\SimulasiDrive_C\Recovery_%TGL%_%JAM%"
set "LOG=%DST%\recovery_log.txt"

if not exist "%DST%" mkdir "%DST%"

echo Waktu mulai recovery: %date% %time% > "%LOG%"
xcopy "%SRC%\*" "%DST%\Hasil_Data\" /E /I /Y >> "%LOG%" 2>&1
echo Waktu selesai recovery: %date% %time% >> "%LOG%"

echo Selesai! Hasil disalin ke: %DST%
echo Log tersimpan di: %LOG%
pause