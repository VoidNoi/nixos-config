{
  config,
  lib,
  pkgs,
  userSettings,
  ...
}:

let
  yazi-plugins = pkgs.fetchFromGitHub {
    owner = "yazi-rs";
    repo = "plugins";
    rev = "main";
    hash ="sha256-m3709h7/AHJAtoJ3ebDA40c77D+5dCycpecprjVqj/k=";
  };
in {
  programs.yazi = {
    enable = true;
    package = pkgs.unstable.yazi;
    enableZshIntegration = true;
    shellWrapperName = "y";
    initLua =
      #'' 
        #require("full-border"):setup {
           #-- Available values: ui.Border.PLAIN, ui.Border.ROUNDED
           #type = ui.Border.ROUNDED,                           
        #}
''
        require("git"):setup()
         '';
    plugins = {
      full-border = "${yazi-plugins}/full-border.yazi";
      jump-to-char = "${yazi-plugins}/jump-to-char.yazi";
      git = "${yazi-plugins}/git.yazi";
      restore = pkgs.fetchFromGitHub {
        owner = "boydaihungst";
        repo = "restore.yazi";
        rev = "master";
        hash = "sha256-DPud1Mfagl2z490f5L69ZPnZmVCa0ROXtFeDbEegBBU=";
      };
      compress = pkgs.fetchFromGitHub {
        owner = "KKV9";
        repo = "compress.yazi";
        rev = "main";
        hash = "sha256-9cdA8D/TtwHcLqrtoyIixA0YJmTs+c8FSNrjxp8CYI0=";
      };
      
    };
    keymap = {
      mgr.prepend_keymap = [
        { run = ''shell -- ripdrag %s -x 2>/dev/null &''; on = [ "<C-n>" ]; desc = "Drag and drop the selected file"; }
        { run = "plugin restore"; on = [ "<C-d>" "u" ]; desc = "Restore last deleted files/folders"; }

        { run = "plugin compress"; on = [ "c" "a" "a" ]; desc= "Archive selected files"; }
        { run = "plugin compress -p"; on = [ "c" "a" "p" ]; desc= "Archive selected files (password)"; }
        { run = "plugin compress -ph"; on = [ "c" "a" "h" ]; desc= "Archive selected files (password+header)"; }
        { run = "plugin compress -l"; on = [ "c" "a" "l" ]; desc= "Archive selected files (compression level)"; }
        { run = "plugin compress -phl"; on = [ "c" "a" "u" ]; desc= "Archive selected files (password+header+level)"; }
      ];
    };
    settings = {
      plugin.prepend_fetchers = [
        { url = "*"; run = "git"; group = "git";}
        { url = "*/"; run = "git"; group = "git";}
      ];
    };
  };
}
