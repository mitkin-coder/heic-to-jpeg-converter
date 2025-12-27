#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Конвертер HEIC в JPEG
Простая программа для конвертации фотографий из формата HEIC в JPEG
"""

import os
import sys
from pathlib import Path
import tkinter as tk
from tkinter import filedialog, messagebox, ttk
from PIL import Image

# Попытка импорта pillow_heif
try:
    import pillow_heif
    # Регистрируем HEIF opener
    pillow_heif.register_heif_opener()
    HEIF_SUPPORT = True
except ImportError:
    HEIF_SUPPORT = False
    print("Внимание: библиотека pillow-heif не установлена.")
    print("Установите её командой: pip install pillow-heif")

class HEICConverter:
    def __init__(self, root):
        self.root = root
        self.root.title("Конвертер HEIC → JPEG")
        self.root.geometry("600x400")
        self.root.resizable(False, False)
        
        # Центрируем окно
        self.center_window()
        
        # Переменные
        self.input_folder = tk.StringVar()
        self.output_folder = tk.StringVar()
        self.progress_var = tk.DoubleVar()
        self.status_var = tk.StringVar(value="Готов к работе")
        
        self.create_widgets()
        
    def center_window(self):
        """Центрирует окно на экране"""
        self.root.update_idletasks()
        width = self.root.winfo_width()
        height = self.root.winfo_height()
        x = (self.root.winfo_screenwidth() // 2) - (width // 2)
        y = (self.root.winfo_screenheight() // 2) - (height // 2)
        self.root.geometry(f'{width}x{height}+{x}+{y}')
    
    def create_widgets(self):
        """Создает интерфейс"""
        # Заголовок
        title_label = tk.Label(
            self.root,
            text="Конвертер HEIC → JPEG",
            font=("Arial", 18, "bold"),
            pady=20
        )
        title_label.pack()
        
        # Выбор папки с исходными файлами
        input_frame = tk.Frame(self.root, pady=10)
        input_frame.pack(fill=tk.X, padx=20)
        
        tk.Label(input_frame, text="Папка с HEIC файлами:", font=("Arial", 10)).pack(anchor=tk.W)
        
        input_path_frame = tk.Frame(input_frame)
        input_path_frame.pack(fill=tk.X, pady=5)
        
        tk.Entry(input_path_frame, textvariable=self.input_folder, width=50, state="readonly").pack(side=tk.LEFT, fill=tk.X, expand=True)
        tk.Button(input_path_frame, text="Выбрать", command=self.select_input_folder, width=12).pack(side=tk.LEFT, padx=(5, 0))
        
        # Выбор папки для сохранения
        output_frame = tk.Frame(self.root, pady=10)
        output_frame.pack(fill=tk.X, padx=20)
        
        tk.Label(output_frame, text="Папка для сохранения JPEG:", font=("Arial", 10)).pack(anchor=tk.W)
        
        output_path_frame = tk.Frame(output_frame)
        output_path_frame.pack(fill=tk.X, pady=5)
        
        tk.Entry(output_path_frame, textvariable=self.output_folder, width=50, state="readonly").pack(side=tk.LEFT, fill=tk.X, expand=True)
        tk.Button(output_path_frame, text="Выбрать", command=self.select_output_folder, width=12).pack(side=tk.LEFT, padx=(5, 0))
        
        # Кнопка конвертации
        convert_btn = tk.Button(
            self.root,
            text="Начать конвертацию",
            command=self.convert_images,
            font=("Arial", 12, "bold"),
            bg="#4CAF50",
            fg="white",
            padx=20,
            pady=10,
            cursor="hand2"
        )
        convert_btn.pack(pady=20)
        
        # Прогресс бар
        progress_frame = tk.Frame(self.root, pady=10)
        progress_frame.pack(fill=tk.X, padx=20)
        
        self.progress_bar = ttk.Progressbar(progress_frame, variable=self.progress_var, maximum=100, length=560)
        self.progress_bar.pack(fill=tk.X)
        
        # Статус
        status_label = tk.Label(
            self.root,
            textvariable=self.status_var,
            font=("Arial", 10),
            fg="gray"
        )
        status_label.pack(pady=10)
        
        # Информация
        info_label = tk.Label(
            self.root,
            text="Поддерживаемые форматы: .heic, .HEIC, .heif, .HEIF",
            font=("Arial", 9),
            fg="gray"
        )
        info_label.pack(pady=5)
    
    def select_input_folder(self):
        """Выбор папки с исходными файлами"""
        folder = filedialog.askdirectory(title="Выберите папку с HEIC файлами")
        if folder:
            self.input_folder.set(folder)
            # По умолчанию устанавливаем папку вывода такую же
            if not self.output_folder.get():
                self.output_folder.set(folder)
    
    def select_output_folder(self):
        """Выбор папки для сохранения"""
        folder = filedialog.askdirectory(title="Выберите папку для сохранения JPEG")
        if folder:
            self.output_folder.set(folder)
    
    def convert_images(self):
        """Конвертация изображений"""
        if not HEIF_SUPPORT:
            messagebox.showerror(
                "Ошибка", 
                "Библиотека pillow-heif не установлена!\n\n"
                "Установите её командой:\n"
                "pip install pillow-heif\n\n"
                "Или запустите:\n"
                "pip install -r requirements.txt"
            )
            return
        
        input_path = self.input_folder.get()
        output_path = self.output_folder.get()
        
        if not input_path or not output_path:
            messagebox.showwarning("Внимание", "Пожалуйста, выберите обе папки!")
            return
        
        if not os.path.exists(input_path):
            messagebox.showerror("Ошибка", "Исходная папка не существует!")
            return
        
        # Создаем папку вывода, если её нет
        os.makedirs(output_path, exist_ok=True)
        
        # Находим все HEIC файлы
        heic_extensions = ['.heic', '.HEIC', '.heif', '.HEIF']
        heic_files = []
        
        for ext in heic_extensions:
            heic_files.extend(Path(input_path).glob(f'*{ext}'))
        
        if not heic_files:
            messagebox.showinfo("Информация", "HEIC файлы не найдены в выбранной папке!")
            return
        
        # Конвертируем
        total_files = len(heic_files)
        converted = 0
        errors = []
        
        self.status_var.set(f"Обработка: 0 из {total_files}")
        self.root.update()
        
        for i, heic_file in enumerate(heic_files, 1):
            try:
                # Открываем HEIC файл
                img = Image.open(heic_file)
                
                # Конвертируем в RGB (на случай если есть прозрачность)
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
                jpeg_path = os.path.join(output_path, jpeg_name)
                
                img.save(jpeg_path, 'JPEG', quality=95)
                
                converted += 1
                progress = (i / total_files) * 100
                self.progress_var.set(progress)
                self.status_var.set(f"Обработано: {i} из {total_files}")
                self.root.update()
                
            except Exception as e:
                errors.append(f"{heic_file.name}: {str(e)}")
                continue
        
        # Показываем результат
        if errors:
            error_msg = f"Конвертировано: {converted} из {total_files}\n\nОшибки:\n" + "\n".join(errors[:5])
            if len(errors) > 5:
                error_msg += f"\n... и еще {len(errors) - 5} ошибок"
            messagebox.showwarning("Результат", error_msg)
        else:
            messagebox.showinfo("Успех", f"Конвертировано {converted} файлов!\n\nСохранено в: {output_path}")
        
        self.progress_var.set(0)
        self.status_var.set("Готов к работе")

def main():
    """Главная функция"""
    root = tk.Tk()
    app = HEICConverter(root)
    root.mainloop()

if __name__ == "__main__":
    main()

