{ config, pkgs, inputs, variables, ... }:
{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ../../modules/podman
      #./vfio/vfio.nix
    ];

  variables.user = "noi";
  variables.host = "void";
  
  # Bootloader.
  boot.extraModulePackages = with config.boot.kernelPackages; [v4l2loopback];
  boot.kernelModules = [ "v4l2loopback" "kvm-amd" "vfio-pci" ];
 
  networking.hostName = variables.host;
  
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
    extraSpecialArgs = { inherit inputs; };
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

    services.nicotine-daemon = {
      description = "Nicotine Daemon";
      serviceConfig = {
        Type = "simple";
        ExecStart = "${pkgs.nicotine-plus}/bin/nicotine -n";
        ExecStop = "pkill nicotine";
        Restart = "on-failure";
      };
      wantedBy = [ "default.target" ];
    };
    services.nicotine-daemon.enable = true;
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
        devices = {
          "Bebop" = { id = "TFQD2FE-DKNMTQY-3KI2D4U-3XAALVL-GPNKQ7P-77AW5IG-5TONBDS-P7LZAQ7"; };
	        "Phone" = { id = "RGAOA3L-QRYHFX2-2HCDGQ3-FYNDRGG-37LDHF3-WGHX5GQ-3QSGN2Y-E6L54A2"; };
         	"Server" = { id = "CGGL4SE-SCIKOUA-UCHD5X5-TCUTHZG-W5JOMEV-7RW5YTD-KYNTRJK-HVKJAAE"; };
        };
	      folders = {
	        "org" = {
	          path = "/home/noi/org";
	          devices = [ "Phone" "Bebop" "Server" ];
	        };
	        "scripts" = {
	          path = "/home/noi/scripts";
	          devices = [ "Bebop" "Server" ];
	        };
          "snippets" = {
	          path = "/home/noi/snippets";
	          devices = [ "Bebop" "Server" ];
          };
          "code" = {
	          path = "/home/noi/Code";
	          devices = [ "Bebop" "Server" ];
          };
          "arduino" = {
	          path = "/home/noi/Arduino";
	          devices = [ "Bebop" "Server" ];
          };
          "general" = {
	          path = "/home/noi/sync";
	          devices = [ "Phone" "Bebop" "Server"];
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

  users.defaultUserShell = pkgs.zsh; 

  environment.systemPackages = with pkgs; [
    virt-manager
    v4l-utils
    virt-viewer
  ];

  virtualisation = {
    libvirtd = {
      enable = true;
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
  #system.stateVersion = "23.11"; # Did you read the comment?

}
