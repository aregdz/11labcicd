#!/usr/bin/env bash
set -euo pipefail
EXPECTED="${1:?expected version required}"
kubectl port-forward svc/lab11 18080:80 > /tmp/lab11-portforward.log 2>&1 &
PID=$!
trap 'kill "$PID" 2>/dev/null || true' EXIT
for n in $(seq 1 30); do
  if curl -sf http://127.0.0.1:18080/health > /tmp/lab11-response.json; then
    break
  fi
  sleep 1
done
cat /tmp/lab11-response.json
echo
python3 - "$EXPECTED" <<'PY'
import json, sys
with open('/tmp/lab11-response.json', encoding='utf-8') as f:
    reply=json.load(f)
assert reply['status']=='ok', reply
assert reply['version']==sys.argv[1], reply
print('SMOKE TEST PASS: health=ok, version='+sys.argv[1])
PY
