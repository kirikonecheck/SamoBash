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
