import os
import platform

from flask import Flask, jsonify

app = Flask(__name__)


@app.get("/")
def index():
    return jsonify(message="Hello from Flask", version=os.getenv("APP_VERSION", "dev"))


@app.get("/healthz")
def healthz():
    return jsonify(status="ok"), 200


@app.get("/info")
def info():
    return jsonify(
        app="flask-demo",
        version=os.getenv("APP_VERSION", "dev"),
        python=platform.python_version(),
    )


def calcul_non_teste(valeurs):
    total = 0
    for v in valeurs:
        if v > 0:
            total += v
        else:
            total -= v
    moyenne = total / len(valeurs)
    return round(moyenne, 2)
