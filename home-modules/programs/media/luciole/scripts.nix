# Context-menu Scripts submenu; the filename is the menu label, selection arrives as "$@".
{ ... }:
{
  xdg.dataFile."luciole/scripts/Edit with Neovim" = {
    executable = true;
    text = ''
      #!/bin/sh
      exec kitty --title Neovim -e nvim "$@"
    '';
  };
}
