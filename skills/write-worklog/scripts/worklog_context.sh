#!/usr/bin/env bash
# 워크로그 작성에 필요한 실행 정보를 한 번에 수집합니다.
#   - 오늘 날짜 / 대상 파일 경로 / 파일 존재 여부 (append 또는 create)
#   - 현재 세션 ID. 설정된 런타임 변수에서 가져옵니다.
#     (CLAUDE_CODE_SESSION_ID, CODEX_THREAD_ID, CODEX_SESSION_ID)
#   - 현재 작업 디렉터리의 최근 커밋 (hash|isodate|author|subject)
#
# git 저장소가 아니거나 git이 없으면 커밋 섹션을 비우고 정상 종료합니다.
#
# 사용법: worklog_context.sh [worklog_dir] [commit_count]
#   worklog_dir    기본값 ~/worklog
#   commit_count   표시할 최근 커밋 수 (기본값 25)

set -u

WORKLOG_DIR="${1:-$HOME/worklog}"
case "$WORKLOG_DIR" in
  "~" | "~/"*) WORKLOG_DIR="$HOME${WORKLOG_DIR#\~}" ;;
esac
COMMIT_COUNT="${2:-25}"
DATE="$(date +%Y-%m-%d)"
NOW="$(date +%H:%M)"
TARGET="$WORKLOG_DIR/$DATE.md"

echo "DATE: $DATE"
echo "NOW: $NOW"
echo "WORKLOG_DIR: $WORKLOG_DIR"
echo "TARGET: $TARGET"
if [ -f "$TARGET" ]; then
  echo "FILE_EXISTS: true"
  echo "MODE: append"
else
  echo "FILE_EXISTS: false"
  echo "MODE: create"
fi

echo "SESSION_ID: ${CLAUDE_CODE_SESSION_ID:-${CODEX_THREAD_ID:-${CODEX_SESSION_ID:-unknown}}}"

echo ""
echo "=== RECENT COMMITS (hash|date|author|subject) ==="
if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  git --no-pager log -n "$COMMIT_COUNT" \
    --date=format:'%Y-%m-%d %H:%M' \
    --pretty=format:'%h|%ad|%an|%s' 2>/dev/null || true
  echo ""
else
  echo "(not a git repo — commit references omitted)"
fi
