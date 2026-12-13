from pydantic import BaseModel


class FeatureFlags(BaseModel):
    ai_chat: bool = False
    voice_processing: bool = False
    ollama: bool = False
    semantic_memory: bool = False
    cloud_ai: bool = False
    daily_planning: bool = False
    financial_analysis: bool = False
    health_insights: bool = False
    spiritual_learning: bool = False
    vedic_astrology: bool = False


class CapabilitiesResponse(BaseModel):
    backend_available: bool = True
    version: str
    features: FeatureFlags
