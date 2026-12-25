@echo off
chcp 65001 >nul
title Zapret 2.0.0 - auto install
setlocal

set "TOTAL=8"
set "VER=2.0.0"
set "ZAPRET_ROOT=C:\zapret_auto"
set "APP_DIR=%ZAPRET_ROOT%\zapret-discord-youtube-%VER%"
set "ZIP_NAME=zapret-discord-youtube-%VER%.zip"
set "ZIP_URL=https://github.com/Flowseal/zapret-discord-youtube/releases/download/%VER%/%ZIP_NAME%"
set "ZIP_SHA256=d684dd566ff286a4c4fc5615e06455058859f01e98142e2853468a9509ac3d70"
set "ZIP_FILE=%ZAPRET_ROOT%\%ZIP_NAME%"
set "DL_DIR=%USERPROFILE%\Downloads"
set "FASTTEST_B64=JABQAHIAbwBnAHIAZQBzAHMAUAByAGUAZgBlAHIAZQBuAGMAZQA9ACcAUwBpAGwAZQBuAHQAbAB5AEMAbwBuAHQAaQBuAHUAZQAnAAoAJABFAHIAcgBvAHIAQQBjAHQAaQBvAG4AUAByAGUAZgBlAHIAZQBuAGMAZQA9ACcAUwBpAGwAZQBuAHQAbAB5AEMAbwBuAHQAaQBuAHUAZQAnAAoAJABkAD0AJABlAG4AdgA6AEEAUABQAF8ARABJAFIAOwAkAHIAZAA9AEoAbwBpAG4ALQBQAGEAdABoACAAJABkACAAJwB1AHQAaQBsAHMAXAB0AGUAcwB0ACAAcgBlAHMAdQBsAHQAcwAnADsATgBlAHcALQBJAHQAZQBtACAALQBJAHQAZQBtAFQAeQBwAGUAIABEAGkAcgBlAGMAdABvAHIAeQAgAC0AUABhAHQAaAAgACQAcgBkACAALQBGAG8AcgBjAGUAfABPAHUAdAAtAE4AdQBsAGwACgAkAHQAZwA9AEAAKAAnAGgAdAB0AHAAcwA6AC8ALwB3AHcAdwAuAHkAbwB1AHQAdQBiAGUALgBjAG8AbQAnACwAJwBoAHQAdABwAHMAOgAvAC8AZABpAHMAYwBvAHIAZAAuAGMAbwBtACcALAAnAGgAdAB0AHAAcwA6AC8ALwByAGUAZABpAHIAZQBjAHQAbwByAC4AZwBvAG8AZwBsAGUAdgBpAGQAZQBvAC4AYwBvAG0AJwAsACcAaAB0AHQAcABzADoALwAvAGcAYQB0AGUAdwBhAHkALgBkAGkAcwBjAG8AcgBkAC4AZwBnACcAKQAKAGkAZgAoACQAZQBuAHYAOgBaAEEAUABSAEUAVABfAFQARQBTAFQAXwBUAEEAUgBHAEUAVABTACkAewAkAHQAZwA9AEAAKAAkAGUAbgB2ADoAWgBBAFAAUgBFAFQAXwBUAEUAUwBUAF8AVABBAFIARwBFAFQAUwAgAC0AcwBwAGwAaQB0ACAAJwBcAHMAKwAnACkAfQAKACQAdAA9AEoAbwBpAG4ALQBQAGEAdABoACAAJABlAG4AdgA6AFQARQBNAFAAIAAoAFsAZwB1AGkAZABdADoAOgBOAGUAdwBHAHUAaQBkACgAKQAuAFQAbwBTAHQAcgBpAG4AZwAoACcATgAnACkAKQA7AE4AZQB3AC0ASQB0AGUAbQAgAC0ASQB0AGUAbQBUAHkAcABlACAARABpAHIAZQBjAHQAbwByAHkAIAAtAFAAYQB0AGgAIAAkAHQAIAAtAEYAbwByAGMAZQB8AE8AdQB0AC0ATgB1AGwAbAAKACQAYgBzAD0AQAAoAEcAZQB0AC0AQwBoAGkAbABkAEkAdABlAG0AIAAtAEwAaQB0AGUAcgBhAGwAUABhAHQAaAAgACQAZAAgAC0ARgBpAGwAdABlAHIAIAAqAC4AYgBhAHQAfABXAGgAZQByAGUALQBPAGIAagBlAGMAdAB7ACQAXwAuAE4AYQBtAGUAIAAtAG4AbwB0AGwAaQBrAGUAIAAnAHMAZQByAHYAaQBjAGUAKgAnAH0AfABTAG8AcgB0AC0ATwBiAGoAZQBjAHQAewBbAFIAZQBnAGUAeABdADoAOgBSAGUAcABsAGEAYwBlACgAJABfAC4ATgBhAG0AZQAsACcAKABcAGQAKwApACcALAB7ACQAYQByAGcAcwBbADAAXQAuAFYAYQBsAHUAZQAuAFAAYQBkAEwAZQBmAHQAKAA4ACwAJwAwACcAKQB9ACkAfQApAAoAJABuAD0AJABiAHMALgBDAG8AdQBuAHQAOwAkAG8APQBOAGUAdwAtAE8AYgBqAGUAYwB0ACAAUwB5AHMAdABlAG0ALgBDAG8AbABsAGUAYwB0AGkAbwBuAHMALgBHAGUAbgBlAHIAaQBjAC4ATABpAHMAdABbAHMAdAByAGkAbgBnAF0AOwAkAGIAZQBzAHQAPQAkAG4AdQBsAGwAOwAkAGIAbwA9AC0AMQAKAFcAcgBpAHQAZQAtAEgAbwBzAHQAIAAoACIAWwAqAF0AIAAiBDUEQQRCBCAAQQRCBEAEMARCBDUEMwQ4BDkEOgAgAHsAMAB9ACAAQQRCBEAEMARCBDUEMwQ4BDkEIAB4ACAAewAxAH0AIABGBDUEOwQ4BCAAPwQwBEAEMAQ7BDsENQQ7BEwEPQQ+BCIAIAAtAGYAIAAkAG4ALAAkAHQAZwAuAEMAbwB1AG4AdAApAAoAJABpAD0AMAAKAGYAbwByAGUAYQBjAGgAKAAkAGIAIABpAG4AIAAkAGIAcwApAHsACgAgACQAaQArACsACgAgAEcAZQB0AC0AUAByAG8AYwBlAHMAcwAgAC0ATgBhAG0AZQAgAHcAaQBuAHcAcwAsAHcAaQBuAHcAcwAyAHwAUwB0AG8AcAAtAFAAcgBvAGMAZQBzAHMAIAAtAEYAbwByAGMAZQAKACAAJABwAD0AUwB0AGEAcgB0AC0AUAByAG8AYwBlAHMAcwAgAGMAbQBkAC4AZQB4AGUAIAAtAEEAcgBnAHUAbQBlAG4AdABMAGkAcwB0ACAAKAAnAC8AYwAgACIAJwArACQAYgAuAEYAdQBsAGwATgBhAG0AZQArACcAIgAnACkAIAAtAFcAbwByAGsAaQBuAGcARABpAHIAZQBjAHQAbwByAHkAIAAkAGQAIAAtAFcAaQBuAGQAbwB3AFMAdAB5AGwAZQAgAEgAaQBkAGQAZQBuACAALQBQAGEAcwBzAFQAaAByAHUACgAgACQAcwA9AFsARABpAGEAZwBuAG8AcwB0AGkAYwBzAC4AUwB0AG8AcAB3AGEAdABjAGgAXQA6ADoAUwB0AGEAcgB0AE4AZQB3ACgAKQA7ACQAcgA9ACQAZgBhAGwAcwBlAAoAIAB3AGgAaQBsAGUAKAAkAHMALgBFAGwAYQBwAHMAZQBkAE0AaQBsAGwAaQBzAGUAYwBvAG4AZABzACAALQBsAHQAIAAzADAAMAAwACkAewBpAGYAKABHAGUAdAAtAFAAcgBvAGMAZQBzAHMAIAAtAE4AYQBtAGUAIAB3AGkAbgB3AHMAMgApAHsAJAByAD0AJAB0AHIAdQBlADsAYgByAGUAYQBrAH0AOwBTAHQAYQByAHQALQBTAGwAZQBlAHAAIAAtAE0AaQBsAGwAaQBzAGUAYwBvAG4AZABzACAANQAwAH0ACgAgACQAbwBrAD0AMAA7ACQAZQByAD0AMAA7ACQAYwA9AEAAKAApAAoAIABpAGYAKAAkAHIAKQB7AAoAIAAgAFMAdABhAHIAdAAtAFMAbABlAGUAcAAgAC0ATQBpAGwAbABpAHMAZQBjAG8AbgBkAHMAIAA0ADAAMAA7ACQAZgBzAD0AQAAoACkAOwAkAGoAPQAwAAoAIAAgAGYAbwByAGUAYQBjAGgAKAAkAHgAIABpAG4AIAAkAHQAZwApAHsAJABqACsAKwA7ACQAZgA9ACIAJAB0AFwAJABpAC0AJABqACIAOwAkAGYAcwArAD0ALAAkAGYAOwBTAHQAYQByAHQALQBQAHIAbwBjAGUAcwBzACAAYwB1AHIAbAAuAGUAeABlACAALQBBAHIAZwB1AG0AZQBuAHQATABpAHMAdAAgAEAAKAAnAC0AcQAnACwAJwAtAC0AbgBvAHAAcgBvAHgAeQAnACwAJwAqACcALAAnAC0ASQAnACwAJwAtAHMAJwAsACcALQBtACcALAAnADYAJwAsACcALQAtAGMAbwBuAG4AZQBjAHQALQB0AGkAbQBlAG8AdQB0ACcALAAnADMAJwAsACcALQBvACcALAAnAE4AVQBMACcALAAnAC0AdwAnACwAJwAlAHsAaAB0AHQAcABfAGMAbwBkAGUAfQAnACwAJAB4ACkAIAAtAFIAZQBkAGkAcgBlAGMAdABTAHQAYQBuAGQAYQByAGQATwB1AHQAcAB1AHQAIAAkAGYAIAAtAFIAZQBkAGkAcgBlAGMAdABTAHQAYQBuAGQAYQByAGQARQByAHIAbwByACAAKAAkAGYAKwAnAGUAJwApACAALQBXAGkAbgBkAG8AdwBTAHQAeQBsAGUAIABIAGkAZABkAGUAbgB8AE8AdQB0AC0ATgB1AGwAbAB9AAoAIAAgACQAdwA9AFsARABpAGEAZwBuAG8AcwB0AGkAYwBzAC4AUwB0AG8AcAB3AGEAdABjAGgAXQA6ADoAUwB0AGEAcgB0AE4AZQB3ACgAKQAKACAAIAB3AGgAaQBsAGUAKAAkAHcALgBFAGwAYQBwAHMAZQBkAE0AaQBsAGwAaQBzAGUAYwBvAG4AZABzACAALQBsAHQAIAA2ADAAMAAwACkAewAkAGQAbgA9ACQAdAByAHUAZQA7AGYAbwByAGUAYQBjAGgAKAAkAGYAIABpAG4AIAAkAGYAcwApAHsAaQBmACgALQBuAG8AdAAoAFQAZQBzAHQALQBQAGEAdABoACAAJABmACkAKQB7ACQAZABuAD0AJABmAGEAbABzAGUAfQB9ADsAaQBmACgAJABkAG4AKQB7AGIAcgBlAGEAawB9ADsAUwB0AGEAcgB0AC0AUwBsAGUAZQBwACAALQBNAGkAbABsAGkAcwBlAGMAbwBuAGQAcwAgADUAMAB9AAoAIAAgAFMAdABhAHIAdAAtAFMAbABlAGUAcAAgAC0ATQBpAGwAbABpAHMAZQBjAG8AbgBkAHMAIAAyADAAMAAKACAAIABmAG8AcgBlAGEAYwBoACgAJABmACAAaQBuACAAJABmAHMAKQB7ACQAawA9ACcAJwA7AGkAZgAoAFQAZQBzAHQALQBQAGEAdABoACAAJABmACkAewAkAGsAPQAoACgARwBlAHQALQBDAG8AbgB0AGUAbgB0ACAAJABmACAALQBSAGEAdwApAC0AcgBlAHAAbABhAGMAZQAgACcAXABzACcALAAnACcAKQB9ADsAaQBmACgAJABrACAALQBtAGEAdABjAGgAIAAnAF4AWwAyAC0ANQBdAFwAZABcAGQAJAAnACkAewAkAG8AawArACsAfQBlAGwAcwBlAHsAJABlAHIAKwArAH0AOwAkAGMAKwA9ACQAawB9AAoAIAB9AGUAbABzAGUAewAkAGUAcgA9ACQAdABnAC4AQwBvAHUAbgB0ADsAJABjAD0AQAAoACcAcwB0AGEAcgB0AC0AZgBhAGkAbAAnACkAfQAKACAARwBlAHQALQBQAHIAbwBjAGUAcwBzACAALQBOAGEAbQBlACAAdwBpAG4AdwBzACwAdwBpAG4AdwBzADIAfABTAHQAbwBwAC0AUAByAG8AYwBlAHMAcwAgAC0ARgBvAHIAYwBlAAoAIABpAGYAKAAkAHAAIAAtAGEAbgBkACAALQBuAG8AdAAgACQAcAAuAEgAYQBzAEUAeABpAHQAZQBkACkAewBTAHQAbwBwAC0AUAByAG8AYwBlAHMAcwAgAC0ASQBkACAAJABwAC4ASQBkACAALQBGAG8AcgBjAGUAfQAKACQAcgBtAD0AMwAwADAAMAAtACQAcwAuAEUAbABhAHAAcwBlAGQATQBpAGwAbABpAHMAZQBjAG8AbgBkAHMAOwBpAGYAKAAkAHIAbQAgAC0AZwB0ACAAMAApAHsAUwB0AGEAcgB0AC0AUwBsAGUAZQBwACAALQBNAGkAbABsAGkAcwBlAGMAbwBuAGQAcwAgACQAcgBtAH0ACgAgACQAbwAuAEEAZABkACgAKAAnAHsAMAB9ACAAOgAgAEgAVABUAFAAIABPAEsAOgAgAHsAMQB9ACwAIABFAFIAUgA6ACAAewAyAH0ALAAgAFUATgBTAFUAUAA6ACAAMAAsACAAUABpAG4AZwAgAE8ASwA6ACAAMAAsACAARgBhAGkAbAA6ACAAMAAnACAALQBmACAAJABiAC4ATgBhAG0AZQAsACQAbwBrACwAJABlAHIAKQApAAoAIABXAHIAaQB0AGUALQBIAG8AcwB0ACAAKAAnAFsAewAwACwAMgB9AC8AewAxAH0AXQAgAHsAMgAsAC0AMwAyAH0AIABPAEsAIAB7ADMAfQAvAHsANAB9ACAAWwB7ADUAfQBdACAAewA2ADoATgAxAH0AcwAnACAALQBmACAAJABpACwAJABuACwAJABiAC4ATgBhAG0AZQAsACQAbwBrACwAJAB0AGcALgBDAG8AdQBuAHQALAAoACQAYwAgAC0AagBvAGkAbgAgACcAIAAnACkALAAoACQAcwAuAEUAbABhAHAAcwBlAGQATQBpAGwAbABpAHMAZQBjAG8AbgBkAHMALwAxADAAMAAwACkAKQAKACAAaQBmACgAJABvAGsAIAAtAGcAdAAgACQAYgBvACAALQBvAHIAIAAoACQAbwBrACAALQBlAHEAIAAkAGIAbwAgAC0AYQBuAGQAIAAkAGIAZQBzAHQAIAAtAGEAbgBkACAAJABiAGUAcwB0ACAALQBtAGEAdABjAGgAIAAnAEUAWABQACcAIAAtAGEAbgBkACAAJABiAC4ATgBhAG0AZQAgAC0AbgBvAHQAbQBhAHQAYwBoACAAJwBFAFgAUAAnACkAKQB7ACQAYgBvAD0AJABvAGsAOwAkAGIAZQBzAHQAPQAkAGIALgBOAGEAbQBlAH0ACgB9AAoAJAByAGYAPQBKAG8AaQBuAC0AUABhAHQAaAAgACQAcgBkACAAKAAnAHQAZQBzAHQAXwByAGUAcwB1AGwAdABzAF8AZgBhAHMAdABfAHsAMAB9AC4AdAB4AHQAJwAgAC0AZgAgACgARwBlAHQALQBEAGEAdABlACAALQBGAG8AcgBtAGEAdAAgACcAeQB5AHkAeQAtAE0ATQAtAGQAZABfAEgASAAtAG0AbQAtAHMAcwAnACkAKQAKACQAbwAuAEEAZABkACgAJwBCAGUAcwB0ACAAcwB0AHIAYQB0AGUAZwB5ADoAIAAnACsAJABiAGUAcwB0ACkACgAkAG8AfABTAGUAdAAtAEMAbwBuAHQAZQBuAHQAIAAtAEwAaQB0AGUAcgBhAGwAUABhAHQAaAAgACQAcgBmACAALQBFAG4AYwBvAGQAaQBuAGcAIABVAFQARgA4AAoAUgBlAG0AbwB2AGUALQBJAHQAZQBtACAAJAB0ACAALQBSAGUAYwB1AHIAcwBlACAALQBGAG8AcgBjAGUACgBXAHIAaQB0AGUALQBIAG8AcwB0ACAAJwAnAAoAVwByAGkAdABlAC0ASABvAHMAdAAgACgAJwBbACsAXQAgABsEQwRHBEgEMARPBCAAQQRCBEAEMARCBDUEMwQ4BE8EOgAgAHsAMAB9ACAAKABPAEsAIAB7ADEAfQAvAHsAMgB9ACkAJwAgAC0AZgAgACQAYgBlAHMAdAAsACQAYgBvACwAJAB0AGcALgBDAG8AdQBuAHQAKQAgAC0ARgBvAHIAZQBnAHIAbwB1AG4AZABDAG8AbABvAHIAIABHAHIAZQBlAG4ACgBXAHIAaQB0AGUALQBIAG8AcwB0ACAAKAAnAFsAKwBdACAAHgRCBEcEUQRCBDoAIAAnACsAJAByAGYAKQAKAA=="

