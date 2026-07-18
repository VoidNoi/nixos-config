{ config, lib, ... }: {

  programs.quickshell = {
    enable = true;
  };
  
  #xdg.configFile."niri/config.kdl".source = ./config.kdl;
}
