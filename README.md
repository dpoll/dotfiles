# dotfiles

Personal dotfiles for macOS and Linux.

The repo is meant to stay public, so machine-specific or personal values should
live in local override files in `$HOME` instead of being committed here.

## Layout

- `home/`: files symlinked into `$HOME`
- `config/vscode/settings.json`: VS Code user settings
- `config/ghostty/config`: Ghostty terminal config
- `bin/hg`: search helper for Zsh history
- `script/install`: optional symlink helper
- `examples/`: sample local override files

## File Locations

These are the intended destinations:

- `home/.vimrc` -> `~/.vimrc`
- `home/.gitignore` -> `~/.gitignore`
- `home/.gitconfig` -> `~/.gitconfig`
- `home/.shellrc` -> `~/.shellrc`
- `home/.zshrc` -> `~/.zshrc`
- `home/.bashrc` -> `~/.bashrc`
- `config/vscode/settings.json` -> VS Code user settings
- `config/ghostty/config` -> Ghostty config
- `bin/hg` -> `~/bin/hg`

VS Code settings path:

- macOS: `~/Library/Application Support/Code/User/settings.json`
- Linux: `~/.config/Code/User/settings.json`

Ghostty config path:

- macOS: `~/Library/Application Support/com.mitchellh.ghostty/config.ghostty`
- Linux: `~/.config/ghostty/config`

## Setup

```bash
ln -s "$PWD/home/.vimrc" "$HOME/.vimrc"
```

You can either:

- symlink files manually, if you want full control
- copy pieces over by hand
- use `./script/install` if you want the repo to handle the symlinks and backups

`home/.shellrc` prepends `~/bin` to `PATH`, so `bin/hg` will be available once
that shared shell config is in use.

## Local Overrides

These files are intentionally not managed by the installer, but the tracked
configs will load them if they exist:

- `~/.gitconfig.local`
- `~/.shellrc.local`
- `~/.zshrc.local`
- `~/.bashrc.local`

Use `examples/gitconfig.local.example` as a starting point for your Git identity.

## Shell Behavior

The frog art in `home/.zshrc` prints for every interactive Zsh shell because it
is wrapped in `[[ -o interactive ]]`. In practice, that means opening a new
terminal window or tab will show it, and starting another interactive `zsh`
inside an existing shell will show it too.

It will not print for non-interactive shell runs like scripts.

## Notes

- `bin/hg` searches your Zsh history for all provided terms, prints the command
  it is effectively running, and then prints matching commands plus the face
  footer.
- Ghostty's current docs describe the macOS config filename as `config`, but
  your installed macOS app is currently using `config.ghostty`. This repo uses
  `config.ghostty` for macOS and `config` for Linux so it matches your machine.
- If you want Linux clipboard shortcuts in Ghostty, add these lines to
  `config/ghostty/config`:
  `keybind = performable:alt+c=copy_to_clipboard`
  `keybind = alt+v=paste_from_clipboard`
- If you use VSCodium or Code OSS, adjust the destination path in
  `script/install`.