rem ================= ШАГ 1 =================
call :step 1 "Проверка прав администратора и окружения"
net session >nul 2>&1
if errorlevel 1 (
    echo [*] Нужны права администратора - запрашиваю UAC...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)
echo [+] Права администратора: есть.
where curl.exe >nul 2>&1
if errorlevel 1 goto fail_curl
where powershell.exe >nul 2>&1
if errorlevel 1 goto fail_ps
echo [+] curl.exe и powershell.exe на месте.

rem ================= ШАГ 2 =================
call :step 2 "Подготовка папки %ZAPRET_ROOT%"
if not exist "%ZAPRET_ROOT%" mkdir "%ZAPRET_ROOT%"
if not exist "%ZAPRET_ROOT%" (
    echo [X] Не удалось создать папку %ZAPRET_ROOT%.
    goto die
)
echo [+] Папка: %ZAPRET_ROOT%

rem ================= ШАГ 3 =================
call :step 3 "Загрузка zapret %VER% (GitHub: Flowseal/zapret-discord-youtube)"
if exist "%ZIP_FILE%" (
    certutil -hashfile "%ZIP_FILE%" SHA256 | findstr /i /c:"%ZIP_SHA256%" >nul
    if errorlevel 1 (
        echo [*] Старый архив не совпал по SHA256 - качаю заново...
        del /f /q "%ZIP_FILE%"
    ) else (
        echo [+] Архив уже скачан ранее, SHA256 совпадает - не качаю заново.
    )
)
if exist "%ZIP_FILE%" goto zip_ready
echo [*] Качаю %ZIP_NAME% ...
curl.exe -L --fail --retry 3 --retry-delay 2 -sS -o "%ZIP_FILE%" "%ZIP_URL%"
if not exist "%ZIP_FILE%" goto fail_download
certutil -hashfile "%ZIP_FILE%" SHA256 | findstr /i /c:"%ZIP_SHA256%" >nul
if errorlevel 1 goto fail_hash
:zip_ready
for %%A in ("%ZIP_FILE%") do echo [+] Архив на месте, SHA256 совпал: %ZIP_FILE% (%%~zA байт)

