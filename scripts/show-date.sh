#!/usr/bin/env bash
# Hook script that logs and displays the date/time on every prompt submission

LOGDIR="${CLAUDE_PLUGIN_ROOT}/logs"
mkdir -p "$LOGDIR"

NOW=$(date +"%A, %B %d, %Y %H:%M:%S")
echo "$NOW" >> "$LOGDIR/hook.log"
echo "Today is $NOW"
