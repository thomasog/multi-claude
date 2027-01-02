# Changelog

All notable changes are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the project uses
[Semantic Versioning](https://semver.org/).

## [Unreleased]

### Fixed

- Linux: `open` no longer fails without a word when Claude closes at once. It gives the exit code and the
  command that shows why, and keeps the message in the profile's `open.log` for a try from the launcher.

## [0.2.4] - 2027-01-02

### Fixed

- Linux: closing the terminal no longer closes a profile opened from a script or as the terminal's own
  command (`gnome-terminal -- multi-claude open Work`), which could also keep it from opening at all.
  Thanks @Romequinco for this and the two fixes below, and for the first test on a real Linux desktop.
- Linux: a profile's launcher brings its window forward when the profile is already open. On Wayland
  the window used to stay behind, with a "Claude is ready" notification. Run `multi-claude add <name>
  --color <color>` again to fix a launcher made before, then sign out and in.
- Linux: `add` and the docs no longer say to quit every other Claude for single sign-on. On Linux the
  browser's `claude://` link always goes to the regular Claude, so sign in to a profile by e-mail.
- Linux: adding a removed profile back in another case (`remove Work`, then `add work`) finds the sign-in
  that `remove` kept, as on Windows and macOS, instead of starting a second, empty profile.
- Windows: moving a profile to its own Claude Code folder copies the sessions of projects in very long
  paths. With Windows' default path limit, `add` stopped with an error or, on even longer paths, left
  those sessions behind in `~/.claude` without saying so.
- Windows: profiles can be created when the user name has letters outside the system's code page, like a
  Cyrillic, Chinese or Polish name on an English Windows. Creating the shortcut, or even loading
  multi-claude's helpers, failed there.
- Windows: `add` no longer replaces a `Claude <name>` Start menu shortcut that isn't a multi-claude
  profile. It says so and stops, as on macOS.
- Windows: an `add` that fails leaves no half-made profile behind.
- Windows: where a company policy restricts PowerShell (ConstrainedLanguage mode), the installer and the
  command explain it instead of showing a raw error.
- Windows: the installer no longer stops in a PowerShell 7 that can't load the Appx module.
- macOS and Linux: a downloaded `install.sh` always installs its own release, checked against its
  SHA-256, even when older multi-claude files sit next to it.

### Removed

- Windows: the `Regular data` and `PowerShell mode` lines of `doctor`, which no longer told anything.

## [0.2.3] - 2026-12-29

### Fixed

- Windows: a profile gets its own taskbar button when the user folder has a space in its name. Claude's
  crash handler quotes the whole `--user-data-dir` argument there, and multi-claude read it only up to
  the space (#27). Thanks @Mad27794 for the report and @Romequinco for the fix.
- Windows: `open.log` says why when the hidden process that keeps a profile's taskbar button stops on
  an error. It used to stop without a trace.

### Changed

- Windows: the check that keeps Claude in Chrome on the regular Claude, made every 2 seconds while a
  profile is open, uses far less CPU. Thanks @Romequinco.

## [0.2.2] - 2026-12-14

### Added

- macOS: Claude installed in `~/Applications` works when it is not in `/Applications`.
  Thanks @pikelet.

## [0.2.1] - 2026-12-07

### Added

- Windows: the classic Claude Desktop install (Squirrel, in `%LOCALAPPDATA%\AnthropicClaude`) works
  when the Store app is not installed. Profiles start the `claude.exe` of its newest `app-<version>`
  folder, icons are recolored from that file's own icon, the watcher recognizes its processes, and
  Claude in Chrome stays on the regular Claude's manifest in `%APPDATA%\Claude\ChromeNativeHost`.
  `doctor` says which install it found. The Store app still comes first when both are there.
  Thanks @sergey-v9.

## [0.2.0] - 2026-12-04

### Changed

- macOS is supported, no longer beta: profiles, launchers, Dock icons, per-profile Claude Code and
  Claude's own updates have run on a Mac for weeks. Linux stays experimental.
- Windows: profiles need Claude Desktop 3.1623 or later (the Microsoft Store and claude.ai have
  served it since October).
- Docs: how Claude's app updates behave with profiles open, on Windows and on macOS (tested on a Mac:
  launchers keep working after an update; an update waits until every Claude is quit).
- Docs: skills and plugins added to a Claude account stay with that account; `--claude-code synced`
  shares only the skills kept in `~/.claude/skills` by hand.

### Removed

- Windows: the workaround for Claude Desktop 2.42304, which Claude 3.1623 fixed (anthropics/claude-code#103068):
  the LocalAppData view in `%USERPROFILE%\.multi-claude\local`, the "Open with" repair, and the
  `doctor` line "Profiles see". `uninstall` still clears a view left by an older version.

## [0.1.9] - 2026-11-09

### Fixed

- Windows: moving a profile to `--claude-code own` or `synced` no longer fails on Windows PowerShell
  5.1 when a session file's path passes 260 characters while it is copied (subagent transcripts and
  tool results often do, unless Windows long paths are turned on). Session folders are now copied
  with `robocopy`. Thanks @Yukk1No.

## [0.1.8] - 2026-11-06

### Added

- `multi-claude code <name> [claude arguments]`: Claude Code in the terminal, on the profile's own
  folder. It runs `claude` from the PATH with `CLAUDE_CONFIG_DIR` set, drops inherited `CLAUDE*` and
  `ANTHROPIC*` variables, passes every argument after the name to `claude` and returns its exit
  code. A `shared` profile runs on `~/.claude`. That terminal signs in on its own.

### Changed

- `add --claude-code synced` with nothing to link from `~/.claude` now says that `list` shows the
  profile as `own` until there is, and to run it again then.

## [0.1.7] - 2026-11-04

### Changed

- `add` with an existing profile's name in another case (`add work --color red` for profile `Work`)
  changes that profile under its own name, as `open` and `remove` already did, instead of failing.
- macOS and Linux: `remove` reminds you to take the profile's icon out of the dock, as Windows does
  for its taskbar button.

### Fixed

- A `.claude.new` folder left by an interrupted Claude Code copy is deleted once the profile's
  folder is in place, also when a parked `.claude.off` came back instead.
- macOS: icons now land on the chosen color, with the algorithm Windows and Linux use. Purple came
  out blue, and green, teal and gray almost black. To update a profile, run
  `multi-claude add <name> --color <color>` again.
- macOS and Linux: an interrupted `add` no longer leaves a broken launcher. Linux writes the desktop
  entry aside and moves it in; macOS keeps the old launcher until the new one is complete beside it.
  `uninstall` clears anything an interrupted `add` left.

## [0.1.6] - 2026-11-04

### Added

- Claude Code per profile: `add <name> --claude-code own|synced|shared`. `own`, the default for new
  profiles, gives the profile's Code tab its own Claude Code folder (`.claude` in its data folder,
  through `CLAUDE_CONFIG_DIR`), so two accounts no longer overwrite each other's account record,
  caches, transcripts and memory in `~/.claude`. `synced` also links skills, agents, commands and
  output styles to `~/.claude`, imports its `CLAUDE.md` and copies `settings.json` once (never one
  with an `env` block or a credential helper). `shared` keeps `~/.claude`; existing profiles stay on
  it until changed. Switching copies the profile's own sessions from `~/.claude` and never changes
  it. `list` shows each profile's mode.

