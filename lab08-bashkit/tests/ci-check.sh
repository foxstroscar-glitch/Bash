#!/usr/bin/env bash
# shellcheck disable=SC2016
set -Eeuo pipefail
ROOT=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
cd "$ROOT"

for tool in bash shellcheck shfmt bats jq; do
  command -v "$tool" >/dev/null 2>&1 || {
    printf 'ERROR: required CI tool is missing: %s\n' "$tool" >&2
    exit 127
  }
done

printf '%s\n' '== Bash syntax =='
bash -n bashkit lib/libbashkit.sh
bash -n tests/ci-check.sh tests/mutation-tests.sh

printf '%s\n' '== ShellCheck =='
shellcheck bashkit lib/libbashkit.sh tests/*.sh

printf '%s\n' '== shfmt =='
shfmt -d -i 2 bashkit lib/libbashkit.sh tests/*.sh

printf '%s\n' '== Bats =='
bats tests/bashkit.bats

printf '%s\n' '== Locale C =='
LC_ALL=C bats tests/bashkit.bats

printf '%s\n' '== Locale UTF-8 =='
if locale -a | grep -qiE '^(C\.utf8|C\.UTF-8|en_US\.utf8|en_US\.UTF-8)$'; then
  utf_locale=$(locale -a | grep -iE '^(C\.utf8|C\.UTF-8|en_US\.utf8|en_US\.UTF-8)$' | head -n 1)
  LC_ALL="$utf_locale" bats tests/bashkit.bats
else
  printf '%s\n' 'SKIP: no UTF-8 locale installed'
fi

printf '%s\n' '== Minimal PATH dependency check =='
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
mkdir "$tmp/bin"
for tool in bash dirname find stat jq awk mktemp rm; do
  ln -s "$(command -v "$tool")" "$tmp/bin/$tool"
done
PATH="$tmp/bin" "$ROOT/bashkit" validate --input "$ROOT/fixtures" --config "$ROOT/fixtures/bashkit.conf" >/dev/null
PATH="$tmp/bin" /usr/bin/env bash -c '
  source "$1"
  if bk_require_commands command-that-is-not-installed; then
    exit 1
  else
    rc=$?
    [[ $rc -eq 127 ]]
  fi
' _ "$ROOT/lib/libbashkit.sh"

printf '%s\n' '== Mutation tests =='
bash tests/mutation-tests.sh

printf '%s\n' 'All CI checks passed.'
