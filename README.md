# umbrielcwd

A small Bash utility to retrieve the current working directory of the focused window in [Umbriel](https://github.com/).

Uses Umbriel IPC and Linux `/proc` to identify the most likely working directory. Inspired by [hyprcwd-rs](https://github.com/JonnieCache/hyprcwd-rs).

## Installation

Just copy the script to anywhere on your `$PATH`, like this:

```bash
  mkdir -p ~/.local/bin && curl -fsSL https://raw.githubusercontent.com/langurmonkey/umbrielcwd/refs/heads/master/umbrielcwd -o ~/.local/bin/umbrielcwd && chmod +x ~/.local/bin/umbrielcwd
```

## Usage

```bash
umbrielcwd
```

Or switch directly to the focused window's directory:

```bash
cd "$(umbrielcwd)"
```

## Requirements

- Linux
- Umbriel
- Bash 4+
- `jq`


