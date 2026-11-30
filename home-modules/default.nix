{ pkgs, ... }:

{
  imports = [
    ./programs
    ./desktop
  ];

  home.username = "xvr6";
  home.homeDirectory = "/home/xvr6";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    nix-search-tv
    obs-studio
    nodejs
    vscode
    # Applications
    claude-code
    telegram-desktop
  ];
}
