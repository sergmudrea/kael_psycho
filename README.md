# 🎯 Kael Psycho - Consultation Platform

> Полнофункциональная платформа для консультаций маркетологов и психологов

## ✨ Особенности

### 🤖 Telegram Bot (aiogram)
- ✅ Консультации онлайн со специалистами
- 📦 Каталог премиум-продуктов
- 💳 Система оплаты (Telegram Stars + Stripe)
- 🎮 Геймификация (баллы, уровни, достижения)
- 📧 Рассылка новостей и советов
- 🎁 Бесплатный триптайер
- 👥 Реферальная программа

### 🔧 Backend (FastAPI)
- RESTful API с полной документацией
- Управление продуктами и заказами
- Система платежей (Stripe, Telegram Stars)
- Управление консультациями
- Рассылки новостей
- Система геймификации
- WebSocket для real-time обновлений

### 💻 Admin Dashboard (React)
- Управление продуктами
- Просмотр консультаций
- Создание рассылок
- Аналитика и статистика
- Управление пользователями

## 📁 Структура проекта

```
kael_psycho/
├── backend/
│   ├── app/
│   │   ├── main.py                    # FastAPI приложение
│   │   ├── config.py                  # Конфигурация
│   │   ├── database.py                # БД подключение
│   │   ├── models.py                  # SQLAlchemy модели
│   │   ├── schemas.py                 # Pydantic схемы
│   │   ├── routers/
│   │   │   ├── products.py
│   │   │   ├── payments.py
│   │   │   ├── users.py
│   │   │   ├── consultations.py
│   │   │   ├── newsletters.py
│   │   │   └── gamification.py
│   │   └── services/
│   │       ├── payment_service.py
│   │       ├── newsletter_service.py
│   │       └── gamification_service.py
│   ├── bot/
│   │   ├── main.py                    # Главный бот
│   │   ├── states.py                  # FSM состояния
│   │   ├── keyboards.py               # Кнопки и меню
│   │   └── handlers/
│   │       ├── start.py
│   │       ├── consultations.py
│   │       ├── products.py
│   │       ├── profile.py
│   │       ├── games.py
│   │       ├── payments.py
│   │       └── tripwire.py
│   ├── requirements.txt
│   ├── Dockerfile
│   └── run.sh
├── frontend/
│   ├── admin/
│   │   ├── src/
│   │   │   ├── App.jsx
│   │   │   ├── index.css
│   │   │   ├── components/
│   │   │   ├── pages/
│   │   │   └── services/
│   │   ├── package.json
│   │   ├── Dockerfile
│   │   └── .env.example
│   └── booking/
│       └── index.html
├── docker-compose.yml
├── nginx.conf
├── .env.example
├── .gitignore
└── README.md
```

## 🚀 Быстрый старт

### Требования
- Python 3.11+
- Node.js 18+
- Docker & Docker Compose
- PostgreSQL 14+

### С Docker (рекомендуется)

```bash
# Клонировать репозиторий
git clone https://github.com/sergmudrea/kael_psycho.git
cd kael_psycho

# Создать .env файл
cp .env.example .env

# Отредактировать .env с вашими данными
# - TELEGRAM_TOKEN из @BotFather
# - STRIPE_SECRET_KEY из Stripe Dashboard
# - Другие ключи API

# Запустить с Docker Compose
docker-compose up -d
```

**Доступ:**
- 🌐 Admin панель: http://localhost:3000
- 📚 API документация: http://localhost:8000/docs
- 🔧 API: http://localhost:8000

### Локальный запуск

**Backend:**
```bash
cd backend

# Создать виртуальное окружение
python -m venv venv
source venv/bin/activate  # Linux/Mac
# или
venv\Scripts\activate  # Windows

# Установить зависимости
pip install -r requirements.txt

# Запустить
python -m uvicorn app.main:app --reload
```

**Frontend:**
```bash
cd frontend/admin

# Установить зависимости
npm install

# Запустить
npm start
```

## 📚 API Endpoints

### 👤 Пользователи
```
POST   /api/users/register          # Регистрация
GET    /api/users/me                # Профиль текущего пользователя
PUT    /api/users/me                # Обновить профиль
GET    /api/users/{telegram_id}/stats  # Статистика пользователя
```

### 📦 Продукты
```
GET    /api/products                 # Список продуктов
GET    /api/products/{id}            # Детали продукта
GET    /api/products/tripwire/download/{token}  # Скачать триптайер
```

