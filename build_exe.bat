@echo off
echo Сборка EXE файла...
echo.

REM Создаем виртуальное окружение если его нет
if not exist venv (
    echo Создание виртуального окружения...
    python -m venv venv
)

REM Активируем виртуальное окружение
call venv\Scripts\activate.bat

REM Устанавливаем зависимости
echo Установка зависимостей...
pip install -r requirements.txt

REM Собираем EXE
echo.
echo Сборка EXE...
pyinstaller --onefile --windowed --name "HEIC_to_JPEG_Converter" --icon=NONE heic_to_jpeg.py

echo.
echo Готово! EXE файл находится в папке dist\
pause

