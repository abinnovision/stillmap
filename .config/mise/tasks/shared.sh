#!/bin/bash
# Shared helpers for the tasks in this folder. Sourced, never executed: it stays
# non-executable so mise does not list it as a task.
# shellcheck disable=SC2034 # The variables below are consumed by the sourcing scripts.

TASKS=.config/mise/tasks
cd "$(dirname "${BASH_SOURCE[0]}")/../../.." || exit 1

if [ -t 1 ] && [ -z "${NO_COLOR:-}" ]; then
	GREEN='\033[0;32m'
	YELLOW='\033[0;33m'
	RED='\033[0;31m'
	NC='\033[0m'
else
	GREEN='' YELLOW='' RED='' NC=''
fi

ok() { printf "${GREEN}✓${NC} %s\n" "$1"; }
skip() { printf "${YELLOW}⏭${NC} %s\n" "$1"; }
fail() { printf "${RED}✗${NC} %s\n" "$1"; }
info() { printf "\n==> %s\n" "$1"; }

# How many consecutive host ports a checkout owns, and the stride of the allocation grid.
PORT_BLOCK_SIZE=25

# --- container runtime -------------------------------------------------------------
# Detected when this file is sourced. COMPOSE_CMD is an array to survive word-splitting,
# and stays empty when nothing is installed: guard every use on CONTAINER_RUNTIME, since
# "${COMPOSE_CMD[@]}" on an empty array aborts under `set -u`.
if command -v podman > /dev/null 2>&1; then
	CONTAINER_RUNTIME="podman"
elif command -v docker > /dev/null 2>&1; then
	CONTAINER_RUNTIME="docker"
else
	CONTAINER_RUNTIME=""
fi
COMPOSE_CMD=()
if [ -n "$CONTAINER_RUNTIME" ]; then COMPOSE_CMD=("$CONTAINER_RUNTIME" compose); fi

# --- git worktrees -----------------------------------------------------------------
# git-dir and git-common-dir differ only in a linked worktree.
is_linked_worktree() {
	[ "$(git rev-parse --git-dir 2> /dev/null)" != "$(git rev-parse --git-common-dir 2> /dev/null)" ]
}

# Path of the main clone: the first `git worktree list` entry. awk reads to the end
# instead of exiting on the match: with many worktrees an early exit sends git a SIGPIPE,
# which fails the pipeline under `pipefail`.
main_worktree_dir() {
	git worktree list --porcelain 2> /dev/null | awk '/^worktree / && !found {print substr($0, 10); found = 1}'
}

# --- .env files --------------------------------------------------------------------
drop_env_key() {
	local file="$1" key="$2" tmp
	[ -f "$file" ] || return 0
	tmp="$(mktemp)" || return 1
	grep -vE "^${key}=" "$file" > "$tmp" || true
	mv "$tmp" "$file"
}

set_env_key() {
	local file="$1" key="$2" value="$3"
	drop_env_key "$file" "$key"
	printf '%s=%s\n' "$key" "$value" >> "$file"
}

# Value of KEY, or nothing. Reads the file, never an ambient variable of the same name.
get_env_key() {
	local file="$1" key="$2"
	[ -f "$file" ] || return 0
	# `|| true`: with `pipefail` a non-matching grep fails the pipeline and aborts the
	# caller under `set -e`. A missing key is the normal first-setup case.
	grep -E "^${key}=" "$file" | head -n 1 | cut -d= -f2- || true
}

# Drop one pair of surrounding double or single quotes, if present. .env stores values
# verbatim, quotes included, but the scripts compare and compute with the bare value.
strip_env_quotes() {
	local v="$1"
	case "$v" in
		\"*\" | \'*\') v="${v:1:${#v}-2}" ;;
	esac
	printf '%s' "$v"
}

# --- .env.example markers ----------------------------------------------------------
# The offset is (0|[1-9][0-9]*) because bash reads a leading zero as octal: "@port(010)"
# would mean 8, and "@port(08)" is a fatal "value too great for base".
# "@resolve(name arg)" passes everything after the first space as the argument. It cannot
# contain ")", nor "@port(", which the raw-line @port checks in setup-env.sh and ports.sh
# would pick up. Nothing else validates marker syntax.
RESOLVE_ARG_RE='\(([A-Za-z_][A-Za-z0-9_]*) ([^)]+)\)'
ENV_MARKER_RE="@(optional|resolve(${RESOLVE_ARG_RE})?|port\((0|[1-9][0-9]*)\))"

# Print "KEY<TAB>MARKERS" for every marked line, in file order.
env_example_markers() {
	local example="$1" line
	[ -f "$example" ] || return 0
	while IFS= read -r line || [ -n "$line" ]; do
		if [[ "$line" =~ ^([A-Za-z_][A-Za-z0-9_]*)=.*[[:space:]]#[[:space:]]*((${ENV_MARKER_RE}[[:space:]]*)+)$ ]]; then
			printf '%s\t%s\n' "${BASH_REMATCH[1]}" "${BASH_REMATCH[2]}"
		fi
	done < "$example"
}

# Lowercase, squeeze anything outside [a-z0-9-] to '-', trim.
normalize_slug() {
	printf '%s' "$1" | tr '[:upper:]' '[:lower:]' | tr -cs 'a-z0-9-' '-' | sed -E 's/^-+|-+$//g'
}

# True if something is listening on 127.0.0.1:$1, via bash's /dev/tcp (no external tool).
# The subshell closes the connection again.
port_in_use() {
	(exec 3<> "/dev/tcp/127.0.0.1/$1") 2> /dev/null
}
