# Repository Guidelines

This repository manages minimal Vim configuration only, without plugins.

- Respect `XDG_CONFIG_HOME`; do not hardcode the user's home directory.
- Use terminal ANSI color indexes.
- Use `wl-clipboard` for the Wayland system clipboard.
- Do not add secrets or machine-specific data.
- Write documentation and comments in English.

Validate relevant changes with an isolated Vim startup and `git diff --check`.
