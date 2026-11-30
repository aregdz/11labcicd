#!/usr/bin/env bash
set -euo pipefail
: > reports/rollout-monitor.log
min=99
for i in $(seq 1 75); do
  ready="$(kubectl get deployment lab11 -o jsonpath='{.status.readyReplicas}' 2>/dev/null || true)"
  available="$(kubectl get deployment lab11 -o jsonpath='{.status.availableReplicas}' 2>/dev/null || true)"
  updated="$(kubectl get deployment lab11 -o jsonpath='{.status.updatedReplicas}' 2>/dev/null || true)"
  ready="${ready:-0}"; available="${available:-0}"; updated="${updated:-0}"
  printf 'sample=%02d ready=%s available=%s updated=%s\n' "$i" "$ready" "$available" "$updated" | tee -a reports/rollout-monitor.log
  if (( available < min )); then min=$available; fi
  sleep 1
done
printf 'min_available_seen=%s\n' "$min" | tee -a reports/rollout-monitor.log
