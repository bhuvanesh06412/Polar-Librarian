# The Polar Librarian
**Tagline:** *Knowledge Never Goes Offline.*

An offline-first AI research and decision-support assistant built for polar research teams operating in Antarctica and other remote, connectivity-constrained environments.

> **Disclaimer:** The Polar Librarian is a research and information-support tool. It is **not** a replacement for approved emergency procedures, trained personnel, or official operational decisions.

---

## Implemented Capabilities

- **Offline-First Local AI:** Runs local embeddings (`nomic-embed-text`) and local quantized LLM inference (`qwen3:4b`, with `qwen3:1.7b` fallback) strictly on `127.0.0.1:11434` via Ollama—zero cloud LLM API calls.
- **Intelligent PDF Processing:** Streams PDF pages via PyMuPDF (`pymupdf`), extracts document dates, cleans hyphenated/noisy text, chunks with page-level provenance (`document_id`, `document_name`, `page_number`, `chunk_id`), deduplicates via SHA-256, and flags scanned/empty or corrupt PDFs explicitly without silent discards.
- **Hybrid RAG Retrieval:** Combines BM25 keyword search (`rank-bm25`) and local cosine vector search (`ChromaDB` primary with automatic `SQLite + NumPy` fallback on Windows Application Control hosts).
- **5-Node Multi-Agent Workflow:** Structured `query_analyzer` → `retrieval_agent` → `research_agent` → `verification_agent` → `response_agent` pipeline reusing one local LLM per answerable question and skipping LLM calls deterministically when no relevant evidence exists.
- **Trust, Safety & Citation Verification:** Disarms prompt-injection directives inside PDFs, scans for active PDF script markers (`/JavaScript`, `/JS`, `/Launch`), validates cited `[E#]` tags and `.pdf` mentions against retrieved evidence, flags cross-document conflicts and outdated sources, and enforces safety refusals on unsupported medical/emergency/operational claims.
- **6-Page Research Interface:** React + Vite + Tailwind CSS + Lucide icons (`Dashboard`, `AI Research Assistant`, `Document Library`, `Evidence Explorer`, `System Settings`, `Evaluation`).

---

## Prerequisites (One-Time Online Setup)

1. **Python 3.12+** (tested on Python `3.13.15`)
2. **Node.js 20+** (tested on `v24.19.0`)
3. **Ollama** installed and running locally (`http://127.0.0.1:11434`)
4. **Pull Local Models (once while online):**
   ```powershell
   ollama pull nomic-embed-text
   ollama pull qwen3:4b
   ```

---

## Installation

### 1. Backend
```powershell
Set-Location "E:\polar libraian\backend"
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements-dev.txt
```

### 2. Frontend
```powershell
Set-Location "E:\polar libraian\frontend"
npm.cmd install
npm.cmd run build
```

### 3. Optional Configuration
Copy [`.env.example`](.env.example) to `.env` or [`config/polar_librarian.example.yaml`](config/polar_librarian.example.yaml) to `config/polar_librarian.yaml` to customize model names, chunk size, retrieval top-k, or memory limits.

---

## Running Offline

Use the provided PowerShell launcher from the project root:

```powershell
Set-Location "E:\polar libraian"
.\start_polar_librarian.ps1
```

Then open **http://127.0.0.1:5173** in your browser (API docs at **http://127.0.0.1:8000/docs**).

---

## Testing & Evaluation

### Run Automated Test Suite
```powershell
Set-Location "E:\polar libraian\backend"
.\.venv\Scripts\python.exe -m pytest -v
```

### Run 25-Question Live Benchmark
```powershell
Set-Location "E:\polar libraian\backend"
.\.venv\Scripts\python.exe -m app.evaluation.runner
```

Measured benchmark results are saved to `data/eval/latest_evaluation.json` and [`docs/EVALUATION_REPORT.md`](docs/EVALUATION_REPORT.md). See [`docs/OFFLINE_VALIDATION_REPORT.md`](docs/OFFLINE_VALIDATION_REPORT.md) and [`DEVELOPMENT_STATUS.md`](DEVELOPMENT_STATUS.md) for full details.