### Changed

- macOS: a profile's launcher stays open while the profile runs, so the Dock shows its colored icon
  as running and clicking it brings that profile forward, with its window back if it was closed.
  `multi-claude open` goes through it too. Older launchers keep working as before; to get this,
  rebuild each one with `multi-claude add <name> --color <its color>`.
- Releases are published only once every file is attached, so the latest-release links never point
  at a release that is still uploading.
- macOS and Linux test-report issue templates, linked from the README, to get multi-claude tested
  on real machines.

### Removed

- macOS and Linux: the Claude in Chrome watcher and the pairing line of `doctor`. Every Claude names
  the same helper inside Claude's own install there, not a data folder, so they had nothing to
  repair. Claude in Chrome works with the account it was paired with.

### Fixed

- macOS: opening a profile that is already open brings it to the front. It used to start a second
  Claude on the same data, because Claude has no single-instance lock on macOS.
- macOS: a profile opened from inside a Claude session no longer inherits that session's `CLAUDE_*`
  and `ANTHROPIC_*` variables, as on Windows and Linux.
- macOS: `multi-claude list` sees a running profile from a terminal inside it.
- macOS and Linux: a running profile is recognized when the home folder's path has characters such
  as parentheses or `+`. Before, `list` didn't show it as running, `add --claude-code` could move its
  Claude Code folder while it ran, and macOS could start it a second time.
