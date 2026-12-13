# Medical AI Foundation

Version: 0.1.0  
Status: Phase 0 foundation / Phase 1 starter

A modular medical-AI research and product foundation with:
- Flutter Android client
- Next.js web client
- Python FastAPI backend
- Initial AI orchestration boundary (stub only; no clinical model included)
- PostgreSQL-ready configuration
- Docker Compose
- GitHub Actions CI
- Architecture, safety, data, and model-training documentation

## Important safety statement
This repository is a software-development starter, not a validated medical device or clinical decision-support system. The AI endpoint is intentionally a placeholder and does not diagnose, prescribe, triage, or provide patient-specific medical advice. Do not upload real patient data. Before clinical use, conduct clinical validation, privacy/security review, legal/regulatory assessment, and qualified medical oversight.

## Repository structure

```text
medical-ai-foundation/
├── apps/
│   ├── mobile/          # Flutter Android starter
│   └── web/             # Next.js starter
├── services/
│   └── api/             # FastAPI backend
├── docs/                # Project specifications
├── infra/               # Docker and deployment config
├── .github/workflows/   # CI pipelines
└── .gitignore
```

## Local development

### Backend
Requires Python 3.11+.

```bash
cd services/api
python -m venv .venv
# Linux/macOS:
source .venv/bin/activate
# Windows PowerShell:
# .venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn app.main:app --reload
```

Open `http://127.0.0.1:8000/docs`.

### Web
Requires Node.js 20+.

```bash
cd apps/web
npm install
npm run dev
```

Open `http://localhost:3000`.

### Mobile
Install Flutter stable and Android SDK, then:

```bash
cd apps/mobile
# Generate the Android runner if it is not present yet:
flutter create --platforms=android .
flutter pub get
flutter analyze
flutter test
flutter build apk --debug
```

### Docker
From repository root:

```bash
docker compose -f infra/docker-compose.yml up --build
```

The compose stack starts the API and PostgreSQL. The API currently does not persist application data.

## GitHub setup

1. Create a new empty GitHub repository, e.g. `medical-ai-foundation`.
2. Extract this ZIP.
3. Upload the contents of the extracted folder to the repository root (not the ZIP itself).
4. Commit to `main`.
5. Open **Actions** and inspect the backend, web, and mobile workflows.
6. Resolve any environment-specific build issues shown in the logs.

GitHub Actions workflows are CI checks, not a hosted production deployment.

## First milestones
- Phase 0: repository, architecture, CI and project contracts.
- Phase 1: backend health endpoint and client shells.
- Phase 2: model-serving integration behind a replaceable provider interface.
- Phase 3: curated medical retrieval with source attribution.
- Phase 4+: own-model research, datasets, training, and validation.

See `docs/DEVELOPMENT_ROADMAP.md`.
