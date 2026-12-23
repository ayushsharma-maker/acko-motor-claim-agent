#!/usr/bin/env bash
# Validates every tool JSON: parses, has the fields Bolna needs, and the template
# placeholders match the declared parameters exactly.
set -euo pipefail
cd "$(dirname "$0")/.."
fail=0
for f in tools/*.json; do
  if ! jq empty "$f" 2>/dev/null; then echo "FAIL $f: invalid JSON"; fail=1; continue; fi
  for k in name description pre_call_message parameters key value; do
    jq -e "has(\"$k\")" "$f" >/dev/null || { echo "FAIL $f: missing $k"; fail=1; }
  done
  [ "$(jq -r .key "$f")" = "custom_task" ] || { echo "FAIL $f: key must be custom_task"; fail=1; }
  props=$(jq -r '.parameters.properties|keys|sort|join(",")' "$f")
  req=$(jq -r '.parameters.required|sort|join(",")' "$f")
  tmpl=$(jq -r '.value.param|keys|sort|join(",")' "$f")
  [ "$props" = "$req" ] && [ "$props" = "$tmpl" ] || { echo "FAIL $f: params/required/template mismatch ($props | $req | $tmpl)"; fail=1; }
  jq -r '.value.param|to_entries[]|"\(.key) \(.value)"' "$f" | while read -r k v; do
    [ "$v" = "%($k)s" ] || { echo "FAIL $f: $k template is $v"; exit 1; }
  done || fail=1
  echo "ok   $f ($(jq -r '.value.method+" "+.value.url' "$f"))"
done
exit $fail
