FROM python:3.12-slim

RUN useradd -m appuser

WORKDIR /app

COPY ./requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY --chown=appuser:appuser . .

EXPOSE 5000

USER appuser

CMD ["python", "app.py"]
