FROM python:3.12-alpine

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

RUN addgroup --system app && adduser --system --ingroup app app

COPY requirements.txt /app/requirements.txt
RUN apt-get update && apt-get install -y util-linux=2.41.6-0+deb13u1 && pip install --no-cache-dir -r /app/requirements.txt

COPY main.py /app/main.py
COPY templates /app/templates

USER app

EXPOSE 8080

CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8080"]
