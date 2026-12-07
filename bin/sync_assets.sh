#!/usr/bin/env bash
set -euo pipefail

# Sync binary media directories (assets/{img,pdf,video,audio}) with a
# single-commit orphan branch on the remote repository without modifying
# the main working tree, git index, or current branch.

REMOTE="${REMOTE:-origin}"
BRANCH="${ASSETS_BRANCH:-assets}"
MEDIA_DIRS=(img pdf video audio)

usage() {
  cat <<EOF
Usage: $(basename "$0") <push|pull>

Subcommands:
  push   Publish local assets/{img,pdf,video,audio} as a single-commit orphan
         branch '${BRANCH}' on '${REMOTE}' (force-push).
  pull   Fetch '${REMOTE}/${BRANCH}' into a temporary directory and populate
         local assets/{img,pdf,video,audio} without touching main's git index.

Environment overrides:
  REMOTE         Git remote name (default: origin)
  ASSETS_BRANCH  Orphan branch name (default: assets)
EOF
}

if [[ $# -ne 1 ]]; then
  usage >&2
  exit 1
fi

COMMAND="$1"
case "$COMMAND" in
  push|pull) ;;
  -h|--help)
    usage
    exit 0
    ;;
  *)
    echo "Error: unknown subcommand '$COMMAND'" >&2
    usage >&2
    exit 1
    ;;
esac

REPO_ROOT="$(git rev-parse --show-toplevel)"
REMOTE_URL="$(git -C "$REPO_ROOT" remote get-url "$REMOTE")"
TMP_DIR="/tmp/assets-orphan-$$"

cleanup() {
  rm -rf "$TMP_DIR"
}
trap cleanup EXIT

mkdir -p "$TMP_DIR"

if [[ "$COMMAND" == "push" ]]; then
  copied=0
  for dir in "${MEDIA_DIRS[@]}"; do
    src="$REPO_ROOT/assets/$dir"
    if [[ -d "$src" ]]; then
      cp -R "$src" "$TMP_DIR/$dir"
      copied=1
    fi
  done

  if [[ "$copied" -eq 0 ]]; then
    echo "Error: none of assets/{img,pdf,video,audio} exist under $REPO_ROOT" >&2
    exit 1
  fi

  author_name="$(git -C "$REPO_ROOT" config user.name || true)"
  author_email="$(git -C "$REPO_ROOT" config user.email || true)"
  author_name="${author_name:-Biprateep Dey}"
  author_email="${author_email:-biprateep@pitt.edu}"

  git -C "$TMP_DIR" init -q
  git -C "$TMP_DIR" checkout -q --orphan "$BRANCH"
  git -C "$TMP_DIR" config user.name "$author_name"
  git -C "$TMP_DIR" config user.email "$author_email"
  git -C "$TMP_DIR" add -A

  if git -C "$TMP_DIR" diff --cached --quiet; then
    echo "Error: no files found in assets/{img,pdf,video,audio} to push" >&2
    exit 1
  fi

  git -C "$TMP_DIR" commit -q -m "Update binary media assets"
  git -C "$TMP_DIR" push --force "$REMOTE_URL" "HEAD:refs/heads/$BRANCH"
  echo "Pushed single-commit orphan branch '${BRANCH}' to '${REMOTE}' (${REMOTE_URL})."

elif [[ "$COMMAND" == "pull" ]]; then
  git clone --quiet --depth 1 --branch "$BRANCH" --single-branch "$REMOTE_URL" "$TMP_DIR/repo"

  mkdir -p "$REPO_ROOT/assets"
  pulled=0
  for dir in "${MEDIA_DIRS[@]}"; do
    src="$TMP_DIR/repo/$dir"
    dst="$REPO_ROOT/assets/$dir"
    if [[ -d "$src" ]]; then
      rm -rf "$dst"
      cp -R "$src" "$dst"
      pulled=1
    fi
  done

  if [[ "$pulled" -eq 0 ]]; then
    echo "Warning: no media directories (img, pdf, video, audio) found on '${REMOTE}/${BRANCH}'." >&2
  else
    echo "Pulled binary media assets from '${REMOTE}/${BRANCH}' into $REPO_ROOT/assets/."
  fi
fi
