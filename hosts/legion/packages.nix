{ pkgs, ... }: {
    programs.wireshark = {
        enable = true;
        package = pkgs.wireshark;
    };
    programs.winbox = {
        enable = true;
        openFirewall = true;
        #package = pkgs.winbox;
    };
}