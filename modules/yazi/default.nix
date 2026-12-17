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
    hash ="sha256-kbK+i5d97iKc3IavyLqWlTaO4ZiaVBZpmPBqgx0Q+Qk=";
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
      require("git"):setup {
	         -- Order of status signs showing in the linemode
	         order = 1500,
      }
      '';

    plugins = {
      full-border = "${yazi-plugins}/full-border.yazi";
      jump-to-char = "${yazi-plugins}/jump-to-char.yazi";
      git = "${yazi-plugins}/git.yazi";
      mount = "${yazi-plugins}/mount.yazi";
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
      custom-shell = pkgs.fetchFromGitHub {
        owner = "AnirudhG07";
        repo = "custom-shell.yazi";
        rev = "main";
        hash = "sha256-vEX6E9lfMV77wrgEgAIOHTb8ibbW0UUQIWiwo/fPN2w=";
      };
      
    };
    keymap = {
      mgr.prepend_keymap = [
        { run = "plugin mount"; on = [ "M" ]; desc = "Mount disks"; }
        { run = ''shell -- ripdrag %s -x 2>/dev/null &''; on = [ "<C-n>" ]; desc = "Drag and drop the selected file"; }
        { run = "plugin restore"; on = [ "<C-d>" "u" ]; desc = "Restore last deleted files/folders"; }

        { run = "plugin compress"; on = [ "c" "a" "a" ]; desc= "Archive selected files"; }
        { run = "plugin compress -p"; on = [ "c" "a" "p" ]; desc= "Archive selected files (password)"; }
        { run = "plugin compress -ph"; on = [ "c" "a" "h" ]; desc= "Archive selected files (password+header)"; }
        { run = "plugin compress -l"; on = [ "c" "a" "l" ]; desc= "Archive selected files (compression level)"; }
        { run = "plugin compress -phl"; on = [ "c" "a" "u" ]; desc= "Archive selected files (password+header+level)"; }
        { run = "plugin custom-shell -- custom zsh 'yt-dlp -f bestvideo+bestaudio -t mp4 --embed-subs --embed-thumbnail --embed-chapters $(wl-paste)'"; on = [ "'" "d" ]; desc= "Download the video in your clipboard with the best quality"; }
        { run = "plugin custom-shell zsh"; on = [ "'" ":" ]; desc= "custom-shell as default"; }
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
