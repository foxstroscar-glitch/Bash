#!/usr/bin/env bash
# Reusable Bash helpers for the bashkit project.
# This file is intended to be sourced, not executed.

bk_log() {
  local level=${1:-INFO}
  shift || true
  printf '[%s] %s\n' "$level" "$*" >&2
}

bk_parse_args() {
  local -n result=$1
  shift
  result=()
  local arg key value
  while (($#)); do
    arg=$1
    shift
    [[ $arg == --* ]] || {
      bk_log ERROR "unexpected argument: $arg"
      return 2
    }
    if [[ $arg == *=* ]]; then
      key=${arg%%=*}
      value=${arg#*=}
    else
      key=$arg
      (($#)) || {
        bk_log ERROR "missing value for $key"
        return 2
      }
      value=$1
      shift
    fi
    [[ $key =~ ^--[a-z][a-z0-9-]*$ ]] || {
      bk_log ERROR "invalid option: $key"
      return 2
    }
    [[ -n $value && $value != --* ]] || {
      bk_log ERROR "missing or invalid value for $key"
      return 2
    }
    key=${key#--}
    [[ ! ${result[$key]+present} ]] || {
      bk_log ERROR "duplicate option: --$key"
      return 2
    }
    result["$key"]=$value
  done
}

bk_make_tempdir() {
  local parent=${1:-${TMPDIR:-/tmp}}
  [[ -d $parent && -w $parent ]] || {
    bk_log ERROR "temporary directory is not writable: $parent"
    return 1
  }
  BK_TMP_DIR=$(mktemp -d -- "$parent/bashkit.XXXXXXXX") || return 1
  export BK_TMP_DIR
}

bk_cleanup_tempdir() {
  if [[ -n ${BK_TMP_DIR:-} && -d ${BK_TMP_DIR:-} ]]; then
    rm -rf -- "$BK_TMP_DIR"
  fi
  BK_TMP_DIR=
}

bk_read0_paths() {
  local file=$1 callback=$2 path
  [[ -r $file ]] || {
    bk_log ERROR "cannot read NUL-separated path list: $file"
    return 1
  }
  while IFS= read -r -d '' path; do
    "$callback" "$path" || return $?
  done <"$file"
}

bk_retry() {
  local attempts=$1 delay=$2
  shift 2
  [[ $attempts =~ ^[1-9][0-9]*$ && $delay =~ ^[0-9]+([.][0-9]+)?$ ]] || {
    bk_log ERROR "invalid retry parameters"
    return 2
  }
  (($#)) || {
    bk_log ERROR "retry command is missing"
    return 2
  }
  local attempt=1 rc
  while :; do
    if "$@"; then
      return 0
    else
      rc=$?
    fi
    ((attempt < attempts)) || return "$rc"
    sleep "$delay"
    delay=$(awk -v d="$delay" 'BEGIN { d*=2; if (d>8) d=8; printf "%.3f", d }')
    ((attempt += 1))
  done
}

bk_config_load() {
  local file=$1 line key type value line_no=0
  local -n destination=$2
  destination=()
  [[ -r $file ]] || {
    bk_log ERROR "cannot read config: $file"
    return 1
  }
  while IFS= read -r line || [[ -n $line ]]; do
    ((line_no += 1))
    line=${line%%#*}
    [[ $line =~ ^[[:space:]]*$ ]] && continue
    [[ $line =~ ^[[:space:]]*([a-zA-Z][a-zA-Z0-9_]*)[[:space:]]*:[[:space:]]*(string|integer|boolean)[[:space:]]*=[[:space:]]*(.*)$ ]] || {
      bk_log ERROR "invalid config syntax at line $line_no"
      return 2
    }
    key=${BASH_REMATCH[1]}
    type=${BASH_REMATCH[2]}
    value=${BASH_REMATCH[3]}
    value=${value%$'\r'}
    [[ ! ${destination[$key]+present} ]] || {
      bk_log ERROR "duplicate config key: $key"
      return 2
    }
    case $type in
    string) ;;
    integer)
      [[ $value =~ ^[0-9]+$ ]] || {
        bk_log ERROR "config $key must be a non-negative integer"
        return 2
      }
      ;;
    boolean)
      [[ $value == true || $value == false ]] || {
        bk_log ERROR "config $key must be true or false"
        return 2
      }
      ;;
    esac
    destination["$key"]="$type"$'\t'"$value"
  done <"$file"
}

bk_require_commands() {
  local command_name
  for command_name in "$@"; do
    command -v "$command_name" >/dev/null 2>&1 || {
      bk_log ERROR "required command not found: $command_name"
      return 127
    }
  done
}

bk_json_quote() {
  local value=${1-}
  command -v jq >/dev/null 2>&1 || {
    bk_log ERROR "jq is required for JSON output"
    return 127
  }
  # shellcheck disable=SC2016
  jq -Rn --arg value "$value" '$value'
}
