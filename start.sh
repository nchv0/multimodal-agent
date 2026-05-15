#!/bin/bash
cd multimodal_agent   # Ваша рабочая директория (замените на имя папки с проектом)

export PORT=5000
unset PIP_USER

# Создать venv, если не существует
if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv --system-site-packages
fi

# Активировать
source venv/bin/activate

# Установить зависимости
if [ -f "requirements.txt" ]; then
    echo "Installing dependencies..."
    pip install -r requirements.txt || echo "Pip install failed, but continuing..."
fi

echo "Starting application..."
python main.py