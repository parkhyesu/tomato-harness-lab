#!/usr/bin/env bash
# PreToolUse 훅: Edit·Write·MultiEdit 로 productivity.csv 를 고치려 하면 차단한다.
# 측정표는 /measure 스킬이 Bash 의 >> 로 1행만 덧붙인다.

# 훅 입력(JSON)을 stdin 에서 읽는다. jq 가 없으므로 grep 으로 file_path 값만 본다.
input=$(cat)

# file_path 가 productivity.csv 로 끝나면 차단한다(경로 구분자 / 또는 \\, 대소문자 무시).
if printf '%s' "$input" | grep -Eiq '"file_path"[[:space:]]*:[[:space:]]*"([^"]*[/\\])?productivity\.csv"'; then
  echo "측정표는 /measure로 1행만 추가" >&2
  exit 2
fi

exit 0
