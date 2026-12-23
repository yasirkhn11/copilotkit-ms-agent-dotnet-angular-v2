# Microsoft Agent Framework (.NET) + angular harness

<!-- GENERATED from registry.json by 2-shared/qa-kit/registry.py. Do not edit: change the registry entry. -->

Docs QA harness for CopilotKit + Microsoft Agent Framework (.NET) (angular): https://docs.copilotkit.ai/angular/ms-agent-dotnet. One route per doc page, doc code verbatim, one clip per working page. The goal is to find doc defects; fixes that hide one are banned.

## Rules

`.qa/` is the vendored copy of the shared tooling and rules (written by the sync script; never edit it here). Only the core is always loaded; open the pack for the job at hand.

@.qa/rules/CORE.md

- Building or changing a page, probing, findings: [.qa/rules/packs/build.md](.qa/rules/packs/build.md)
- Recorder actions and clips: [.qa/rules/packs/clip.md](.qa/rules/packs/clip.md)
- Doc drift and versions: [.qa/rules/packs/drift.md](.qa/rules/packs/drift.md)

Every clip is watched by a person before it is uploaded. Never review, score or summarise a recorded clip, and never build anything that does.

## This harness

- Ports (never 3000 / 8000):
  - **4810**: frontend (ng serve)
  - **4811**: ng serve for frontend-headless/ (Headless UI page only)
  - **4812**: ng serve for frontend-genui/ (Components and surfaces pages)
  - **8810**: Copilot Runtime (frontend/server.ts): /api/copilotkit plus /threads, /voice, /auth mounts
  - **8811**: agent (backend/AGUIServer, .NET: the main .NET quickstart's Program.cs, mapped at /)
  - **8812**: Copilot Runtime for frontend-genui/ (frontend-genui/server.ts)
  - **8813**: page agents (backend/PageAgents, .NET): Sub-agents and Readables pages
- Keys: `OPENAI_API_KEY`, `CPK_INTELLIGENCE_API_KEY`. Names in `.env.example`; values in gitignored env files locally and GitHub secrets in CI. Never print or commit them.
- Copied from ms-agent-python/angular: the guide pages' Angular code is the same on both doc trees; the agent is .NET (backend/AGUIServer), not Python.
- Angular has no server route, so the Copilot Runtime is its own Node process (`frontend/server.ts`, 8810); it binds the .NET agent (8811) with `HttpAgent`.
- The Angular quickstart shows no .NET agent code: backend/AGUIServer is the main .NET quickstart's Program.cs (HARNESS).
- The Headless UI page runs alone in `frontend-headless/` (4811); the Components and surfaces pages in `frontend-genui/` (4812, runtime 8812).
- OPENAI_API_KEY: backend/.env, exported by start-all.sh for the .NET agent (the doc uses a .NET user secret); `frontend/.env.intelligence` (`CPK_INTELLIGENCE_API_KEY`, Threads pages).
- Page statuses are taken from the team QA doc (Angular Guides (MS Dotnet)), not probed; pages it does not cover are N/A until the owner decides.
- Start everything: `bash start-all.sh`. Recorder: `autorecorder/` (`npm run record -- --pages=<id>`, `doctor`); `autorecorder/core/` is generated, never edited here.
- `assignment.json` is the single record per page: status, findings, and for a working page its clip.

## Working from this repo alone

The rules mention files of the pipeline workspace (`registry.json`, `2-shared/qa-kit/sync.sh`, `registry.py`, `3-output/`). Without that workspace:
- Shared tools are in `.qa/`: `python .qa/pages/deliver.py`, `node .qa/tools/drift.mjs`, `npx tsx ../.qa/tools/probe.mts` (from `autorecorder/`).
- Put downloaded CI runs and approved clips in `out/<YYYY-MM-DD>/runs/` and `out/<YYYY-MM-DD>/deliver/` (gitignored), in place of `3-output/<date>/`.
- Ports, CI settings, the rules and `autorecorder/core/` are set in the pipeline workspace: never edit them here; ask the owner.
