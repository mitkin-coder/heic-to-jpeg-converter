#!/bin/bash
echo "Сборка EXE файла..."
echo ""

# Создаем виртуальное окружение если его нет
if [ ! -d "venv" ]; then
    echo "Создание виртуального окружения..."
    python3 -m venv venv
fi

# Активируем виртуальное окружение
source venv/bin/activate

# Устанавливаем зависимости
echo "Установка зависимостей..."
pip install -r requirements.txt

# Собираем EXE
echo ""
echo "Сборка EXE..."
pyinstaller --onefile --windowed --name "HEIC_to_JPEG_Converter" heic_to_jpeg.py

echo ""
echo "Готово! EXE файл находится в папке dist/"

