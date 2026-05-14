#!/usr/bin/env bash
# Plays sounds/ding.wav on whatever audio player the OS has.
# Silent on failure — must never block the agent's turn.

SOUND="${CLAUDE_PLUGIN_ROOT}/sounds/ding.wav"
[ -f "$SOUND" ] || exit 0

case "$(uname -s)" in
  Darwin)
    afplay "$SOUND" 2>/dev/null
    ;;
  Linux)
    paplay "$SOUND" 2>/dev/null \
      || aplay "$SOUND" 2>/dev/null \
      || play "$SOUND" 2>/dev/null
    ;;
  MINGW*|MSYS*|CYGWIN*)
    powershell -NoProfile -Command "(New-Object Media.SoundPlayer '$SOUND').PlaySync()" 2>/dev/null
    ;;
esac

exit 0
