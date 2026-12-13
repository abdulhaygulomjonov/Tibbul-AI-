# Cost Estimation Framework

Do not commit to long-running GPU spend before benchmarking.

Cost drivers:
- model parameter count and training token budget
- GPU type/count, interconnect, utilization, checkpoint storage
- inference traffic, context length, concurrency
- embedding/reranking workloads
- database, object storage, bandwidth, observability
- human data curation and clinical review

Start with a capped experimentation budget and record actual GPU-hours, tokens/sec, peak VRAM, failed runs, and storage. Obtain current provider quotes before purchase. A small model-training exercise is not a path to clinical-grade capability by itself.
