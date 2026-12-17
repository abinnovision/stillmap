#!/bin/bash
#MISE description="Remove this checkout's build output and node_modules"
#USAGE flag "--main" help="Allow tearing down the main clone"
#
# Undo setup-dev: `yarn clean`, then node_modules. Hooks run it unattended in a linked
# worktree; the main clone needs --main.
set -euo pipefail
source "$(dirname "$0")/shared.sh"

info "Tearing down the dev environment..."

if ! is_linked_worktree && [ "${usage_main:-}" != true ]; then
	skip "This is the main clone, leaving node_modules alone"
	skip "To remove it anyway: mise run teardown-dev --main"
	exit 0
fi

if [ -d node_modules ]; then
	yarn clean || skip "yarn clean failed, continuing the teardown"
else
	skip "No node_modules, skipping yarn clean"
fi

# The turbo cache stays: turbo shares the main clone's cache with every worktree.
rm -rf node_modules/ {examples,packages}/*/node_modules/ .yarn/install-state.gz
ok "Removed node_modules"
