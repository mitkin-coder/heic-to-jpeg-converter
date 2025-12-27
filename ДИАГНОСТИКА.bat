@echo off
chcp 65001 >nul
echo ========================================
echo   Диагностика проблем со сборкой
echo ========================================
echo.

echo [1] Проверка Python...
python --version
if errorlevel 1 (
    echo ❌ Python не установлен или не в PATH
    echo Установите Python с python.org
) else (
    echo ✅ Python найден
)
echo.

echo [2] Проверка pip...
pip --version
if errorlevel 1 (
    echo ❌ pip не найден
) else (
    echo ✅ pip работает
)
echo.

echo [3] Проверка интернета...
ping -n 1 pypi.org >nul 2>&1
if errorlevel 1 (
    echo ❌ Нет доступа к интернету
) else (
    echo ✅ Интернет работает
)
echo.

echo [4] Проверка виртуального окружения...
if exist venv (
    echo ✅ Папка venv существует
    if exist venv\Scripts\activate.bat (
        echo ✅ Файл активации найден
    ) else (
        echo ❌ Файл активации не найден
    )
) else (
    echo ⚠ Папка venv не существует (будет создана)
)
echo.

echo [5] Проверка файлов проекта...
if exist heic_to_jpeg.py (
    echo ✅ heic_to_jpeg.py найден
) else (
    echo ❌ heic_to_jpeg.py не найден
)
if exist requirements.txt (
    echo ✅ requirements.txt найден
) else (
    echo ❌ requirements.txt не найден
)
echo.

echo [6] Попытка установки библиотек...
pip install --dry-run Pillow pillow-heif pyinstaller >nul 2>&1
if errorlevel 1 (
    echo ❌ Проблемы с установкой библиотек
    echo Попробуйте: pip install Pillow pillow-heif pyinstaller
) else (
    echo ✅ Библиотеки можно установить
)
echo.

echo ========================================
echo   Диагностика завершена
echo ========================================
pause

