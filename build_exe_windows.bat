@echo off
chcp 65001 >nul
echo ========================================
echo   Сборка EXE для Windows
echo ========================================
echo.

REM Проверка Python
python --version >nul 2>&1
if errorlevel 1 (
    echo [ОШИБКА] Python не найден! Установите Python с python.org
    pause
    exit /b 1
)

echo [1/4] Создание виртуального окружения...
if not exist venv (
    python -m venv venv
    if errorlevel 1 (
        echo [ОШИБКА] Не удалось создать виртуальное окружение
        pause
        exit /b 1
    )
)

echo [2/4] Активация виртуального окружения...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo [ОШИБКА] Не удалось активировать виртуальное окружение
    pause
    exit /b 1
)

echo [3/4] Установка зависимостей...
pip install --upgrade pip
pip install -r requirements.txt
if errorlevel 1 (
    echo [ОШИБКА] Не удалось установить зависимости
    pause
    exit /b 1
)

echo [4/4] Сборка EXE файла...
echo.
pyinstaller --onefile --windowed --name "HEIC_to_JPEG_Converter" --hidden-import=pillow_heif --hidden-import=PIL._tkinter_finder heic_to_jpeg.py

if errorlevel 1 (
    echo [ОШИБКА] Не удалось собрать EXE
    pause
    exit /b 1
)

echo.
echo ========================================
echo   ✅ Сборка завершена успешно!
echo ========================================
echo.
echo EXE файл находится в папке: dist\HEIC_to_JPEG_Converter.exe
echo.
echo Вы можете скопировать этот файл на любой Windows компьютер
echo и запускать его без установки Python!
echo.
pause

