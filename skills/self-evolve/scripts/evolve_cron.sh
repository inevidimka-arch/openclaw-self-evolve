#!/bin/bash
# weekly self-evolve runner

WORKSPACE="${OPENCLAW_WORKSPACE:-$HOME/.openclaw/workspace}"
LOG_DIR="$WORKSPACE/evolution/logs"
mkdir -p "$LOG_DIR"
LOGFILE="$LOG_DIR/evolve-$(date +%Y-%m-%d).log"

echo "[$(date)] Starting self-evolve analyze" | tee -a "$LOGFILE"
openclaw run --message "/evolve analyze" 2>&1 | tee -a "$LOGFILE"
echo "[$(date)] Done" | tee -a "$LOGFILE"
