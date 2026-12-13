from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from app.ai.provider import ai_provider
from app.config import settings
from app.schemas import ChatRequest, ChatResponse, HealthResponse

app = FastAPI(
    title=settings.app_name,
    version=settings.api_version,
    description="Research and product foundation. Not for clinical use.",
)

app.add_middleware(
    CORSMiddleware,
    allow_origins=settings.allowed_origins,
    allow_credentials=False,
    allow_methods=["GET", "POST"],
    allow_headers=["Content-Type", "Authorization"],
)


@app.get("/", response_model=dict[str, str])
async def root():
    return {"service": settings.app_name, "status": "ready", "docs": "/docs"}


@app.get("/health", response_model=HealthResponse)
async def health():
    return HealthResponse(status="ok", service=settings.app_name, version=settings.api_version)


@app.post("/v1/chat", response_model=ChatResponse)
async def chat(request: ChatRequest):
    return await ai_provider.respond(request)
