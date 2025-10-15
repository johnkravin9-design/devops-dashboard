FROM python:3.12-slim
WORKDIR /app
COPY backend/python/app.py config.yaml ./
RUN pip install fastapi uvicorn requests pyyaml
CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
