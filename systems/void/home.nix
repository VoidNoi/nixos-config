{pkgs, ... }: {
  imports = [
    ../homeConfig.nix
  ];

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
    unstable.freecad
    blender
    #davinci-resolve-studio-paid
    aseprite
    rustmission
    ripdrag
    ghidra
    vpkedit
    stremio-linux-shell
    streamrip
  ];
}
