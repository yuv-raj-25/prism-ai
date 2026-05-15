FROM python:3.12

WORKDIR /app

COPY apps/api/requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY apps/worker .

CMD ["python", "worker.py"]