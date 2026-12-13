from fastapi import APIRouter

from app.api.v1.endpoints import capabilities, health

api_router = APIRouter()
api_router.include_router(health.router)
api_router.include_router(capabilities.router)
