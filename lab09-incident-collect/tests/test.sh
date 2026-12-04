#!/usr/bin/env bash
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd -P)
TMP=$(mktemp -d)
trap 'rm -rf -- "$TMP"' EXIT
mkdir "$TMP/reports"
printf '# test rules\n192\\.0\\.2\\.[0-9]{1,3}\n' > "$TMP/redact.conf"
printf 'password=hunter2 token=demo-secret email user@example.org\n' > "$TMP/test.log"

# syntax check
bash -n "$ROOT/incident-collect"

# help/version
"$ROOT/incident-collect" --help >/dev/null
[[ $($ROOT/incident-collect --version) == 'incident-collect 1.0.0' ]]

# dry-run is informational and must not create output
"$ROOT/incident-collect" --output "$TMP/reports/dry" --window 5m \
  --service https://example.com --log "$TMP/test.log" --max-parallel 2 \
  --redact-config "$TMP/redact.conf" --dry-run > "$TMP/dry.txt"
grep -q 'DRY RUN' "$TMP/dry.txt"
[[ ! -e $TMP/reports/dry ]]

# invalid duration and invalid parallelism are rejected
if "$ROOT/incident-collect" --output "$TMP/reports/bad" --window 0m \
  --service https://example.com --log "$TMP/test.log" --max-parallel 2 \
  --redact-config "$TMP/redact.conf" >/dev/null 2>&1; then exit 1; fi
if "$ROOT/incident-collect" --output "$TMP/reports/bad" --window 5m \
  --service https://example.com --log "$TMP/test.log" --max-parallel 17 \
  --redact-config "$TMP/redact.conf" >/dev/null 2>&1; then exit 1; fi

# Existing output is never overwritten
mkdir "$TMP/reports/existing"
if "$ROOT/incident-collect" --output "$TMP/reports/existing" --window 5m \
  --service https://example.com --log "$TMP/test.log" --max-parallel 2 \
  --redact-config "$TMP/redact.conf" >/dev/null 2>&1; then exit 1; fi

# Redaction function is exercised via an actual partial collection using a local file URL? 
# Run against localhost; failure is acceptable, report must exist and redact the log.
set +e
"$ROOT/incident-collect" --output "$TMP/reports/run" --window 5m \
  --service http://127.0.0.1:1/ --log "$TMP/test.log" --max-parallel 2 \
  --redact-config "$TMP/redact.conf" --timeout 20s >/dev/null 2>&1
rc=$?
set -e
[[ $rc == 0 || $rc == 3 ]]
[[ -f $TMP/reports/run/report.md && -f $TMP/reports/run/report.json ]]
! grep -R -q 'hunter2\|demo-secret\|user@example.org' "$TMP/reports/run/raw" "$TMP/reports/run/report.md"
jq -e '.status == "complete" or .status == "partial"' "$TMP/reports/run/report.json" >/dev/null
[[ -f $TMP/reports/run/checksums.sha256 ]]
printf 'All tests passed.\n'
