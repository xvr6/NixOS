# Source 2 Viewer GUI: upstream only ships a Windows exe, so it runs under Wine in its own prefix.
# Bump `version` + `hash` together (nix store prefetch-file <url>). CLI comes from nixpkgs.
{ pkgs, ... }:
let
  version = "21.2";
  exe = pkgs.fetchurl {
    url = "https://github.com/ValveResourceFormat/ValveResourceFormat/releases/download/${version}/Source2Viewer.exe";
    hash = "sha256-mzT/6CFUGZW7lxPuphWVfBZOx19z1BcvZAZM6K6Zn4c=";
  };

  source2viewer = pkgs.writeShellScriptBin "source2viewer" ''
    export WINEPREFIX="''${XDG_DATA_HOME:-$HOME/.local/share}/source2viewer/prefix"
    export WINEDEBUG=-all
    exec ${pkgs.wineWow64Packages.full}/bin/wine ${exe} "$@"
  '';
in
{
  home.packages = [
    source2viewer
    pkgs.source2viewer-cli
  ];

  xdg.desktopEntries.source2viewer = {
    name = "Source 2 Viewer";
    exec = "source2viewer %f";
    icon = "applications-games";
    categories = [
      "Development"
      "Graphics"
    ];
  };
}
