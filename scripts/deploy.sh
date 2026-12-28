#!/usr/bin/env bash
set -euo pipefail
export COMPOSE_PARALLEL_LIMIT=1
cd "$(dirname "$0")/.."
mode=${1:---check}
if [[ "$mode" != --check && "$mode" != --deploy ]]; then
  echo "Usage: deploy.sh [--check|--deploy]" >&2
  exit 2
fi
runtime=/home/hajar/devops-cicd-cloud-iot/devops-cicd-cloud-iot-main
export IOT_CA_CERT="$runtime/certs/ca.crt/ca.crt"
export IOT_SERVER_CERT="$runtime/certs/server.crt"
export IOT_SERVER_KEY="$runtime/certs/server-emqx.key"
for f in "$runtime/.env" "$IOT_CA_CERT" "$IOT_SERVER_CERT" "$IOT_SERVER_KEY"; do
  if [[ ! -f "$f" || ! -r "$f" ]]; then
    echo "Required runtime file missing or unreadable" >&2
    exit 1
  fi
done
dc=(docker compose -p iot-sensor-dashboard --env-file "$runtime/.env")
"${dc[@]}" config --quiet
for svc in postgres emqx; do
  id=$("${dc[@]}" ps -q "$svc")
  [[ -n "$id" && "$id" != *$'\n'* ]] || { echo "$svc missing or scaled" >&2; exit 1; }
  [[ $(docker inspect -f '{{.State.Health.Status}}' "$id") == healthy ]] || { echo "$svc unhealthy" >&2; exit 1; }
  want=$("${dc[@]}" config --hash "$svc" | awk '{print $2}')
  have=$(docker inspect -f '{{index .Config.Labels "com.docker.compose.config-hash"}}' "$id")
  [[ -n "$want" && "$want" == "$have" ]] || { echo "$svc config differs; not deploying" >&2; exit 1; }
done
echo "Preflight OK"
[[ "$mode" == --deploy ]] || exit 0
"${dc[@]}" build backend frontend simulator
"${dc[@]}" up -d --no-deps --wait --wait-timeout 180 backend
"${dc[@]}" up -d --no-deps --wait --wait-timeout 180 frontend simulator
"${dc[@]}" ps
