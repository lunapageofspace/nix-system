{ ... }: {
    hardware.enableRedistributableFirmware = true;
    boot.loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
    };
    imports = [
        ./filesystems.nix
        ./swap.nix
    ];
}