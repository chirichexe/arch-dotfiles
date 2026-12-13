# Zsh backup

This backup contains the Zsh setup with the Powerlevel10k theme and its prompt
configuration. `.zshrc.distrobox` provides the same prompt and colored command
output in Distrobox containers.

To restore it, copy `.zshrc`, `.zshrc.distrobox`, and `.p10k.zsh` to your home
directory. Open a new terminal afterward for the prompt to load. Distrobox uses
the dedicated config when `CONTAINER_ID` is set.

The host-specific `ssh-softsec` alias was left out because it contained a
plaintext password. The local binary path uses `$HOME` so this backup is
portable.
