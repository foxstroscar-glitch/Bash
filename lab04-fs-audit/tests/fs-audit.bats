#!/usr/bin/env bats
setup() {
    ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
    BIN="$ROOT/fs-audit"
    TMP="$(mktemp -d)"
    mkdir -p "$TMP/root"
    printf 'hello\n' > "$TMP/root/app.conf"
    printf 'temp\n' > "$TMP/root/file.tmp"
    chmod 666 "$TMP/root/file.tmp"
    cp "$ROOT/policy.conf" "$TMP/policy.conf"
    sed -i 's/max_size_bytes=1048576/max_size_bytes=100/' "$TMP/policy.conf"
    sed -i 's/required_files=app.conf/required_files=app.conf,missing.conf/' "$TMP/policy.conf"
}
teardown() { rm -rf "$TMP"; }

@test "обнаруживает world-writable и запрещённое расширение" {
    run "$BIN" --root "$TMP/root" --policy "$TMP/policy.conf"
    [ "$status" -eq 1 ]
    [[ "$output" == *WORLD_WRITABLE* ]]
    [[ "$output" == *EXTENSION_FORBIDDEN* ]]
}

@test "JSON содержит структурированные нарушения" {
    run "$BIN" --root "$TMP/root" --policy "$TMP/policy.conf" --format json
    [ "$status" -eq 1 ]
    echo "$output" | jq -e '.findings[] | select(.id=="WORLD_WRITABLE")' >/dev/null
}

@test "обнаруживает отсутствующий обязательный файл" {
    run "$BIN" --root "$TMP/root" --policy "$TMP/policy.conf"
    [[ "$output" == *REQUIRED_MISSING* ]]
}

@test "fix dry-run не меняет права" {
    before=$(stat -c %a "$TMP/root/file.tmp")
    run "$BIN" --root "$TMP/root" --policy "$TMP/policy.conf" --fix --dry-run
    [ "$status" -eq 1 ]
    after=$(stat -c %a "$TMP/root/file.tmp")
    [ "$before" = "$after" ]
    [[ "$output" == *"DRY-RUN"* ]]
}

@test "fix снимает world-write и сохраняет резервную копию метаданных" {
    run "$BIN" --root "$TMP/root" --policy "$TMP/policy.conf" --fix
    [ "$status" -eq 1 ]
    mode=$(stat -c %a "$TMP/root/file.tmp")
    [ $((8#$mode & 2)) -eq 0 ]
    compgen -G "$TMP/root/.fs-audit-metadata-*.tsv" >/dev/null
}

@test "ошибка параметров возвращает код 2" {
    run "$BIN" --root "$TMP/root" --policy "$TMP/policy.conf" --format xml
    [ "$status" -eq 2 ]
}
