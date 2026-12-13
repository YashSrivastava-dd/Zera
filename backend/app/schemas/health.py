from datetime import datetime

from pydantic import BaseModel, Field


class RootHealthResponse(BaseModel):
    status: str = Field(default="healthy")
    application: str
    version: str


class ApiHealthResponse(BaseModel):
    status: str = Field(default="healthy")
    application: str
    version: str
    environment: str
    timestamp: datetime
