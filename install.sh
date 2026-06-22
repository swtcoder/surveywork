#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILLS_DIR="$SCRIPT_DIR/surveywork"
ALL_SKILLS=(academic-pipeline paper-deep-reader paper-filter paper-prioritizer pdf-processor review-generator wos-parser)

# --- helpers ---
echo_ok()   { printf "\033[32m✓\033[0m %s\n" "$*"; }
echo_info() { printf "\033[34m→\033[0m %s\n" "$*"; }
echo_err()  { printf "\033[31m✗\033[0m %s\n" "$*"; }

usage() {
  cat <<EOF
Usage: bash install.sh <target-project-dir> [--skills a,b,c] [--with-deps]

   <target-project-dir>   你的项目根目录（技能将安装到 .claude/skills/ 下）
  --skills wos-parser,paper-filter   只安装指定技能（逗号分隔）
  --with-deps              同时 pip install -r surveywork/requirements.txt

Examples:
  bash install.sh ~/my-ai-project
  bash install.sh ~/my-ai-project --skills wos-parser,pdf-processor --with-deps
EOF
  exit 0
}

# --- argparse ---
TARGET=""
SELECTED=()
WITH_DEPS=false

while [[ $# -gt 0 ]]; do
  case "$1" in
    --skills)
      IFS=',' read -ra SELECTED <<< "$2"; shift 2 ;;
    --with-deps)
      WITH_DEPS=true; shift ;;
    -h|--help)
      usage ;;
    *)
      if [[ -z "$TARGET" ]]; then TARGET="$1"; shift
      else echo_err "多余的参数: $1"; usage; fi ;;
  esac
done

if [[ -z "$TARGET" ]]; then
  echo_err "缺少目标项目路径"
  usage
fi

# resolve to absolute path
TARGET="$(cd "$TARGET" 2>/dev/null && pwd || true)"
if [[ -z "$TARGET" ]]; then
  echo_err "目标目录不存在: $1"
  exit 1
fi

DEST="$TARGET/.claude/skills"
mkdir -p "$DEST"

# --- determine which skills to install ---
if [[ ${#SELECTED[@]} -eq 0 ]]; then
  TO_INSTALL=("${ALL_SKILLS[@]}")
  echo_info "安装全部 ${#ALL_SKILLS[@]} 个技能到 $DEST/"
else
  TO_INSTALL=()
  for s in "${SELECTED[@]}"; do
    s="${s// /}"   # trim spaces
    if [[ " ${ALL_SKILLS[*]} " == *" $s "* ]]; then
      TO_INSTALL+=("$s")
    else
      echo_err "未知技能: $s（可用: ${ALL_SKILLS[*]}）"
      exit 1
    fi
  done
  echo_info "安装 ${#TO_INSTALL[@]} 个技能到 $DEST/"
fi

# --- copy ---
for skill in "${TO_INSTALL[@]}"; do
  src="$SKILLS_DIR/$skill"
  dst="$DEST/$skill"
  rm -rf "$dst"
  cp -r "$src" "$dst"
  echo_ok "$skill"
done

# --- deps ---
if $WITH_DEPS; then
  echo_info "安装 Python 依赖..."
  pip install -r "$SKILLS_DIR/requirements.txt" >/dev/null 2>&1 && echo_ok "Python 依赖已安装" || echo_err "pip install 失败，请手动执行: pip install -r $SKILLS_DIR/requirements.txt"
fi

echo ""
echo_info "完成。在 Claude Code 中试试: /wos-parser"
