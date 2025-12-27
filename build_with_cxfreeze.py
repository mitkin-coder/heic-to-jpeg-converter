#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
Альтернативная сборка через cx_Freeze
Установите: pip install cx_Freeze
"""

import sys
from cx_Freeze import setup, Executable

# Зависимости
build_exe_options = {
    "packages": ["tkinter", "PIL", "pillow_heif"],
    "includes": ["pillow_heif"],
    "include_files": [],
    "excludes": [],
}

# Настройки для Windows
if sys.platform == "win32":
    base = "Win32GUI"  # Без консоли
else:
    base = None  # С консолью

setup(
    name="HEIC to JPEG Converter",
    version="1.0",
    description="Конвертер HEIC в JPEG",
    options={"build_exe": build_exe_options},
    executables=[
        Executable(
            "heic_to_jpeg.py",
            base=base,
            target_name="HEIC_to_JPEG_Converter.exe" if sys.platform == "win32" else "HEIC_to_JPEG_Converter",
            icon=None
        )
    ]
)

