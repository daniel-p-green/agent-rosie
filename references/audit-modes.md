# Audit Modes

Use this reference to choose the right depth for an `$agent-rosie` pass. Most weeks should stay small. Deeper audits are useful after visible drift, auth failures, platform migrations, public demos, or new recurring automations.

## Weekly Maintenance

Use for the normal Friday pass.

Timebox: 30 minutes.

Goal:

- Catch obvious drift.
- Fix one or two high-value issues.
- Verify connector status with minimal safe checks.
- Keep scheduled tasks from silently rotting.

Best outputs:

- Short maintenance log.
- Small instruction or task-prompt patch.
- Connector status table.
- One to three next actions.

Avoid:

- Rewriting all global instructions.
- Reading private connector payloads.
- Turning maintenance into a full strategy session.

## Monthly Deep Audit

Use when the agent environment has grown, platform behavior changed, or weekly passes keep finding the same class of issue.

Timebox: 60-120 minutes.

Goal:

- Review the full instruction hierarchy.
- Compare global, project, memory, RCD, and scheduled-task guidance.
- Remove retired projects and stale platform assumptions.
- Check whether recurring automations still match the user's actual workflows.
- Verify connector scopes and disabled/unused integrations.

Best outputs:

- Updated RCD.
- Consolidated instruction map.
- Connector inventory with ownership and next review date.
- List of retired prompts/tasks to delete or archive.

## Post-Failure Review

Use after an agent produces a wrong result because of stale instructions, missing context, connector failure, schedule drift, or silent fallback behavior.

Timebox: 30-60 minutes.

Goal:

- Identify the instruction, memory, connector, prompt, or schedule that failed.
- Add a guardrail that would have caught the failure earlier.
- Verify the fix against the real failure path when possible.

Best outputs:

- Brief incident note.
- Patched prompt or instruction.
- Explicit failure-reporting behavior.
- One regression-style check if the workflow is repeatable.

## Pre-Demo Or Public-Artifact Audit

Use before a public demo, workshop, judging deadline, course surface, or shareable workflow.

Timebox: 30-90 minutes.

Goal:

- Confirm claims match actual working state.
- Remove private paths, tokens, personal data, or connector payloads.
- Verify the exact route, repo, export, or artifact the audience will see.
- Make failure states clear and non-embarrassing.

Best outputs:

- Public-safe instruction/task copy.
- Verified artifact link or local path.
- Known limitations.
- No unsupported claims.

## Choosing A Mode

Default to weekly maintenance unless one of these is true:

- A connector recently failed.
- A scheduled task produced a stale or vague result.
- A public artifact is about to ship.
- A platform, model, or toolchain changed.
- The same drift shows up in two maintenance passes.
- The user asks for a full audit.
