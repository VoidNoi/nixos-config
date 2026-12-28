{ config, pkgs, userConfig, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../clients.nix
      inputs.home-manager.nixosModules.default
    ];
  userConfig.user = "ed";
  userConfig.host = "bebop";
  userConfig.monitors = {
    LVDS-1 = {
      mode = "1600x900";
      pos = "0 0";
      bg = "${userConfig.nixPath}/modules/sway/wallpaper.png fill";
    }; 
  };
  
  home-manager = {
    users = {
      "ed" = import ./home.nix;
    };
  };

  services = {
    mysql = {
      enable = true;
      package = pkgs.mariadb;
    };

    syncthing = {
      enable = true;
      user = "ed";
      configDir = "/home/ed/.config/syncthing/"; 
      settings = {
        devices = userConfig.syncDevices;
	      folders = {
	        "org" = {
	          path = "/home/ed/org";
	          devices = [ "Phone" "Void" "Railjack" ];
	        };
	        "scripts" = {
	          path = "/home/ed/scripts";
	          devices = [ "Void" "Railjack" ];
	        };
          "snippets" = {
	          path = "/home/ed/snippets";
	          devices = [ "Void" "Railjack" ];
          };
          "code" = {
	          path = "/home/ed/Code";
	          devices = [ "Void" "Railjack" ];
          };
          "arduino" = {
	          path = "/home/ed/Arduino";
	          devices = [ "Void" "Railjack" ];
          };
          "general" = {
	          path = "/home/ed/sync";
	          devices = [ "Phone" "Void" "Railjack"];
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

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?
}