rem ================= ШАГ 4 =================
call :step 4 "Проверка: нет ли уже запущенного zapret (службы и процессы)"
set "OLD_FOUND=0"
for /f "tokens=2 delims=:" %%A in ('sc query state^= all ^| findstr /I /C:"SERVICE_NAME: zapret" /C:"SERVICE_NAME: winws"') do (
    for /f "tokens=1" %%B in ("%%A") do (
        echo [!] Найдена служба запрета: %%B - останавливаю и удаляю...
        net stop "%%B" /y >nul 2>&1
        sc delete "%%B" >nul 2>&1
        set "OLD_FOUND=1"
    )
)
set "PROC_FOUND=0"
tasklist /FI "IMAGENAME eq winws2.exe" | find /i "winws2.exe" >nul
if not errorlevel 1 set "PROC_FOUND=1"
tasklist /FI "IMAGENAME eq winws.exe" | find /i "winws.exe" >nul
if not errorlevel 1 set "PROC_FOUND=1"
if "%PROC_FOUND%"=="1" (
    echo [!] Найдены висящие процессы winws/winws2 - завершаю...
    taskkill /IM winws2.exe /F /T >nul 2>&1
    taskkill /IM winws.exe /F /T >nul 2>&1
    echo [+] Процессы winws/winws2 завершены.
)
set "WD_ACTIVE="
sc query WinDivert | findstr /I "RUNNING STOP_PENDING" >nul
if not errorlevel 1 (
    set "WD_ACTIVE=1"
    echo [!] Служба WinDivert активна при остановленном zapret - останавливаю и удаляю...
    net stop WinDivert /y >nul 2>&1
    sc delete WinDivert >nul 2>&1
)
if "%OLD_FOUND%"=="1" (
    ping -n 3 127.0.0.1 >nul
    echo [+] Старый zapret остановлен и удалён.
)
if "%OLD_FOUND%"=="0" if "%PROC_FOUND%"=="0" if not defined WD_ACTIVE echo [+] Запущенных служб/процессов zapret не найдено.
set "CONFLICTS="
sc query | findstr /I "Killer" >nul
if not errorlevel 1 set "CONFLICTS=%CONFLICTS% Killer"
sc query | findstr /I "Intel" | findstr /I "Connectivity" | findstr /I "Network" >nul
if not errorlevel 1 set "CONFLICTS=%CONFLICTS% Intel-Connectivity"
sc query | findstr /I "SmartByte" >nul
if not errorlevel 1 set "CONFLICTS=%CONFLICTS% SmartByte"
sc query | findstr /I "TracSrvWrapper" >nul
if not errorlevel 1 set "CONFLICTS=%CONFLICTS% CheckPoint"
sc query | findstr /I "EPWD" >nul
if not errorlevel 1 set "CONFLICTS=%CONFLICTS% CheckPoint"
tasklist /FI "IMAGENAME eq AdguardSvc.exe" | find /I "AdguardSvc.exe" >nul
if not errorlevel 1 set "CONFLICTS=%CONFLICTS% Adguard"
if defined CONFLICTS (
    echo [!] Конфликтующие службы/процессы: %CONFLICTS%
    echo     Установке это не мешает, но если обход не заработает - отключи их.
) else (
    echo [+] Конфликтующих служб Killer/Intel/SmartByte/CheckPoint/Adguard не видно.
)

