from datetime import UTC, datetime

from fastapi import APIRouter, Depends

from app.core.config import Settings, get_settings
from app.schemas.health import ApiHealthResponse

router = APIRouter(tags=["health"])


@router.get("/health", response_model=ApiHealthResponse)
async def api_health(settings: Settings = Depends(get_settings)) -> ApiHealthResponse:
    return ApiHealthResponse(
        application=settings.app_name,
        version=settings.app_version,
        environment=settings.app_env,
        timestamp=datetime.now(tz=UTC),
    )
