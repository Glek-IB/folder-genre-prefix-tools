@echo off
chcp 65001 >nul

REM ===================================================
REM Меню для добавления или удаления префиксов
REM ===================================================

REM Автоматически разрешаем запуск скриптов
powershell -NoProfile -Command "Set-ExecutionPolicy RemoteSigned -Scope CurrentUser -Force" >nul

:MENU
cls

@(
echo ===========================================
echo         Управление префиксами жанров
echo ===========================================
echo 1 - Добавить префиксы по genre.txt
echo 2 - Удалить префиксы
echo 0 - Выход
echo.
) 

@set /p choice="Выберите действие (0-2): "

if "%choice%"=="1" goto ADD
if "%choice%"=="2" goto REMOVE
if "%choice%"=="0" goto END
echo Неверный выбор!
pause
goto MENU

:ADD
REM Путь к скрипту
set "SCRIPT_PATH=%~dp0Skripts\add_genre_prefix_recursive.ps1"

if not exist "%SCRIPT_PATH%" (
    echo Ошибка: файл add_genre_prefix_recursive.ps1 не найден!
    pause
    goto MENU
)

powershell -NoProfile -ExecutionPolicy RemoteSigned -File "%SCRIPT_PATH%"
goto END

:REMOVE
REM Путь к скрипту
set "SCRIPT_PATH=%~dp0Skripts\remove_genre_prefix_recursive.ps1"

if not exist "%SCRIPT_PATH%" (
    echo Ошибка: файл remove_genre_prefix_recursive.ps1 не найден!
    pause
    goto MENU
)

powershell -NoProfile -ExecutionPolicy RemoteSigned -File "%SCRIPT_PATH%"
goto END

:END
exit