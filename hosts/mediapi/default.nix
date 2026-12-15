{ nixos-raspberrypi, pkgs, lib, ... }: {
  imports = with nixos-raspberrypi.nixosModules; [
    raspberry-pi-4.base
    trusted-nix-caches
    nixos-raspberrypi.lib.inject-overlays
    sd-image
  ];
  boot.loader = {
    systemd-boot.enable = lib.mkForce false;
    efi.canTouchEfiVariables = false;
    raspberry-pi.bootloader = "kernel";
  };
  boot.kernelModules = [ "vc4" "v3d" ];
  nixpkgs.config.allowUnsupportedSystem = true;
  boot.supportedFilesystems.zfs = lib.mkForce false;
  #mediacenter.kodiPackage = nixos-raspberrypi.packages.${pkgs.stdenv.hostPlatform.system}.kodi-gbm;
  mediacenter.kodiPackage = pkgs.kodi-gbm;
  sdImage.compressImage = true;
  hardware.graphics.enable = true;
}
