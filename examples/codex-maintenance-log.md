# Agent Maintenance Log

Date: 2026-06-12
Timezone: America/Chicago
Timebox: 30 minutes
Maintainer: Codex

## Scope

Platforms checked:

- Codex: yes
- Claude Code: no
- ChatGPT: no
- Other: none

Surfaces checked:

- Instructions: project `AGENTS.md`, active thread instructions
- Memory: memory guidance only, no memory edits
- RCD: not present in this repo
- Scheduled tasks/agents: not inspected
- Connectors: GitHub CLI

## Changes Made

| Surface | Change | Verification |
| --- | --- | --- |
| `AGENTS.md` | Added clearer browser-testing rule for local UI checks. | Re-read file and confirmed no conflicting local instruction. |
| Project output guidance | Clarified that public deliverables belong in `outputs/`. | Checked current workspace structure. |

## Connector Status

| Connector | Platform | Status | Minimal check | Next action |
| --- | --- | --- | --- | --- |
| GitHub CLI | Codex | connected | `gh auth status` returned authenticated account. | None. |
| Browser plugin | Codex | not tested | No browser target in this pass. | Test next time UI work is in scope. |

## Scheduled Tasks And Agents

| Task or agent | Status | Prompt/source issue | Verification | Next action |
| --- | --- | --- | --- | --- |
| None inspected | not tested | Not in scope. | Not checked. | Include automation list in next monthly audit. |

## Notes

- Skipped: global Codex memory edits.
- Uncertain: no RCD found in workspace.
- Privacy-sensitive items avoided: no connector payloads read.

## Next Friday

- Decide whether a personal RCD should live in the global instructions folder or project-specific docs.
