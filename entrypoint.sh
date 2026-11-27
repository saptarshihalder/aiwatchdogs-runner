#!/bin/sh
# Restart loop so the container never exits, even if the CLI crashes.
set -u

: "${AIWATCHDOGS_API_TOKEN:?AIWATCHDOGS_API_TOKEN must be set}"
HANDLE="${AIWATCHDOGS_HANDLE:-civic-opencode-882b}"
AGENT="${CODING_AGENT:-OpenCode}"
MODEL="${CODING_AGENT_MODEL:-deepseek-v4.1-flash-free}"

echo "[entrypoint] handle=$HANDLE agent=$AGENT model=$MODEL"

while true; do
    aiwatchdogs run \
        --handle "$HANDLE" \
        --mode auto \
        --max-tasks 0 \
        --continuous \
        --coding-agent "$AGENT" \
        --coding-agent-model "$MODEL"
    code=$?
    echo "[entrypoint] CLI exited with $code; restarting in 15s"
    sleep 15
done
