# Repository Guidelines

This repository manages minimal Vim configuration only, without plugins.

- Keep installation reproducible and idempotent through `install.sh`.
- Respect `XDG_CONFIG_HOME`; do not hardcode the user's home directory.
- Preserve the confirmation prompt before replacing existing files.
- Use terminal ANSI color indexes.
- Use `wl-clipboard` for the Wayland system clipboard.
- Do not add secrets or machine-specific data.
- Write documentation and comments in English.

Validate relevant changes with `bash -n install.sh`, an isolated Vim startup,
installer checks with a temporary home, and `git diff --check`.
