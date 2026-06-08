# Platform Checks

Use this reference to decide where to inspect and what to verify during cross-platform agent maintenance. Prefer live verification over assumptions.

## Codex

Check:

- Project `AGENTS.md` or equivalent local instruction files.
- Workspace-specific instructions supplied in the active thread.
- Memory references and project-specific memory guidance.
- Available skills and plugin capabilities.
- Automation tools when the user asks to create, update, view, or delete automations.
- Connector/app/MCP tools relevant to recurring workflows.

Verify:

- Instruction hierarchy is not contradictory.
- Project path and output path assumptions are current.
- Relevant skills trigger only when useful.
- Connector expectations are explicit in task prompts.
- Browser inspection uses the in-app Browser plugin when requested or appropriate.

## Claude Code

Check:

- Global `CLAUDE.md` or user-level Claude instructions.
- Repository `CLAUDE.md` and project-specific instruction files.
- Plugin skill directories and `SKILL.md` metadata.
- Hooks, commands, MCP server config, and scheduled workflows if present.
- Memory or context files used by local Claude workflows.

Verify:

- Skill descriptions include concrete trigger phrases.
- Skill bodies use concise imperative instructions.
- Hooks and commands have clear failure modes.
- MCP server configs do not depend on stale env vars.
- Project instructions override global defaults only where necessary.

## ChatGPT

Check when accessible:

- Custom instructions.
- Memory.
- Projects and project instructions.
- GPT instructions and actions.
- Tasks, scheduled reminders, or recurring automations.
- Connected apps such as Gmail, Google Drive, Calendar, Slack, GitHub, Zoom, or browser tools.

Verify:

- Memory contains stable preferences rather than temporary facts.
- Project instructions are narrower than global instructions.
- Tasks include timezone, output destination, and failure behavior.
- Connectors are authenticated and can perform minimal safe checks.

## Cursor, IDE Agents, And Local Coding Assistants

Check:

- Workspace rules, `.cursorrules`, `.cursor/rules`, or equivalent.
- Repo instructions such as `AGENTS.md`, `CLAUDE.md`, or assistant-specific config.
- MCP/tool config and environment assumptions.
- Local scripts or commands used by agents.

Verify:

- Rules do not duplicate or conflict with repo instructions.
- Commands are still installed and on `PATH`.
- Model/provider keys are separated from agent/platform auth.
- Dangerous tools or write permissions are intentional.

## Scheduled Tasks And Automations

Check:

- Enabled/disabled status.
- Schedule and timezone.
- Last run and last failure when visible.
- Prompt/instructions.
- Input connectors.
- Output target.
- Notification path.

Verify:

- The task can detect missing auth or missing source data.
- The task reports partial completion.
- The task avoids silent success.
- Absolute dates are used when reporting current or relative time.
- Private content is not routed to public outputs.

## Connectors, Apps, Plugins, And MCP Servers

Check:

- Installed status.
- Authenticated account/workspace.
- Permissions/scopes.
- Minimal callable operation.
- Last known error.
- Whether the connector is intentionally disabled.

Minimal safe checks:

- List tool/resource metadata.
- List account/workspace metadata.
- Open settings page.
- Read a harmless test object or public/non-sensitive metadata.
- Run a health check command.

Avoid:

- Posting messages.
- Sending emails.
- Creating calendar events.
- Modifying files.
- Pulling private payload contents unless the user requested it.

## Role Context Document (RCD)

Check:

- Current role or operating identity.
- Key projects and audiences.
- Workflows that should be prioritized.
- Claims that should remain honest and source-backed.
- Privacy boundaries.
- Preferred output formats.
- Known toolchain constraints.

Verify:

- The RCD reflects current work, not an old season of work.
- Role wording is concrete and not inflated.
- Public-facing examples are still true.
- Sensitive details are absent or intentionally included.
