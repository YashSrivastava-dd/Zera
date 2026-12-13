from fastapi import APIRouter, Depends

from app.api.v1.router import api_router as v1_router
from app.core.config import Settings, get_settings
from app.schemas.health import RootHealthResponse

root_router = APIRouter()


@root_router.get("/health", response_model=RootHealthResponse, tags=["health"])
async def root_health(settings: Settings = Depends(get_settings)) -> RootHealthResponse:
    return RootHealthResponse(
        application=settings.app_name,
        version=settings.app_version,
    )


def build_api_router(settings: Settings) -> APIRouter:
    router = APIRouter()
    router.include_router(root_router)
    router.include_router(v1_router, prefix=settings.api_v1_prefix)
    return router
