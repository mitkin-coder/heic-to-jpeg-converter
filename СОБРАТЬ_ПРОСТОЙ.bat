@echo off
chcp 65001 >nul
echo ========================================
echo   Простая сборка EXE (с консолью)
echo ========================================
echo.

REM Проверка Python
python --version >nul 2>&1
if errorlevel 1 (
    echo ОШИБКА: Python не найден!
    pause
    exit /b 1
)

echo Создание виртуального окружения...
if not exist venv python -m venv venv

echo Активация...
call venv\Scripts\activate.bat

echo Установка библиотек...
pip install Pillow pillow-heif pyinstaller

echo Сборка EXE...
pyinstaller --onefile --name "HEIC_to_JPEG_Converter" --hidden-import=pillow_heif heic_to_jpeg.py

if exist "dist\HEIC_to_JPEG_Converter.exe" (
    echo.
    echo ✅ ГОТОВО! EXE в папке: dist\HEIC_to_JPEG_Converter.exe
) else (
    echo.
    echo ❌ Ошибка сборки. Проверьте сообщения выше.
)

pause

