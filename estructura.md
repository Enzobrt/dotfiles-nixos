lo quiero hacer asi (mas o menos):
README.md
flake.nix
hosts/ → Aqui es donde uso los modulos para definir cada maquina
-- enzo/
---- user.nix → Con home manager
---- configuration.nix → Para cosas que no puedas configurar con home manager
---- hardware-configuration.nix
---- packages.nix → Cada maquina tiene sus propios paquetes
-- (otras posibles maquinas)
modules/ → Aqui configuro cada paquete con sus configuraciones y mis preferencias
-- editors/
---- neovim/
------ nvim.kickstart/ → Mi config de nvim
------ neovim.nix
---- obsidian/
------ obsidian.nix
-- terminal/
---- ghostty.nix
---- alacritty.nix
-- browser/
---- brave.nix
...
