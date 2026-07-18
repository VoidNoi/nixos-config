{ config, lib, pkgs, inputs, ... }: {

  home.packages = with pkgs; [
    inputs.yt-x.packages."${stdenv.hostPlatform.system}".default
  ];
  xdg.configFile."yt-x/config" = {
    source = ./config;
    force = true;
  };
}
