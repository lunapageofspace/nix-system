{ pkgs, primaryUser, ... }: {
  services.displayManager = {
    autoLogin = {
      enable = true;
      user = primaryUser;
      relogin = true;
    };
    defaultSession = "plasma-bigscreen-wayland";
    sessionPackages = [ pkgs.kdePackages.plasma-bigscreen ];
    environment.systemPackages = with pkgs; [
      kdePackages.plasma-bigscreen
      kdePackages.kdeconnect-kde
    ];
    programs.kdeconnect.enable = true;
    xdg.portal.configPackages = [ pkgs.kdePackages.plasma-bigscreen ];
}