### 💳 Платежи
```
POST   /api/payments/create-invoice  # Создать счёт
POST   /api/payments/confirm-payment # Подтвердить платёж
POST   /api/payments/stripe/webhook  # Stripe webhook
GET    /api/payments/history/{telegram_id}  # История платежей
```

### ✅ Консультации
```
POST   /api/consultations           # Создать консультацию
GET    /api/consultations/my        # Мои консультации
GET    /api/consultations/{id}      # Детали консультации
PUT    /api/consultations/{id}      # Обновить консультацию
```

### 📧 Рассылки
```
POST   /api/newsletters             # Создать рассылку
GET    /api/newsletters             # Список рассылок
POST   /api/newsletters/{id}/send   # Отправить рассылку
```

### 🎮 Геймификация
```
GET    /api/gamification/stats/{telegram_id}        # Статистика
GET    /api/gamification/achievements/{telegram_id} # Достижения
GET    /api/gamification/daily-challenge            # Ежедневный челлендж
POST   /api/gamification/daily-challenge/complete   # Выполнить челлендж
GET    /api/gamification/leaderboard                # Топ пользователей
```

## 🔐 Переменные окружения

См. `.env.example` для полного списка. Основные:

```env
# Telegram
TELEGRAM_TOKEN=<bot_token_from_botfather>

# Stripe
STRIPE_SECRET_KEY=<your_stripe_secret_key>
STRIPE_PUBLIC_KEY=<your_stripe_public_key>

# Database
DATABASE_URL=postgresql://user:pass@localhost:5432/db

# Redis
REDIS_URL=redis://localhost:6379

# Debug
DEBUG=False
```

## 📊 База данных

Табли:
- `users` - Пользователи
- `products` - Продукты
- `orders` - Заказы
- `payments` - Платежи
- `consultations` - Консультации
- `newsletters` - Рассылки
- `achievements` - Достижения
- `tripwire_downloads` - Скачивания триптайера

## 🎯 Использование Telegram Bot

### Команды
```
/start              - Начало
/help               - Справка
/products           - Каталог
/consultation       - Консультация
/profile            - Профиль
/stats              - Статистика
```

### Функции

**Консультация:**
1. Выбрать специалиста (маркетолог/психолог)
2. Заполнить форму (имя, телефон, описание)
3. Получить подтверждение и номер заявки

**Покупка продуктов:**
1. Выбрать продукт из каталога
2. Оплатить через Telegram Stars или карту
3. Получить доступ к материалу

**Геймификация:**
- Собирать баллы за консультации и покупки
- Поднимать уровень (1-5 звёзд)
- Получать достижения и бейджи
- Участвовать в ежедневных челленджах
- Видеть себя в рейтинге топ-10

## 🛠 Разработка

### Запуск тестов
```bash
cd backend
pytest
```

### Создание миграций (Alembic)
```bash
alembic revision --autogenerate -m "Add new table"
alembic upgrade head
```

### Логирование
```python
import logging
logger = logging.getLogger(__name__)
logger.info("Информация")
logger.error("Ошибка")
```

## 📦 Развертывание

### Heroku
```bash
heroku login
heroku create kael-psycho
heroku config:set TELEGRAM_TOKEN=xxx
heroku config:set STRIPE_SECRET_KEY=xxx
git push heroku main
```

### AWS / DigitalOcean
1. Создать VM с Ubuntu 22.04
2. Установить Docker
3. Клонировать репозиторий
4. Запустить `docker-compose up -d`
5. Настроить Nginx как reverse proxy

## 🤝 Contributing

1. Fork репозиторий
2. Создать feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit изменения (`git commit -m 'Add some AmazingFeature'`)
4. Push в branch (`git push origin feature/AmazingFeature`)
5. Открыть Pull Request

## 📄 Лицензия

MIT License

## 👤 Автор

**Сергей Мудрея**
- GitHub: [@sergmudrea](https://github.com/sergmudrea)

## 💬 Контакты

- Telegram: [@your_telegram]
- Email: your.email@example.com

## 🙏 Благодарности

- [FastAPI](https://fastapi.tiangolo.com/)
- [aiogram](https://github.com/aiogram/aiogram)
- [React](https://reactjs.org/)
- [Stripe API](https://stripe.com/)

---

**⭐ Если проект вам понравился, звёздочка приветствуется! ⭐**