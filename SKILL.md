---
name: "$agent-rosie"
description: This skill should be used when the user asks to "run $agent-rosie", "do agent maintenance", "schedule agent maintenance", "audit my AI agents", "check my Codex and Claude Code setup", "update my custom instructions", "review my memories and RCD", "tighten scheduled agent instructions", or "check whether my AI connectors are still connected".
version: 0.1.0
---

# $agent-rosie

Use this skill to run a recurring maintenance pass across AI agent platforms, including Codex, Claude Code, ChatGPT, local coding agents, scheduled tasks, project instructions, memories, connectors, and Role Context Documents (RCDs).

Treat maintenance as a practical thirty-minute operating rhythm. Prefer small, verified improvements over large rewrites. The goal is to keep an agent environment accurate, connected, and easy to trust.

## Operating Principles

- Start with live state. Inspect actual files, platform settings, connector status, schedules, task prompts, and recent failures when access is available.
- Keep the pass bounded. In a weekly maintenance window, fix the highest-value drift first and log what remains.
- Preserve working behavior. Tighten instructions without deleting useful context, hard-won preferences, or project-specific conventions.
- Separate global, project, and task-specific instructions. Avoid letting one platform's wording leak into places where it creates conflict.
- Treat connector status as unstable. Verify connection state rather than assuming OAuth, MCP, browser, Slack, Gmail, Drive, Calendar, GitHub, or similar integrations are still alive.
- Prefer concrete artifacts: updated instruction files, patched task prompts, a connector audit table, a maintenance log, and short follow-up actions.
- Keep public, demo, and shareable content privacy-safe. Do not expose local machine state, private calendar/email content, or real connector payloads unless explicitly needed.

## Maintenance Flow

### 1. Frame The Pass

Clarify or infer the maintenance scope:

- Platforms: Codex, Claude Code, ChatGPT, Gemini, Cursor, local agents, MCP servers, scheduled automations, workflow-specific bots.
- Surfaces: global custom instructions, project instructions, `AGENTS.md`, `CLAUDE.md`, memory files, RCDs, scheduled task prompts, connector settings, plugin/app configs.
- Timebox: default to thirty minutes for weekly maintenance unless the user asks for a deeper audit.
- Output: default to a short maintenance log plus any edited files or prompt patches.

When the user asks to create or update an actual scheduled automation, use the available automation tools for the platform. When no automation tool is available, produce a ready-to-paste schedule specification and note that it was not installed.

Use `templates/automation-prompt.md` when drafting a recurring maintenance task.

### 2. Inventory Current State

Build a compact map before editing:

- Global instructions and memory locations.
- Project-level instruction files.
- Role Context Document locations.
- Scheduled task or automation definitions.
- Connector/app/plugin/MCP configuration surfaces.
- Known recent failures, warnings, auth prompts, or stale references.

Use `references/platform-checks.md` for platform-specific places to inspect.
Use `references/audit-modes.md` when the user asks for a deeper audit, post-failure review, or pre-demo/public-artifact check.

### 3. Update Instructions And Memory

Review global and project instructions for:

- Stale facts, outdated dates, broken paths, retired projects, or old model/provider assumptions.
- Contradictions between global instructions and project instructions.
- Repeated preferences that can be consolidated.
- Overbroad rules that make agents less useful.
- Missing preferences discovered from recent work.
- Public/demo/judge-facing honesty constraints that should remain explicit.

Make minimal edits. Preserve useful specificity. Prefer adding dated maintenance notes when deleting context would reduce traceability.

For memory systems, distinguish:

- Stable user preferences.
- Project-specific facts.
- Recent but temporary context.
- Sensitive information that should not be promoted into durable memory.

### 4. Tighten Agents, Scheduled Tasks, And Projects

Review scheduled tasks, agent prompts, and project instructions for:

- Clear trigger conditions.
- Exact input sources.
- Connector expectations and fallback behavior.
- Output location and format.
- Privacy boundaries.
- Failure reporting behavior.
- Verification steps.
- Date/time assumptions and timezone handling.

Prefer prompts that fail loud when a connector is disconnected, source data is unavailable, or a scheduled task cannot verify its result.

### 5. Check Connectors

Verify connector health directly when possible:

- Confirm whether each connector is installed, authenticated, and callable.
- Run a minimal non-destructive check, such as listing metadata, reading a test resource, or opening the connector settings page.
- Avoid pulling private payloads unless needed for the maintenance request.
- Record the status as `connected`, `needs reauth`, `misconfigured`, `not installed`, `not tested`, or `intentionally disabled`.
- Capture the exact next action for any connector that fails.

Use `references/platform-checks.md` for connector examples and `templates/maintenance-log.md` for the audit table.

### 6. Produce The Maintenance Log

End every pass with:

- What changed.
- What was verified.
- Connector status summary.
- Items intentionally skipped.
- Follow-up actions for the next weekly pass.

Keep the log short enough to be useful. Use `templates/maintenance-log.md` when creating a saved artifact.

## Additional Resources

- `references/weekly-runbook.md` - Thirty-minute maintenance sequence and success criteria.
- `references/platform-checks.md` - Cross-platform inspection points for Codex, Claude Code, ChatGPT, scheduled tasks, MCP, and connectors.
- `references/audit-modes.md` - Weekly, monthly, post-failure, and pre-demo audit modes.
- `templates/maintenance-log.md` - Reusable maintenance log template.
- `templates/automation-prompt.md` - Ready-to-adapt scheduled automation prompt.
- `templates/rcd.md` - Role Context Document template.
- `examples/` - Example maintenance logs for Codex, Claude Code, and ChatGPT.
- `scripts/doctor.sh` - Lightweight package validation for this skill repo.
