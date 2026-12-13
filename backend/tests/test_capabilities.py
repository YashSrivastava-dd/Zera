from fastapi.testclient import TestClient


def test_capabilities_endpoint(client: TestClient) -> None:
    response = client.get("/api/v1/capabilities")
    assert response.status_code == 200
    data = response.json()
    assert data["backend_available"] is True
    assert data["version"] == "0.1.0"
    features = data["features"]
    assert features["ai_chat"] is False
    assert features["ollama"] is False
    assert features["cloud_ai"] is False
    assert features["voice_processing"] is False
    assert features["semantic_memory"] is False


def test_no_external_network_required(client: TestClient) -> None:
    response = client.get("/api/v1/capabilities")
    assert response.status_code == 200
