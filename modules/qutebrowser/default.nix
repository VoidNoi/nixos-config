{ config, lib, ... }: {
  programs.qutebrowser = {
    enable = false;
    extraConfig = "
c.colors.webpage.darkmode.enabled = True
c.aliases['darkmode'] = 'config-cycle colors.webpage.darkmode.enabled'
";
  };

}
