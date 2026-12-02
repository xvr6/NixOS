{ pkgs, ... }:
{
  imports = [
    ./livesync.nix
    ./scripts.nix
  ];

  programs.obsidian = {
    enable = true;
    # Match upstream's bundled Electron; on 45 it throws js errors at launch
    package = pkgs.obsidian.override { electron = pkgs.electron_43; };
    vaults.vault.target = "Documents/Vault"; # default vault
  };
}
