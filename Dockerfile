# ---------- Étape 1 : builder ----------
# Image Python complète (avec pip) qui sert seulement à préparer les dépendances.
# Python 3.11 sur Debian 12 (bookworm), comme l'image finale distroless.
FROM python:3.11-slim-bookworm AS builder
WORKDIR /build

# On copie d'abord le seul fichier des dépendances : tant qu'il ne change pas,
# Docker réutilise le cache et ne réinstalle rien quand on modifie le code.
COPY app/requirements.txt .
RUN pip install --no-cache-dir --target /deps -r requirements.txt

# ---------- Étape 2 : image finale ----------
# Distroless : seulement Python 3.11, sans shell ni gestionnaire de paquets.
# Le tag nonroot fait tourner le conteneur avec l'utilisateur 65532 (pas root).
FROM gcr.io/distroless/python3-debian12:nonroot
WORKDIR /app

# On ne récupère du builder que les dépendances installées, puis le code.
COPY --from=builder /deps /deps
COPY app/app.py .

# Version passée au build (--build-arg), recopiée en variable d'environnement
# pour que l'application puisse la lire à l'exécution.
ARG APP_VERSION=dev
ENV APP_VERSION=${APP_VERSION} \
    PYTHONPATH=/deps \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

EXPOSE 8080

# Forme JSON obligatoire : il n'y a pas de /bin/sh dans l'image distroless.
ENTRYPOINT ["/usr/bin/python3", "-m", "gunicorn", "--bind", "0.0.0.0:8080", "--access-logfile", "-", "app:app"]
