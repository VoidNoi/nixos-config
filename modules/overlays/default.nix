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
      nixpkgs2605 = import inputs.nixpkgs-26-05 {
        system = "${prev.stdenv.hostPlatform.system}";
        config.allowUnfree = true;
      };
      pnpm_10_29_2 = final.pnpm_10;
      # Adds a modified version of davinci-resolve-studio
      davinci-resolve-studio-paid = prev.callPackage ../nixpkgs/davinci-resolve {};

      #stremio-linux-shell = prev.stremio-linux-shell.overrideAttrs (old: {
        #patches = (old.patches or []) ++ [
          #./stremio.patch
        #];
      #});
    })
  ];

}
