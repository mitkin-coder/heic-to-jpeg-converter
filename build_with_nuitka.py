#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Альтернативная сборка через Nuitka
Установите: pip install nuitka
"""

import subprocess
import sys
import os

def build_with_nuitka():
    """Сборка через Nuitka"""
    
    cmd = [
        "python", "-m", "nuitka",
        "--onefile",
        "--windows-disable-console",  # Без консоли (только для Windows)
        "--include-module=pillow_heif",
        "--include-module=PIL",
        "--include-module=tkinter",
        "--output-filename=HEIC_to_JPEG_Converter.exe",
        "heic_to_jpeg.py"
    ]
    
    # Для macOS/Linux убираем флаг Windows
    if sys.platform != "win32":
        cmd.remove("--windows-disable-console")
        cmd[cmd.index("--output-filename=HEIC_to_JPEG_Converter.exe")] = "--output-filename=HEIC_to_JPEG_Converter"
    
    print("Сборка через Nuitka...")
    print(" ".join(cmd))
    
    try:
        subprocess.run(cmd, check=True)
        print("✅ Сборка завершена успешно!")
    except subprocess.CalledProcessError as e:
        print(f"❌ Ошибка сборки: {e}")
        return False
    except FileNotFoundError:
        print("❌ Nuitka не установлен!")
        print("Установите: pip install nuitka")
        return False
    
    return True

if __name__ == "__main__":
    build_with_nuitka()

