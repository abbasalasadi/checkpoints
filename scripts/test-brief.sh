#!/usr/bin/env bash
# Type checks and tests with a result of at most 30 lines (token economy).
# PART=server|web runs one half; FILE=<path inside that workspace> reruns one test file.
# Result: var/test/result.txt   Full logs: var/test/<step>.log (search them, do not print them).
set -uo pipefail
cd "$(dirname "$0")/.."
PART="${PART:-all}"; FILE="${FILE:-}"
case "$PART" in all|server|web) ;; *) echo "PART must be server or web" >&2; exit 2 ;; esac
if [ -n "$FILE" ] && [ "$PART" = all ]; then echo "FILE needs PART=server or PART=web" >&2; exit 2; fi
out=var/test; mkdir -p "$out"; res="$out/result.txt"; : > "$res"; rc=0

step() { # name, pattern of useful lines, command...
  local name="$1" pattern="$2" log="$out/$1.log"; shift 2
  if NO_COLOR=1 "$@" > "$log" 2>&1; then echo "PASS $name" >> "$res"
  else rc=1; echo "FAIL $name (log: $log)" >> "$res"; grep -E "$pattern" "$log" | head -8 | cut -c1-200 >> "$res"; fi
  grep -E '^ℹ (tests|pass|fail) |^ +Tests ' "$log" | tr -s ' \n' ' ' | cut -c1-200 | sed 's/$/\n/' >> "$res"
}
server_tests() { cd server && if [ -n "$FILE" ]; then node --import tsx --test "$FILE"; else npm test --silent; fi; }
web_tests() { cd web && npx vitest run --environment jsdom ${FILE:+"$FILE"}; }
in_sub() { ( "$@" ); }

if [ "$PART" != web ]; then
  [ -n "$FILE" ] || step server-types 'error TS' npx tsc -p server --noEmit
  step server-tests '^ *(not ok|✖)|Error' in_sub server_tests
fi
if [ "$PART" != server ]; then
  [ -n "$FILE" ] || step web-types 'error TS' npx tsc -b web
  step web-tests '^ *(FAIL|×)|Error' in_sub web_tests
fi
sed -i '/^ *$/d' "$res"
[ "$(wc -l < "$res")" -le 30 ] || sed -i '30,$d' "$res"
cat "$res"; exit "$rc"
