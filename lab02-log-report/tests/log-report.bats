#!/usr/bin/env bats

PROJECT_DIR="$(cd "$BATS_TEST_DIRNAME/.." && pwd)"
PROGRAM="$PROJECT_DIR/log-report"

setup() {
    TEST_DIR="$(mktemp -d)"
    LOG_FILE="$TEST_DIR/sample.log"

    cat > "$LOG_FILE" <<'EOF'
192.0.2.1 - - [07/Nov/2026:12:00:00 +0300] "GET /index.html HTTP/1.1" 200 100 "-" "TestAgent/1.0" 0.100
192.0.2.2 - - [07/Nov/2026:12:01:00 +0300] "GET /login HTTP/1.1" 404 50 "-" "TestAgent/1.0" 0.200
2001:db8::1 - - [07/Nov/2026:12:02:00 +0300] "POST /api HTTP/1.1" 500 150 "-" "TestAgent/1.0" 0.300
THIS IS A BROKEN LOG LINE
EOF
}

teardown() {
    rm -rf "$TEST_DIR"
}

@test "показывает справку" {
    run "$PROGRAM" --help

    [ "$status" -eq 0 ]
    [[ "$output" == *"Usage:"* ]]
    [[ "$output" == *"--input"* ]]
}

@test "показывает версию" {
    run "$PROGRAM" --version

    [ "$status" -eq 0 ]
    [[ "$output" == *"log-report 1.0.0"* ]]
}

@test "формирует текстовый отчёт с правильными значениями" {
    run "$PROGRAM" --input "$LOG_FILE"

    [ "$status" -eq 0 ]
    [[ "$output" == *"Total requests: 3"* ]]
    [[ "$output" == *"2xx responses:  1"* ]]
    [[ "$output" == *"4xx responses:  1"* ]]
    [[ "$output" == *"5xx responses:  1"* ]]
    [[ "$output" == *"Transferred:    300 bytes"* ]]
    [[ "$output" == *"Malformed lines: 1"* ]]
}

@test "формирует корректный JSON" {
    run "$PROGRAM" --input "$LOG_FILE" --format json

    [ "$status" -eq 0 ]

    run jq -e '
        .requests == 3 and
        .responses["2xx"] == 1 and
        .responses["4xx"] == 1 and
        .responses["5xx"] == 1 and
        .transferred_bytes == 300 and
        .malformed_lines == 1
    ' <<< "$output"

    [ "$status" -eq 0 ]
    [ "$output" = "true" ]
}

@test "читает входные данные из stdin" {
    run bash -c '"$1" --input - < "$2"' _ "$PROGRAM" "$LOG_FILE"

    [ "$status" -eq 0 ]
    [[ "$output" == *"Total requests: 3"* ]]
    [[ "$output" == *"Malformed lines: 1"* ]]
}

@test "фильтрует записи по временному интервалу" {
    run "$PROGRAM" \
        --input "$LOG_FILE" \
        --from "2026-11-07T12:00:30+03:00" \
        --to "2026-11-07T12:02:30+03:00"

    [ "$status" -eq 0 ]
    [[ "$output" == *"Total requests: 2"* ]]
    [[ "$output" == *"Transferred:    200 bytes"* ]]
    [[ "$output" == *"Malformed lines: 1"* ]]
}

@test "в строгом режиме останавливается на первой повреждённой строке" {
    run "$PROGRAM" --input "$LOG_FILE" --strict

    [ "$status" -eq 2 ]
    [[ "$output" == *"malformed record at line 4"* ]]
}

@test "отклоняет неподдерживаемый формат" {
    run "$PROGRAM" --input "$LOG_FILE" --format xml

    [ "$status" -eq 2 ]
    [[ "$output" == *"text"* ]]
    [[ "$output" == *"json"* ]]
}

@test "сообщает об отсутствующем входном файле" {
    run "$PROGRAM" --input "$TEST_DIR/missing.log"

    [ "$status" -ne 0 ]
}