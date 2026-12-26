{ config, inputs, pkgs, lib, userConfig, ... }:
with lib;
{
  imports =
    [
      ./variables.nix
      ../modules/overlays
      inputs.home-manager.nixosModules.default
    ];

  networking.hostName = userConfig.host;

  # Bootloader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  services.rpcbind.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Madrid";

  # Select internationalisation properties.
  i18n.defaultLocale = "es_ES.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_ES.UTF-8";
    LC_IDENTIFICATION = "es_ES.UTF-8";
    LC_MEASUREMENT = "es_ES.UTF-8";
    LC_MONETARY = "es_ES.UTF-8";
    LC_NAME = "es_ES.UTF-8";
    LC_NUMERIC = "es_ES.UTF-8";
    LC_PAPER = "es_ES.UTF-8";
    LC_TELEPHONE = "es_ES.UTF-8";
    LC_TIME = "es_ES.UTF-8";
  };

  # Configure console keymap
  console.keyMap = "es";

  nix.optimise = {
    automatic = true;
    dates = [ "23:30" ]; # Optional; allows customizing optimisation schedule
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };
  
  nixpkgs.config.allowUnfree = true;
  nixpkgs.config.allowUnfreePredicate = (pkg: true);

  systemd = {
    services.syncthing-init.after = [ "graphical-session.target" ];
    targets.network-online.wantedBy = pkgs.lib.mkForce []; # Normally ["multi-user.target"]
  };
  
  services = {
    openssh.enable = true;
  };

  environment.systemPackages = with pkgs; [
    nfs-utils
    util-linux
  ];

}
