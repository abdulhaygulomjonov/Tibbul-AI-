# Technology Stack

| Layer | Initial choice | Rationale |
|---|---|---|
| Android | Flutter / Dart | Shared mobile codebase |
| Web | Next.js / TypeScript | Web application foundation |
| API | FastAPI / Python | Python ML ecosystem |
| ML research | PyTorch | Flexible model research |
| Model tooling | Transformers, PEFT, TRL | Model loading and adaptation |
| Serving | vLLM (future) | High-throughput inference |
| Relational data | PostgreSQL | Durable metadata |
| Vector search | pgvector (future) | Retrieval |
| Cache | Redis (future) | Caching and queues |
| Containers | Docker | Reproducible services |
| CI | GitHub Actions | Automated checks |

Versions must be pinned and updated through reviewed dependency changes before production.
