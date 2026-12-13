# Model Research Plan

## Objective
Develop an independently trained medical language model over time, without confusing a small from-scratch experiment with a clinically capable model.

## Track A: engineering prototype
- Implement a small decoder-only Transformer in PyTorch.
- Build and test tokenizer/data pipeline.
- Train on legally usable, non-sensitive toy/public text.
- Track loss, throughput, memory, checkpoints, and reproducibility.
- Do not use this prototype for clinical answers.

## Track B: capable baseline
- Benchmark suitable open-weight models.
- Review license, permitted use, model card, training provenance, hardware needs, and restrictions.
- Run local inference and quantization tests.
- Compare on medical knowledge and safety evaluations.

## Track C: medical adaptation
- Curate licensed medical corpora.
- Deduplicate, normalize, and document provenance.
- Supervised fine-tuning and preference/safety tuning where appropriate.
- Maintain held-out evaluation data.
- Have qualified clinicians review high-risk outputs.

## Track D: from-scratch foundation model
Before committing GPU spend, specify:
- target parameter count and architecture
- tokenizer vocabulary and language coverage
- training token budget
- data licenses and provenance
- GPU type/count and interconnect
- expected training duration and failure recovery
- evaluation and release criteria

## Release gate
No model may be described as clinically validated unless a documented validation program supports that claim.
