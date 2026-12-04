#!/usr/bin/env bats

FILE_INDEX="$BATS_TEST_DIRNAME/../file-index"

setup() {
    TEST_ROOT="$BATS_TEST_TMPDIR/test_files"

    mkdir -p "$TEST_ROOT"

    printf 'Hello world\n' > "$TEST_ROOT/hello.txt"
    printf '1234567890' > "$TEST_ROOT/ten-bytes.txt"
    printf '12345678901234567890' > "$TEST_ROOT/twenty-bytes.txt"
    printf 'Temporary file\n' > "$TEST_ROOT/skip.tmp"
}

@test "программа успешно создаёт JSONL индекс" {
    run "$FILE_INDEX" \
        --root "$TEST_ROOT" \
        --output "$BATS_TEST_TMPDIR/index.jsonl" \
        --format jsonl

    [ "$status" -eq 0 ]
    [ -f "$BATS_TEST_TMPDIR/index.jsonl" ]
}

@test "JSONL содержит корректные JSON записи" {
    run "$FILE_INDEX" \
        --root "$TEST_ROOT" \
        --output "$BATS_TEST_TMPDIR/index.jsonl" \
        --format jsonl

    [ "$status" -eq 0 ]

    jq -e '.path and .size and .sha256' \
        "$BATS_TEST_TMPDIR/index.jsonl" > /dev/null
}

@test "программа исключает файлы по шаблону" {
    run "$FILE_INDEX" \
        --root "$TEST_ROOT" \
        --output "$BATS_TEST_TMPDIR/index.jsonl" \
        --format jsonl \
        --exclude '*.tmp'

    [ "$status" -eq 0 ]

    ! grep -q 'skip.tmp' "$BATS_TEST_TMPDIR/index.jsonl"
}

@test "программа успешно создаёт CSV индекс" {
    run "$FILE_INDEX" \
        --root "$TEST_ROOT" \
        --output "$BATS_TEST_TMPDIR/index.csv" \
        --format csv

    [ "$status" -eq 0 ]
    [ -f "$BATS_TEST_TMPDIR/index.csv" ]
    grep -q '"path","size","modified","type","sha256","owner","group"' \
        "$BATS_TEST_TMPDIR/index.csv"
}

@test "программа исключает файлы больше заданного размера" {
    run "$FILE_INDEX" \
        --root "$TEST_ROOT" \
        --output "$BATS_TEST_TMPDIR/index.jsonl" \
        --format jsonl \
        --max-size 10

    [ "$status" -eq 0 ]
    grep -q 'ten-bytes.txt' "$BATS_TEST_TMPDIR/index.jsonl"
    ! grep -q 'twenty-bytes.txt' "$BATS_TEST_TMPDIR/index.jsonl"
}

@test "программа обрабатывает пустой каталог" {
    mkdir "$BATS_TEST_TMPDIR/empty"

    run "$FILE_INDEX" \
        --root "$BATS_TEST_TMPDIR/empty" \
        --output "$BATS_TEST_TMPDIR/empty.csv" \
        --format csv

    [ "$status" -eq 0 ]
    [ "$(wc -l < "$BATS_TEST_TMPDIR/empty.csv")" -eq 1 ]
}

@test "программа отклоняет неподдерживаемый формат" {
    run "$FILE_INDEX" \
        --root "$TEST_ROOT" \
        --output "$BATS_TEST_TMPDIR/index.xml" \
        --format xml

    [ "$status" -eq 2 ]
}

@test "программа отклоняет несуществующий каталог" {
    run "$FILE_INDEX" \
        --root "$BATS_TEST_TMPDIR/nonexistent" \
        --output "$BATS_TEST_TMPDIR/index.jsonl"

    [ "$status" -ne 0 ]
}

@test "программа сообщает об отсутствии значения root" {
    run "$FILE_INDEX" --root

    [ "$status" -eq 2 ]
}

@test "dry-run не создаёт выходной файл" {
    run "$FILE_INDEX" \
        --root "$TEST_ROOT" \
        --output "$BATS_TEST_TMPDIR/index.jsonl" \
        --format jsonl \
        --dry-run

    [ "$status" -eq 0 ]
    [ ! -e "$BATS_TEST_TMPDIR/index.jsonl" ]
    [[ "$output" == *"hello.txt"* ]]
}


@test "при ошибке сканирования старый индекс сохраняется" {
    local output_file="$BATS_TEST_TMPDIR/index.jsonl"

    printf 'OLD INDEX - MUST SURVIVE\n' > "$output_file"

    mkdir "$TEST_ROOT/blocked"
    printf 'secret\n' > "$TEST_ROOT/blocked/secret.txt"
    chmod 000 "$TEST_ROOT/blocked"

    run "$FILE_INDEX" \
        --root "$TEST_ROOT" \
        --output "$output_file" \
        --format jsonl

    chmod 700 "$TEST_ROOT/blocked"

    [ "$status" -ne 0 ]
    grep -q 'OLD INDEX - MUST SURVIVE' "$output_file"
}