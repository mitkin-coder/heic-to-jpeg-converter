#!/bin/bash
# Автоматическая загрузка на GitHub

echo "🚀 Автоматическая загрузка на GitHub..."
echo ""

# Проверка GitHub CLI
if ! command -v gh &> /dev/null; then
    echo "❌ GitHub CLI не установлен"
    echo ""
    echo "Установите GitHub CLI:"
    echo "  macOS: brew install gh"
    echo "  Или скачайте с: https://cli.github.com"
    echo ""
    echo "После установки выполните: gh auth login"
    exit 1
fi

# Проверка авторизации
if ! gh auth status &> /dev/null; then
    echo "❌ Не авторизован в GitHub CLI"
    echo ""
    echo "Выполните: gh auth login"
    exit 1
fi

echo "✅ GitHub CLI установлен и авторизован"
echo ""

# Название репозитория
REPO_NAME="heic-to-jpeg-converter"
REPO_DESC="Конвертер HEIC в JPEG - простая программа с графическим интерфейсом"

echo "📦 Создание репозитория: $REPO_NAME"
echo ""

# Создание репозитория
gh repo create "$REPO_NAME" \
    --public \
    --description "$REPO_DESC" \
    --source=. \
    --remote=origin \
    --push

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Репозиторий создан и файлы загружены!"
    echo ""
    REPO_URL=$(gh repo view "$REPO_NAME" --json url -q .url)
    echo "🔗 Ссылка на репозиторий:"
    echo "   $REPO_URL"
    echo ""
    echo "📥 Для получения EXE:"
    echo "   1. Перейдите в раздел Actions"
    echo "   2. Нажмите 'Run workflow'"
    echo "   3. Через 5 минут скачайте EXE"
    echo ""
else
    echo "❌ Ошибка при создании репозитория"
    exit 1
fi

