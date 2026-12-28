{pkgs, inputs, ...}:
{
  imports =
    [
      ./variables.nix
      ../modules/nix-ld/default.nix
    ];
  
  networking.networkmanager.enable = true;
  networking.nameservers = [ "45.148.31.10" "9.9.9.9" ];

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  systemd.services.NetworkManager-wait-online.wantedBy = pkgs.lib.mkForce []; # Normally ["network-online.target"]
#  systemd.mounts = [{
#    type = "nfs";
#    mountConfig = {
#      Options = "noatime";
#    };
#    what = "192.168.1.144:/mnt/Almacen";
#    where = "/mnt/Almacen";
#  }];

#  systemd.automounts = [{
#    wantedBy = [ "multi-user.target" ];
#    automountConfig = {
#      TimeoutIdleSec = "60";
#    };
#    where = "/mnt/Almacen";
#  }];

  services = {
    gvfs.enable = true;
    tumbler.enable = true;
    openssh.enable = true;
    
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      wireplumber.enable = true;
    };

    xserver = {
      enable = true;
      xkb.layout = "es";
      xkb.variant = "";
    };
    
    greetd = {
      enable = true;
      settings = {
        default_session = {
          command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd sway";
        };
      };
    };

    udev.packages = [ 
      pkgs.platformio-core.udev
      pkgs.openocd
    ];
    
  };

  security.rtkit.enable = true;
  security.polkit.enable = true;

  programs = { 
    zsh.enable = true;
    dconf.enable = true;
  };

  users.defaultUserShell = pkgs.zsh;

  environment.systemPackages = with pkgs; [
    (python3.withPackages (pkgs: with pkgs; [
	    esptool
      pyserial
    ]))
    pkgs.unstable.esptool
    arduino-cli #Version 1.0.0 doesn't compile with arduino-cli-mode
    android-tools
    platformio

    arduino-ide
    feh
    pavucontrol
    unzip
    p7zip
    gnome-disk-utility
    file-roller
    nemo
    unrar
    killall
    lua
    imagemagick
    nix-prefetch-git
    gh
    nodejs_22
    inetutils
    exiftool
    brave
    fastfetch
    clang_18
    unstable.ffmpeg
    emmet-ls
    #nur.repos.nltch.spotify-adblock
    fzf
    alsa-utils
    nixpkgs-review
    nixpkgs2605.electrum
    swaylock
    xwayland-satellite
    swaybg
    tailscale
    direnv
  ];

  fonts.packages = [
    pkgs.unstable.serenityos-emoji-font
  ];

  xdg = {
    portal = {
      enable = true;
      wlr.enable = true;
      #xdgOpenUsePortal = false;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
        xdg-desktop-portal-gtk
      ];
      config.common.default = "*";
    };
    terminal-exec = {
      enable = true;
      settings = {
        default = [
          "kitty.desktop"
        ];
      };
    };
  };

  environment.sessionVariables = {
    XDG_SESSION_TYPE = "wayland";
    #SDL_VIDEODRIVER = "wayland";
    CLUTTER_BACKEND = "wayland";
    XDG_CURRENT_DESKTOP = "sway";
    XDG_SESSION_DESKTOP = "sway";
    QT_QPA_PLATFORM = "wayland;xcb";
    _JAVA_AWT_WM_NONREPARENTING= 1;
  };
}
