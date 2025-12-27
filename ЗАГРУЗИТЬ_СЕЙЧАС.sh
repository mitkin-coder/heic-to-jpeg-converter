#!/bin/bash
# Быстрая загрузка на GitHub

echo "🚀 Загрузка на GitHub..."
echo ""

# Проверка git
if ! command -v git &> /dev/null; then
    echo "❌ Git не установлен"
    exit 1
fi

# Инициализация если нужно
if [ ! -d .git ]; then
    echo "📦 Инициализация git..."
    git init
    git add .
    git commit -m "Initial commit"
fi

# Название репозитория
REPO_NAME="heic-to-jpeg-converter"

echo "📤 Создание репозитория на GitHub..."
echo ""
echo "Выполните следующие команды:"
echo ""
echo "1. Создайте репозиторий на GitHub:"
echo "   Откройте: https://github.com/new"
echo "   Название: $REPO_NAME"
echo "   НЕ отмечайте 'Initialize with README'"
echo "   Нажмите 'Create repository'"
echo ""
echo "2. После создания выполните:"
echo "   git remote add origin https://github.com/ВАШ_ЛОГИН/$REPO_NAME.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "Или используйте GitHub CLI (если установлен):"
echo "   gh repo create $REPO_NAME --public --source=. --remote=origin --push"
echo ""

