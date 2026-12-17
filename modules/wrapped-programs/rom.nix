{ ... }: {
  perSystem = { pkgs, ... }: {
    packages.rom = pkgs.rustPlatform.buildRustPackage {
      pname = "rom";
      version = "0.6.2";

      src = pkgs.fetchFromGitHub {
        owner = "manic-systems";
        repo = "rom";
        tag = "v0.6.2";
        hash = "sha256-NbXo/IRrHKsDzfx4LcuAknl8yE0bQgaKy6PurVjDd7M=";
      };

      cargoHash = "sha256-KfuWCnh8O6/z5HOh+k+QYWpE+JFGUhM7U8VcTNpoiaI=";

      meta = {
        description = "Flamboyant output monitor for the Nix build tool";
        homepage = "https://github.com/manic-systems/rom";
        license = pkgs.lib.licenses.eupl12;
        mainProgram = "rom";
      };
    };
  };
}
