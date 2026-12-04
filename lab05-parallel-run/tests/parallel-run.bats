#!/usr/bin/env bats
setup() {
 ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
 BIN="$ROOT/parallel-run"; TMP=$(mktemp -d)
 printf 'a\twrite\talpha\nb\twrite\tbeta\nc\tsleep\t0.1\n' >"$TMP/jobs.tsv"
}
teardown(){ rm -rf "$TMP"; }

@test "выполняет задания и создаёт отдельные логи" {
 run "$BIN" --jobs "$TMP/jobs.tsv" --log-dir "$TMP/logs" --parallel 2
 [ "$status" -eq 0 ]
 grep -q alpha "$TMP/logs/a.stdout.log"
 grep -q beta "$TMP/logs/b.stdout.log"
 [ -f "$TMP/logs/a.stderr.log" ]
}
@test "отчёт сохраняет исходный порядок заданий" {
 run "$BIN" --jobs "$TMP/jobs.tsv" --log-dir "$TMP/logs" --parallel 3
 [ "$status" -eq 0 ]
 [ "$(sed -n '2p' "$TMP/logs/report.tsv"|cut -f1)" = a ]
 [ "$(sed -n '3p' "$TMP/logs/report.tsv"|cut -f1)" = b ]
 [ "$(sed -n '4p' "$TMP/logs/report.tsv"|cut -f1)" = c ]
}
@test "keep-going продолжает после ошибки" {
 printf 'bad\tsha256\t/no/such/file\ngood\twrite\tstill-runs\n' >"$TMP/f.tsv"
 run "$BIN" --jobs "$TMP/f.tsv" --log-dir "$TMP/logs" --parallel 1 --keep-going
 [ "$status" -eq 1 ]; grep -q still-runs "$TMP/logs/good.stdout.log"
}
@test "fail-fast не запускает задания после первой ошибки" {
 printf 'bad\tsha256\t/no/such/file\nlater\twrite\tnope\n' >"$TMP/f.tsv"
 run "$BIN" --jobs "$TMP/f.tsv" --log-dir "$TMP/logs" --parallel 1 --fail-fast
 [ "$status" -eq 1 ]; [ ! -e "$TMP/logs/later.stdout.log" ]
 grep -q $'later\twrite\t125' "$TMP/logs/report.tsv"
}
@test "число повторов ограничено параметром" {
 printf 'bad\tsha256\t/no/such/file\n' >"$TMP/f.tsv"
 run "$BIN" --jobs "$TMP/f.tsv" --log-dir "$TMP/logs" --retries 2
 [ "$status" -eq 1 ]
 [ "$(tail -n1 "$TMP/logs/report.tsv"|cut -f5)" = 3 ]
}
@test "неизвестная операция отклоняется без выполнения shell" {
 printf 'x\tshell\ttouch /tmp/parallel-run-should-not-exist\n' >"$TMP/f.tsv"
 run "$BIN" --jobs "$TMP/f.tsv" --log-dir "$TMP/logs"
 [ "$status" -eq 2 ]; [ ! -e /tmp/parallel-run-should-not-exist ]
}
@test "xargs backend пишет отдельные логи" {
 run "$BIN" --jobs "$TMP/jobs.tsv" --log-dir "$TMP/logs" --parallel 2 --backend xargs --keep-going
 [ "$status" -eq 0 ]
 grep -q alpha "$TMP/logs/a.stdout.log"; grep -q beta "$TMP/logs/b.stdout.log"
}
@test "проверяет диапазон параллелизма" {
 run "$BIN" --jobs "$TMP/jobs.tsv" --log-dir "$TMP/logs" --parallel 0
 [ "$status" -eq 2 ]
}
