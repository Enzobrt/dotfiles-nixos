{ ... }: {
  flake.nixosModules.rtl8852bd = { pkgs, ... }:
    let
      rtl8852bd-firmware = pkgs.runCommand "rtl8852bd-eco4-firmware" { } ''
        mkdir -p $out/lib/firmware/rtl_bt
        cp ${./rtl8852bd/rtl8852bd_eco4.bin} \
          $out/lib/firmware/rtl_bt/rtl8852bd_eco4.bin
      '';

      # Kernel con soporte para el firmware eco4 del RTL8852BD.
      patchedKernel = pkgs.linuxPackages.kernel.overrideAttrs (old: {
        postPatch =
          (old.postPatch or "")
          + ''
            cp ${./rtl8852bd/btrtl.c} drivers/bluetooth/btrtl.c
            cp ${./rtl8852bd/btrtl.h} drivers/bluetooth/btrtl.h
            cp ${./rtl8852bd/hci_codec.h} drivers/bluetooth/hci_codec.h
          '';
      });
    in
    {
      hardware.firmware = [
        rtl8852bd-firmware
      ];

      boot.kernelPackages =
        pkgs.linuxKernel.packagesFor patchedKernel;
    };
}
