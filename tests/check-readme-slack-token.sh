#!/usr/bin/env bash
set -euo pipefail

readme="README.md"

required_terms=(
  'SLACK_ACCESS_TOKEN="$SLACK_ACCESS_TOKEN"'
  'Set SLACK_ACCESS_TOKEN before running CircleCI locally'
)

for term in "${required_terms[@]}"; do
  if ! grep -Fq "$term" "$readme"; then
    echo "README.md is missing Slack token environment-variable guidance: $term" >&2
    exit 1
  fi
done

forbidden_regexes=(
  'SLACK_ACCESS_TOKEN=xox[baprs]-'
  'xox[baprs]-[0-9A-Za-z-]+'
)

for regex in "${forbidden_regexes[@]}"; do
  if grep -Eq -- "$regex" "$readme"; then
    echo "README.md still contains an inline Slack token pattern: $regex" >&2
    exit 1
  fi
done

echo "README CircleCI Slack token example uses local environment variables."
