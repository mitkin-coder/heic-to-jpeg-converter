#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Простая версия конвертера HEIC в JPEG (без GUI)
Использование: python heic_to_jpeg_simple.py [папка_с_heic] [папка_для_jpeg]
"""

import os
import sys
from pathlib import Path
from PIL import Image

# Попытка импорта pillow_heif
try:
    import pillow_heif
    # Регистрируем HEIF opener
    pillow_heif.register_heif_opener()
    HEIF_SUPPORT = True
except ImportError:
    HEIF_SUPPORT = False
    print("❌ Ошибка: библиотека pillow-heif не установлена!")
    print("Установите её командой: pip install pillow-heif")
    sys.exit(1)

def convert_heic_to_jpeg(input_folder, output_folder=None):
    """
    Конвертирует все HEIC файлы в папке в JPEG
    
    Args:
        input_folder: Папка с HEIC файлами
        output_folder: Папка для сохранения JPEG (если None, то та же папка)
    """
    input_path = Path(input_folder)
    
    if not input_path.exists():
        print(f"❌ Ошибка: Папка '{input_folder}' не существует!")
        return
    
    # Определяем папку вывода
    if output_folder is None:
        output_path = input_path
    else:
        output_path = Path(output_folder)
        output_path.mkdir(parents=True, exist_ok=True)
    
    # Находим все HEIC файлы
    heic_extensions = ['.heic', '.HEIC', '.heif', '.HEIF']
    heic_files = []
    
    for ext in heic_extensions:
        heic_files.extend(input_path.glob(f'*{ext}'))
    
    if not heic_files:
        print(f"❌ HEIC файлы не найдены в папке '{input_folder}'")
        return
    
    print(f"📁 Найдено {len(heic_files)} HEIC файлов")
    print(f"💾 Сохранение в: {output_path}")
    print("-" * 50)
    
    converted = 0
    errors = []
    
    for i, heic_file in enumerate(heic_files, 1):
        try:
            print(f"[{i}/{len(heic_files)}] Обработка: {heic_file.name}...", end=" ")
            
            # Открываем HEIC файл
            img = Image.open(heic_file)
            
            # Конвертируем в RGB
            if img.mode in ('RGBA', 'LA', 'P'):
                rgb_img = Image.new('RGB', img.size, (255, 255, 255))
                if img.mode == 'P':
                    img = img.convert('RGBA')
                rgb_img.paste(img, mask=img.split()[-1] if img.mode in ('RGBA', 'LA') else None)
                img = rgb_img
            elif img.mode != 'RGB':
                img = img.convert('RGB')
            
            # Сохраняем как JPEG
            jpeg_name = heic_file.stem + '.jpg'
            jpeg_path = output_path / jpeg_name
            
            img.save(jpeg_path, 'JPEG', quality=95)
            
            converted += 1
            print("✅")
            
        except Exception as e:
            errors.append(f"{heic_file.name}: {str(e)}")
            print(f"❌ Ошибка: {str(e)}")
    
    # Результат
    print("-" * 50)
    print(f"✅ Конвертировано: {converted} из {len(heic_files)}")
    
    if errors:
        print(f"❌ Ошибок: {len(errors)}")
        for error in errors[:5]:
            print(f"   {error}")
        if len(errors) > 5:
            print(f"   ... и еще {len(errors) - 5} ошибок")

def main():
    """Главная функция"""
    if len(sys.argv) == 1:
        # Интерактивный режим
        print("=" * 50)
        print("   Конвертер HEIC → JPEG")
        print("=" * 50)
        print()
        
        input_folder = input("Введите путь к папке с HEIC файлами: ").strip().strip('"')
        
        if not input_folder:
            print("❌ Папка не указана!")
            return
        
        output_choice = input("Сохранить в ту же папку? (y/n): ").strip().lower()
        
        if output_choice == 'y':
            output_folder = None
        else:
            output_folder = input("Введите путь к папке для сохранения JPEG: ").strip().strip('"')
            if not output_folder:
                output_folder = None
        
        convert_heic_to_jpeg(input_folder, output_folder)
        
    elif len(sys.argv) == 2:
        # Только входная папка
        convert_heic_to_jpeg(sys.argv[1])
        
    elif len(sys.argv) == 3:
        # Входная и выходная папки
        convert_heic_to_jpeg(sys.argv[1], sys.argv[2])
        
    else:
        print("Использование:")
        print("  python heic_to_jpeg_simple.py")
        print("  python heic_to_jpeg_simple.py [папка_с_heic]")
        print("  python heic_to_jpeg_simple.py [папка_с_heic] [папка_для_jpeg]")

if __name__ == "__main__":
    main()

