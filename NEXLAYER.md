# Nexlayer — https://github.com/sasdeployer/open-webui/

<!-- nexlayer:meta version=1 analyzed=2026-07-16T14:50:24Z repo=https://github.com/sasdeployer/open-webui/ branch=main -->

> **For AI agents (Claude Code, Cursor, Gemini CLI, Copilot):**
> This file is the **project context** for this Nexlayer deployment — tech stack, env vars, secrets, live URL.
> For full platform detail (nexlayer.yaml schema, Dockerfile rules, CI/CD, task recipes) read **`nexlayer.skills`** in this repo.
>
> **Critical rules (full detail in `nexlayer.skills`):**
> - Inter-pod refs: `${podName:port}` only — never `localhost` or bare hostnames
> - Docker Hub images: prefix with `mirror.gcr.io/library/` — bare tags fail on the cluster
> - Secrets: set in the Nexlayer dashboard — never commit to `nexlayer.yaml` or Dockerfile
>
> **This file:** `agent-managed` sections update automatically. `user-editable` sections (Local Development Setup, Nexlayer Deployment Plan, Build Notes) are yours — preserved across re-analysis.

## Project Summary
<!-- nexlayer:section agent-managed=project_summary -->
Open WebUI is a self-hosted, extensible AI platform and interface for LLMs. It provides a full-stack solution for RAG, integrating with runners like Ollama and OpenAI-compatible APIs.
<!-- nexlayer:end -->

## Technology Stack
<!-- nexlayer:section agent-managed=tech_stack -->
| Name | Kind | Version | Detected From |
|------|------|---------|---------------|
| SvelteKit | framework | 2.5.27 | package.json |
| FastAPI | framework | 0.136.3 | pyproject.toml |
| Python | language | 3.11 | Dockerfile |
| Node.js | language | 22 | Dockerfile |
| SQLite/PostgreSQL | database | not specified | pyproject.toml |
| Redis/Valkey | cache | 8.0.0 | pyproject.toml, .env.example |
| ChromaDB | database | 1.5.9 | pyproject.toml |
| Sentence-Transformers | ml | 5.5.1 | pyproject.toml |
| Vite | build | 5.4.21 | package.json |
<!-- nexlayer:end -->

## Repository Structure
<!-- nexlayer:section agent-managed=structure_map -->
- backend/ — FastAPI Python backend logic and API endpoints
- src/ — SvelteKit frontend source code
- static/ — Static assets served by the backend
- scripts/ — Build and preparation utility scripts
<!-- nexlayer:end -->

## External Services Required
<!-- nexlayer:section agent-managed=external_deps -->
Services that must be configured separately (not deployed by Nexlayer):

- Ollama (LLM Runner)
- OpenAI API (Optional)
- Anthropic API (Optional)
- Google GenAI (Optional)
<!-- nexlayer:end -->

## Local Development Setup
<!-- nexlayer:section user-editable=local_setup -->
### Prerequisites

- Node.js >= 22
- Python >= 3.11
- npm

### Environment variables

Copy `.env.example` to `.env.local` and fill in:

```
OLLAMA_BASE_URL=http://localhost:11434
CORS_ALLOW_ORIGIN=*
VECTOR_DB=chroma
```

### Steps

1. `npm install` — Install frontend dependencies
2. `npm run build` — Build frontend assets
3. `pip install -r requirements.txt` — Install backend dependencies (via pyproject.toml/uv)
4. `npm run dev` — Start frontend development server

<!-- nexlayer:end -->

## Nexlayer Setup
<!-- nexlayer:section agent-managed=nexlayer_setup -->
### Pod Environment Variables

