@echo off
chcp 65001 >nul
echo 🚀 Автоматическая загрузка на GitHub...
echo.

REM Проверка GitHub CLI
where gh >nul 2>&1
if errorlevel 1 (
    echo ❌ GitHub CLI не установлен
    echo.
    echo Установите GitHub CLI:
    echo   Скачайте с: https://cli.github.com
    echo   Или через winget: winget install GitHub.cli
    echo.
    echo После установки выполните: gh auth login
    pause
    exit /b 1
)

REM Проверка авторизации
gh auth status >nul 2>&1
if errorlevel 1 (
    echo ❌ Не авторизован в GitHub CLI
    echo.
    echo Выполните: gh auth login
    pause
    exit /b 1
)

echo ✅ GitHub CLI установлен и авторизован
echo.

set REPO_NAME=heic-to-jpeg-converter
set REPO_DESC=Конвертер HEIC в JPEG - простая программа с графическим интерфейсом

echo 📦 Создание репозитория: %REPO_NAME%
echo.

REM Инициализация git если нужно
if not exist .git (
    git init
    git add .
    git commit -m "Initial commit"
)

REM Создание репозитория
gh repo create %REPO_NAME% --public --description "%REPO_DESC%" --source=. --remote=origin --push

if errorlevel 1 (
    echo.
    echo ❌ Ошибка при создании репозитория
    pause
    exit /b 1
)

echo.
echo ✅ Репозиторий создан и файлы загружены!
echo.
echo 🔗 Ссылка на репозиторий:
gh repo view %REPO_NAME% --web
echo.
echo 📥 Для получения EXE:
echo    1. Перейдите в раздел Actions
echo    2. Нажмите 'Run workflow'
echo    3. Через 5 минут скачайте EXE
echo.
pause

