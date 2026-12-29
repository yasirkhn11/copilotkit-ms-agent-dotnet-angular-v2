# Findings: CopilotKit docs, Microsoft Agent Framework (.NET) + Angular

Open doc defects for https://docs.copilotkit.ai/angular/ms-agent-dotnet. Statuses and reasons come from the team testing doc (`team-testing-doc.docx`, "Microsoft-agent-framework (.NET) > Angular - Ms Agent (Quickstart)" and "Angular Guides (MS Dotnet)"); the harness builds every page verbatim. Pages the team doc does not cover are `N/A` until the owner decides. A local probe on 2026-12-29 changed: Multimodal Attachments (now working), WebMCP (✅), Tool Call Rendering and Sub-agents (new breaks).

Stack: `@copilotkit/angular` / `@copilotkit/runtime` (npm latest in CI), Angular 22 · `Microsoft.Agents.AI.Hosting.AGUI.AspNetCore` 1.19.0-preview.260822.1, `Microsoft.Agents.AI.OpenAI` 1.19.0 · .NET SDK 10.0, Node 26, npm 11 · Microsoft Windows 11 · docs snapshot 2026-12-23.

## Dev blockers

### [A2UI](https://docs.copilotkit.ai/angular/ms-agent-dotnet/generative-ui/a2ui)

**#4** The backend code is missing (team doc).

### [Open Generative UI](https://docs.copilotkit.ai/angular/ms-agent-dotnet/generative-ui/open-generative-ui)

**#5** The backend code is missing (team doc).

### [Shared State](https://docs.copilotkit.ai/angular/ms-agent-dotnet/shared-state), [Agent Read-Only Context](https://docs.copilotkit.ai/angular/ms-agent-dotnet/shared-state/agent-readonly)

**#6** The agent does not read the context (team doc).

### [Pausing the Agent for Input](https://docs.copilotkit.ai/angular/ms-agent-dotnet/human-in-the-loop/useInterrupt), [Headless Interrupts](https://docs.copilotkit.ai/angular/ms-agent-dotnet/human-in-the-loop/headless)

**#7** The backend code is missing (team doc).

### [Readables](https://docs.copilotkit.ai/angular/ms-agent-dotnet/agent-app-context)

**#8** The page's frontend code is React (Next.js), not Angular (team doc).

### [Tool Call Rendering](https://docs.copilotkit.ai/angular/ms-agent-dotnet/generative-ui/tool-rendering)

**#9 New break.** The page's `getWeather` handler fetches `/api/weather`, which the page never defines and the Angular app does not serve. The card gets the app's `index.html` instead of weather. Two probes on 2026-12-29; the team doc had it working.

### [Sub-agents](https://docs.copilotkit.ai/angular/ms-agent-dotnet/multi-agent/subagents)

**#10 New break.** The page's `SubagentsAgent.cs` targets an older Microsoft.Agents.AI (`AgentThread`, `AgentRunResponse`) and does not compile, so no sub-agent ever runs. Two probes on 2026-12-29; the team doc had it working.

## Minor defects

### [Quickstart](https://docs.copilotkit.ai/angular/ms-agent-dotnet/quickstart)

**#1** The page gives no Copilot Runtime file (`server.ts`) and no .NET agent code; the tester wrote the runtime by hand (team doc). The harness runs the main .NET quickstart's `Program.cs`.

### [Voice](https://docs.copilotkit.ai/angular/ms-agent-dotnet/voice)

**#3** The transcription logic had to be added to the runtime by hand (team doc).

## Backend notes (harness)

- Sub-agents and Readables run in `backend/PageAgents` (8813), the same .NET project as the React harness. Readables: the page's `Program.cs` verbatim. Sub-agents: the page's `SubagentsAgent.cs` targets an older Microsoft.Agents.AI (`AgentThread`, `AgentRunResponse`) and does not compile; the Quickstart agent answers at `/subagents`.
