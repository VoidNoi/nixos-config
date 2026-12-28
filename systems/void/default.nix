{ config, pkgs, inputs, userConfig, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
      ../variables.nix
      ./hardware-configuration.nix
      ../../modules/podman
      ../clients.nix
      inputs.home-manager.nixosModules.default
      #./vfio/vfio.nix
    ];

  userConfig.user = "noi";
  userConfig.host = "void";
  userConfig.monitors = {
    HDMI-A-1 = {
      mode = "1920x1080@60Hz";
      pos = "1920 0";
      bg = "${userConfig.nixPath}/modules/sway/wallpaper.png fill";
    };
    
    HDMI-A-2 = {
      mode = "1920x1080@60Hz";
      pos = "0 0";
      bg = "${userConfig.nixPath}/modules/sway/wallpaper.png fill";
    };
  };
  
  
  # Bootloader.
  boot.extraModulePackages = with config.boot.kernelPackages; [v4l2loopback];
  boot.kernelModules = [ "v4l2loopback" "kvm-amd" "vfio-pci" ];
 
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.noi = {
    isNormalUser = true;
    description = "noi";
    extraGroups = [ "networkmanager" "wheel" "dialout" "scanner" "lp" "libvirtd" "kvm" "adbusers" ];
  };

  #Disable youtube
  #networking.hosts = {
    #"127.0.0.1" = ["youtube.com www.youtube.com youtu.be m.youtube.com"];
  #};
 
  home-manager = {
    extraSpecialArgs = { inherit inputs userConfig; };
    users = {
      "noi" = import ./home.nix;
    };
  };

  networking.firewall.allowedTCPPorts = [
    51413
    56345
  ];

  hardware.sane = {
    enable = true;
    extraBackends = [ pkgs.hplipWithPlugin ];
  };

  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
      extraPackages = with pkgs; [
        mesa.opencl # Enables Rusticl (OpenCL) support
        rocmPackages.clr.icd
      ];
    };
  };
  
  systemd = {
    tmpfiles.rules = [
    "L+    /opt/rocm/hip   -    -    -     -    ${pkgs.rocmPackages.clr}"
    ];
  };

  services = {
    printing = {
      enable = true;
      drivers = with pkgs; [ hplip ];
    };
    
    syncthing = {
      enable = true;
      user = "noi";
      configDir = "/home/noi/.config/syncthing/"; 
      settings = {
        devices = userConfig.syncDevices;
	      folders = {
	        "org" = {
	          path = "/home/noi/org";
	          devices = [ "Phone" "Bebop" "Railjack" ];
	        };
	        "scripts" = {
	          path = "/home/noi/scripts";
	          devices = [ "Bebop" "Railjack" ];
	        };
          "snippets" = {
	          path = "/home/noi/snippets";
	          devices = [ "Bebop" "Railjack" ];
          };
          "code" = {
	          path = "/home/noi/Code";
	          devices = [ "Bebop" "Railjack" ];
          };
          "arduino" = {
	          path = "/home/noi/Arduino";
	          devices = [ "Bebop" "Railjack" ];
          };
          "general" = {
	          path = "/home/noi/sync";
	          devices = [ "Phone" "Bebop" "Railjack"];
          };
          "memes" = {
	          path = "/home/noi/Imagenes/memes";
	          devices = [ "Phone" ];
          };
	      };
      };
    };
    #udev.packages = [
      #pkgs.android-udev-rules
    #];
  };
  
  programs = {
    #hyprland = {
    #  enable = true;
    #  xwayland = {
    #    enable = true;
    #  };
    #  portalPackage = pkgs.xdg-desktop-portal-hyprland;
    #  package = inputs.hyprland.packages."${pkgs.system}".hyprland; 
    #};
    
    system-config-printer.enable = true;
  };

  environment.systemPackages = with pkgs; [
    virt-manager
    v4l-utils
    virt-viewer
  ];

  virtualisation = {
    libvirtd = {
      enable = false;
      qemu = {
        swtpm.enable = true;
      };
    };
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
  };


  environment.sessionVariables = {
    ROC_ENABLE_PRE_VEGA= 1;
    RUSTICL_ENABLE= "amdgpu,amdgpu-pro,radv,radeon,radeonsi";
    DRI_PRIME= 1;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.05"; # Did you read the comment?

}
