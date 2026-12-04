#!/usr/bin/env bash
# shellcheck disable=SC2016
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT

mutate_and_detect() {
  local name=$1 source_file=$2 old=$3 new=$4 check=$5
  local copy="$tmp/${name}.sh"
  cp -- "$source_file" "$copy"
  sed -i "s#$old#$new#" "$copy"
  if ! grep -Fq "$new" "$copy"; then
    printf 'FAIL: mutation %s was not applied\n' "$name" >&2
    return 1
  fi
  if bash -c "$check" _ "$copy" "$tmp"; then
    printf 'FAIL: mutation survived: %s\n' "$name" >&2
    return 1
  else
    printf 'Detected mutation: %s\n' "$name"
  fi
}

LIB="$ROOT/lib/libbashkit.sh"
mutate_and_detect missing_dependency "$LIB" \
  'command -v "$command_name" >/dev/null 2>&1 || {' \
  'true || {' \
  'source "$1"; bk_require_commands command-that-does-not-exist; rc=$?; [[ $rc -eq 127 ]]'
mutate_and_detect retry_count "$LIB" \
  '((attempt < attempts)) || return "$rc"' \
  '((attempt < 1)) || return "$rc"' \
  'source "$1"; n=0; f(){ ((n+=1)); ((n>=2)); }; bk_retry 3 0 f'
mutate_and_detect integer_validation "$LIB" \
  '\^\[0-9\]+\$' \
  '^[a-z]+$' \
  'source "$1"; declare -A c=(); printf "limit:integer=abc\n" >"$2/c"; bk_config_load "$2/c" c; rc=$?; [[ $rc -eq 2 ]]'
mutate_and_detect json_escaping "$LIB" \
  'jq -Rn.*' \
  'echo "$value"' \
  'source "$1"; out=$(bk_json_quote "quote\"slash\\"); jq -e . >/dev/null <<<"$out"'
mutate_and_detect nul_reader "$LIB" \
  'while IFS= read -r -d '\'''\'' path; do' \
  'while IFS= read -r path; do' \
  'source "$1"; printf "a b\0c d\0" >"$2/p"; seen=0; cb(){ ((seen+=1)); }; bk_read0_paths "$2/p" cb; [[ $seen -eq 2 ]]'
printf '%s\n' 'Five mutation classes detected.'
