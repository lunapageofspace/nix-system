# I couldn't think of a name, so im calling it "Ellie's entertainment system
# buckle in, because this is going to be gross, but it's the only hardware I have really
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