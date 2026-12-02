# Claude Niang

A desktop character that lives at the corner of a window on this computer. This
plugin gives the assistant three things it can do with that character.

## What it needs

- Windows 10 or 11, with Windows PowerShell.
- The character program installed on this computer (its state lives in
  `%LOCALAPPDATA%\ClaudeNiang\state`). The plugin does not install it and does
  not start it; it only talks to a character that is already running.

## Tools

| Tool | What it does |
| --- | --- |
| `pet_state` | Whether the character is on screen, its image, whether the speech bubble is open, whether it follows music. |
| `pet_say` | Shows a line of text (1–120 characters) in the speech bubble for a few seconds. |
| `pet_music` | Turns the beat-following motion on or off for the audio playing on this computer. |

## Permissions and data

- `files`: reads the character's state file and writes short requests into the
  same folder (`%LOCALAPPDATA%\ClaudeNiang\state`). Nothing else on disk is
  read or written.
- No network access, no downloads, no child processes beyond the character
  program's own behaviour.
- The plugin runs on this computer (host), as the signed-in user. Each call
  asks for confirmation unless you allow it always.

## Notes

- The speech bubble shows the given line once, then returns to the character's
  own quotes.
- If the character is not running, every tool reports that instead of failing
  silently.
