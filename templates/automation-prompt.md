# Weekly Agent Maintenance Automation Prompt

Use this template when creating a recurring `$agent-rosie` task in an agent platform that supports scheduled automations.

## Schedule

- Cadence: Weekly
- Preferred day: Friday
- Preferred time: Friday afternoon
- Timezone:
- Expected duration: 30 minutes

## Prompt

Run a 30-minute `$agent-rosie` maintenance pass.

Scope:

- Check global and project instructions for stale facts, contradictions, and missing preferences.
- Review memory for durable preferences versus temporary or sensitive context.
- Review the Role Context Document if one exists.
- Inspect scheduled agents/tasks for clear trigger, source, output, timezone, privacy, and failure behavior.
- Check connector status using minimal safe checks. Do not read private payload content unless explicitly required.

Required behavior:

- Verify live state where tools or settings are available.
- Use absolute dates when referring to current, recent, or next scheduled work.
- Fail loud if a connector is unavailable, auth is expired, source data cannot be reached, or a scheduled task cannot be inspected.
- Do not claim completion for any platform or connector that was not actually checked.
- Keep the pass bounded to 30 minutes and log skipped items.

Output:

- Maintenance log with changes made, verification performed, connector status, skipped items, and next actions.
- Any proposed edits that require human approval.

Connector status labels:

- `connected`
- `needs reauth`
- `misconfigured`
- `not installed`
- `not tested`
- `intentionally disabled`

Privacy:

- Prefer metadata and settings checks.
- Avoid reading private email, documents, calendar details, direct messages, payment details, tokens, or local secrets unless the user explicitly asks.
