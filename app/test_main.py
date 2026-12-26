from fastapi.testclient import TestClient
from main import app

client = TestClient(app)


def test_healthz():
    response = client.get("/healthz")
    assert response.status_code == 200
    assert response.json() == {"status": "ok"}


def test_get_orders():
    response = client.get("/api/v1/orders")
    assert response.status_code == 200
    body = response.json()
    assert body["service"] == "orders-api"
    assert len(body["orders"]) >= 1