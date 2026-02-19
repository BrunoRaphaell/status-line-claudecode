#!/bin/bash
  input=$(cat)

  # Extract fields
  MODEL=$(echo "$input" | jq -r '.model.display_name')
  DIR=$(echo "$input" | jq -r '.workspace.current_dir')
  USED=$(echo "$input" | jq -r '.context_window.used_percentage // 0' | cut -d. -f1)
  DURATION_MS=$(echo "$input" | jq -r '.cost.total_duration_ms // 0')

  # Color codes
  GREEN='\033[32m'
  YELLOW='\033[33m'
  RED='\033[31m'
  RESET='\033[0m'

  # Pick color based on USED context thresholds
  if [ "$USED" -ge 85 ]; then
      COLOR="$RED"
  elif [ "$USED" -ge 60 ]; then
      COLOR="$YELLOW"
  else
      COLOR="$GREEN"
  fi

  # Build progress bar (10 characters)
  # Filled blocks (█) = used, Empty blocks (░) = remaining
  BAR_WIDTH=10
  FILLED=$((USED * BAR_WIDTH / 100))
  EMPTY=$((BAR_WIDTH - FILLED))
  BAR=""
  [ "$FILLED" -gt 0 ] && BAR=$(printf "%${FILLED}s" | tr ' ' '█')
  [ "$EMPTY" -gt 0 ] && BAR="${BAR}$(printf "%${EMPTY}s" | tr ' ' '░')"

  # Extract just the folder name
  FOLDER="${DIR##*/}"

  # Git branch (if in a git repo)
  GIT_BRANCH=""
  if git rev-parse --git-dir > /dev/null 2>&1; then
      BRANCH=$(git branch --show-current 2>/dev/null)
      GIT_BRANCH=" | 🌿 $BRANCH"
  fi

  # Format duration as minutes and seconds
  DURATION_SEC=$((DURATION_MS / 1000))
  MINS=$((DURATION_SEC / 60))
  SECS=$((DURATION_SEC % 60))

  # 5-segment status line with visual progress bar
  echo -e "[$MODEL] | 📁 $FOLDER$GIT_BRANCH | ${COLOR}[${BAR}]${RESET} ${USED}% | ⏱️ ${MINS}m ${SECS}s"
