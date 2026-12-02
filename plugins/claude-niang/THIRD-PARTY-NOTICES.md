# Third-party notices

## Claude Niang (upstream character program)

The files under `widget/` come from the Claude Niang desktop character program:

- Project: Gryphus-Triune/Claude-Niang — <https://github.com/Gryphus-Triune/Claude-Niang>
- Upstream base: GPT-Niang contributors
- Version used: 1.3.3 (upstream release), then modified for this plugin
- License: MIT (full text in `LICENSE-Claude-Niang.txt`)
- Copyright: (c) 2026 T7moris, (c) 2026 GPT-Niang contributors,
  (c) 2026 Claude娘额度挂件 (Claude-Niang) contributors

### Changes made for this plugin

- Removed the usage/quota features (quota bubble, account login, plan detection,
  background reader, desktop extension), so the character no longer talks to
  claude.ai at all.
- Added the Cage workbench window as an accepted host window.
- Added two external display requests (`say` and `character`) used by this
  plugin's tools.

### Scope

This plugin is written for Cage only. It is not affiliated with, endorsed by,
or supported by the upstream project. Please report problems with this plugin
to its own repository, not to the upstream authors.
