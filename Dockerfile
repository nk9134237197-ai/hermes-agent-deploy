    # Используем минимальный образ Python
    FROM python:3.11-slim

    # Устанавливаем hermes-agent и python-dotenv (для удобства работы с переменными окружения)
    RUN pip install --no-cache-dir hermes-agent python-dotenv

    # Создаем директорию для работы Hermes
    RUN mkdir -p /app/.hermes
    WORKDIR /app

    # Копируем скрипт для запуска Hermes
    COPY start_hermes.sh ./
    RUN chmod +x start_hermes.sh

    # Команда для запуска Hermes.
    # Она будет работать в бесконечном цикле, перезапуская Hermes, если он упадет.
    # Переменные окружения (TELEGRAM_TOKEN, HERMES_PROVIDER, HERMES_MODEL)
    # будут переданы через Render.com.
    CMD ["./start_hermes.sh"]
    
