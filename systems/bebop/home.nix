{pkgs, ... }: {
  imports = [
    ../homeConfig.nix
  ];
 
  # Home Manager needs a bit of information about you and the paths it should
  # manage.
  home.username = "ed";
  home.homeDirectory = "/home/ed";

  home.packages = with pkgs; [
    brightnessctl
    dbeaver-bin
  ];
}
