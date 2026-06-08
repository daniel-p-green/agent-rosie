# $agent-rosie

**A weekly maintenance skill for keeping AI agent setups accurate, connected, and useful.**

`$agent-rosie` is a small, portable skill for the maintenance work that starts to matter once agents become part of a real operating rhythm: custom instructions, project rules, memories, scheduled tasks, Role Context Documents, connectors, plugins, MCP servers, and cross-platform drift.

It is designed for a simple habit: **thirty minutes, once a week, ideally Friday afternoon**. The point is not to rebuild an agent system every week. The point is to keep it from quietly going stale.

## Why This Exists

Ad hoc agent maintenance works until it does not.

After enough Codex threads, Claude Code sessions, ChatGPT projects, scheduled tasks, browser workflows, MCP servers, and connected apps, the environment starts accumulating small forms of drift:

- Custom instructions still reference old priorities.
- Project rules contradict global preferences.
- Memory contains facts that were true for one week and wrong the next.
- A scheduled task still runs, but its prompt no longer matches the workflow.
- A connector appears installed, but needs reauth.
- A Role Context Document no longer reflects the work actually being done.

`$agent-rosie` turns those checks into a repeatable maintenance pass.

## What It Helps Maintain

`$agent-rosie` is intentionally platform-aware rather than platform-specific. It can be used across:

- **Codex**: `AGENTS.md`, skills, project instructions, memory guidance, connector/app expectations, automation prompts.
- **Claude Code**: `CLAUDE.md`, skills, hooks, commands, MCP config, project rules, local workflows.
- **ChatGPT**: custom instructions, memory, Projects, GPTs, Tasks, connected apps.
- **Local coding agents**: IDE rules, workspace config, MCP/tool setup, shell assumptions.
- **Scheduled tasks and automations**: cadence, timezone, prompt scope, source data, output target, failure behavior.
- **Connectors and apps**: GitHub, Google Drive, Gmail, Calendar, Slack, browser tools, Zoom, MCP servers, and similar integrations.
- **Role Context Documents**: role, audience, current projects, privacy boundaries, public claims, and operating preferences.

## Quickstart

Clone the repo:

```bash
git clone https://github.com/daniel-p-green/agent-rosie.git
cd agent-rosie
```

Run the local package check:

```bash
./scripts/doctor.sh
```

Install it as a Codex skill:

```bash
mkdir -p ~/.codex/skills
cp -R . ~/.codex/skills/agent-rosie
```

Then ask the agent:

```text
Run $agent-rosie on my Codex, Claude Code, scheduled tasks, and connectors.
```

For a first pass, start with:

```text
Run a 30-minute $agent-rosie weekly maintenance pass. Use minimal safe connector checks, avoid private payloads, and end with a maintenance log.
```

## The Maintenance Loop

The default pass is deliberately short:

| Time | Focus | Outcome |
| --- | --- | --- |
| 0-3 min | Frame the pass | Scope, platforms, and output format are clear. |
| 3-8 min | Inventory | Instruction, memory, task, RCD, and connector surfaces are mapped. |
| 8-15 min | Instructions and memory | Obvious drift or contradiction is fixed or logged. |
| 15-22 min | Agents and scheduled tasks | Prompts are tightened around source, output, failure, and privacy behavior. |
| 22-28 min | Connectors | Auth and callable status are checked directly where possible. |
| 28-30 min | Closeout | A short maintenance log records changes, verification, skipped items, and next actions. |

The bias is toward verified, small improvements. A good weekly pass might only fix one stale instruction and discover one connector that needs reauth. That is still a win.

## Audit Modes

The default mode is weekly maintenance, but the repo also includes deeper modes in [`references/audit-modes.md`](references/audit-modes.md):

- **Weekly maintenance**: the normal 30-minute Friday pass.
- **Monthly deep audit**: a fuller review of instruction hierarchy, connector inventory, scheduled tasks, and RCD drift.
- **Post-failure review**: a targeted pass after an agent failure, stale output, missing connector, or silent fallback.
- **Pre-demo or public-artifact audit**: a privacy and claim-boundary check before something gets shown publicly.

## Install

Clone or copy the repo into the skills directory for the agent platform that should use it.

For Codex:

```bash
git clone https://github.com/daniel-p-green/agent-rosie.git ~/.codex/skills/agent-rosie
```

For Claude Code or plugin-style skill bundles, place the folder under the relevant `skills/` directory:

```text
skills/
  agent-rosie/
    SKILL.md
    references/
    templates/
```

Different agent platforms organize skills differently, so treat the install path as the only platform-specific part. The skill content itself is plain Markdown.

## Use

Use natural language:

```text
Run $agent-rosie on my Codex and Claude Code setup.
```

```text
Do a 30-minute agent maintenance pass. Check custom instructions, memory, scheduled tasks, and connectors.
```

```text
Review my RCD and scheduled agent prompts. Fail loud on anything that needs reauth.
```

