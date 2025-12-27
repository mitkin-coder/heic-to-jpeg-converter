# 🚀 Быстрый старт

## Вариант 1: Запуск Python скрипта

1. Установите библиотеки:
```bash
pip install -r requirements.txt
```

2. Запустите программу:
```bash
python heic_to_jpeg.py
```

## Вариант 2: Сборка EXE (для дедушки)

### Windows:
Просто запустите файл `build_exe.bat` двойным кликом!

### Mac/Linux:
```bash
chmod +x build_exe.sh
./build_exe.sh
```

После сборки EXE файл будет в папке `dist/`

## Как использовать:

1. Запустите программу (или EXE файл)
2. Выберите папку с HEIC фотографиями
3. Выберите папку для сохранения JPEG (или оставьте ту же)
4. Нажмите "Начать конвертацию"
5. Готово! ✅

## Простая версия (без GUI):

```bash
python heic_to_jpeg_simple.py
```

Или с параметрами:
```bash
python heic_to_jpeg_simple.py "C:\Фото" "C:\Фото\JPEG"
```

