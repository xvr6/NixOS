{ inputs, ... }:

{
  imports = [
    ./kitty.nix
    ./flatpak.nix
    ./electron-cache.nix
    ./cli/lf
    ./cli/btop
    ./cli/eza
    ./cli/git.nix
    ./media/vesktop.nix
    #NOTE: nemo to be removed once luciole configured to my liking
    ./media/nemo.nix
    ./media/luciole.nix
    ./media/obsidian
    ./media/pear-desktop.nix
    ./media/handbrake
  ];
}
