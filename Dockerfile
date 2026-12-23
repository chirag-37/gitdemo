FROM python:3.14

WORKDIR /app

RUN useradd --create-home appuser

COPY . .

RUN chown -R appuser:appuser /app

USER appuser

HEALTHCHECK --interval=30s --timeout=3s \
  CMD python -c "import os; os.path.exists('/app/app.py') or exit(1)"

CMD ["python", "app.py"]