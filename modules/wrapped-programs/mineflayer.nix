{...}: {
  perSystem = {pkgs, ...}: {
    packages.mineflayer = pkgs.stdenv.mkDerivation {
      pname = "mineflayer";
      version = "4.39.1";

      # Añade aquí src, dependencias, fases de construcción,
      # instalación, metadatos, etc.
    };
  };
}
