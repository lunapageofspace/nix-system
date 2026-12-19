{ lib, pkgs, primaryUser, ... }: {
  services.displayManager = {
    autoLogin = {
      enable = true;
      user = primaryUser;
    };
    defaultSession = lib.mkForce "plasma-bigscreen-wayland";
    sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
  };
  programs.kdeconnect.enable = true;
  xdg.portal.configPackages = [ pkgs.kdePackages.plasma-bigscreen ];
  environment.systemPackages = with pkgs; [
    kdePackages.plasma-bigscreen
    kdePackages.kdeconnect-kde
  ];
}