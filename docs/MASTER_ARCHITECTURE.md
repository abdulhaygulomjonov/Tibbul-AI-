# Master Architecture

## Design principles
1. Model-provider independence: all model access passes through a replaceable provider interface.
2. Safety by design: no clinical claims from an unvalidated model.
3. Evidence-aware answers: future retrieval responses must retain source metadata and dates.
4. Privacy by default: do not collect patient identifiers in the prototype.
5. Modular deployment: clients, API, retrieval, model serving, and training pipelines remain separable.
6. Reproducibility: version datasets, code, configurations, model weights, and evaluation results.

## Logical services
- Flutter mobile client
- Next.js web client
- FastAPI API gateway
- Authentication and authorization (to be implemented)
- Conversation service (to be implemented)
- AI orchestration service (placeholder now)
- Model serving service (future)
- Retrieval service (future)
- PostgreSQL metadata store (compose-ready, not wired into API yet)
- Object storage for permitted documents (future)
- Training/evaluation pipeline (future)

## Request flow
Client -> API -> input validation -> safety policy -> model provider / retrieval -> output validation -> response with provenance.

## Non-goals for v0.1
- No diagnosis or treatment recommendations.
- No patient record storage.
- No medical image interpretation.
- No production authentication.
- No trained proprietary model.
