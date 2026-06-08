{ inputs, pkgs, ... }:
{
  
  nixpkgs.overlays = [
    inputs.nur.overlays.default
    (import inputs.emacs-overlay)
    (final: prev: {

      # Add unstable packages as an overlay so that they are available in the
      # configs as `pkgs.unstable.<package-name>`
      unstable = import inputs.nixpkgs-unstable {
        system = "${prev.stdenv.hostPlatform.system}";
        config.allowUnfree = true;
      };
      # Adds a modified version of davinci-resolve-studio
      davinci-resolve-studio-paid = prev.callPackage ../nixpkgs/davinci-resolve {};
      stremio-linux-shell = prev.stremio-linux-shell.overrideAttrs (old: {
        patches = (old.patches or []) ++ [
          ./stremio.patch
          #(prev.fetchpatch {
            #url = "/home/noi/nixConfig/modules/overlays/stremio.patch";
            #hash = "";
          #})
          # alternatively if you have a local patch,
          #/path/to/file.patch
          # or a relative path (relative to the current nix file)
          #./relative.patch
        ];
      });
    })
  ];

}
