{config, pkgs, inputs, ... }: let

  inherit (config.lib.file) mkOutOfStoreSymlink;

in {

  imports = [ 
    #../modules
  ];
  
  # The home.packages option allows you to install Nix packages into your
  # environment.

  programs.git = {
    enable = true;
    settings = {
      user = {
        name = "VoidNoi";
        email = "voidnoi@proton.me";
      };
      init.defaultBranch = "main";
      #safe.directory = "/etc/nixos";
    };
  };

  home.packages = with pkgs; [
  ];

  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

  # This value determines the Home Manager release that your configuration is
  # compatible with. This helps avoid breakage when a new Home Manager release
  # introduces backwards incompatible changes.
  #
  # You should not change this value, even if you update Home Manager. If you do
  # want to update the value, then make sure to first check the Home Manager
  # release notes.
  home.stateVersion = "23.11"; # Please read the comment before changing.
}
