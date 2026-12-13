import pytest
from app.core.config import Settings, clear_settings_cache, get_settings
from app.main import create_app
from fastapi.testclient import TestClient
from pydantic import ValidationError


def test_configuration_defaults() -> None:
    clear_settings_cache()
    settings = get_settings()
    assert settings.app_name == "ZERA"
    assert settings.host == "127.0.0.1"
    assert settings.port == 8000
    assert settings.enable_cloud_ai is False


def test_invalid_configuration_port(monkeypatch: pytest.MonkeyPatch) -> None:
    monkeypatch.setenv("PORT", "0")
    clear_settings_cache()
    with pytest.raises(ValidationError):
        Settings()


def test_application_startup(client: TestClient) -> None:
    response = client.get("/openapi.json")
    assert response.status_code == 200
    assert response.json()["info"]["title"] == "ZERA API"


def test_validation_error_format(client: TestClient) -> None:
    app = create_app()

    @app.get("/test-query-validation")
    def query_validation(required_int: int) -> dict[str, int]:
        return {"required_int": required_int}

    with TestClient(app) as validation_client:
        response = validation_client.get("/test-query-validation")
    assert response.status_code == 422
    body = response.json()
    assert body["error"]["code"] == "VALIDATION_ERROR"


def test_internal_error_sanitised(client: TestClient) -> None:
    app = create_app()

    @app.get("/test-internal-error")
    def internal_error() -> None:
        raise RuntimeError("sensitive-internal-detail")

    with TestClient(app, raise_server_exceptions=False) as error_client:
        response = error_client.get("/test-internal-error")
    assert response.status_code == 500
    body = response.json()
    assert body["error"]["code"] == "INTERNAL_SERVER_ERROR"
    assert "sensitive" not in body["error"]["message"].lower()
