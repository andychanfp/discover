#!/usr/bin/env bash
set -euo pipefail

REPO="andychanfp/discover"
BRANCH="main"
TARBALL_URL="${TARBALL_URL:-https://github.com/${REPO}/archive/refs/heads/${BRANCH}.tar.gz}"
SKILLS_DEST="${HOME}/.claude/skills"

# ── Helpers ──────────────────────────────────────────────────────────────────

red()   { printf '\033[31m%s\033[0m\n' "$*"; }
green() { printf '\033[32m%s\033[0m\n' "$*"; }
bold()  { printf '\033[1m%s\033[0m\n' "$*"; }

die() { red "error: $*"; exit 1; }

# ── Preflight ─────────────────────────────────────────────────────────────────

if [[ ! -d "${HOME}/.claude" ]]; then
  die "~/.claude not found. Is Claude Code installed? See https://claude.ai/download"
fi

command -v curl >/dev/null 2>&1 || die "curl is required but not found"

# ── Download ──────────────────────────────────────────────────────────────────

TMP_DIR=$(mktemp -d)
trap 'rm -rf "${TMP_DIR}"' EXIT

bold "Downloading discover..."
curl -fsSL "${TARBALL_URL}" -o "${TMP_DIR}/repo.tar.gz" \
  || die "Download failed. Check your internet connection and try again."

tar -xzf "${TMP_DIR}/repo.tar.gz" -C "${TMP_DIR}" \
  || die "Failed to extract download. The file may be corrupt — try again."
REPO_DIR="${TMP_DIR}/discover-${BRANCH}"
[[ -d "${REPO_DIR}" ]] || die "Unexpected archive layout (expected discover-${BRANCH}/). Please report this at https://github.com/${REPO}/issues"

# ── Install ───────────────────────────────────────────────────────────────────

mkdir -p "${SKILLS_DEST}"

dst="${SKILLS_DEST}/discover"

[[ -f "${REPO_DIR}/SKILL.md" ]] || die "discover skill not found in download. Please report this at https://github.com/${REPO}/issues"
[[ -d "${REPO_DIR}/ref" ]]     || die "ref/ directory not found in download. Please report this at https://github.com/${REPO}/issues"

rm -rf "${dst}"
mkdir -p "${dst}"
cp "${REPO_DIR}/SKILL.md" "${dst}/SKILL.md"
cp -r "${REPO_DIR}/ref" "${dst}/ref"

# ── Verify ────────────────────────────────────────────────────────────────────

[[ -f "${dst}/SKILL.md" ]] || die "Verification failed — SKILL.md missing. Try running the script again."

# ── Done ──────────────────────────────────────────────────────────────────────

echo ""
green "✓ discover installed to ${SKILLS_DEST}/discover"
echo ""
bold "Next step:"
echo "  Open any Claude Code session and type /discover to start a discovery interview."
