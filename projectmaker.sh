clear
echo "========================================"
echo "  МАСТЕР СОЗДАНИЯ ВЕБ-ПРОЕКТА"
echo "========================================"

# Запрашиваем имя проекта
echo "Введите имя проекта:"
read PROJECT_NAME

# Проверяем, что имя не пустое
if [ -z "$PROJECT_NAME" ]; then
    echo "Ошибка: Имя проекта не может быть пустым!"
    exit 1
fi

# Проверяем, существует ли уже такая папка
if [ -d "$PROJECT_NAME" ]; then
    echo "Внимание: Папка '$PROJECT_NAME' уже существует!"
    read -p "Продолжить? (существующие файлы будут сохранены) [y/N]: " choice
    if [[ ! "$choice" =~ ^[Yy]$ ]]; then
        echo "Отмена операции."
        exit 0
    fi
fi

echo ""
echo "Создаю структуру проекта: $PROJECT_NAME"
echo "----------------------------------------"

# Создаем основную папку проекта
mkdir -p "$PROJECT_NAME"
cd "$PROJECT_NAME" || { echo "Ошибка: не могу перейти в папку $PROJECT_NAME"; exit 1; }

# 1. Создаем основные папки
echo "✓ Создаю основные папки..."
mkdir -p css
mkdir -p js
mkdir -p images
mkdir -p fonts
mkdir -p assets
mkdir -p pages
mkdir -p includes

# 2. Создаем подпапки для организации
echo "✓ Создаю подпапки..."
mkdir -p css/{components,layouts}
mkdir -p js/{modules,libs}
mkdir -p assets/{icons,logos,photos}
mkdir -p images/{bg,icons,products}

# 3. Создаем основные файлы
echo "✓ Создаю основные файлы..."

# index.html
cat > index.html << 'EOF'
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Новый проект</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/reset.css">
    <link rel="icon" type="image/x-icon" href="images/favicon.ico">
</head>
<body>
    <!-- Шапка сайта -->
    <header class="header">
        <div class="container">
            <nav class="nav">
                <a href="/" class="logo">Логотип</a>
                <ul class="nav-menu">
                    <li><a href="index.html">Главная</a></li>
                    <li><a href="pages/about.html">О нас</a></li>
                    <li><a href="pages/contacts.html">Контакты</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <!-- Основной контент -->
    <main class="main">
        <div class="container">
            <section class="hero">
                <h1>Добро пожаловать!</h1>
                <p>Ваш проект успешно создан и готов к работе.</p>
                <a href="pages/about.html" class="btn">Узнать больше</a>
            </section>
        </div>
    </main>

    <!-- Подвал -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2023 Мой проект. Все права защищены.</p>
        </div>
    </footer>

    <!-- Подключение JavaScript -->
    <script src="js/main.js"></script>
</body>
</html>
EOF

# Дополнительные HTML страницы
mkdir -p pages
cat > pages/about.html << 'EOF'
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>О нас</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="../css/reset.css">
</head>
<body>
    <header class="header">
        <div class="container">
            <nav class="nav">
                <a href="/" class="logo">Логотип</a>
                <ul class="nav-menu">
                    <li><a href="../index.html">Главная</a></li>
                    <li><a href="about.html">О нас</a></li>
                    <li><a href="contacts.html">Контакты</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main class="main">
        <div class="container">
            <h1>О нас</h1>
            <p>Информация о проекте и команде.</p>
        </div>
    </main>

    <footer class="footer">
        <div class="container">
            <p>&copy; 2023 Мой проект.</p>
        </div>
    </footer>

    <script src="../js/main.js"></script>
</body>
</html>
EOF

cat > pages/contacts.html << 'EOF'
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Контакты</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="../css/reset.css">
</head>
<body>
    <header class="header">
        <div class="container">
            <nav class="nav">
                <a href="/" class="logo">Логотип</a>
                <ul class="nav-menu">
                    <li><a href="../index.html">Главная</a></li>
                    <li><a href="about.html">О нас</a></li>
                    <li><a href="contacts.html">Контакты</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main class="main">
        <div class="container">
            <h1>Контакты</h1>
            <p>Свяжитесь с нами.</p>
        </div>
    </main>

    <footer class="footer">
        <div class="container">
            <p>&copy; 2023 Мой проект.</p>
        </div>
    </footer>

    <script src="../js/main.js"></script>
</body>
</html>
EOF

# CSS файлы
cat > css/reset.css << 'EOF'
/* Reset CSS - сброс стилей */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

html {
    line-height: 1.15;
    -webkit-text-size-adjust: 100%;
}

