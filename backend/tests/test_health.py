from datetime import datetime

from fastapi.testclient import TestClient


def test_root_health_success(client: TestClient) -> None:
    response = client.get("/health")
    assert response.status_code == 200
    data = response.json()
    assert data == {
        "status": "healthy",
        "application": "ZERA",
        "version": "0.1.0",
    }


def test_api_v1_health_success(client: TestClient) -> None:
    response = client.get("/api/v1/health")
    assert response.status_code == 200
    data = response.json()
    assert data["status"] == "healthy"
    assert data["application"] == "ZERA"
    assert data["version"] == "0.1.0"
    assert data["environment"] == "development"
    datetime.fromisoformat(data["timestamp"].replace("Z", "+00:00"))


def test_health_includes_request_id_header(client: TestClient) -> None:
    response = client.get("/health")
    assert response.headers.get("X-Request-ID")


def test_health_method_not_allowed(client: TestClient) -> None:
    response = client.post("/health")
    assert response.status_code == 405
    body = response.json()
    assert body["error"]["code"] == "METHOD_NOT_ALLOWED"
    assert "request_id" in body["error"]


def test_unknown_endpoint_not_found(client: TestClient) -> None:
    response = client.get("/does-not-exist")
    assert response.status_code == 404
    assert response.json()["error"]["code"] == "RESOURCE_NOT_FOUND"
