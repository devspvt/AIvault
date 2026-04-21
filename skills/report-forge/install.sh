#!/bin/sh
set -eu

SKILL_NAME="construct-report-skill"
SCRIPT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
PACKAGE_DIR="$SCRIPT_DIR"
WORKSPACE_DIR=$(CDPATH= cd -- "$SCRIPT_DIR/.." && pwd)
HOME_DIR=$(CDPATH= cd && pwd)
DRY_RUN=0
INSTALL_ALL=0
PLATFORM=""

usage() {
  cat <<'EOF'
Usage: ./install.sh [--platform <name>] [--all] [--dry-run]

Options:
  --platform <name>  Install to a specific platform target
  --all              Install to all detected platform targets
  --dry-run          Print planned operations without copying files
  --help             Show this help text

Supported platform names:
  universal, claude, cursor, copilot, windsurf, cline, gemini,
  kiro, trae, roo-code, goose, opencode
EOF
}

log() {
  printf '%s\n' "$1"
}

run_install() {
  target_dir="$1"
  platform_label="$2"

  if [ "$DRY_RUN" -eq 1 ]; then
    log "[dry-run] Would install to $platform_label at $target_dir"
    return 0
  fi

  mkdir -p "$(dirname "$target_dir")"
  rm -rf "$target_dir"
  cp -R "$PACKAGE_DIR" "$target_dir"
  log "Installed to $platform_label at $target_dir"
}

target_for_platform() {
  case "$1" in
    universal) printf '%s' "$HOME_DIR/.agents/skills/$SKILL_NAME" ;;
    claude) printf '%s' "$HOME_DIR/.claude/skills/$SKILL_NAME" ;;
    cursor)
      if [ -d "$WORKSPACE_DIR/.cursor" ]; then
        printf '%s' "$WORKSPACE_DIR/.cursor/rules/$SKILL_NAME"
      else
        printf '%s' "$HOME_DIR/.cursor/rules/$SKILL_NAME"
      fi
      ;;
    copilot) printf '%s' "$WORKSPACE_DIR/.github/skills/$SKILL_NAME" ;;
    windsurf)
      if [ -d "$HOME_DIR/.codeium/windsurf" ]; then
        printf '%s' "$HOME_DIR/.codeium/windsurf/skills/$SKILL_NAME"
      else
        printf '%s' "$WORKSPACE_DIR/.windsurf/rules/$SKILL_NAME"
      fi
      ;;
    cline) printf '%s' "$WORKSPACE_DIR/.clinerules/$SKILL_NAME" ;;
    gemini) printf '%s' "$HOME_DIR/.gemini/skills/$SKILL_NAME" ;;
    kiro) printf '%s' "$WORKSPACE_DIR/.kiro/skills/$SKILL_NAME" ;;
    trae) printf '%s' "$WORKSPACE_DIR/.trae/rules/$SKILL_NAME" ;;
    roo-code)
      if [ -d "$WORKSPACE_DIR/.roo" ]; then
        printf '%s' "$WORKSPACE_DIR/.roo/rules/$SKILL_NAME"
      else
        printf '%s' "$HOME_DIR/.roo/rules/$SKILL_NAME"
      fi
      ;;
    goose) printf '%s' "$HOME_DIR/.config/goose/skills/$SKILL_NAME" ;;
    opencode) printf '%s' "$HOME_DIR/.config/opencode/skills/$SKILL_NAME" ;;
    *) return 1 ;;
  esac
}

platform_exists() {
  case "$1" in
    universal) [ -d "$HOME_DIR/.agents" ] ;;
    claude) [ -d "$HOME_DIR/.claude" ] ;;
    cursor) [ -d "$WORKSPACE_DIR/.cursor" ] || [ -d "$HOME_DIR/.cursor" ] ;;
    copilot) [ -d "$WORKSPACE_DIR/.github" ] ;;
    windsurf) [ -d "$HOME_DIR/.codeium/windsurf" ] || [ -d "$WORKSPACE_DIR/.windsurf" ] ;;
    cline) [ -d "$WORKSPACE_DIR/.clinerules" ] ;;
    gemini) [ -d "$HOME_DIR/.gemini" ] ;;
    kiro) [ -d "$WORKSPACE_DIR/.kiro" ] ;;
    trae) [ -d "$WORKSPACE_DIR/.trae" ] ;;
    roo-code) [ -d "$WORKSPACE_DIR/.roo" ] || [ -d "$HOME_DIR/.roo" ] ;;
    goose) [ -d "$HOME_DIR/.config/goose" ] ;;
    opencode) [ -d "$HOME_DIR/.config/opencode" ] ;;
    *) return 1 ;;
  esac
}

detect_platforms() {
  for name in universal claude cursor copilot windsurf cline gemini kiro trae roo-code goose opencode; do
    if platform_exists "$name"; then
      printf '%s\n' "$name"
    fi
  done
}

while [ "$#" -gt 0 ]; do
  case "$1" in
    --platform)
      [ "$#" -ge 2 ] || { log "Missing value for --platform"; exit 1; }
      PLATFORM="$2"
      shift 2
      ;;
    --all)
      INSTALL_ALL=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --help)
      usage
      exit 0
      ;;
    *)
      log "Unknown argument: $1"
      usage
      exit 1
      ;;
  esac
done

if [ -n "$PLATFORM" ] && [ "$INSTALL_ALL" -eq 1 ]; then
  log "Use either --platform or --all, not both"
  exit 1
fi

if [ -n "$PLATFORM" ]; then
  target=$(target_for_platform "$PLATFORM") || { log "Unsupported platform: $PLATFORM"; exit 1; }
  run_install "$target" "$PLATFORM"
  log "To use the skill, open a new session and invoke: /construct-report-skill <your request>"
  exit 0
fi

if [ "$INSTALL_ALL" -eq 1 ]; then
  found=0
  for platform_name in $(detect_platforms); do
    found=1
    target=$(target_for_platform "$platform_name")
    run_install "$target" "$platform_name"
  done
  if [ "$found" -eq 0 ]; then
    log "No supported platform directories detected"
    exit 1
  fi
  log "Installed all detected targets. Open a new session and invoke: /construct-report-skill <your request>"
  exit 0
fi

first_platform=""
for platform_name in $(detect_platforms); do
  first_platform="$platform_name"
  break
done

if [ -z "$first_platform" ]; then
  log "No supported platform detected automatically"
  log "Run with --platform universal or another supported platform"
  exit 1
fi

target=$(target_for_platform "$first_platform")
run_install "$target" "$first_platform"
log "To use the skill, open a new session and invoke: /construct-report-skill <your request>"