body {
    font-family: Arial, sans-serif;
    line-height: 1.6;
}

ul, ol {
    list-style: none;
}

a {
    text-decoration: none;
    color: inherit;
}

img {
    max-width: 100%;
    height: auto;
    display: block;
}

button, input, textarea, select {
    font: inherit;
}
EOF

cat > css/style.css << 'EOF'
/* Основные стили проекта */

/* Переменные */
:root {
    --primary-color: #007bff;
    --secondary-color: #6c757d;
    --success-color: #28a745;
    --danger-color: #dc3545;
    --light-color: #f8f9fa;
    --dark-color: #343a40;
    --text-color: #333;
    --border-radius: 5px;
    --container-width: 1200px;
}

/* Базовые стили */
body {
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    color: var(--text-color);
    background-color: #f5f5f5;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
}

.container {
    width: 100%;
    max-width: var(--container-width);
    margin: 0 auto;
    padding: 0 15px;
}

/* Шапка */
.header {
    background-color: var(--dark-color);
    color: white;
    padding: 20px 0;
    box-shadow: 0 2px 5px rgba(0,0,0,0.1);
}

.nav {
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo {
    font-size: 24px;
    font-weight: bold;
    color: white;
}

.nav-menu {
    display: flex;
    gap: 30px;
}

.nav-menu a {
    color: white;
    transition: color 0.3s;
}

.nav-menu a:hover {
    color: var(--primary-color);
}

/* Основной контент */
.main {
    flex: 1;
    padding: 40px 0;
}

.hero {
    text-align: center;
    padding: 60px 20px;
    background: linear-gradient(135deg, var(--primary-color), #0056b3);
    color: white;
    border-radius: var(--border-radius);
    margin-bottom: 40px;
}

.hero h1 {
    font-size: 48px;
    margin-bottom: 20px;
}

.hero p {
    font-size: 20px;
    margin-bottom: 30px;
    max-width: 600px;
    margin-left: auto;
    margin-right: auto;
}

/* Кнопки */
.btn {
    display: inline-block;
    padding: 12px 30px;
    background-color: white;
    color: var(--primary-color);
    border-radius: var(--border-radius);
    font-weight: bold;
    transition: all 0.3s;
    border: 2px solid white;
}

.btn:hover {
    background-color: transparent;
    color: white;
}

/* Подвал */
.footer {
    background-color: var(--dark-color);
    color: white;
    text-align: center;
    padding: 20px 0;
    margin-top: auto;
}

/* Адаптивность */
@media (max-width: 768px) {
    .nav {
        flex-direction: column;
        gap: 20px;
    }
    
    .nav-menu {
        flex-direction: column;
        gap: 10px;
        text-align: center;
    }
    
    .hero h1 {
        font-size: 32px;
    }
    
    .hero p {
        font-size: 16px;
    }
}
EOF

# JavaScript файлы
cat > js/main.js << 'EOF'
/**
 * Основной JavaScript файл проекта
 * Автор: [Ваше имя]
 * Дата: $(date +%Y-%m-%d)
 */

// Ждем полной загрузки DOM
document.addEventListener('DOMContentLoaded', function() {
    console.log('DOM загружен, проект готов!');
    
    // Инициализация всех компонентов
    initNavigation();
    initButtons();
    initForms();
    
    // Показать приветственное сообщение
    showWelcomeMessage();
});

/**
 * Инициализация навигации
 */
function initNavigation() {
    const navLinks = document.querySelectorAll('.nav-menu a');
    
    navLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            console.log('Навигация:', this.textContent);
            // Можно добавить логику для активной ссылки
        });
    });
    
    console.log('Навигация инициализирована');
}

/**
 * Инициализация кнопок
 */
function initButtons() {
    const buttons = document.querySelectorAll('.btn');
    
    buttons.forEach(button => {
        button.addEventListener('click', function(e) {
            console.log('Нажата кнопка:', this.textContent);
            
            // Пример: Добавление анимации при клике
            this.style.transform = 'scale(0.95)';
            setTimeout(() => {
                this.style.transform = 'scale(1)';
            }, 150);
        });
    });
    
    console.log('Кнопки инициализированы');
}

/**
 * Инициализация форм (если есть)
 */
function initForms() {
    const forms = document.querySelectorAll('form');
    
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            e.preventDefault();
            console.log('Форма отправлена');
            
            // Валидация и отправка формы
            if (validateForm(this)) {
                submitForm(this);
            }
        });
    });
}

/**
 * Валидация формы
 */
