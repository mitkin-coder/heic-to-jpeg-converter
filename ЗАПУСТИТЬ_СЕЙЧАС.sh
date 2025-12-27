#!/bin/bash
# Автоматическая загрузка на GitHub с локальным gh

cd "/Users/mac/Desktop/Программа для Дедушки"

GH_CMD="./gh_2.83.2_macOS_amd64/bin/gh"

echo "🚀 Автоматическая загрузка на GitHub..."
echo ""

# Проверка авторизации
if ! $GH_CMD auth status &> /dev/null; then
    echo "🔐 Требуется авторизация GitHub"
    echo ""
    echo "Выполните авторизацию:"
    echo "  $GH_CMD auth login"
    echo ""
    echo "Или запустите этот скрипт снова после авторизации"
    exit 1
fi

echo "✅ Авторизован в GitHub"
echo ""

# Инициализация git
if [ ! -d .git ]; then
    echo "📦 Инициализация git..."
    git init
    git add .
    git commit -m "Initial commit"
    echo "✅ Git репозиторий инициализирован"
else
    echo "✅ Git репозиторий уже существует"
    # Добавляем все файлы на случай если что-то новое
    git add .
    if ! git diff --staged --quiet; then
        git commit -m "Update files"
        echo "✅ Изменения закоммичены"
    fi
fi
echo ""

# Создание репозитория
REPO_NAME="heic-to-jpeg-converter"
REPO_DESC="Конвертер HEIC в JPEG - простая программа с графическим интерфейсом"

echo "🚀 Создание репозитория: $REPO_NAME"
echo ""

$GH_CMD repo create "$REPO_NAME" \
    --public \
    --description "$REPO_DESC" \
    --source=. \
    --remote=origin \
    --push

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ УСПЕХ! Репозиторий создан и файлы загружены!"
    echo ""
    REPO_URL=$($GH_CMD repo view "$REPO_NAME" --json url -q .url)
    echo "🔗 Ссылка: $REPO_URL"
    echo ""
    echo "📥 Для получения EXE:"
    echo "   1. Откройте: $REPO_URL/actions"
    echo "   2. Нажмите 'Build Windows EXE' → 'Run workflow'"
    echo "   3. Через 5 минут скачайте EXE"
    echo ""
    # Открываем в браузере
    $GH_CMD repo view "$REPO_NAME" --web
else
    echo ""
    echo "❌ Ошибка при создании репозитория"
    exit 1
fi

