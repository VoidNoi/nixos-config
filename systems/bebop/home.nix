{pkgs, ... }: {
  imports = [
    ../homeConfig.nix
    ../../modules/dunst
    ../../modules/emacs
    ../../modules/zsh
    ../../modules/kitty
    ../../modules/mpv
    ../../modules/rofi
    ../../modules/sway
    ../../modules/theme
    ../../modules/yazi
    ../../modules/waybar
    ../../modules/wlsunset
  ];
 
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "ed";
  home.homeDirectory = "/home/ed";

  home.packages = with pkgs; [
    brightnessctl
    dbeaver-bin
  ];

  home.sessionVariables = {
    EDITOR = "emacsclient -c -a 'emacs'";
    BROWSER = "brave";
    TERMINAL = "kitty";
    NIXPATH = "~/nixConfig";
  };
}
