# Weekly Agent Maintenance Runbook

Use this runbook for a thirty-minute Friday maintenance pass. Keep the pass bounded, concrete, and verification-oriented.

## Success Criteria

- The current instruction and memory surfaces have been checked for obvious drift.
- At least the highest-value stale or conflicting instruction has been fixed or logged.
- Scheduled agents/tasks have been checked for trigger, source, output, and failure behavior.
- Connectors have been checked directly where access is available.
- A short maintenance log exists with changes, verification, skipped items, and next actions.

## Thirty-Minute Flow

### 0-3 Minutes: Scope

- Confirm the timebox, usually thirty minutes.
- Decide whether this is a light weekly pass or a deeper audit.
- Identify the platforms in scope.
- Open or create the maintenance log.

Default scope:

- Codex project instructions and memories.
- Claude Code global/project instructions and memories.
- ChatGPT custom instructions, memories, projects, GPTs, and tasks when accessible.
- Scheduled automations and agent prompts.
- Connectors, MCP servers, plugins, and apps.

### 3-8 Minutes: Inventory

Create a compact file/platform map:

| Surface | Location | Last checked | Risk |
| --- | --- | --- | --- |
| Global instructions | Path or settings page | Date | Stale preferences, contradictions |
| Project instructions | `AGENTS.md`, `CLAUDE.md`, project settings | Date | Conflicting local rules |
| Memory | Memory file or UI | Date | Old facts, sensitive or temporary context |
| RCD | Role Context Document path | Date | Outdated role, audience, priorities |
| Scheduled task | Automation/task list | Date | Broken schedule, stale prompt, silent failure |
| Connector | Settings/MCP/app config | Date | Reauth, permission drift |

### 8-15 Minutes: Instructions, Memory, And RCD

Check for:

- Stale dates, model names, file paths, branches, environments, and platform assumptions.
- Repeated guidance that could be consolidated.
- Conflicting instructions across global, project, and task layers.
- Missing preferences learned from recent work.
- Overly broad rules that cause avoidance, verbosity, or unnecessary caution.
- Sensitive details that should not be durable memory.
- Role Context Document sections that no longer reflect current work, audience, or operating constraints.

Apply small edits when safe. For uncertain items, log a proposed edit instead of rewriting important context.

### 15-22 Minutes: Agents And Scheduled Tasks

For each active task or agent, check:

- Trigger: schedule, event, or user phrase is clear.
- Scope: sources and platforms are explicit.
- Inputs: connector expectations and fallback behavior are documented.
- Output: destination, format, and privacy level are clear.
- Verification: the task checks real state before claiming success.
- Failure mode: the task reports missing auth, no data, or partial completion.
- Time handling: timezone and relative-date behavior are explicit.

Patch prompts to include concise failure reporting. Avoid turning simple tasks into large orchestration systems.

### 22-28 Minutes: Connectors

Verify connection state directly when possible:

| Connector | Minimal safe check | Notes |
| --- | --- | --- |
| GitHub | List authenticated user or repo metadata | Avoid modifying repos during maintenance. |
| Google Drive | Search or list metadata only | Avoid opening private documents unless needed. |
| Gmail | Confirm account/label metadata | Avoid reading email content unless needed. |
| Google Calendar | Check calendar list or availability metadata | Use absolute dates when reporting. |
| Slack | List workspace/channel metadata | Avoid posting unless explicitly requested. |
| Browser/Chrome | Open intended local or web target | Prefer in-app browser for local UI checks. |
| MCP servers | List tools/resources or run health check | Note missing env vars separately from auth failure. |
| Scheduled automations | Inspect enabled status and last run/error state | Do not assume "enabled" means healthy. |

Classify each as:

- `connected`
- `needs reauth`
- `misconfigured`
- `not installed`
- `not tested`
- `intentionally disabled`

### 28-30 Minutes: Closeout

Write a short maintenance log:

- Changed.
- Verified.
- Connector status.
- Skipped.
- Next actions.

If the maintenance window was skipped or only partially completed, still log the reason. This makes an every-other-week cadence explicit instead of accidental.

## Good Follow-Up Actions

- "Reauth Google Drive before next scheduled document summary."
- "Move repeated public-demo honesty rule from task prompt into project instructions."
- "Delete stale reference to retired model provider after confirming no task uses it."
- "Add failure reporting to Friday digest automation when Slack connector is unavailable."
- "Review RCD audience section next week; current role language may be stale."
