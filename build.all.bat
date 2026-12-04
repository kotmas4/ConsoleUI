@echo off
chcp 65001 > nul

:: Имя переменной SCRIPT_NAME не трогаем, меняем только имя файла после знака =
set SCRIPT_NAME=ConsoleUi.luau
set OUT_DIR=builds

:: Создаём папку builds, если она ещё не существует
if not exist "%OUT_DIR%" mkdir "%OUT_DIR%"

echo [1/4] Сборка под Windows (x86_64)...
lune build "%SCRIPT_NAME%" --target windows-x86_64 --output "%OUT_DIR%\ConsoleUI-windows.exe"

echo [2/4] Сборка под Linux (x86_64)...
lune build "%SCRIPT_NAME%" --target linux-x86_64 --output "%OUT_DIR%\ConsoleUI-linux"

echo [3/4] Сборка под macOS (Apple Silicon M1-M4)...
lune build "%SCRIPT_NAME%" --target macos-aarch64 --output "%OUT_DIR%\ConsoleUI-mac-arm"

echo [4/4] Сборка под macOS (Intel)...
lune build "%SCRIPT_NAME%" --target macos-x86_64 --output "%OUT_DIR%\ConsoleUI-mac-intel"

echo.
echo Готово! Все файлы сохранены в папку %OUT_DIR%.
pause
