FROM python:3.12-slim

LABEL org.opencontainers.image.source="https://github.com/mvssaranya/devops-hands-on"

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

EXPOSE 5000

CMD ["python", "app.py"]