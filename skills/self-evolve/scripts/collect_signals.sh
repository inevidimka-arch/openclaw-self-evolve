#!/bin/bash
# collect_signals.sh — collect lightweight quality signals from memory/*.md

DAYS=${1:-7}
MEMORY_DIR="${MEMORY_DIR:-memory}"
EVOLUTION_DIR="${EVOLUTION_DIR:-evolution}"

CUTOFF_DATE=$(date -d "-${DAYS} days" +%Y-%m-%d 2>/dev/null || date -v-${DAYS}d +%Y-%m-%d 2>/dev/null)
MEMORY_FILES=""
for f in "$MEMORY_DIR"/*.md; do
  [ -f "$f" ] || continue
  d=$(basename "$f" .md)
  if [[ "$d" > "$CUTOFF_DATE" ]] || [[ "$d" == "$CUTOFF_DATE" ]]; then
    MEMORY_FILES="$MEMORY_FILES $f"
  fi
done

[ -z "$MEMORY_FILES" ] && echo "No memory files in range" && exit 0

sum_grep() {
  local pattern="$1"
  grep -icE "$pattern" $MEMORY_FILES 2>/dev/null | awk -F: '{s+=$NF} END{print s+0}'
}

ERRORS=$(sum_grep "не то|неправильно|ошибка|error|failed|не работает")
REPEATS=$(sum_grep "ещё раз|повтори|заново|try again")
SUCCESS=$(sum_grep "спасибо|отлично|круто|super|perfect|thanks")
LIMITS=$(sum_grep "не могу|нет доступа|cannot|no access|not available")
CMD_ERRORS=$(sum_grep "exit code [^0]|command not found|No such file")

echo "errors=$ERRORS"
echo "repeats=$REPEATS"
echo "success=$SUCCESS"
echo "limits=$LIMITS"
echo "cmd_errors=$CMD_ERRORS"

if [ "$ERRORS" -gt 3 ] || [ "$CMD_ERRORS" -gt 2 ]; then
  echo "strategy=REPAIR"
elif [ "$REPEATS" -gt 2 ] || [ "$LIMITS" -gt 2 ]; then
  echo "strategy=HARDEN"
else
  echo "strategy=INNOVATE"
fi
