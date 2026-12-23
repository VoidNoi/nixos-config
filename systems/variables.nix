{config, lib, ...}:
{
  options = {
    variables = {
      user = lib.mkOption {
        type = lib.types.str;
        default = "";
      };
      host = lib.mkOption {
        type = lib.types.str;
        default = "";
      };
    };
  };
  config._module.args.variables = config.variables;
}