| Pod | Variable | Value | Kind |
|-----|----------|-------|------|
| `app` | `NODE_ENV` | `"production"` | plain |
| `app` | `PORT` | `"8080"` | plain |
| `app` | `HOSTNAME` | `"0.0.0.0"` | plain |
| `app` | `OLLAMA_BASE_URL` | `"http://ollama.pod:11434"` | plain |
| `app` | `WEBUI_SECRET_KEY` | `"${WEBUI_SECRET_KEY}"` | inter-pod |
| `app` | `OPENAI_API_KEY` | `"${OPENAI_API_KEY}"` | inter-pod |
| `app` | `REDIS_URL` | `"redis://redis.pod:6379"` | plain |
| `open-webui-webui-data` | `size` | `10Gi` | plain |
| `open-webui-webui-data` | `mountPath` | `/app/backend/data` | plain |

### nexlayer.yaml

```yaml
application:
  name: open-webui
  pods:
    - name: app
      image: "registry.nexlayer.io/user_01kdnssbyymygz6bw4seyktjrz/open-webui:19f6b67c359"
      path: /
      servicePorts:
        - 8080
      vars:
        NODE_ENV: "production"
        PORT: "8080"
        HOSTNAME: "0.0.0.0"
        OLLAMA_BASE_URL: "http://ollama.pod:11434"
        WEBUI_SECRET_KEY: "${WEBUI_SECRET_KEY}"
        OPENAI_API_KEY: "${OPENAI_API_KEY}"
        REDIS_URL: "redis://redis.pod:6379"
      volumes:
        - name: open-webui-webui-data
          size: 10Gi
          mountPath: /app/backend/data
    - name: redis
      image: mirror.gcr.io/library/redis:7-alpine
      servicePorts:
        - 6379
      vars: {}
```

<!-- nexlayer:end -->

## Nexlayer Deployment Plan
<!-- nexlayer:section user-editable=deployment_plan -->
### Pod Topology

| Pod | Image | Port | Role |
|-----|-------|------|------|
| open-webui | mirror.gcr.io/library/python:3.11-slim-bookworm | 8080 | web |
| ollama | mirror.gcr.io/library/ollama/ollama:latest | 11434 | worker |
| valkey | ghcr.io/valkey/valkey:7.2 | 6379 | cache |

### Deployment notes

- The web pod acts as both the frontend server and the FastAPI backend.
- Communication with the Ollama runner must use ollama.pod:11434.
- If Valkey is enabled for vector storage, it is reached via valkey.pod:6379.
- All images are mapped to mirrors or official registries as per Nexlayer rules.

<!-- nexlayer:end -->

## Build Notes
<!-- nexlayer:section user-editable=build_notes -->
<!-- Add notes for future builds here — preserved across re-analysis -->
<!-- nexlayer:end -->

## Nexlayer Configuration
<!-- nexlayer:section agent-managed=nexlayer_config -->
**Last deployed:** 2026-07-16T14:58:27Z  
**Live URL:** https://fortunate-gerbil-open-webui.cloud.nexlayer.ai  
**Runtime:** node · **Port:** 8080  
**Deploy branch:** main  

```yaml
application:
  name: open-webui
  pods:
    - name: app
      image: "registry.nexlayer.io/user_01kdnssbyymygz6bw4seyktjrz/open-webui:19f6b67c359"
      path: /
      servicePorts:
        - 8080
      vars:
        NODE_ENV: "production"
        PORT: "8080"
        HOSTNAME: "0.0.0.0"
        OLLAMA_BASE_URL: "http://ollama.pod:11434"
        WEBUI_SECRET_KEY: "${WEBUI_SECRET_KEY}"
        OPENAI_API_KEY: "${OPENAI_API_KEY}"
        REDIS_URL: "redis://redis.pod:6379"
      volumes:
        - name: open-webui-webui-data
          size: 10Gi
          mountPath: /app/backend/data
    - name: redis
      image: mirror.gcr.io/library/redis:7-alpine
      servicePorts:
        - 6379
      vars: {}
```
<!-- nexlayer:end -->

## Build History
<!-- nexlayer:section agent-managed=build_history -->
| Date | Status | Notes |
|------|--------|-------|
| 2026-07-16T14:50:24Z | analyzed | initial repo analysis |
| 2026-07-16T14:58:27Z | success | deployed https://fortunate-gerbil-open-webui.cloud.nexlayer.ai |
<!-- nexlayer:end -->