```text
Schedule weekly agent maintenance for Friday afternoon and make the task check connectors before it claims success.
```

For platforms that support scheduled automations, start from [`templates/automation-prompt.md`](templates/automation-prompt.md).

## What A Good Run Produces

A useful `$agent-rosie` pass should end with a short maintenance log, not a vague reassurance.

Example:

```markdown
# Agent Maintenance Log

Date: 2026-06-12
Timezone: America/Chicago
Timebox: 30 minutes

## Changes Made

| Surface | Change | Verification |
| --- | --- | --- |
| Codex project instructions | Removed stale model reference and tightened browser-testing rule. | Re-read AGENTS.md and confirmed no conflicting local rule. |
| Scheduled digest task | Added connector failure reporting and absolute-date requirement. | Inspected task prompt; no connector payload read. |

## Connector Status

| Connector | Platform | Status | Minimal check | Next action |
| --- | --- | --- | --- | --- |
| GitHub | Codex | connected | Authenticated CLI status checked. | None. |
| Google Drive | ChatGPT | needs reauth | Connector settings showed expired auth. | Reauth before next document summary. |

## Next Friday

- Review RCD audience section.
- Remove retired project references from global memory after confirming no active task uses them.
```

## Repository Structure

```text
agent-rosie/
  README.md
  SKILL.md
  LICENSE
  examples/
    chatgpt-maintenance-log.md
    claude-code-maintenance-log.md
    codex-maintenance-log.md
  references/
    audit-modes.md
    platform-checks.md
    weekly-runbook.md
  scripts/
    doctor.sh
  templates/
    automation-prompt.md
    maintenance-log.md
    rcd.md
```

## Templates And Examples

- [`templates/maintenance-log.md`](templates/maintenance-log.md) gives each pass a concrete receipt: scope, changes, connector status, scheduled task status, skipped items, and next actions.
- [`templates/automation-prompt.md`](templates/automation-prompt.md) is a ready-to-adapt weekly scheduled-task prompt.
- [`templates/rcd.md`](templates/rcd.md) is a practical Role Context Document schema.
- [`examples/codex-maintenance-log.md`](examples/codex-maintenance-log.md), [`examples/claude-code-maintenance-log.md`](examples/claude-code-maintenance-log.md), and [`examples/chatgpt-maintenance-log.md`](examples/chatgpt-maintenance-log.md) show what good outputs look like across platforms.

## Local Checks

Run:

```bash
./scripts/doctor.sh
```

The doctor script checks:

- Required files.
- `SKILL.md` frontmatter and trigger phrases.
- Relative Markdown links.
- Obvious leftover cleanup markers.
- Git whitespace issues when run inside a git repo.

## Design Principles

`$agent-rosie` follows a few practical rules:

- **Verify live state.** Do not assume connectors, schedules, files, or memories are current.
- **Keep the pass bounded.** Thirty minutes is enough to catch drift if the loop is repeated.
- **Prefer small patches.** Edit the instruction or prompt that matters most rather than rewriting the whole system.
- **Separate layers.** Global instructions, project rules, memory, RCDs, and scheduled task prompts serve different jobs.
- **Fail loud.** A task that cannot access its source data should say so instead of producing a confident-looking placeholder.
- **Protect privacy.** Connector checks should use metadata or safe health checks unless content access is explicitly required.
- **Keep public claims honest.** Do not let a polished README imply that every platform integration has been exhaustively tested.

## What This Is Not

`$agent-rosie` is not:

- A connector health daemon.
- A universal installer for every agent platform.
- A replacement for platform-specific security review.
- A guarantee that all scheduled tasks are working.
- A tool that should read private email, documents, or calendars by default.

It is a maintenance workflow packaged as a skill: structured enough to repeat, lightweight enough to actually use.

## Files

- [`SKILL.md`](SKILL.md) - Trigger metadata and core workflow.
- [`references/audit-modes.md`](references/audit-modes.md) - Weekly, monthly, post-failure, and pre-demo audit modes.
- [`references/weekly-runbook.md`](references/weekly-runbook.md) - Thirty-minute maintenance sequence.
- [`references/platform-checks.md`](references/platform-checks.md) - Cross-platform inspection and connector verification notes.
- [`templates/maintenance-log.md`](templates/maintenance-log.md) - Reusable weekly log template.
- [`templates/automation-prompt.md`](templates/automation-prompt.md) - Prompt template for scheduled maintenance.
- [`templates/rcd.md`](templates/rcd.md) - Role Context Document template.
- [`examples/`](examples) - Example maintenance logs.
- [`scripts/doctor.sh`](scripts/doctor.sh) - Lightweight package validation.

## Status

Early public version. The workflow is intentionally plain Markdown and should be adapted to each agent platform's skill or instruction system. The included examples and doctor script are meant to make the package easier to evaluate, not to imply that every connector or platform has been exhaustively tested.

## License

MIT
