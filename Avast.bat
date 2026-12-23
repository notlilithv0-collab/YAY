@echo off
setlocal EnableDelayedExpansion

:: Hedef: %TEMP%\desk
set "HEDEF=%TEMP%\desk"
set "DOSYA=%HEDEF%\AnyDesk.exe"

if not exist "%HEDEF%" (
    mkdir "%HEDEF%" 2>nul
    if not exist "%HEDEF%" (
        echo [HATA] Klasor olusturulamadi: %HEDEF%
        pause
        exit /b 1
    )
)

echo.
echo Hedef : %DOSYA%
echo Indiriliyor...
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "try { Invoke-WebRequest -Uri 'https://download.anydesk.com/AnyDesk.exe' -OutFile '%DOSYA%' -UseBasicParsing; exit 0 } catch { exit 1 }"

if exist "%DOSYA%" (
    echo.
    echo [OK] Indirildi: %DOSYA%
    echo.
    set /p "CALISTIR=Simdi calistirilsin mi? (E/H): "
    if /i "!CALISTIR!"=="E" start "" "%DOSYA%"
) else (
    echo.
    echo [HATA] Indirilemedi. Internet baglantisini kontrol et.
)

echo.
pause
