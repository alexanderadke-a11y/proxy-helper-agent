' Запускает ssh-tunnel-loop.bat скрыто (без окна).
' Положи этот файл в папку автозагрузки (Win+R -> shell:Startup), чтобы туннель
' поднимался сам при входе в Windows. Замени путь на свой.
CreateObject("Wscript.Shell").Run """C:\Users\USERNAME\ssh-tunnel-loop.bat""", 0, False
