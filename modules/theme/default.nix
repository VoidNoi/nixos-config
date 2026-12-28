{self, lib, config, pkgs, ... }: {
 
  home.packages = with pkgs; [
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    siji
    font-awesome
    unifont
    nerd-fonts.fira-code
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only
    nerd-fonts.mononoki
    dejavu_fonts
    catppuccin-cursors
  ];
 
  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11 = {
      enable = true;
      defaultCursor = "catppuccin-macchiato-dark-cursors";
    };
    name = "catppuccin-macchiato-dark-cursors";
    size = 20;
    package = pkgs.catppuccin-cursors.macchiatoDark;
  };
  
  gtk = {
    enable = true;
    iconTheme = {
      name = "Zafiro-icons-Dark";
      package = pkgs.zafiro-icons;
    };
    cursorTheme = {
      name = "catppuccin-macchiato-dark-cursors";
      package = pkgs.catppuccin-cursors.macchiatoDark;
      size = 20;
    };
    gtk4.theme = config.gtk.theme;
    theme = {
      name = "catppuccin-macchiato-mauve-standard";
      package = pkgs.catppuccin-gtk.override {
        accents = [ "mauve" ];
        size = "standard";
        variant = "macchiato";
      };
    };
  };

}
