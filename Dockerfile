FROM python:3.12-alpine

WORKDIR /app
COPY html/ /app/html/
COPY server.py /app/server.py

ENV PORT=80 \
    STATIC_DIR=/app/html \

EXPOSE 80

CMD ["python", "/app/server.py"]
