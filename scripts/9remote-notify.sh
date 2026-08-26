#!/bin/sh
# 9Remote codex notify wrapper — maps codex events to 9remote status types.
input=$(cat 2>/dev/null || echo "")
t="done"
case "$input" in
  *agent-turn-complete*|*turn-complete*) t="done" ;;
  *input-request*|*input_required*|*approval*) t="blocked" ;;
  *agent-reasoning*|*agent-message*|*agent-streaming*|*reasoning*) t="working" ;;
esac
command -v curl >/dev/null 2>&1 && curl -s --connect-timeout 1 --max-time 2 "http://localhost:2208/api/notify?type=$t&sessionId=$NINE_REMOTE_SESSION_ID&tool=codex" > /dev/null 2>&1