- The sign-in advice named a "Sign in with a code" button that Claude does not show. It now says
  to open the e-mail's link in the browser, not let it open Claude, and type the code in the profile.

## [0.1.5] - 2026-10-20

### Changed

- Windows: with Claude Desktop 3.1623 and later, which keeps a profile on the folder its
  `--user-data-dir` names, profiles see the real LocalAppData again. The LocalAppData view of 0.1.4
  stays only for Claude 2.42304, until that version is gone.

## [0.1.4] - 2026-10-20

### Fixed

- Windows: MCP servers started through `npx` (and other npm-based tools) work in profiles (#4).
  0.1.1 to 0.1.3 started profiles with `LOCALAPPDATA` written as `\\?\C:\...` to keep Claude
  2.42304 from opening the regular Claude's data; npm fails on that spelling ("Maximum call stack
  size exceeded"). Profiles now see a view of LocalAppData made of junctions, without Claude's own
  folders: Claude keeps the profile on its own folder, and child processes get a normal path.
- Windows: profiles no longer remove Claude's "Open with" entry for files; the watcher keeps it on the
  real launch alias.
- Windows: a profile's Claude in Chrome host stays apart from the regular Claude's, and the pairing
  repair also catches a browser pointed anywhere inside multi-claude's folder.
- Windows: `multi-claude` works from a terminal inside a profile: it finds LocalAppData through
  Windows instead of the variable.
- Windows: a release installer always installs its own verified download, even when an older
  extracted copy of multi-claude sits next to it.
- Windows: the installer installs the command even when it can't see Claude Desktop (as on macOS
  and Linux), and then skips the "add a profile" step. Some PowerShell 7 setups can't list Store
  apps, so this used to stop the install with Claude installed.
- macOS: `add` failed on launchers that `osacompile` builds without a bundle identifier; it now adds
  the key. Found by a new CI test that runs `add` against a fake `Claude.app`.
- Windows: moving a profile's data out of AppData works when the Store keeps apps on another drive
  (copy, then delete), runs once even on a double click, and never starts the profile on a missing
  folder. `list` shows a profile that still waits to move.
- Windows: the watcher no longer mistakes a new process that reused a closed Claude's ID for the
  profile, and a registry error while repairing the pairing no longer stops it.
- Device names (`CON`, `NUL`, `COM1`...) are refused as profile names.
- macOS and Linux: `uninstall` removes `~/.local/bin/multi-claude` only when it is multi-claude's own
  link (and the tests no longer touch the real home folder).
- macOS and Linux: an empty `--color` is reported as an unknown color (exit 64) instead of a shell
  error.
- macOS: `add`, `open`, `remove` and `uninstall` touch only launchers multi-claude made (by bundle
  ID), never another app called `Claude <name>.app`; the watcher lock is per user.
- Linux: Claude is also found in Flatpak and Snap installs (`XDG_DATA_DIRS`); palette PNG icons are
  recolored; a failed `add` leaves nothing behind.
- macOS and Linux: `install.sh` replaces files atomically, so a running watcher never reads a
  half-written script; the pairing repair ignores Claude's own `Claude-Data` folder.

