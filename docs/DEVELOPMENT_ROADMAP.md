# Development Roadmap

## Phase 0 — Foundation
Repository structure, project contracts, CI, local development, safety baseline. (Current package)

## Phase 1 — Backend product foundation
Database migrations, authentication, authorization, rate limiting, structured logs, API contract tests.

## Phase 2 — AI integration boundary
Model adapter interface, local model loading in a separate service, timeouts, token limits, observability.

## Phase 3 — Medical retrieval
Licensed corpus ingestion, chunking, embeddings, hybrid retrieval, reranking, source citations, freshness metadata.

## Phase 4 — Client integration
Real chat UI, streaming, conversation history, file upload with type/size checks, accessibility and localization.

## Phase 5 — From-scratch research model
Tokenizer, small Transformer, reproducible training loop, checkpoints, evaluation harness.

## Phase 6 — Medical adaptation
Dataset governance, SFT, parameter-efficient tuning, clinician-reviewed benchmark and safety evaluation.

## Phase 7 — Multimodal research
Separate validated workstreams for speech and medical images; no clinical claims without validation.

## Phase 8 — Security and clinical validation
Threat modeling, privacy impact assessment, penetration testing, clinician review, regulatory analysis.

## Phase 9 — Production
Deployment, backups, disaster recovery, monitoring, incident response, release gates, ongoing model governance.

Phases overlap where dependencies allow. A calendar estimate is not a quality guarantee.
