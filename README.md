# Dotfiles

Most apps have independent Stow packages. The package groups below are
organizational directories.

```text
shared/                # Cross-platform apps: nvim, opencode, codex
simple-setup/          # Standalone Linux package: Bash, Ghostty, VSCodium
mac-work/              # Work Mac: nvim overlay, emacs, zsh, git, vscode, alacritty, ghostty, herdr, lazygit
linux-home/common/     # Home Linux: codex skill, zsh, emacs, herdr, zed, ssh, vscode, obsidian, firefox
linux-home/gnome/      # GNOME: gtk, vscode, obsidian
linux-home/kde/        # KDE: vscode, konsole, obsidian
linux-home/cosmic/     # COSMIC: emacs, obsidian, vscodium
not-in-use/            # Archived configurations
omarchy/               # Separate, optional Omarchy setup
```

Run the commands below from the repository root. The root `.stowrc` enables
`--no-folding`, keeping destination directories real and linking individual files.
Always specify `--target="$HOME"`: nested package groups would otherwise change
Stow's default target.

## Work Mac

Preview first; remove `--simulate` to install:

```sh
stow --dir=shared --target="$HOME" --simulate nvim opencode codex
stow --dir=mac-work --target="$HOME" --simulate nvim emacs zsh git vscode alacritty ghostty herdr lazygit
```

## Simple Linux setup

Preview the standalone package from the repository root. Remove `--simulate`
to install it. If Bash, Emacs, Ghostty, or VSCodium are already linked from other
packages, unstow the overlapping packages first.

```sh
stow --target="$HOME" --simulate simple-setup
```

## Home Linux

Choose individual shared packages and Linux apps:

```sh
stow --dir=shared --target="$HOME" --simulate nvim opencode codex
stow --dir=linux-home/common --target="$HOME" --simulate codex zsh emacs tmux lazygit herdr zed ssh vscode obsidian
```

Then choose one desktop's packages:

```sh
# GNOME
stow --dir=linux-home/gnome --target="$HOME" --simulate ghostty gtk vscode obsidian

# KDE
stow --dir=linux-home/kde --target="$HOME" --simulate vscode konsole obsidian
```

Linux's common VS Code package owns keybindings; the selected desktop's VS Code
package owns `settings.json`. Alternatively, use `linux-home/common/vscode-minimal`
for the KDE-based minimal UI without KDE palette overrides, alongside the common
`vscode` keybindings package. Install it instead of either desktop's VS Code package:

```sh
stow --dir=linux-home/common --target="$HOME" --simulate vscode vscode-minimal
```

The common Obsidian package owns plugin lists;
the selected desktop package owns appearance and snippets. KDE uses the default Obsidian theme
with the `breeze-classic` snippet for light and dark modes, adapted from the archived
KDE theme. Both KDE apps follow the system light/dark preference automatically.
VS Code selects `Light+` or `Dark Modern`; Obsidian uses “Adapt to system” and
the snippet selects its light or dark palette. Dark mode targets `#31363b` window
chrome with `#232629` editor backgrounds; chrome uses `#2d3439` to compensate
for the observed rendering shift.

Firefox is an exception to Stow: its chrome files belong inside a discovered
profile directory. Run `linux-home/common/firefox/install.sh` instead; see its
README. Do not stow that package into `$HOME`.

## Neovim work overlay

`shared/nvim` is the standalone home configuration. Stow `mac-work/nvim` alongside
it on work machines to add Jsonnet/Libsonnet tooling, GAP Application help, and
schema-aware YAML editing. The shared configuration does not enable the Jsonnet
parser or language server.
The packages own different files; removing the overlay disables work features.
When migrating an existing work installation, restow `shared/nvim` before
installing the overlay to remove the old GAP module link.

Run `:WorkKubernetesSchemaUpdate` with kubectl set to the desired cluster to cache
its served Agentgateway and Gateway API CRD schemas, then restart Neovim (or run
`:LspRestart yamlls`). This reads CRDs only and does not change the cluster.
Schemas stay in Neovim's local data directory, outside this repository, and work
offline after caching. Re-run after CRD upgrades or changing target clusters.

Associations cover `apps/agentgateway/**/config/**/<kind>.yaml` and
`<kind>-*.yaml` (also `.yml`), including the existing `gatewayparameters` alias.
They provide completion, `K` documentation, and validation, not Helm `values.yaml`
or YAML embedded in ConfigMaps. Use matching filenames for new resources.
Existing GAP commands are work-only; `:GapApplicationSchemaUpdate` refreshes
the separate Application schema.

## Switching or removing packages

Use the same group and app name with `--delete`, then install the replacement:

```sh
stow --dir=linux-home/gnome --target="$HOME" --delete gtk vscode obsidian
stow --dir=linux-home/kde --target="$HOME" vscode
```

Each destination file must have one owner. Do not install Mac and Linux variants
of the same app together, or GNOME and KDE VS Code settings together. Stow reports
conflicts instead of overwriting existing files; back up unmanaged destination
files before installing.

Desktop packages manage files only. GNOME dconf settings and installed apps,
extensions, fonts and themes still need separate setup.

## Migrating an existing checkout

Old top-level packages have moved into the groups above. Existing symlinks on
other machines must be unstowed using the old layout **before** updating the
checkout, then installed using the new commands. This includes Firefox's profile
`chrome` link, which can be repaired by rerunning its installer.

The Noctalia desktop and the old standalone Noctalia Obsidian appearance are
archived in `not-in-use/niri-noctalia` and `not-in-use/obsidian-noctalia`.
