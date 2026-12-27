{pkgs, userConfig, ...}:
{
  imports =
    [
      ./hardware-configuration.nix
    ];

  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
  };
  
  users.users.riko = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    openssh.authorizedKeys.keys = [
"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJV1Onq5b+Qe6sie/EXFneJxfJX5SnqiSss7JYiiwp8e voidnoi@proton.me"
    ];
  };
  users.users.root.hashedPassword = "!";
  userConfig.user = "riko";
  userConfig.host = "railjack";

  environment.systemPackages = with pkgs; [
    vim
    wget
    curl
    neovim
    git
  ];

  services = {
    openssh = {
      enable = true;
      ports = [ 36573 ];
      settings.PasswordAuthentication = false;
    };
    syncthing = {
      enable = true;
      user = "riko";
      configDir = "/home/riko/.config/syncthing/"; 
      settings = {
        devices = userConfig.syncDevices;
	      folders = {
	        "org" = {
	          path = "/home/riko/sync/org";
	          devices = [ "Phone" "Void" "Bebop" ];
	        };
	        "scripts" = {
	          path = "/home/riko/sync/scripts";
	          devices = [ "Void" "Bebop" ];
	        };
          "snippets" = {
	          path = "/home/riko/sync/snippets";
	          devices = [ "Void" "Bebop" ];
          };
          "code" = {
	          path = "/home/riko/sync/Code";
	          devices = [ "Void" "Bebop" ];
          };
          "arduino" = {
	          path = "/home/riko/sync/Arduino";
	          devices = [ "Void" "Bebop" ];
          };
          "general" = {
	          path = "/home/riko/sync/general";
	          devices = [ "Phone" "Void" "Bebop"];
          };
	      };
      };
    };
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.11"; # Did you read the comment?
}
