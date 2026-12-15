#!/usr/bin/env bash
# Lab 4: same brief, three headless runs. Run from the repo root: bash runs.sh
for i in 1 2 3; do
  claude -p "$(cat brief-24h.md)" --output-format json \
    --permission-mode acceptEdits \
    --allowedTools "Bash(make test)" "Bash(make lint)" \
    --max-turns 30 > run$i.json
  make test > run$i.test 2>&1
  echo "run $i: tests exit $?" | tee -a results.txt
  jq -r '"cost \(.total_cost_usd)  turns \(.num_turns)"' \
    run$i.json | tee -a results.txt
  git diff > run$i.diff
  git checkout -- . && git clean -fd \
    -e 'run*' -e results.txt -e brief-24h.md
done
