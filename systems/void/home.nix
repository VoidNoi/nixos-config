{pkgs, inputs, ... }: {
  imports = [
    ../homeConfig.nix
    ../../modules/qutebrowser
    ../../modules/rmpc
    ../../modules/yt-x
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
  home.username = "noi";
  home.homeDirectory = "/home/noi";
  
  home.packages = with pkgs; [
    telegram-desktop
    gimp
    tor-browser
    transmission_4-gtk
    protontricks
    revanced-cli
    lutris
    prismlauncher
    vesktop
    kicad-small
    unstable.wineWow64Packages.waylandFull
    orca-slicer
    freecad
    blender
    #davinci-resolve-studio-paid
    rustmission
    ripdrag
    ghidra
    stremio-linux-shell
    librewolf
    yt-dlp
    winetricks
    neovim
    inputs.yt-x.packages."${stdenv.hostPlatform.system}".default
    nicotine-plus
    imsprog
    unstable.flashrom
  ];

  home.sessionVariables = {
    EDITOR = "emacsclient -c -a 'emacs'";
    BROWSER = "brave";
    TERMINAL = "kitty";
    NIXPATH = "~/nixConfig";
  };
}
