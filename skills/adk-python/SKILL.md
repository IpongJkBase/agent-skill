---
name: adk-python
description: Use when building/running AI agents with Google Agent Development Kit (ADK) for Python (google-adk) installed in this workspace. Covers local venv path, adk CLI, and key requirements. Not for AdKit ads.
---

# Google ADK Python (adk-python)

- Repo (shallow, blobless): `~/workspace/ai-tools/adk-python/`
- Installed package: `google-adk 2.16.1` (verified 2026-12-16, `adk --version` -> `adk, version 2.16.1`; `from google.adk import Agent` OK)
- Venv: `~/workspace/ai-tools/adk-python/.venv/` — use its `bin/python` and `bin/adk`, not system python.
- What it is: code-first Python framework for building/evaluating/deploying AI agents (multi-agent, tools, sessions/memory, workflow runtime). Optimized for Gemini, model-agnostic.
- Key/account: running an agent needs a model credential — Gemini API key (env, supplied by user via secure route, never in chat/files) or Google Cloud/Vertex credentials. No key was entered and no login was done at install time; import/`--help`/`--version` work without a key.
- Related: `google-genai` SDK venv at `~/workspace/ai-tools/python-genai/.venv/` (3.10.0); for Gemini API coding patterns use the existing `gemini-api-dev` skill instead of duplicating it.
- Do not run repo setup/install scripts blindly; official package is `pip install google-adk` (Python 3.11+; this VM 3.12).
