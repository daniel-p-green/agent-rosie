# Agent Maintenance Log

Date: 2026-06-12
Timezone: America/Chicago
Timebox: 30 minutes
Maintainer: ChatGPT

## Scope

Platforms checked:

- Codex: no
- Claude Code: no
- ChatGPT: yes
- Other: none

Surfaces checked:

- Instructions: custom instructions and one Project
- Memory: visible saved memories
- RCD: pasted review excerpt only
- Scheduled tasks/agents: Tasks
- Connectors: Google Drive, Gmail, Calendar

## Changes Made

| Surface | Change | Verification |
| --- | --- | --- |
| Project instructions | Added instruction to use absolute dates in weekly summaries. | Re-opened Project instructions and confirmed wording. |
| Task prompt | Added failure reporting for unavailable Drive connector. | Inspected task prompt; no Drive documents opened. |

## Connector Status

| Connector | Platform | Status | Minimal check | Next action |
| --- | --- | --- | --- | --- |
| Google Drive | ChatGPT | connected | Metadata search succeeded. | None. |
| Gmail | ChatGPT | needs reauth | Connector settings showed expired authentication. | Reauth before next inbox triage. |
| Google Calendar | ChatGPT | not tested | Out of scope for this pass. | Check next pass if scheduling tasks are active. |

## Scheduled Tasks And Agents

| Task or agent | Status | Prompt/source issue | Verification | Next action |
| --- | --- | --- | --- | --- |
| Weekly document summary | connected | Missing Drive failure note before patch. | Task prompt updated. | Confirm next run reports skipped docs explicitly. |

## Notes

- Skipped: reading email and Drive document content.
- Uncertain: Calendar connector not tested.
- Privacy-sensitive items avoided: no email bodies or document text read.

## Next Friday

- Reauth Gmail or mark Gmail triage task intentionally disabled.
