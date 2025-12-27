@echo off
chcp 65001 >nul
title Сборка HEIC to JPEG Converter
color 0A

echo.
echo ╔═══════════════════════════════════════════════════════╗
echo ║   Конвертер HEIC → JPEG - Автоматическая сборка      ║
echo ╚═══════════════════════════════════════════════════════╝
echo.

REM Проверка Python
echo [✓] Проверка Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo [✗] ОШИБКА: Python не найден!
    echo.
    echo Установите Python с сайта: https://www.python.org/downloads/
    echo При установке ОБЯЗАТЕЛЬНО отметьте "Add Python to PATH"
    echo.
    pause
    exit /b 1
)

python --version
echo.

REM Создание виртуального окружения
echo [1/4] Создание виртуального окружения...
if not exist venv (
    python -m venv venv
    if errorlevel 1 (
        echo [✗] Ошибка создания виртуального окружения
        echo Попробуйте запустить от имени администратора
        pause
        exit /b 1
    )
    echo [✓] Виртуальное окружение создано
) else (
    echo [✓] Виртуальное окружение уже существует
)
echo.

REM Активация
echo [2/4] Активация виртуального окружения...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo [✗] Ошибка активации
    echo Попробуйте удалить папку venv и запустить снова
    pause
    exit /b 1
)
echo [✓] Виртуальное окружение активировано
echo.

REM Установка зависимостей
echo [3/4] Установка библиотек...
echo Это может занять несколько минут...
echo.
pip install --upgrade pip --quiet
if errorlevel 1 (
    echo [✗] Ошибка обновления pip
    echo Продолжаем без обновления...
)

pip install Pillow pillow-heif pyinstaller
if errorlevel 1 (
    echo.
    echo [✗] Ошибка установки библиотек
    echo.
    echo Попробуйте:
    echo 1. Запустить от имени администратора
    echo 2. Проверить интернет соединение
    echo 3. Установить вручную: pip install Pillow pillow-heif pyinstaller
    echo.
    pause
    exit /b 1
)
echo [✓] Библиотеки установлены
echo.

REM Очистка предыдущих сборок
echo [Очистка] Удаление старых файлов сборки...
if exist build rmdir /s /q build
if exist dist rmdir /s /q dist
if exist *.spec del /q *.spec
echo [✓] Очистка завершена
echo.

REM Сборка EXE
echo [4/4] Сборка EXE файла...
echo Это займет 2-5 минут, пожалуйста подождите...
echo.
pyinstaller --onefile --windowed --name "HEIC_to_JPEG_Converter" --hidden-import=pillow_heif --hidden-import=PIL._tkinter_finder --clean heic_to_jpeg.py 2>&1 | findstr /V /C:"WARNING" /C:"INFO:"

if errorlevel 1 (
    echo.
    echo [✗] Ошибка сборки EXE
    echo.
    echo Попробуйте собрать вручную:
    echo pyinstaller --onefile --windowed --name "HEIC_to_JPEG_Converter" --hidden-import=pillow_heif heic_to_jpeg.py
    echo.
    echo Или попробуйте версию без окна (с консолью):
    echo pyinstaller --onefile --name "HEIC_to_JPEG_Converter" --hidden-import=pillow_heif heic_to_jpeg.py
    echo.
    pause
    exit /b 1
)

REM Проверка результата
if exist "dist\HEIC_to_JPEG_Converter.exe" (
    echo.
    echo ╔═══════════════════════════════════════════════════════╗
    echo ║              ✅ СБОРКА ЗАВЕРШЕНА УСПЕШНО!             ║
    echo ╚═══════════════════════════════════════════════════════╝
    echo.
    echo 📁 EXE файл находится в папке:
    echo    dist\HEIC_to_JPEG_Converter.exe
    echo.
    dir "dist\HEIC_to_JPEG_Converter.exe" | findstr "HEIC"
    echo.
    echo ✨ Теперь вы можете:
    echo    - Скопировать EXE на любой Windows компьютер
    echo    - Запускать без установки Python
    echo    - Дать дедушке - просто двойной клик!
    echo.
) else (
    echo.
    echo [✗] EXE файл не найден после сборки
    echo Проверьте папку dist\ на наличие файлов
    echo.
)

pause
