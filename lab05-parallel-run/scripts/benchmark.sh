#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
JOBS="$TMP/jobs.tsv"
for i in {1..16}; do printf 'task%02d\tsleep\t1\n' "$i" >>"$JOBS"; done
echo -e "parallel\tseconds\tspeedup"
base=
for n in 1 2 4 8; do
 start=$SECONDS
 "$ROOT/parallel-run" --jobs "$JOBS" --log-dir "$TMP/logs-$n" --parallel "$n" --keep-going >/dev/null
 elapsed=$((SECONDS-start))
 [[ -n $base ]] || base=$elapsed
 awk -v n="$n" -v t="$elapsed" -v b="$base" 'BEGIN{printf "%d\t%d\t%.2f\n",n,t,(t?b/t:0)}'
done
