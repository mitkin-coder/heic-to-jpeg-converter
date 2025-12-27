#!/bin/bash
# Скопируйте и выполните эти команды в терминале

cd "/Users/mac/Desktop/Программа для Дедушки"

# Используем локальный gh если есть
if [ -f "./gh_2.83.2_macOS_amd64/bin/gh" ]; then
    GH_CMD="./gh_2.83.2_macOS_amd64/bin/gh"
    echo "✅ Используется локальный GitHub CLI"
elif command -v gh &> /dev/null; then
    GH_CMD="gh"
    echo "✅ Используется установленный GitHub CLI"
else
    echo "❌ GitHub CLI не найден"
    echo "Используется локальная версия из папки gh_2.83.2_macOS_amd64"
    GH_CMD="./gh_2.83.2_macOS_amd64/bin/gh"
fi

# Проверка авторизации
if ! $GH_CMD auth status &> /dev/null; then
    echo "❌ Не авторизован. Выполните: $GH_CMD auth login"
    echo ""
    echo "Авторизуйтесь сейчас? (y/n)"
    read -r answer
    if [ "$answer" = "y" ] || [ "$answer" = "Y" ]; then
        $GH_CMD auth login
    else
        exit 1
    fi
fi

# Инициализация git
if [ ! -d .git ]; then
    echo "📦 Инициализация git..."
    git init
    git add .
    git commit -m "Initial commit"
fi

# Создание репозитория
REPO_NAME="heic-to-jpeg-converter"
REPO_DESC="Конвертер HEIC в JPEG - простая программа с графическим интерфейсом"

echo "🚀 Создание репозитория на GitHub..."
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
    echo "❌ Ошибка. Попробуйте вручную:"
    echo "   $GH_CMD repo create $REPO_NAME --public --source=. --push"
fi

