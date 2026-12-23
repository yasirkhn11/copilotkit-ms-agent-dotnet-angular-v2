#!/usr/bin/env bash
# HARNESS: starts Microsoft Agent Framework (.NET) + Angular on its harness ports (QA-RULES §4: never 3000/8000).
#   8811 .NET agent (backend/AGUIServer: the main .NET quickstart's Program.cs; the Angular quickstart shows none)
#   8813 page agents (backend/PageAgents, .NET: Sub-agents and Readables pages; HARNESS)
#   8810 Copilot Runtime (frontend/server.ts), 4810 ng serve
#   4811 frontend-headless (Headless UI page), 8812 + 4812 frontend-genui (Components and surfaces pages)
# Keys: backend/.env (OPENAI_API_KEY; exported here so the .NET agent reads it, as an alternative to the doc's
# `dotnet user-secrets set`), frontend/.env.intelligence (CPK_INTELLIGENCE_API_KEY, Threads pages).
cd "$(dirname "$0")"
mkdir -p logs
if [ -f backend/.env ]; then set -a; . backend/.env; set +a; fi
(cd backend/AGUIServer && dotnet run > ../../logs/backend-8811.log 2>&1) &
(cd backend/PageAgents && PAGE_AGENT_PORTS=8813 dotnet run > ../../logs/page-agents-8813.log 2>&1) &
echo "waiting for the agent on :8811 ..."
for _ in $(seq 1 90); do
  curl -s -o /dev/null http://localhost:8811/ && break   # POST-only endpoint: any HTTP answer (405) means up
  sleep 2
done

(cd frontend && npx tsx server.ts > ../logs/runtime-8810.log 2>&1) &
(cd frontend && npm start > ../logs/angular-4810.log 2>&1) &
(cd frontend-headless && npm start > ../logs/angular-headless-4811.log 2>&1) &  # HARNESS: isolated Headless UI app
(cd frontend-genui && npx tsx server.ts > ../logs/runtime-genui-8812.log 2>&1) &  # HARNESS: Components and surfaces runtime
(cd frontend-genui && npm start > ../logs/angular-genui-4812.log 2>&1) &  # HARNESS: Components and surfaces app
wait