rem ================= ШАГ 5 =================
call :step 5 "Распаковка в %ZAPRET_ROOT% и чистка мусора (архива)"
if not exist "%APP_DIR%\service.bat" (
    echo [*] Распаковываю %ZIP_NAME% в %ZAPRET_ROOT%...
    powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference='Stop'; Expand-Archive -LiteralPath $env:ZIP_FILE -DestinationPath $env:ZAPRET_ROOT -Force; if (Test-Path -LiteralPath $env:APP_DIR) { Get-ChildItem -LiteralPath $env:APP_DIR -Recurse -File | Unblock-File }"
    if errorlevel 1 goto fail_extract
) else (
    echo [+] Папка уже распакована ранее: %APP_DIR%
)
if not exist "%APP_DIR%\service.bat" goto fail_extract
if not exist "%APP_DIR%\utils\test zapret.ps1" goto fail_extract
echo [+] Файлы zapret на месте: %APP_DIR%

if exist "%ZIP_FILE%" del /f /q "%ZIP_FILE%"
if exist "%ZIP_FILE%" (
    echo [!] Не смог удалить архив %ZIP_FILE% - удали вручную.
) else (
    echo [+] Архив %ZIP_NAME% удалён из %ZAPRET_ROOT%.
)
if exist "%DL_DIR%\%ZIP_NAME%" (
    del /f /q "%DL_DIR%\%ZIP_NAME%"
    if exist "%DL_DIR%\%ZIP_NAME%" (
        echo [!] Старый архив в Загрузках удалить не удалось: %DL_DIR%\%ZIP_NAME%
    ) else (
        echo [+] Старый архив из Загрузок удалён.
    )
)

