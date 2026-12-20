{ inputs, pkgs, ... }:
{
  imports = [
    inputs.luciole.homeModules.default
    #  ./scripts.nix
  ];

  home.packages = [ pkgs.ffmpegthumbnailer ]; # filmstrip edges on video thumbnails

  programs.luciole = {
    enable = true;
    settings = {
      schema_version = 1;
      browser = {
        view_mode = "list";
        terminal_command = "kitty";
        show_hidden = true;
        hidden_last = true;
        show_preview = true;
        show_permanent_deletion = true; # NAS ACLs block chmod, so trashing there fails
        chooser_sort_by = "modified";
        chooser_sort_descending = true;
      };
    };
  };
}
