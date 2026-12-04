{
  description = "Nixos config flake";
  
  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
  };

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/master";
    
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    emacs-overlay.url = "github:nix-community/emacs-overlay";
    
    yt-x = {
      url = "github:Benexl/yt-x";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
    
    #hyprland = {
      #url = "github:hyprwm/Hyprland";
      #inputs.nixpkgs.follows = "nixpkgs";
    #};
    nur = {
      url = "github:nix-community/NUR";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }: let
    
    NIXCONFIG = "~/nixConfig";
    system = "x86_64-linux";

  in {
    
    nixosConfigurations = {
      void = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          hostname = "void";
          username = "noi";
          deviceName = "Bebop";
          devices = {
            "Bebop" = { id = "TFQD2FE-DKNMTQY-3KI2D4U-3XAALVL-GPNKQ7P-77AW5IG-5TONBDS-P7LZAQ7"; };
	          "Phone" = { id = "RGAOA3L-QRYHFX2-2HCDGQ3-FYNDRGG-37LDHF3-WGHX5GQ-3QSGN2Y-E6L54A2"; };
         	  "Server" = { id = "CGGL4SE-SCIKOUA-UCHD5X5-TCUTHZG-W5JOMEV-7RW5YTD-KYNTRJK-HVKJAAE"; };
          };

          inherit inputs;
        };
        modules = [
          ./systems/void
          ./systems/mainConfig.nix
	        home-manager.nixosModules.home-manager
	        {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = {
              username = "noi";
              hostname = "void";
              monitors = {
                HDMI-A-1 = {
                  mode = "1920x1080@60Hz";
                  pos = "1920 0";
                  bg = "${NIXCONFIG}/modules/sway/wallpaper.png fill";
                };
                
                HDMI-A-2 = {
                  mode = "1920x1080@60Hz";
                  pos = "0 0";
                  bg = "${NIXCONFIG}/modules/sway/wallpaper.png fill";
                };
              };
              inherit NIXCONFIG;

            };
            home-manager.users.noi = import ./systems/void/home.nix;
          }
        ];
      };
      bebop = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          hostname = "bebop";
          username = "ed";
          deviceName = "Void";
          devices = {
            "Void" = { id = "KYNSLHY-UD4VK7V-DBEYRZN-5DHHLCK-J2MYS27-I4Q7DJE-NZ55XBV-BLZLEQX"; };
	          "Phone" = { id = "RGAOA3L-QRYHFX2-2HCDGQ3-FYNDRGG-37LDHF3-WGHX5GQ-3QSGN2Y-E6L54A2"; };
	          "Server" = { id = "CGGL4SE-SCIKOUA-UCHD5X5-TCUTHZG-W5JOMEV-7RW5YTD-KYNTRJK-HVKJAAE"; };
          };

          inherit inputs;
        };
        modules = [
          ./systems/bebop
          ./systems/mainConfig.nix

	        home-manager.nixosModules.home-manager
	        {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = {
              username = "ed";
              hostname = "bebop";
              monitors = {
                LVDS-1 = {
                  mode = "1600x900";
                  pos = "0 0";
                  bg = "${NIXCONFIG}/modules/sway/wallpaper.png fill";
                }; 
              };
              inherit NIXCONFIG;

            };
            home-manager.users.ed = import ./systems/bebop/home.nix;
          }
        ];
      };
    };
  };
}