rem ================= ШАГ 6 =================
call :step 6 "Тест стратегий (параллельные проверки, ~3 сек на стратегию)"
echo [*] Проверяю каждую стратегию по 4 целям: youtube.com, discord.com, redirector.googlevideo.com, gateway.discord.gg
echo     Штатный test zapret.ps1 не используется (он слишком медленный).
del /f /q "%APP_DIR%\utils\_auto_test_in.txt" >nul 2>&1
if exist "%APP_DIR%\utils\test results\test_results_*.txt" del /f /q "%APP_DIR%\utils\test results\test_results_*.txt" >nul 2>&1
powershell -NoProfile -ExecutionPolicy Bypass -EncodedCommand %FASTTEST_B64%
echo.
echo [*] Тесты закончены, выбираю лучшую стратегию...

rem ================= ШАГ 7 =================
call :step 7 "Выбор лучшей стратегии по результатам теста"
set "CHOOSE_PS=$d=$env:APP_DIR; $f=Get-ChildItem -LiteralPath (Join-Path $d 'utils\test results') -Filter 'test_results_*.txt' -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 1; if(-not $f){ exit 2 }; $lines=Get-Content -LiteralPath $f.FullName -Encoding UTF8; $list=@(); foreach($l in $lines){ $m=[regex]::Match($l,'^(?<n>.+?)\s+:\s+HTTP OK:\s+(?<ok>\d+),\s+ERR:\s+(?<e>\d+),\s+UNSUP:\s+(?<u>\d+),\s+Ping OK:\s+(?<p>\d+),\s+Fail:\s+(?<pf>\d+)\s*$'); if($m.Success){ $list+=[pscustomobject]@{Name=$m.Groups['n'].Value; Ok=[int]$m.Groups['ok'].Value; Err=[int]$m.Groups['e'].Value; Uns=[int]$m.Groups['u'].Value; Ping=[int]$m.Groups['p'].Value; PFail=[int]$m.Groups['pf'].Value; Order=$list.Count} } }; $best=$null; if($list.Count -gt 0){ $best=$list | Sort-Object @{Expression={ if($_.Ok -gt 0 -and $_.Err -eq 0 -and $_.Uns -eq 0 -and $_.PFail -eq 0){0}elseif($_.Ok -gt 0 -and $_.Err -eq 0 -and $_.PFail -eq 0){1}else{2} }}, @{Expression={$_.Ok};Descending=$true}, @{Expression={$_.Err+$_.Uns+$_.PFail};Descending=$false}, @{Expression={$_.Ping};Descending=$true}, @{Expression={ if($_.Name -match 'EXP'){1}else{0} };Descending=$false}, @{Expression={$_.Order};Descending=$false} | Select-Object -First 1 } else { $b=@($lines | Where-Object { $_ -match '^Best strategy:\s*(.+\.bat)\s*$' }); if($b.Count -gt 0){ $n=($b[-1] -replace '^Best strategy:\s*','').Trim(); $best=[pscustomobject]@{Name=$n; Ok=0; Err=0; Uns=0; Ping=0; PFail=0} } }; if(-not $best){ exit 3 }; $names=@(Get-ChildItem -LiteralPath $d -Filter '*.bat' | Where-Object { $_.Name -notlike 'service*' } | Sort-Object { [Regex]::Replace($_.Name,'(\d+)', { $args[0].Value.PadLeft(8,'0') }) } | ForEach-Object { $_.Name }); $idx=[array]::IndexOf($names,$best.Name)+1; if($idx -lt 1){ exit 4 }; @($best.Name,$idx,$best.Ok,$best.Err,$best.Uns,$best.Ping,$best.PFail) -join '|' | Set-Content -LiteralPath (Join-Path $d 'utils\_choice.txt') -Encoding ASCII; exit 0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "%CHOOSE_PS%"
if errorlevel 1 goto fail_choose

