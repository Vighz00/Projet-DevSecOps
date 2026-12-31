FROM python:3.11-slim-bookworm AS builder
WORKDIR /build

COPY app/requirements.txt .
RUN pip install --no-cache-dir --target /deps -r requirements.txt

FROM gcr.io/distroless/python3-debian12:nonroot
WORKDIR /app

COPY --from=builder /deps /deps
COPY app/app.py .

ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION} \
    PYTHONPATH=/deps \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

EXPOSE 8080

ENTRYPOINT ["/usr/bin/python3", "-m", "gunicorn", "--bind", "0.0.0.0:8080", "--access-logfile", "-", "app:app"]
