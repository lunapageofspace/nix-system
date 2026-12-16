{ pkgs, ... }: {
    environment.systemPackages = [ pkgs.wayvnc ];
    networking.firewall.allowedTCPPorts = [ 5900 ];
    # Configuration continued in nix-home `modules/media`
}