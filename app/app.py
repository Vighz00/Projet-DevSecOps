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


def lister_fichiers():
    import subprocess
    return subprocess.run("ls", shell=True, capture_output=True, text=True).stdout
