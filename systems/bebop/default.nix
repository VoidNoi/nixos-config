# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, variables, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
    ];
  variables.user = "ed";
  variables.host = "bebop";

  home-manager = {
    users = {
      "ed" = import ./home.nix;
    };
  };

  networking.hostName = "bebop";

  services = {
    mysql = {
      enable = true;
      package = pkgs.mariadb;
    };

    syncthing = {
      enable = true;
      user = "ed";
      configDir = "~/.config/syncthing/";
      settings = {
        devices = {
          "Void" = { id = "KYNSLHY-UD4VK7V-DBEYRZN-5DHHLCK-J2MYS27-I4Q7DJE-NZ55XBV-BLZLEQX"; };
	        "Phone" = { id = "RGAOA3L-QRYHFX2-2HCDGQ3-FYNDRGG-37LDHF3-WGHX5GQ-3QSGN2Y-E6L54A2"; };
	        "Server" = { id = "CGGL4SE-SCIKOUA-UCHD5X5-TCUTHZG-W5JOMEV-7RW5YTD-KYNTRJK-HVKJAAE"; };
        };
	      folders = {
	        "org" = {
	          path = "/home/ed/org";
	          devices = [ "Phone" "Void" "Server" ];
	        };
	        "scripts" = {
	          path = "/home/ed/scripts";
	          devices = [ "Void" "Server" ];
	        };
          "snippets" = {
	          path = "/home/ed/snippets";
	          devices = [ "Void" "Server" ];
          };
          "code" = {
	          path = "/home/ed/Code";
	          devices = [ "Void" "Server" ];
          };
          "arduino" = {
	          path = "/home/ed/Arduino";
	          devices = [ "Void" "Server" ];
          };
          "general" = {
	          path = "/home/ed/sync";
	          devices = [ "Phone" "Void" "Server"];
          };
          "memes" = {
	          path = "/home/ed/Imagenes/memes";
	          devices = [ "Phone" ];
          };
	      };
      };
    };
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.ed = {
    isNormalUser = true;
    description = "ed";
    extraGroups = [ "networkmanager" "wheel" "dialout" "plugdev"];
    packages = with pkgs; [];
  };
}
