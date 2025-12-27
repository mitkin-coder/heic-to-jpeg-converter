# 🚀 Автоматическая сборка EXE через GitHub

## Как это работает:

1. Загружаете код на GitHub
2. GitHub автоматически собирает EXE на Windows сервере
3. Скачиваете готовый EXE файл

## 📋 Пошаговая инструкция:

### Шаг 1: Создайте репозиторий на GitHub

1. Зайдите на [github.com](https://github.com)
2. Нажмите "New repository"
3. Назовите его, например: `heic-to-jpeg-converter`
4. Создайте репозиторий

### Шаг 2: Загрузите файлы

```bash
# В папке проекта выполните:
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/ВАШ_ЛОГИН/heic-to-jpeg-converter.git
git push -u origin main
```

Или используйте GitHub Desktop для загрузки файлов.

### Шаг 3: Запустите сборку

1. Зайдите в репозиторий на GitHub
2. Перейдите в "Actions"
3. Нажмите "Build Windows EXE"
4. Нажмите "Run workflow"
5. Дождитесь завершения (2-5 минут)

### Шаг 4: Скачайте EXE

1. После завершения сборки
2. Нажмите на "HEIC_to_JPEG_Converter"
3. Скачайте файл `HEIC_to_JPEG_Converter.exe`

## ✅ Готово!

Теперь у вас есть готовый EXE файл, собранный на Windows!

## 🔄 Автоматическая сборка

EXE будет автоматически собираться при:
- Загрузке нового кода
- Создании релиза
- Ручном запуске через Actions

