# Claude Niang

A desktop character that lives at the corner of a window on this computer. This
plugin ships the character program itself, so nothing else has to be installed
first.

## What happens on first use

The first tool call copies the character program into
`%LOCALAPPDATA%\Programs\claude-niang`, writes a small install record and starts
it. Later calls reuse the running character. The character keeps its settings,
images and quotes in `%LOCALAPPDATA%\ClaudeNiang\state`.

## Tools

| Tool | What it does |
| --- | --- |
| `pet_state` | Whether the character is on screen, its image, whether the speech bubble is open, whether it follows music. |
| `pet_say` | Shows a line of text (1–120 characters) in the speech bubble for a few seconds. |
| `pet_music` | Turns the beat-following motion on or off for the audio playing on this computer. |

## Permissions and data

- `files`: copies the bundled character program into the user's program folder,
  and reads/writes the character's own state folder only.
- `commands`: starts the character program with Windows PowerShell.
- No network access and no downloads: everything the character needs is inside
  this plugin.
- The plugin runs on this computer (host), as the signed-in user. Each call
  asks for confirmation unless you allow it always.

## Notes

- The speech bubble shows the given line once, then returns to the character's
  own quotes.
- The character only appears while the window it follows is visible.
- Node.js is optional and only used when importing a custom WAV sound later.

## Upstream and scope

The character program and its default image are from **Gryphus-Triune/Claude-Niang**
(<https://github.com/Gryphus-Triune/Claude-Niang>), built on GPT-Niang, under the
MIT license. The upstream release used here is 1.3.3, modified for this plugin.

Changes made in `widget/`: the usage/quota features were removed (the character
no longer contacts claude.ai at all), the Cage workbench window was added as an
accepted host window, and two external display requests (`say` and `character`)
were added for this plugin's tools.

**This plugin is written for Cage only.** It is not an official part of the
upstream project, and it is not affiliated with or endorsed by its authors.
Please report problems with this plugin to this repository, not upstream.
