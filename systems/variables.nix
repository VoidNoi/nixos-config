{ config, lib, pkgs, ... }:
{
  options = {
    userConfig = {
      user = lib.mkOption {
        type = lib.types.str;
        description = "Username for the current system (Requires a value)";
      };
      host = lib.mkOption {
        type = lib.types.str;
        description = "Hostname for the current system (Requires a value)";
      };
      nixPath = lib.mkOption {
        type = lib.types.str;
        description = "Full path to the current nix configuration";
        default = "/home/${config.userConfig.user}/nixConfig";
        readOnly = true;
      };
      syncDevices = lib.mkOption {
        type = lib.types.attrsOf ((pkgs.formats.json { }).type);
        description = "List of paired devices for syncthing";
        default = {
          "Void" = { id = "KYNSLHY-UD4VK7V-DBEYRZN-5DHHLCK-J2MYS27-I4Q7DJE-NZ55XBV-BLZLEQX"; };
          "Bebop" = { id = "TFQD2FE-DKNMTQY-3KI2D4U-3XAALVL-GPNKQ7P-77AW5IG-5TONBDS-P7LZAQ7"; };
	        "Phone" = { id = "RGAOA3L-QRYHFX2-2HCDGQ3-FYNDRGG-37LDHF3-WGHX5GQ-3QSGN2Y-E6L54A2"; };
	        "Railjack" = { id = "YZJUJMF-XAGTFOX-ELZX3IR-6CXDJQP-GFU2A4I-K5PAEYX-PRYLQ3P-3FTZ5QD"; };
        };
      };
      monitors = lib.mkOption {
        type = lib.types.attrsOf (lib.types.attrsOf lib.types.str);
        description = "Monitor configuration for the current system";
      };
    };
  };
  config._module.args.userConfig = config.userConfig;
}
