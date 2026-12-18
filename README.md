# ❄️ The Polar Librarian
### Knowledge Never Goes Offline.

**An Offline-First AI Research Assistant with Evidence-Based Document Intelligence**

The Polar Librarian is an AI-powered document research assistant that transforms static PDF documents into an intelligent, searchable knowledge library.

Using Retrieval-Augmented Generation (RAG), locally hosted Large Language Models (LLMs), and semantic search, users can upload documents, ask questions, compare information across multiple documents, and receive evidence-supported answers — all without depending on cloud-based AI services.

---

## 🚀 Project Overview

Researchers, students, professionals, and organizations often work with hundreds of PDF documents. Finding specific information, comparing research papers, and verifying facts manually can be time-consuming.

The Polar Librarian addresses this challenge through a privacy-focused, offline-first AI system.

It processes documents locally, retrieves relevant information, and generates contextual answers using locally running AI models.

### 🎯 Our Mission

To make knowledge accessible, searchable, private, and intelligent — even without an internet connection.

---

## ✨ Key Features

- **Offline-First AI:** Run language models locally without cloud AI dependencies.
- **Intelligent PDF Processing:** Extract and process information from PDF documents.
- **Semantic Search:** Retrieve relevant information based on meaning rather than exact keywords.
- **RAG-Based Question Answering:** Generate answers using information retrieved from uploaded documents.
- **Evidence-Based Responses:** Provide supporting document references for answer verification.
- **Multi-Document Reasoning:** Retrieve and analyze information across multiple documents.
- **Cross-Document Comparison:** Compare information from different documents.
- **Privacy-Focused Architecture:** Keep document processing and AI inference local.
- **Evaluation Dashboard:** Measure answer correctness, retrieval relevance, citation accuracy, and response performance.
- **Low-Memory Design:** Use lightweight local storage and configurable retrieval settings.

---

## 🧠 How It Works

The Polar Librarian uses Retrieval-Augmented Generation (RAG).

### System Workflow

```text
          USER
            |
            v
      FRONTEND DASHBOARD
            |
            v
       FASTAPI BACKEND
            |
            v
       PDF UPLOAD
            |
            v
      TEXT EXTRACTION
            |
            v
       TEXT CHUNKING
            |
            v
     EMBEDDING GENERATION
       (Nomic Embeddings)
            |
            v
      VECTOR STORAGE
       (SQLite + NumPy)
            |
            v
      SEMANTIC RETRIEVAL
            |
            v
       LOCAL LLM
        (Qwen3)
            |
            v
     ANSWER GENERATION
            |
            v
      EVIDENCE & CITATIONS
            |
            v
          USER
```

### Processing Pipeline

1. **Document Upload:** Users upload PDF files through the application.
2. **Text Extraction:** The backend extracts readable text from documents.
3. **Chunking:** Extracted text is divided into smaller overlapping sections.
4. **Embedding Generation:** The embedding model converts text into numerical vectors.
5. **Vector Storage:** Embeddings and document metadata are stored locally.
6. **Retrieval:** The system searches for relevant document sections when a user asks a question.
7. **AI Generation:** The retrieved information is passed to the local language model.
8. **Evidence Generation:** The application presents answers with supporting document references.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Python | Backend programming |
| FastAPI | REST API framework |
| Ollama | Local AI model runtime |
| Qwen3:4b | Local language model |
| nomic-embed-text | Text embedding model |
| SQLite | Local metadata and document storage |
| NumPy | Numerical vector operations |
| RAG | Retrieval-Augmented Generation |
| HTML, CSS, JavaScript | Frontend development |

---

## 🤖 AI Models

### 1. Qwen3:4b
Used for:
- Understanding user questions.
- Contextual reasoning.
- Answer generation.
- Document-based question answering.

### 2. nomic-embed-text
Used for:
- Text embedding generation.
- Semantic document search.
- Converting document chunks into numerical representations.

### Model Configuration

| Parameter | Configuration |
|---|---|
| Primary Chat Model | qwen3:4b |
| Fallback Model | qwen3:1.7b |
| Embedding Model | nomic-embed-text |
| Context Window | 4096 |
| Chunk Size | 700 characters |
| Chunk Overlap | 120 characters |
| Top-K Retrieval | 5 |
| Embedding Batch Size | 16 |

---

## 🖥️ Application Modules

### 1. Dashboard
Displays the overall application status and system information.

