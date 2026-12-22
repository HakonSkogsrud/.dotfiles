```sh
cd "$HOME/.dotfiles"
stow --dir=linux-home --target="$HOME" bash ssh codex vim nvim simple-setup konsole vscodium-keybindings
stow --dir=linux-home/kde --target="$HOME" vscodium obsidian theme-sync
```

### Sync app colors with KDE

After changing the Plasma color scheme, run `kde-theme-sync`. It reads
`~/.config/kdeglobals` and updates only the matching light or dark colors in
Obsidian, VSCodium, Konsole and Neovim. The apps still choose their mode
through system settings or terminal brightness. Reopen apps or start a new
terminal session if needed.

```sh
kde-theme-sync --dry-run
kde-theme-sync --scheme WhiteSur --dry-run
kde-theme-sync --app obsidian --app vscodium
```

A named scheme or a path to a .colors file overrides the input for one run.
It leaves Plasma unchanged. To prepare both modes, run once per scheme.
BreezeLight2 and BreezeDark2 restore the tuned Nordic palettes.

The command edits the Stow targets in this repo. It backs up changed files
under ~/.local/state/kde-theme-sync/ and prints the backup directory.
VSCodium settings must be valid JSON with the existing GitHub theme blocks.
Use --app to limit updates if only some packages are installed.
