    #!/bin/bash
    set -e

    echo "Starting Hermes Agent..."

    # Устанавливаем переменные окружения по умолчанию, если они не переданы из Render.
    # TELEGRAM_TOKEN обязательно должен быть установлен в Render.
    export HERMES_PROVIDER=${HERMES_PROVIDER:-telegram}
    export HERMES_MODEL=${HERMES_MODEL:-google/gemini-2.5-flash-lite}

    # Проверяем наличие Telegram Token
    if [ -z "$TELEGRAM_TOKEN" ]; then
      echo "Error: TELEGRAM_TOKEN environment variable is not set."
      echo "Please set your Telegram Bot Token in the Render.com service settings."
      exit 1
    fi

    # Бесконечный цикл, чтобы Hermes работал постоянно
    while true; do
      echo "Running hermes (profile default)..."
      # Запускаем Hermes. Флаг --listen предназначен для постоянной работы.
      # Если Hermes упадет, скрипт перезапустит его через 5 секунд.
      hermes --profile default --listen || echo "Hermes crashed. Restarting in 5 seconds..."
      sleep 5
    done
    
