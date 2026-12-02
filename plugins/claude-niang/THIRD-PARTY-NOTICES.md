# Third-party notices

## Claude Niang (upstream character program)

The program under `widget/` comes from the Claude Niang desktop character
program:

- Project: Gryphus-Triune/Claude-Niang — <https://github.com/Gryphus-Triune/Claude-Niang>
- Upstream base: GPT-Niang contributors
- Version used: 1.3.3 (upstream release), then modified for this plugin
- License: MIT (full text in `LICENSE-Claude-Niang.txt`) — see the notes below
- Copyright: (c) 2026 T7moris, (c) 2026 GPT-Niang contributors,
  (c) 2026 Claude娘额度挂件 (Claude-Niang) contributors

### Character image is not included

The upstream license (`LICENSE-Claude-Niang.txt`, last paragraph) states that the
default character image `claude-niang/assets/claude-niang.png` and the extension
icon made from it are copyright the upstream repository owner and are **not**
covered by the MIT license. They are therefore **not** distributed with this
plugin.

The default image shipped here (`widget/assets/claude-niang.png`) is a simple
stand-in drawn for this plugin, released under the same MIT license as the rest of
this plugin. You can replace it at any time in the character's own settings. The
upstream glasses calibration file that belonged to the old image was removed with
it.

### Files not packaged

The upstream `runtime/webview2/` runtime files (their own license) and the
`claude-niang/extension/` folder are not part of this plugin and are not
distributed here. The upstream quotes license for seven bundled quotes is
included as `widget/assets/quotes-LICENSE.txt`.

### Changes made for this plugin

- Removed the usage/quota features (quota bubble, account login, plan detection,
  background reader, desktop extension), so the character no longer talks to
  claude.ai at all.
- Added the Cage workbench window as an accepted host window.
- Added two external display requests (`say` and `character`) used by this
  plugin's tools.
- Runs without the upstream supervisor: no sign-in task, no resident watchdog,
  no compiled launcher (`-NoSupervisor`).
- Replaced the upstream character image with the MIT stand-in described above.

### Scope

This plugin is written for Cage only. It is not affiliated with, endorsed by,
or supported by the upstream project. Please report problems with this plugin
to its own repository, not to the upstream authors.
