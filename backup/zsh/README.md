# Zsh backup

This backup contains the current Zsh setup with the Powerlevel10k theme and its
prompt configuration.

To restore it, copy `.zshrc` and `.p10k.zsh` to your home directory. Open a new
terminal afterward for the prompt to load.

The host-specific `ssh-softsec` alias was left out because it contained a
plaintext password. The local binary path uses `$HOME` so this backup is
portable.
