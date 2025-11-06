# 1. Используем официальный образ Python
FROM python:3.10-slim

# 2. Устанавливаем зависимости
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt

# 3. Копируем исходники
COPY . .

# 4. Запускаем приложение
CMD ["python", "app.py"]

