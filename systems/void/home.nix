{pkgs, inputs, ... }: {
  imports = [
    ../homeConfig.nix
    ../../modules/qutebrowser
    ../../modules/rmpc
    ../../modules/yt-x
  ];

  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "noi";
  home.homeDirectory = "/home/noi";
  
  home.packages = with pkgs; [
    telegram-desktop
    droidcam
    gimp
    tor-browser
    transmission_4-gtk
    protontricks
    revanced-cli
    element-desktop
    geteltorito
    ddrescue
    lutris
    prismlauncher
    vesktop
    kicad-small
    ani-cli
    unstable.wineWow64Packages.waylandFull
    orca-slicer
    freecad
    blender
    #davinci-resolve-studio-paid
    aseprite
    rustmission
    ripdrag
    ghidra
    vpkedit
    stremio-linux-shell
    kodi-wayland
    librewolf
    yt-dlp
    winetricks
    neovim
    inputs.yt-x.packages."${stdenv.hostPlatform.system}".default
    nicotine-plus
    imsprog
    unstable.flashrom
    jq
  ];
}
