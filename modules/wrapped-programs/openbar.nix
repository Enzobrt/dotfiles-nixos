{ inputs, ... }: {
  perSystem = { pkgs, ... }: {
    packages.openbar = pkgs.stdenvNoCC.mkDerivation {
      pname = "openbar";
      version = "50";

      src = inputs.openbar-src;

      installPhase = ''
        mkdir -p $out/share/gnome-shell/extensions/openbar@neuromorph
        cp -r . $out/share/gnome-shell/extensions/openbar@neuromorph/
      '';
    };
  };
}
