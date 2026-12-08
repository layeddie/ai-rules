#!/usr/bin/env bash
# Exercise agent-entry generation without real Git operations or dependency setup.
set -euo pipefail

rules_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
fixture_root="$(mktemp -d "${TMPDIR:-/tmp}/ai-rules-init.XXXXXX")"
trap 'rm -rf "$fixture_root"' EXIT
mkdir -p "$fixture_root/bin" "$fixture_root/projects"
cat > "$fixture_root/bin/git" <<'GIT'
#!/usr/bin/env bash
exit 0
GIT
chmod +x "$fixture_root/bin/git"

cd "$fixture_root/projects"
PATH="$fixture_root/bin:$PATH" bash "$rules_root/scripts/init_project.sh" sample "$rules_root" none > "$fixture_root/init.log" 2>&1
project="$fixture_root/projects/sample"
test -L "$project/ai-rules"
test -f "$project/ai-rules/docs/elixir-coding-standard.md"
grep -Fq 'ai-rules/docs/elixir-coding-standard.md' "$project/AGENTS.md"
grep -Fq 'planning, implementation and review' "$project/AGENTS.md"

# Existing project instructions must survive a later initializer invocation.
printf '%s\n' '# Existing project guidance' 'Keep this instruction.' > "$project/AGENTS.md"
cp "$project/AGENTS.md" "$fixture_root/expected-agents.md"
PATH="$fixture_root/bin:$PATH" bash "$rules_root/scripts/init_project.sh" sample "$rules_root" none > "$fixture_root/reinit.log" 2>&1
cmp "$project/AGENTS.md" "$fixture_root/expected-agents.md"
# A dangling link is still project-owned guidance: do not follow it on write.
rm "$project/AGENTS.md"
ln -s missing-instructions.md "$project/AGENTS.md"
PATH="$fixture_root/bin:$PATH" bash "$rules_root/scripts/init_project.sh" sample "$rules_root" none > "$fixture_root/symlink.log" 2>&1
test -L "$project/AGENTS.md"
test ! -e "$project/missing-instructions.md"
echo 'PASS: standard pointer, existing-file preservation and dangling-link preservation'
