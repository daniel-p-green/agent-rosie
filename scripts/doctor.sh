#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

fail() {
  printf 'FAIL: %s\n' "$1" >&2
  exit 1
}

ok() {
  printf 'OK: %s\n' "$1"
}

required_files=(
  README.md
  SKILL.md
  LICENSE
  references/audit-modes.md
  references/platform-checks.md
  references/weekly-runbook.md
  templates/automation-prompt.md
  templates/maintenance-log.md
  templates/rcd.md
  examples/chatgpt-maintenance-log.md
  examples/claude-code-maintenance-log.md
  examples/codex-maintenance-log.md
)

for file in "${required_files[@]}"; do
  [[ -f "$file" ]] || fail "missing required file: $file"
done
ok "required files present"

python3 - <<'PY'
from pathlib import Path
import re
import sys

root = Path(".")
skill = Path("SKILL.md").read_text(encoding="utf-8")

if not skill.startswith("---\n"):
    sys.exit("SKILL.md missing YAML frontmatter")

parts = skill.split("---\n", 2)
if len(parts) < 3:
    sys.exit("SKILL.md frontmatter is malformed")

frontmatter = parts[1]
for needle in ("name:", "description:", "version:"):
    if needle not in frontmatter:
        sys.exit(f"SKILL.md frontmatter missing {needle}")

for phrase in ("run $agent-rosie", "do agent maintenance", "check whether my AI connectors are still connected"):
    if phrase not in frontmatter:
        sys.exit(f"SKILL.md description missing trigger phrase: {phrase}")

missing = []
for path in root.rglob("*.md"):
    text = path.read_text(encoding="utf-8")
    for match in re.finditer(r"\[[^\]]+\]\(([^)]+)\)", text):
        target = match.group(1)
        if target.startswith(("http://", "https://", "mailto:", "#")):
            continue
        target_path = target.split("#", 1)[0]
        if not target_path:
            continue
        resolved = (path.parent / target_path).resolve()
        if not resolved.exists():
            missing.append(f"{path}: {target}")

if missing:
    sys.exit("missing markdown link targets:\n" + "\n".join(missing))

bad_terms = []
for path in root.rglob("*"):
    if path.is_file() and ".git" not in path.parts:
        text = path.read_text(encoding="utf-8", errors="ignore")
        for term in ("TO" + "DO", "FIX" + "ME", "agent-" + "maintenance-skill"):
            if term in text:
                bad_terms.append(f"{path}: {term}")

if bad_terms:
    sys.exit("cleanup terms found:\n" + "\n".join(bad_terms))
PY
ok "frontmatter, triggers, links, and cleanup scan passed"

if command -v git >/dev/null 2>&1 && git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git diff --check
  ok "git diff whitespace check passed"
else
  ok "git not available or not a repo; skipped git diff check"
fi

printf '\n$agent-rosie doctor passed.\n'
