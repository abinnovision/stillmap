#!/bin/bash
#MISE description="Dev setup, for the main clone or a linked git worktree"
set -euo pipefail
source "$(dirname "$0")/shared.sh"

yarn install

# Git hooks run through hk (.config/hk.pkl).
hk install --mise

# A project-scope plugin install is tied to the checkout's path, so every worktree needs
# its own. Without it, Claude Code ignores the plugins enabled in .claude/settings.json.
# No uninstall on teardown: it rewrites the tracked settings file.
if command -v claude > /dev/null 2>&1; then
	for plugin in $(node -p 'const p = require("./.claude/settings.json").enabledPlugins ?? {}; Object.keys(p).filter((id) => p[id]).join(" ")'); do
		if claude plugin install "$plugin" --scope project > /dev/null 2>&1; then
			ok "Claude Code plugin $plugin installed"
		else
			skip "Claude Code plugin $plugin not installed, run: claude plugin install $plugin --scope project"
		fi
	done
else
	skip "Claude Code not found, skipping its plugins"
fi

yarn build

ok "Dev environment setup complete"
printf "\n  Next: \033[1myarn start:dev\033[0m\n"
