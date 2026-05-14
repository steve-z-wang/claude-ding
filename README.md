# claude-ding

Plays a ding sound when Claude Code finishes a task. So you can walk away from the terminal and know when the agent's done.

Cross-platform: macOS, Linux, Windows.

## Install

```
/plugin marketplace add steve-z-wang/claude-ding
/plugin install claude-ding@claude-ding
```

Then open `/hooks` once (or restart Claude Code) so the new Stop hook is picked up.

## How it works

A `Stop` hook fires every time Claude finishes its turn. It runs `bin/play-sound.sh`, which detects your OS and plays `sounds/ding.wav`:

| OS      | Player                                                 |
|---------|--------------------------------------------------------|
| macOS   | `afplay` (built in)                                    |
| Linux   | `paplay` → `aplay` → `play` (first one available)      |
| Windows | PowerShell `SoundPlayer` (works inside Git Bash / MSYS)|

The hook runs `async`, so it never blocks the end of the turn. If no audio player is found, the hook fails silently — no sound, no crash.

## Custom sound

Drop any 16-bit PCM WAV file at `sounds/ding.wav` and it'll play that instead. Keep it short (~0.5s) and not too loud.

## Uninstall

```
/plugin uninstall claude-ding@claude-ding
```

## License

MIT