### Changed

- `doctor --selftest` is accepted on macOS and Linux too (the self-test is Windows-only).

## [0.1.3] - 2026-10-20

### Fixed

- Windows: Edit Config in a profile's Developer settings works (#3). Profile data moves out of
  AppData, where the Store app kept it in a private copy that Explorer can't see and that Windows
  deletes when the app is reset, to `%USERPROFILE%\.multi-claude\data\Claude-<name>`. Existing
  profiles move there the next time they are opened while closed, keeping their sign-in. A Claude
  Code session whose folder was inside the profile (a scratch session) may need to be started again.
  `uninstall` leaves that data folder in place.

## [0.1.2] - 2026-10-19

### Fixed

- Windows: compile the installer and CLI helpers with the correct .NET references in PowerShell 7,
  including .NET 10 drawing dependencies, while retaining Windows PowerShell 5.1 support.
  Thanks @Yukk1No.
- Windows: `multi-claude` works from a terminal inside a profile, where `LOCALAPPDATA` is a `\\?\`
  path; the docs list that side effect for other scripts. Thanks @stavroskasidis for spotting it.

## [0.1.1] - 2026-10-19

### Fixed

- Windows: profiles open again with Claude Desktop 2.42304 and later. That version moves the regular
  Claude's data out of the app package and sent every profile to that folder, so a profile either
  did not open (the regular Claude was running) or opened the regular account.
- Windows: Claude in Chrome pairing repair finds the regular Claude's manifest in its new
  `Claude-NativeHost` folder.

### Changed

- Windows: the watcher only gives windows a profile's taskbar button after checking that Claude
  really runs on that profile's folder, and logs to `open.log` when a profile closes without opening.
- `Data` is a reserved profile name on every system, like `3p`: Claude uses `Claude-Data` itself.
- `doctor` on Windows shows where the regular Claude keeps its data.

## [0.1.0] - 2026-10-13

### Added

- `multi-claude add | list | open | remove | doctor | uninstall` on Windows, macOS (beta) and Linux
  (experimental).
- Profiles: the official Claude Desktop with its own `--user-data-dir`, so each keeps its own sign-in.
- Icons recolored from the installed Claude logo, in seven named colors or any hex value.
- Windows: each profile gets its own taskbar button through AppUserModelID tagging.
- Claude in Chrome stays paired with the regular Claude (Chrome, Edge, Brave, Chromium) while
  profiles run; `doctor` shows the pairing per browser.
- Installers that download a versioned release and verify it against the SHA-256 written into them,
  with build provenance attestations, and offer to add a profile with a color picker.

[Unreleased]: https://github.com/thomasog/multi-claude/compare/v0.2.4...HEAD
[0.2.4]: https://github.com/thomasog/multi-claude/compare/v0.2.3...v0.2.4
[0.2.3]: https://github.com/thomasog/multi-claude/compare/v0.2.2...v0.2.3
[0.2.2]: https://github.com/thomasog/multi-claude/compare/v0.2.1...v0.2.2
[0.2.1]: https://github.com/thomasog/multi-claude/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/thomasog/multi-claude/compare/v0.1.9...v0.2.0
[0.1.9]: https://github.com/thomasog/multi-claude/compare/v0.1.8...v0.1.9
[0.1.8]: https://github.com/thomasog/multi-claude/compare/v0.1.7...v0.1.8
[0.1.7]: https://github.com/thomasog/multi-claude/compare/v0.1.6...v0.1.7
[0.1.6]: https://github.com/thomasog/multi-claude/compare/v0.1.5...v0.1.6
[0.1.5]: https://github.com/thomasog/multi-claude/compare/v0.1.4...v0.1.5
[0.1.4]: https://github.com/thomasog/multi-claude/compare/v0.1.3...v0.1.4
[0.1.3]: https://github.com/thomasog/multi-claude/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/thomasog/multi-claude/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/thomasog/multi-claude/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/thomasog/multi-claude/releases/tag/v0.1.0
