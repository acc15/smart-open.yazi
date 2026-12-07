# smart-open

A tiny [Yazi](https://github.com/sxyazi/yazi) plugin that opens everything selected
with `<Space>` in VLC / VS Code, or the current directory when nothing is selected.
The selection is cleared after launching.

## Requirements

- Yazi >= 26.9.1

## Installation

```sh
ya pkg add acc15/smart-open
```

## Usage

Add keybindings to `~/.config/yazi/keymap.toml`:

```toml
[[mgr.prepend_keymap]]
on = [ "g", "v" ]
run = "plugin smart-open -- vlc"
desc = "VLC: selected files, or the current directory"

[[mgr.prepend_keymap]]
on = [ "g", "c" ]
run = "plugin smart-open -- code"
desc = "VSCode: selected files, or the current directory"
```

The command must be passed as a **single quoted argument**, so put any flags
inside the quotes:

```toml
# fullscreen VLC
run = "plugin smart-open -- 'vlc -f'"

# VS Code, reuse the current window
run = "plugin smart-open -- 'code -r'"
```

Without the quotes only the first word would be used. The command can be
anything that accepts files/directories as arguments, e.g. `mpv`, `zathura`,
`xdg-open`.

## How it works

- If files are selected with `<Space>`: runs `<cmd> <selected files...>`.
- Otherwise: runs `<cmd> .`, i.e. the current directory.
- After launching, the selection is cleared.

`%s` is expanded and escaped by Yazi itself, so filenames with spaces, quotes,
or `%` are passed safely. The command is spawned detached (`orphan`), so Yazi
stays interactive.

## License

MIT
