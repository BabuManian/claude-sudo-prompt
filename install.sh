#!/usr/bin/env bash
# Install the sudo prompt for the current user.
set -e
here="$(cd "$(dirname "$0")" && pwd)"
install -Dm0755 "$here/sudo-askpass" "$HOME/.local/bin/sudo-askpass"
install -Dm0755 "$here/sudo-askpass-prompt" "$HOME/.local/bin/sudo-askpass-prompt"
echo "Installed to ~/.local/bin."
echo "Now add this to ~/.claude/settings.json (inside the top-level object):"
echo "  \"env\": { \"SUDO_ASKPASS\": \"$HOME/.local/bin/sudo-askpass\" }"
echo "and tell Claude to use 'sudo -A' for commands that need root."