set "STRATEGY="
set "IDX="
for /f "usebackq tokens=1-7 delims=|" %%A in ("%APP_DIR%\utils\_choice.txt") do (
    set "STRATEGY=%%A"
    set "IDX=%%B"
    set "S_OK=%%C"
    set "S_ERR=%%D"
    set "S_UNS=%%E"
    set "S_PING=%%F"
    set "S_PFAIL=%%G"
)
del /f /q "%APP_DIR%\utils\_choice.txt" >nul 2>&1
if not defined IDX goto fail_choose
echo [+] Лучшая стратегия: %STRATEGY%
echo     HTTP OK: %S_OK%, ERR: %S_ERR%, UNSUP: %S_UNS%, Ping OK: %S_PING%, Ping Fail: %S_PFAIL%
if "%S_OK%"=="0" goto fail_noinet

rem ================= ШАГ 8 =================
call :step 8 "Установка службы zapret в автозапуск и проверка"
taskkill /IM winws2.exe /F /T >nul 2>&1
taskkill /IM winws.exe /F /T >nul 2>&1

echo [*] Ставлю стратегию "%STRATEGY%" в автозапуск (служба zapret)...
setlocal EnableDelayedExpansion
cd /d "%APP_DIR%"

rem Game filter и YouTube WS - значения как их считает service.bat
set "GameFilter=12"
set "GameFilterTCP=12"
set "GameFilterUDP=12"
call "%APP_DIR%\service.bat" load_game_filter
chcp 65001 >nul

