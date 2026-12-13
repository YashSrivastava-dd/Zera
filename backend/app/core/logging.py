import logging
import sys
from typing import Any

from app.core.config import Settings


class RedactingFilter(logging.Filter):
    """Drop common sensitive header names from log records if present."""

    _SENSITIVE = frozenset(
        {"authorization", "cookie", "set-cookie", "x-api-key"},
    )

    def filter(self, record: logging.LogRecord) -> bool:
        for key in list(record.__dict__.keys()):
            if key.lower() in self._SENSITIVE:
                delattr(record, key)
        return True


def configure_logging(settings: Settings) -> None:
    level = getattr(logging, settings.log_level.upper(), logging.INFO)
    root = logging.getLogger()
    root.handlers.clear()
    handler = logging.StreamHandler(sys.stdout)
    handler.setFormatter(
        logging.Formatter(
            fmt="%(asctime)s %(levelname)s %(name)s %(message)s",
            datefmt="%Y-%m-%dT%H:%M:%S%z",
        ),
    )
    handler.addFilter(RedactingFilter())
    root.addHandler(handler)
    root.setLevel(level)
    logging.getLogger("uvicorn.access").setLevel(level)
    logging.getLogger("uvicorn.error").setLevel(level)


def log_request_summary(
    *,
    logger: logging.Logger,
    method: str,
    route_template: str,
    status_code: int,
    duration_ms: float,
    request_id: str,
) -> None:
    logger.info(
        "request_completed",
        extra={
            "http_method": method,
            "route": route_template,
            "status_code": status_code,
            "duration_ms": round(duration_ms, 2),
            "request_id": request_id,
        },
    )


def merge_access_log_extras(record: logging.LogRecord, extras: dict[str, Any]) -> None:
    for key, value in extras.items():
        setattr(record, key, value)
