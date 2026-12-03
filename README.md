# Claude sudo prompt

Lets [Claude Code](https://claude.com/claude-code) run commands with `sudo`
while **you approve each one**. Claude has no terminal to type a password
into, so `sudo -A` asks this helper instead:

- **Inside kitty:** a password prompt opens as an overlay on the very kitty
  window Claude is running in. It shows the exact command that wants root and
  hides your password as dots. Enter allows it; Esc or Ctrl+C refuses.
- **Anywhere else:** a desktop password box (zenity) with the same command shown.

The password goes straight to `sudo` through a private FIFO (mode 600 in a
fresh `mktemp -d` directory); nothing is stored.

## Install

Needs `bash`, and `zenity` for the desktop box. For the kitty overlay, kitty
needs remote control on its socket, in `kitty.conf`:

```
allow_remote_control socket-only
listen_on unix:@kitty-{kitty_pid}
```

```sh
git clone https://github.com/BabuManian/claude-sudo-prompt
cd claude-sudo-prompt
./install.sh
```

Then point sudo at it in `~/.claude/settings.json`:

```json
{
  "env": { "SUDO_ASKPASS": "/home/YOU/.local/bin/sudo-askpass" }
}
```

and ask Claude to use `sudo -A` (for example in your `CLAUDE.md`).

## Files

- `sudo-askpass` — the helper `sudo -A` runs; picks the kitty overlay or the desktop box.
- `sudo-askpass-prompt` — the prompt shown inside the kitty overlay.
