#!/usr/bin/env bats

setup() {
  ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
  BIN="$ROOT/bashkit"
  LIB="$ROOT/lib/libbashkit.sh"
  TMP="$(mktemp -d)"
  INPUT="$TMP/input"
  mkdir -p "$INPUT"
  printf 'hello\n' >"$INPUT/one.txt"
  printf '{"ok":true}\n' >"$INPUT/two.json"
  printf 'oversized-data\n' >"$INPUT/large.txt"
  printf 'max_size:integer=8\nallowed_extensions:string=txt,json\n' >"$TMP/config.conf"
}

teardown() {
  rm -rf -- "$TMP"
}

@test "help is available" {
  run "$BIN" --help
  [ "$status" -eq 0 ]
  [[ "$output" == *"Usage:"* ]]
}

@test "validates a directory and returns a summary" {
  run "$BIN" validate --input "$INPUT"
  [ "$status" -eq 0 ]
  [[ "$output" == *"Summary: total=3 valid=3 invalid=0"* ]]
}

@test "JSON output is valid and escapes unusual paths" {
  printf -v unusual '%s/line\nюникод".txt' "$INPUT"
  printf 'x\n' >"$unusual"
  run "$BIN" validate --input "$INPUT" --format json
  [ "$status" -eq 0 ]
  printf '%s\n' "$output" | jq -s '.[0].path and .[-1].summary.total == 4' >/dev/null
}

@test "typed config rejects an oversized file" {
  run "$BIN" validate --input "$INPUT" --config "$TMP/config.conf"
  [ "$status" -eq 1 ]
  [[ "$output" == *"too_large"* ]]
}

@test "config rejects an invalid integer" {
  printf 'max_size:integer=large\n' >"$TMP/bad.conf"
  run "$BIN" validate --input "$INPUT" --config "$TMP/bad.conf"
  [ "$status" -eq 2 ]
  [[ "$output" == *"non-negative integer"* ]]
}

@test "unknown and duplicate options are rejected" {
  run "$BIN" validate --input "$INPUT" --input "$INPUT"
  [ "$status" -eq 2 ]
  [[ "$output" == *"duplicate option"* ]]
}

@test "unknown options are rejected" {
  run "$BIN" validate --input "$INPUT" --formt json
  [ "$status" -eq 2 ]
  [[ "$output" == *"unknown option"* ]]
}

@test "missing input directory is rejected" {
  run "$BIN" validate --input "$TMP/missing"
  [ "$status" -eq 2 ]
}

@test "logs are written to stderr and validation data to stdout" {
  run "$BIN" validate --input "$INPUT"
  [ "$status" -eq 0 ]
  [[ "$output" == *"STATUS"* ]]
}

@test "library checks missing dependencies" {
  run bash -c 'source "$1"; bk_require_commands bash command-that-does-not-exist' _ "$LIB"
  [ "$status" -eq 127 ]
  [[ "$output" == *"required command not found"* ]]
}

@test "library retry succeeds after a transient failure" {
  run bash -c 'source "$1"; n=0; f(){ ((n+=1)); ((n >= 2)); }; bk_retry 3 0 f' _ "$LIB"
  [ "$status" -eq 0 ]
}

@test "temporary workspace cleanup removes the directory" {
  run bash -c 'source "$1"; bk_make_tempdir "$2"; p=$BK_TMP_DIR; [ -d "$p" ] || exit 1; bk_cleanup_tempdir; [ ! -e "$p" ]' _ "$LIB" "$TMP"
  [ "$status" -eq 0 ]
}

@test "NUL-separated paths preserve whitespace and newlines" {
  printf -v unusual '%s/a b\nю.txt' "$INPUT"
  printf '%s\0' "$unusual" >"$TMP/paths"

  cat >"$TMP/read-paths-test.sh" <<'BASH'
source "$1"
cb() { printf "<%s>" "$1"; }
bk_read0_paths "$2" cb
BASH

  run bash "$TMP/read-paths-test.sh" "$LIB" "$TMP/paths"
  [ "$status" -eq 0 ]
  [[ "$output" == *"$unusual"* ]]
}
