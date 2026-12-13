from app.schemas import ChatRequest, ChatResponse


class AIProvider:
    """Replaceable model boundary.

    This implementation is deliberately a safe placeholder. It does not call
    an external provider, run a trained model, or generate clinical advice.
    """

    async def respond(self, request: ChatRequest) -> ChatResponse:
        return ChatResponse(
            response=(
                "The Medical AI model is not connected yet. This foundation "
                "build currently provides infrastructure only. Do not use it "
                "for diagnosis, treatment, medication decisions, or emergencies."
            ),
            mode="placeholder",
            clinical_use=False,
            disclaimer=(
                "Not for clinical use. No diagnosis or treatment recommendation "
                "is provided. Consult a qualified healthcare professional."
            ),
        )


ai_provider = AIProvider()
