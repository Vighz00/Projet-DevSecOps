from app import app


def test_index():
    res = app.test_client().get("/")
    assert res.status_code == 200
    assert res.get_json()["message"] == "Hello from Flask"


def test_healthz():
    res = app.test_client().get("/healthz")
    assert res.status_code == 200
    assert res.get_json() == {"status": "ok"}


def test_info():
    res = app.test_client().get("/info")
    assert res.status_code == 200
    data = res.get_json()
    assert data["app"] == "flask-demo"
    assert set(data) == {"app", "version", "python"}


def test_info_version_from_env(monkeypatch):
    monkeypatch.setenv("APP_VERSION", "abc1234")
    res = app.test_client().get("/info")
    assert res.get_json()["version"] == "abc1234"


def test_info_version_default(monkeypatch):
    monkeypatch.delenv("APP_VERSION", raising=False)
    res = app.test_client().get("/info")
    assert res.get_json()["version"] == "dev"


def test_unknown_route_returns_404():
    res = app.test_client().get("/nexiste-pas")
    assert res.status_code == 404


def test_echec_volontaire():
    assert app.test_client().get("/healthz").status_code == 500
