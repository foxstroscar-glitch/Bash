#!/usr/bin/env bats

setup() {
    ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
    BIN="$ROOT/run-supervised"
    TMP="$(mktemp -d)"
}

teardown() {
    rm -rf "$TMP"
}

@test "успешная команда завершается с кодом 0 и пишет stdout/stderr отдельно" {
    run "$BIN" --timeout 5s --log-dir "$TMP/logs" -- bash -c 'echo out; echo err >&2'
    [ "$status" -eq 0 ]
    [ "$(cat "$TMP/logs/attempt-001.stdout.log")" = "out" ]
    [ "$(cat "$TMP/logs/attempt-001.stderr.log")" = "err" ]
    grep -q $'\t success\t' "$TMP/logs/metadata.tsv" || grep -q $'\tsuccess\t' "$TMP/logs/metadata.tsv"
}

@test "код возврата 17 фиксируется как ошибка" {
    run "$BIN" --timeout 5s --log-dir "$TMP/logs" -- bash -c 'exit 17'
    [ "$status" -eq 1 ]
    grep -q $'\terror\t17\t' "$TMP/logs/metadata.tsv"
}

@test "зависшая команда завершается по тайм-ауту" {
    run "$BIN" --timeout 1s --term-grace 1s --log-dir "$TMP/logs" -- sleep 10
    [ "$status" -eq 1 ]
    grep -q $'\ttimeout\t124\t' "$TMP/logs/metadata.tsv"
}

@test "завершение супервизора по SIGTERM завершает группу процессов" {
    "$BIN" --timeout 30s --term-grace 1s --log-dir "$TMP/logs" -- bash -c 'sleep 300 & echo $! > "$1"; wait' _ "$TMP/child.pid" &
    supervisor=$!
    for _ in {1..50}; do
        [ -s "$TMP/child.pid" ] && break
        sleep 0.1
    done
    [ -s "$TMP/child.pid" ]
    child=$(cat "$TMP/child.pid")
    kill -TERM "$supervisor"
    wait "$supervisor" || true
    ! kill -0 "$child" 2>/dev/null
}

@test "экспоненциальные повторы создают отдельные логи попыток" {
    run "$BIN" --timeout 5s --retries 2 --log-dir "$TMP/logs" -- bash -c 'exit 17'
    [ "$status" -eq 1 ]
    [ -f "$TMP/logs/attempt-001.stderr.log" ]
    [ -f "$TMP/logs/attempt-002.stderr.log" ]
    [ -f "$TMP/logs/attempt-003.stderr.log" ]
    [ "$(grep -c '^' "$TMP/logs/metadata.tsv")" -eq 4 ]
}

@test "успешная команда не запускается повторно" {
    run "$BIN" --timeout 5s --retries 3 --log-dir "$TMP/logs" -- true
    [ "$status" -eq 0 ]
    [ "$(grep -c '^' "$TMP/logs/metadata.tsv")" -eq 2 ]
}

@test "пограничный случай тайм-аута и завершения не оставляет зависший процесс" {
    for _ in {1..5}; do
        run "$BIN" --timeout 1s --term-grace 1s --log-dir "$TMP/race-$BATS_TEST_NUMBER-$$-$RANDOM" -- bash -c 'sleep 0.95'
        [ "$status" -eq 0 ] || [ "$status" -eq 1 ]
    done
}
