FROM python:3.11-slim-bookworm

WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY create_db.py .
COPY vulnerable_flask_app.py .

RUN python create_db.py

EXPOSE 5000

CMD ["python", "vulnerable_flask_app.py"]