function validateForm(form) {
    console.log('Валидация формы');
    return true; // Заглушка
}

/**
 * Отправка формы
 */
function submitForm(form) {
    console.log('Отправка формы');
    // Здесь будет AJAX запрос или другая логика
}

/**
 * Показать приветственное сообщение
 */
function showWelcomeMessage() {
    if (sessionStorage.getItem('welcomeShown')) {
        return;
    }
    
    console.log('Добро пожаловать в проект!');
    console.log('Структура проекта успешно создана.');
    console.log('Начните разработку!');
    
    sessionStorage.setItem('welcomeShown', 'true');
}

/**
 * Утилита для работы с локальным хранилищем
 */
const Storage = {
    set: function(key, value) {
        try {
            localStorage.setItem(key, JSON.stringify(value));
            return true;
        } catch (e) {
            console.error('Ошибка сохранения в localStorage:', e);
            return false;
        }
    },
    
    get: function(key) {
        try {
            const item = localStorage.getItem(key);
            return item ? JSON.parse(item) : null;
        } catch (e) {
            console.error('Ошибка чтения из localStorage:', e);
            return null;
        }
    },
    
    remove: function(key) {
        localStorage.removeItem(key);
    },
    
    clear: function() {
        localStorage.clear();
    }
};

// Экспорт для использования в других модулях
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        initNavigation,
        initButtons,
        Storage
    };
}
EOF

# README файл
cat > README.md << EOF
# ${PROJECT_NAME}

## Описание проекта
Этот веб-проект был автоматически создан с помощью скрипта на Bash.

## Структура проекта
\`\`\`
${PROJECT_NAME}/
├── index.html              # Главная страница
├── css/                    # Стили
│   ├── style.css          # Основные стили
│   ├── reset.css          # Сброс стилей
│   ├── components/        # Компоненты стилей
│   └── layouts/           # Макеты
├── js/                     # JavaScript
│   ├── main.js            # Основной скрипт
│   ├── modules/           # Модули JS
│   └── libs/              # Библиотеки
├── images/                 # Изображения
│   ├── bg/                # Фоновые изображения
│   ├── icons/             # Иконки
│   └── products/          # Изображения продуктов
├── fonts/                  # Шрифты
├── assets/                 # Дополнительные ресурсы
├── pages/                  # Дополнительные страницы
│   ├── about.html         # Страница "О нас"
│   └── contacts.html      # Страница "Контакты"
└── includes/               # Подключаемые файлы
\`\`\`

## Начало работы

1. Откройте \`index.html\` в браузере
2. Начните редактировать файлы в папке проекта
3. Для стилей используйте \`css/style.css\`
4. Для JavaScript используйте \`js/main.js\`

## Файлы и их назначение

- **index.html** - главная страница сайта
- **css/style.css** - основные стили проекта
- **css/reset.css** - сброс стилей для кроссбраузерности
- **js/main.js** - основной JavaScript файл
- **pages/** - дополнительные HTML страницы

## Разработка

Для локальной разработки можно использовать любой веб-сервер:
\`\`\`bash
# Python 3
python3 -m http.server 8000

# Node.js (если установлен)
npx serve
\`\`\`

## Лицензия
Проект создан для образовательных целей.

---
*Создано автоматически $(date)*
EOF

# .gitignore файл
cat > .gitignore << 'EOF'
# Временные файлы
*.tmp
*.temp
*~
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/
*.swp
*.swo

# Логи
*.log
logs/

# Зависимости
node_modules/
vendor/

# Сборка
dist/
build/
*.min.js
*.min.css

# Конфиденциальные данные
.env
config.local.js
secrets/
credentials.json

# Системные файлы
.DS_Store
Desktop.ini
EOF

# Создаем пустые файлы для завершения структуры
touch css/components/buttons.css
touch css/components/forms.css
touch css/layouts/header.css
touch css/layouts/footer.css
touch js/modules/utils.js
touch js/modules/api.js
touch images/favicon.ico

echo ""
echo "----------------------------------------"
echo "✓ Структура проекта успешно создана!"
echo ""
echo "Создано:"
echo "  • Папок: $(find . -type d | wc -l)"
echo "  • Файлов: $(find . -type f | wc -l)"
echo ""
echo "Ваш проект находится в папке: $(pwd)"
echo ""
echo "Следующие шаги:"
echo "  1. Откройте index.html в браузере"
echo "  2. Начните редактировать файлы"
echo "  3. Добавьте свои изображения в папку images/"
echo "  4. При необходимости установите зависимости"
echo ""
echo "Удачи в разработке! 🚀"
echo "========================================"