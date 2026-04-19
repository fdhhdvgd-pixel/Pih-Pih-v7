FROM python:3.11-slim

WORKDIR /app

# Устанавливаем зависимости
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Копируем исходники бота
COPY . .

# Порт задаётся BotHost через переменную $PORT — не хардкодим.
# Бот сам читает os.getenv("PORT") с fallback 8080.
EXPOSE 8080

# Запускаем бота напрямую — он сам поднимает polling + aiohttp сервер
CMD ["python", "bot.py"]
