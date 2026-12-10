@echo off
rem SSH-туннель с автоперезапуском (Windows).
rem Замени значения под себя: путь к ssh.exe, ключ, сервер, порт.
set SSH="C:\Program Files\Git\usr\bin\ssh.exe"
set KEY="C:\Users\USERNAME\.ssh\id_ed25519"
set SERVER=root@YOUR_SERVER_IP
set PORT=1080

:loop
%SSH% -i %KEY% -o UserKnownHostsFile="%USERPROFILE%\.ssh\known_hosts" -o StrictHostKeyChecking=accept-new -o ServerAliveInterval=20 -o ServerAliveCountMax=3 -o ExitOnForwardFailure=yes -N -D %PORT% %SERVER%
timeout /t 3 >nul
goto loop
