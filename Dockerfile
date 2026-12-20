FROM node:22 AS frontend
WORKDIR /app
COPY frontend/package*.json ./

RUN npm ci

COPY frontend/ ./

RUN npm run build


FROM python:3.15-slim
WORKDIR /app

COPY backend/requirements.txt ./

RUN pip install --no-cache-dir -r requirements.txt

COPY backend/ ./

COPY --from=frontend /app/dist ./static

CMD ["fastapi", "run", "app/main.py"]