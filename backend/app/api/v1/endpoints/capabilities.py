from fastapi import APIRouter, Depends

from app.core.config import Settings, get_settings
from app.schemas.capabilities import CapabilitiesResponse, FeatureFlags

router = APIRouter(tags=["capabilities"])


@router.get("/capabilities", response_model=CapabilitiesResponse)
async def capabilities(settings: Settings = Depends(get_settings)) -> CapabilitiesResponse:
    return CapabilitiesResponse(
        version=settings.app_version,
        features=FeatureFlags(),
    )