### 2. AI Research Assistant
Allows users to interact with uploaded documents using natural-language questions.

### 3. Document Library
Provides PDF upload and document management functionality.

### 4. Evidence Explorer
Helps users explore supporting information and document evidence.

### 5. System Settings
Displays local AI models, retrieval configurations, storage information, and system health.

### 6. Evaluation
Measures system performance using different evaluation categories.

---

## 📊 System Evaluation

The current recorded evaluation run contains 25 test questions.

| Evaluation Metric | Recorded Result |
|---|---:|
| Questions Tested | 25 |
| Answer Correctness | 100% |
| Citation Accuracy | 100% |
| Retrieval Relevance | 100% |
| Refusal Performance | 100% |
| Average Response Time | 4215 ms |
| Peak RAM | 175.6 MB |

**Note:** These figures represent one recorded benchmark run, not a guarantee of performance across all documents, hardware configurations, or user questions.

---

## ⚙️ Installation and Setup

### Prerequisites

- Windows 10/11 or a compatible operating system.
- Python 3.10 or later (subject to dependency compatibility).
- Git.
- Ollama.
- Sufficient RAM and storage for the selected local models.

### Step 1: Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

```bash
cd The-Polar-Librarian
```

### Step 2: Create a Virtual Environment

```bash
cd backend
```

```bash
python -m venv .venv
```

Activate the environment:

```powershell
.\.venv\Scripts\Activate.ps1
```

### Step 3: Install Dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Install and Start Ollama

Install Ollama and ensure its local service is running.

Pull the required models:

```bash
ollama pull qwen3:4b
```

```bash
ollama pull nomic-embed-text
```

### Step 5: Start the Backend

From the backend directory:

```bash
python -m uvicorn app.main:app --host 127.0.0.1 --port 8000
```

The backend should start on the local machine.

API documentation is available through the FastAPI Swagger interface at:

`http://127.0.0.1:8000/docs`

### Step 6: Start the Frontend

Open the frontend directory and follow the appropriate startup instructions for the frontend framework used in this repository.

Ensure the frontend API configuration points to the local FastAPI backend.

---

## 🔒 Privacy and Security

Privacy is one of the main design principles of The Polar Librarian.

- Local language model inference.
- Local document processing.
- Local database storage.
- No mandatory cloud AI API.
- Reduced dependency on external services.
- Private document handling.

**Important:** Offline inference does not automatically guarantee complete security. Device security, file permissions, backups, and network configuration must also be considered.

---

## 🌍 Real-World Applications

| Domain | Application |
|---|---|
| Education | Academic research and study material analysis |
| Healthcare | Searching medical research literature |
| Legal | Reviewing and comparing legal documents |
| Industry | Technical manuals and documentation analysis |
| Research | Scientific paper analysis |
| Libraries | Offline digital knowledge management |

---

## 💡 What Makes It Different?

Traditional document readers allow users to search and read documents manually.

Cloud-based AI research tools may require uploading confidential documents to external services.

The Polar Librarian combines:

- Local AI inference.
- Semantic document retrieval.
- Evidence-based answer generation.
- Multi-document analysis.
- Offline-first architecture.
- Privacy-focused document management.

Our goal is to transform ordinary documents into an intelligent local knowledge system.

---

## 🔮 Future Enhancements

- Support for scanned PDFs using OCR.
- Multilingual document understanding.
- Improved multi-document reasoning.
- Advanced document comparison.
- Better retrieval accuracy.
- Additional lightweight language models.
- Document export and report generation.
- Advanced evidence visualization.
- Expanded evaluation datasets.
- Improved cross-platform deployment.

---

## 👥 Project Team

**Project Name:** The Polar Librarian

**Project Category:** Artificial Intelligence / RAG / Offline AI

**Project Focus:** Intelligent Document Research and Knowledge Management

**Developed for:** Hackathon Project

---

## 🏁 Conclusion

The Polar Librarian demonstrates how locally hosted AI and Retrieval-Augmented Generation can transform static PDF documents into an intelligent, searchable knowledge library.

By combining privacy-focused processing, semantic retrieval, and evidence-supported AI responses, the system aims to make research faster, smarter, and more accessible.

### ❄️ The Polar Librarian
**Knowledge Never Goes Offline.**

---

*Built with Python, FastAPI, Ollama, Qwen3, Nomic Embeddings, SQLite, and RAG.*
