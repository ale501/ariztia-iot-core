FROM python:3.11-slim

WORKDIR /app

# Instalar dependencias Python del servidor de monitoreo (app_ariztia.py)
RUN pip install --no-cache-dir \
    Flask==3.1.3 \
    prometheus_client==0.26.0 \
    requests==2.34.2 \
    Werkzeug==3.1.9 \
    psycopg2-binary

# Copiar archivos del proyecto
COPY . .

EXPOSE 5001

# Arranca el servicio de monitoreo
CMD ["python", "app_ariztia.py"]
