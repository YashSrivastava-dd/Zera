from pydantic import BaseModel, Field


class ErrorDetail(BaseModel):
    code: str = Field(examples=["RESOURCE_NOT_FOUND"])
    message: str
    request_id: str


class ErrorResponse(BaseModel):
    error: ErrorDetail
