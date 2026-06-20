#!/usr/bin/env bash
# Shared configuration for the migration-showcase scripts. Source this; do not run it:
#   source "$(dirname "${BASH_SOURCE[0]}")/config.sh"
#
# Every machine/identity-specific value lives here, so re-targeting the demo to a
# different account, repo set, ports, or checkout is a one-file edit. Each value
# honours an environment override and otherwise defaults to what was recorded —
# sourcing this with no env set reproduces the original showcase exactly.

# Repo checkout root, derived from this file's location (showcase/scripts/config.sh)
# rather than a hardcoded absolute path, so it works from any clone. Prefer git
# (symlink- and CWD-safe), fall back to the relative path for a non-git checkout.
_here="$(dirname "${BASH_SOURCE[0]:-$0}")"
REPO_ROOT="${BIFROST_REPO_ROOT:-}"
[ -n "$REPO_ROOT" ] || REPO_ROOT="$(git -C "$_here" rev-parse --show-toplevel 2>/dev/null || true)"
[ -n "$REPO_ROOT" ] || REPO_ROOT="$(cd "$_here/../.." && pwd)"
unset _here

# GitHub identity + the public repos created during the recording.
OWNER="${SHOWCASE_OWNER:-olafkfreund}"
REPOS=(contoso-payments northwind-logistics fabrikam-identity)
BOARD_NUMBER="${SHOWCASE_BOARD:-8}"
BOARD_URL="github.com/users/$OWNER/projects/$BOARD_NUMBER"

# Working dir for captured reports / clips / videos.
SHOW="${SHOWCASE_DIR:-/tmp/bifrost-show}"

# Local service ports: the commit-enabled API (migrate.sh), the portal API, and
# the portal dev server the recorder drives.
COMMIT_API_PORT="${BIFROST_COMMIT_API_PORT:-8097}"
PORTAL_API_PORT="${BIFROST_API_PORT:-8099}"
PORTAL_PORT="${BIFROST_PORTAL_PORT:-5173}"

# Caption font — resolve DejaVuSans portably via fontconfig, falling back to the
# pinned Nix store path the recording used.
FONT="${SHOWCASE_FONT:-$(fc-match -f '%{file}' DejaVuSans 2>/dev/null || true)}"
[ -n "$FONT" ] || FONT=/nix/store/s0v7cizdm8c5d3v1z9467lw33q1ksq44-dejavu-fonts-minimal-2.37/share/fonts/truetype/DejaVuSans.ttf

# Gruvbox palette (ffmpeg 0x hex).
BG=0x1d2021; YEL=0xfabd2f; FG=0xebdbb2; AQUA=0x8ec07c; GRAY=0x928374

# Export the identity values so the Node recorders (showcase-*.mjs) inherit them
# when launched from a shell that has sourced this file.
export SHOWCASE_OWNER="$OWNER"
export SHOWCASE_REPOS="${REPOS[*]}"
export SHOWCASE_BOARD="$BOARD_NUMBER"
export SHOWCASE_DIR="$SHOW"
export SHOWCASE_PORTAL_PORT="$PORTAL_PORT"
