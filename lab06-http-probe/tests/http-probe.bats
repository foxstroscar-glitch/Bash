#!/usr/bin/env bats
setup() {
 ROOT="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
 BIN="$ROOT/http-probe"
 TMP="$(mktemp -d)"
}
teardown(){ rm -rf "$TMP"; }

@test "help and version are available" {
 run "$BIN" --help
 [ "$status" -eq 0 ]
 run "$BIN" --version
 [ "$status" -eq 0 ]
 [[ "$output" == *"1.0.0"* ]]
}
@test "rejects missing config and unsupported format" {
 run "$BIN" --config "$TMP/missing.tsv"
 [ "$status" -eq 2 ]
 printf 'x\thttp://127.0.0.1\t-\t-\n' >"$TMP/config.tsv"
 run "$BIN" --config "$TMP/config.tsv" --format xml
 [ "$status" -eq 2 ]
}
@test "rejects non-http schemes and duplicate names" {
 printf 'x\tftp://example.com\t-\t-\n' >"$TMP/config.tsv"
 run "$BIN" --config "$TMP/config.tsv"
 [ "$status" -eq 2 ]
 printf 'x\thttp://127.0.0.1\t-\t-\nx\thttp://localhost\t-\t-\n' >"$TMP/config.tsv"
 run "$BIN" --config "$TMP/config.tsv"
 [ "$status" -eq 2 ]
}
@test "probes a local HTTP service and emits valid JSONL" {
 command -v python3 >/dev/null || skip "python3 required"
 python3 -m http.server 18765 --bind 127.0.0.1 --directory "$ROOT/tests" >"$TMP/server.log" 2>&1 &
 server=$!
 sleep 0.3
 printf 'local\thttp://127.0.0.1:18765/health.txt\tprobe-ok\tcontent-type\n' >"$TMP/config.tsv" 
 run "$BIN" --config "$TMP/config.tsv" --format jsonl --once --retries 0
 kill "$server" 2>/dev/null || true
 wait "$server" 2>/dev/null || true
 [ "$status" -eq 0 ]
 echo "$output" | jq -e '.name=="local" and .status=="up" and .http_code=="200"' >/dev/null
}
@test "distinguishes connection failure from HTTP response failure" {
 printf 'down\thttp://127.0.0.1:1\t-\t-\n' >"$TMP/config.tsv"
 run "$BIN" --config "$TMP/config.tsv" --once --retries 0
 [ "$status" -eq 0 ]
 [[ "$output" == *"network_error"* ]]
}
@test "prometheus output contains metric names" {
 printf 'down\thttp://127.0.0.1:1\t-\t-\n' >"$TMP/config.tsv"
 run "$BIN" --config "$TMP/config.tsv" --format prometheus --once --retries 0
 [ "$status" -eq 0 ]
 [[ "$output" == *"http_probe_up"* ]]
}
