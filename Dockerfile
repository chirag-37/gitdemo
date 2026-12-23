FROM python:3.14

WORKDIR /app

COPY . .

USER root

CMD ["python", "app.py"]