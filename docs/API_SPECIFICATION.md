# API_SPECIFICATION — ZERA API v0.1.0

Base URL (local): `http://127.0.0.1:8000`
API prefix: `/api/v1`

OpenAPI: `/openapi.json` · Swagger UI: `/docs` · ReDoc: `/redoc`

## Authentication

None in Phase 1.4. Localhost binding only.

## Error envelope

HTTP errors return:

```json
{
  "error": {
    "code": "RESOURCE_NOT_FOUND",
    "message": "The requested resource was not found.",
    "request_id": "uuid"
  }
}
```

Codes: `RESOURCE_NOT_FOUND` (404), `METHOD_NOT_ALLOWED` (405), `VALIDATION_ERROR` (422), `INTERNAL_SERVER_ERROR` (500).

Response header: `X-Request-ID`.

## GET /health

Simple liveness (no environment field).

**200**

```json
{
  "status": "healthy",
  "application": "ZERA",
  "version": "0.1.0"
}
```

## GET /api/v1/health

Versioned health with environment and UTC timestamp.

**200**

```json
{
  "status": "healthy",
  "application": "ZERA",
  "version": "0.1.0",
  "environment": "development",
  "timestamp": "2026-12-13T14:30:00+00:00"
}
```

## GET /api/v1/capabilities

Feature discovery for the Flutter client. All AI and domain features are **false** until implemented.

**200**

```json
{
  "backend_available": true,
  "version": "0.1.0",
  "features": {
    "ai_chat": false,
    "voice_processing": false,
    "ollama": false,
    "semantic_memory": false,
    "cloud_ai": false,
    "daily_planning": false,
    "financial_analysis": false,
    "health_insights": false,
    "spiritual_learning": false,
    "vedic_astrology": false
  }
}
```

## Future modules (not implemented)

AI gateway, voice, memory, planner, finance, health, journal, spirituality, Jyotish, insights, goals — see roadmap.