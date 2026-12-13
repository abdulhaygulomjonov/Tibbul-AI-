from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)


def test_health():
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json()["status"] == "ok"


def test_chat_is_explicitly_placeholder():
    response = client.post("/v1/chat", json={"message": "Explain hypertension"})
    assert response.status_code == 200
    body = response.json()
    assert body["mode"] == "placeholder"
    assert body["clinical_use"] is False
    assert "Not for clinical use" in body["disclaimer"]


def test_chat_rejects_empty_message():
    response = client.post("/v1/chat", json={"message": ""})
    assert response.status_code == 422
