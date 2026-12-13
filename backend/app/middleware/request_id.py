import time
import uuid
from collections.abc import Callable

from starlette.middleware.base import BaseHTTPMiddleware
from starlette.requests import Request
from starlette.responses import Response

from app.core.logging import log_request_summary

REQUEST_ID_HEADER = "X-Request-ID"
_STATE_KEY = "request_id"


def get_request_id(request: Request) -> str:
    value = getattr(request.state, _STATE_KEY, None)
    if isinstance(value, str) and value:
        return value
    return "unknown"


class RequestIdMiddleware(BaseHTTPMiddleware):
    def __init__(self, app, *, logger_name: str = "zera.request") -> None:
        super().__init__(app)
        import logging

        self._logger = logging.getLogger(logger_name)

    async def dispatch(self, request: Request, call_next: Callable) -> Response:
        request_id = request.headers.get(REQUEST_ID_HEADER) or str(uuid.uuid4())
        request.state.request_id = request_id
        start = time.perf_counter()
        response = await call_next(request)
        duration_ms = (time.perf_counter() - start) * 1000
        response.headers[REQUEST_ID_HEADER] = request_id

        route = request.scope.get("route")
        route_template = getattr(route, "path", request.url.path)

        log_request_summary(
            logger=self._logger,
            method=request.method,
            route_template=route_template,
            status_code=response.status_code,
            duration_ms=duration_ms,
            request_id=request_id,
        )
        return response
