@echo off
rem Hysteria2 клиент с сторожем: проверяет туннель каждые 25с и перезапускает при сбое.
rem Замени пути под себя.
set SB="C:\Program Files\sing-box\sing-box.exe"
set CFG="C:\Users\USERNAME\hysteria2-client\config.json"
set PORT=10809

:restart
start "" /min %SB% run -c %CFG%

:watch
timeout /t 25 /nobreak >nul
curl -s -m 8 -x http://127.0.0.1:%PORT% -o nul https://api.ipify.org
if errorlevel 1 (
  taskkill /F /IM sing-box.exe >nul 2>&1
  timeout /t 2 /nobreak >nul
  goto restart
)
goto watch
