# Distrobox setup

`distrobox.ini` declaratively describes the two personal containers. It keeps
their images, bootstrap packages, and the LibreOffice Draw launcher export in
version control; container data and installed files remain outside the repo.

From the repository root, create any missing containers with:

```sh
distrobox assemble create --file backup/distrobox/distrobox.ini
```

The Zsh startup files are in `backup/zsh/`. Copy `.zshrc`,
`.zshrc.distrobox`, and `.p10k.zsh` to `$HOME` to use the container prompt.
Containers share the host home, so the Distrobox-specific rc uses the host's
Oh My Zsh and Powerlevel10k installation.