set "YoutubeWSMode=disabled"
if exist "%APP_DIR%\utils\youtube_ws.enabled" for /f "usebackq tokens=1,2 delims==" %%A in ("%APP_DIR%\utils\youtube_ws.enabled") do if /i "%%A"=="mode" set "YoutubeWSMode=%%B"
if not exist "%APP_DIR%\utils\youtube_ws.enabled" set "YoutubeWSMode=ws-disorder"
set "WS_ACT="
set "WS_EXTRA="
set "YoutubeWSOptions="
set "YoutubeWSProfile="
if /i "%YoutubeWSMode%"=="ws-fake" set "WS_ACT=--lua-desync=fake:blob=gz:tcp_seq=-10000:tcp_ack=-66000:ip_id=zero:repeats=5 --lua-desync=multidisorder:pos=1,midsld:ip_id=zero"
if /i "%YoutubeWSMode%"=="ws-fake" set "WS_EXTRA=--blob=gz:0x00000000"
if /i "%YoutubeWSMode%"=="ws-disorder" set "WS_ACT=--lua-desync=multidisorder:pos=1,midsld-1:ip_id=zero"
if /i "%YoutubeWSMode%"=="ws-disorder2" set "WS_ACT=--lua-desync=multidisorder:pos=1,sld+2,midsld+2,endhost-3:ip_id=zero"
if /i "%YoutubeWSMode%"=="ws-fake" goto ws_build
if /i "%YoutubeWSMode%"=="ws-disorder" goto ws_build
if /i "%YoutubeWSMode%"=="ws-disorder2" goto ws_build
goto ws_ready
:ws_build
set "YoutubeWSOptions=--wf-tcp-empty=1 --ipcache-hostname=1 --lua-init=@"..\lua\wssize-compensate.lua" --lua-init=@"..\lua\wssize-retry.lua""
if defined WS_EXTRA set "YoutubeWSOptions=%YoutubeWSOptions% %WS_EXTRA%"
set "YoutubeWSProfile=--name=GooglevideoWS --filter-tcp=443 --hostlist-domains=googlevideo.com --payload=all --in-range=-s1 --lua-desync=wssize_first_retry --lua-desync=wssize_compensate --in-range=x --lua-desync=wssize:wsize=1:scale=1 --payload=tls_client_hello %WS_ACT% --new"
:ws_ready

