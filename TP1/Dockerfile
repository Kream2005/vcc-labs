# Image de l'application hello-api (dépôt de l'enseignante : insa-labs/hello-api)
# Build : sudo docker build -t hello-api:1.0 -f TP1/Dockerfile <chemin>/insa-labs/hello-api
FROM python:3.12-slim

WORKDIR /app

COPY . .

RUN pip install --no-cache-dir -r requirements.txt

EXPOSE 5000

CMD ["python", "app.py"]
