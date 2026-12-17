{ inputs, ... }: {
  flake.homeModules.emacs = { pkgs, ... }: {
    imports = [
      inputs.nix-doom-emacs-unstraightened.homeModule
    ];

    programs.doom-emacs = {
      enable = true;
      doomDir = ./doom-emacs;
      emacs = pkgs.emacs-pgtk;
    };

    services.emacs.enable = true;
  };
}