rem Собираю командную строку winws2 из выбранной стратегии (парсер как в service.bat)
set "BIN_PATH=%APP_DIR%\bin\"
set "selectedFile=%APP_DIR%\%STRATEGY%"
set "args=--chdir"
set "capture=0"
set QUOTE="
for /f "usebackq tokens=*" %%a in ("!selectedFile!") do (
    set "line=%%a"
    if !capture!==0 if /i "!line:~0,6!"=="start " (
        set "tail=!line:*winws2.exe"=!"
        if not "!tail!"=="!line!" (
            set "line=!tail!"
            set "capture=1"
        )
    )
    if !capture!==1 (
        if "!line:~-1!"=="^" (
            set "line=!line:~0,-1!"
        ) else (
            set "capture=2"
        )
        if "!line:~0,1!"==" " set "line=!line:~1!"
        if "!line:~-1!"==" " set "line=!line:~0,-1!"
        set "line=!line:%%BIN%%=.\!"
        set "line=!line:%%LISTS%%=..\lists\!"
        set "line=!line:%%LUA%%=..\lua\!"
        set "line=!line:%%GameFilter%%=%GameFilter%!"
        set "line=!line:%%GameFilterTCP%%=%GameFilterTCP%!"
        set "line=!line:%%GameFilterUDP%%=%GameFilterUDP%!"
        set "line=!line:%%YoutubeWSOptions%%=%YoutubeWSOptions%!"
        set "line=!line:%%YoutubeWSProfile%%=%YoutubeWSProfile%!"
        set "args=!args! !line!"
    )
)
if not !capture!==2 goto fail_install
set "ARGS=!args:%QUOTE%=\%QUOTE%!"

net stop zapret >nul 2>&1
sc delete zapret >nul 2>&1
sc create zapret binPath= "\"!BIN_PATH!winws2.exe\" !ARGS!" DisplayName= "zapret" start= auto
if errorlevel 1 goto fail_install
sc description zapret "Zapret DPI bypass software" >nul 2>&1
sc start zapret >nul 2>&1
reg add "HKLM\System\CurrentControlSet\Services\zapret" /v zapret-discord-youtube /t REG_SZ /d "!STRATEGY:.bat=!" /f >nul 2>&1
endlocal

set "RUNOK="
for /l %%T in (1,1,10) do (
    if not defined RUNOK (
        ping -n 2 127.0.0.1 >nul
        sc query zapret | findstr /i "RUNNING" >nul && set "RUNOK=1"
    )
)
if not defined RUNOK goto fail_install
tasklist /FI "IMAGENAME eq winws2.exe" | find /i "winws2.exe" >nul
if errorlevel 1 goto fail_install
echo [+] Служба "zapret" установлена и запущена (стартует с Windows).
sc qc zapret | findstr /i "AUTO_START" >nul
if errorlevel 1 (
    echo [!] Служба запущена, но автозапуск не подтверждён - проверь вручную: sc qc zapret
) else (
    echo [+] Автозапуск при старте Windows: включён - AUTO_START.
)

echo.
echo ============================================================
echo   ГОТОВО
echo ============================================================
echo   Стратегия  : %STRATEGY%
echo   Служба     : zapret - запущена, автозапуск
echo   Папка      : %APP_DIR%
echo   Управление : "%APP_DIR%\service.bat" (сменить стратегию / снять службу)
echo.
echo [*] Проверка доступа через обход:
curl.exe -s -o nul --noproxy "*" --max-time 10 -w "    youtube.com -> HTTP %%{http_code}\n" https://www.youtube.com
curl.exe -s -o nul --noproxy "*" --max-time 10 -w "    discord.com -> HTTP %%{http_code}\n" https://discord.com
echo.
echo [OK] Готово.
pause
exit /b 0

:fail_curl
echo [X] Не найден curl.exe - нужен Windows 10 1803+ или установленный curl.
goto die

:fail_ps
echo [X] Не найден powershell.exe - без него не распаковать архив.
goto die

:fail_download
echo [X] Не удалось скачать архив: %ZIP_URL%
goto die

:fail_hash
echo [X] SHA256 скачанного архива не совпал - файл повреждён или подменён.
del /f /q "%ZIP_FILE%" >nul 2>&1
goto die

:fail_extract
echo [X] Не удалось распаковать архив в "%ZAPRET_ROOT%".
goto die

:fail_choose
echo [X] Не нашёл результат тестов (utils\test results\test_results_*.txt) или стратегию из отчёта.
goto die

:fail_noinet
echo [X] Ни одна стратегия не дала ни одного OK - похоже, интернета нет вообще. Службу не ставил.
goto die

:fail_install
echo [X] Не удалось установить/запустить службу zapret.
echo     Разберись вручную через "%APP_DIR%\service.bat" (пункт 1 - Install Service).
goto die

:die
echo.
pause
exit /b 1

:step
echo.
echo ============================================================
echo   ШАГ %1/%TOTAL%: %~2
echo ============================================================
exit /b 0
