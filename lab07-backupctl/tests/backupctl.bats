#!/usr/bin/env bats
setup() {
 ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
 BIN="$ROOT/backupctl"; TMP="$(mktemp -d)"
 REPO="$TMP/repo"; SRC="$TMP/source"
 mkdir -p "$SRC"
}
teardown(){ rm -rf "$TMP"; }

@test "init creates repository layout" {
 run "$BIN" init --repo "$REPO"
 [ "$status" -eq 0 ]; [ -f "$REPO/REPO_VERSION" ]; [ -f "$REPO/index.tsv" ]
}
@test "creates full snapshot and restores content" {
 echo alpha >"$SRC/a.txt"
 run "$BIN" init --repo "$REPO"; [ "$status" -eq 0 ]
 run "$BIN" create --repo "$REPO" --source "$SRC" --label first
 [ "$status" -eq 0 ]
 id=$(awk -F'\t' 'END{print $1}' "$REPO/index.tsv")
 run "$BIN" verify --repo "$REPO" --id "$id"; [ "$status" -eq 0 ]
 run "$BIN" restore --repo "$REPO" --id "$id" --target "$TMP/restored"
 [ "$status" -eq 0 ]; [ "$(cat "$TMP/restored/a.txt")" = alpha ]
}
@test "second snapshot is incremental and removes deleted source files" {
 echo one >"$SRC/one"; "$BIN" init --repo "$REPO"
 "$BIN" create --repo "$REPO" --source "$SRC" --label one >/dev/null
 rm "$SRC/one"; printf two >"$SRC/two"
 run "$BIN" create --repo "$REPO" --source "$SRC" --label two
 [ "$status" -eq 0 ]
 [ "$(awk -F'\t' 'END{print $4}' "$REPO/index.tsv")" = incremental ]
 id=$(awk -F'\t' 'END{print $1}' "$REPO/index.tsv")
 [ ! -e "$REPO/trees/$id/one" ]; [ -f "$REPO/trees/$id/two" ]
}
@test "supports whitespace, newline and unicode filenames" {
 "$BIN" init --repo "$REPO"; printf x >"$SRC/"$'space name\nюникод'
 run "$BIN" create --repo "$REPO" --source "$SRC" --label odd
 [ "$status" -eq 0 ]
 id=$(awk -F'\t' 'END{print $1}' "$REPO/index.tsv")
 run "$BIN" verify --repo "$REPO" --id "$id"; [ "$status" -eq 0 ]
}
@test "detects archive corruption" {
 echo data >"$SRC/file"; "$BIN" init --repo "$REPO"
 "$BIN" create --repo "$REPO" --source "$SRC" --label corrupt >/dev/null
 id=$(awk -F'\t' 'END{print $1}' "$REPO/index.tsv")
 printf broken >>"$REPO/snapshots/$id.tar.gz"
 run "$BIN" verify --repo "$REPO" --id "$id"
 [ "$status" -eq 2 ]
}
@test "restore refuses an existing target and supports dry-run" {
 echo data >"$SRC/file"; "$BIN" init --repo "$REPO"
 "$BIN" create --repo "$REPO" --source "$SRC" --label restore >/dev/null
 id=$(awk -F'\t' 'END{print $1}' "$REPO/index.tsv")
 mkdir "$TMP/existing"
 run "$BIN" restore --repo "$REPO" --id "$id" --target "$TMP/existing"
 [ "$status" -eq 2 ]
 run "$BIN" restore --repo "$REPO" --id "$id" --target "$TMP/existing" --dry-run
 [ "$status" -eq 0 ]
}
@test "prune dry-run leaves repository unchanged" {
 echo data >"$SRC/file"; "$BIN" init --repo "$REPO"
 "$BIN" create --repo "$REPO" --source "$SRC" --label keep >/dev/null
 before=$(wc -l <"$REPO/index.tsv")
 run "$BIN" prune --repo "$REPO" --keep-daily 0 --keep-weekly 0 --dry-run
 [ "$status" -eq 0 ]; [ "$(wc -l <"$REPO/index.tsv")" -eq "$before" ]
}
@test "rejects traversal-like snapshot identifiers" {
 "$BIN" init --repo "$REPO"
 run "$BIN" verify --repo "$REPO" --id ../etc/passwd
 [ "$status" -eq 2 ]
}
