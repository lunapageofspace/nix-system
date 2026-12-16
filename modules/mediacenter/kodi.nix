{ pkgs, ... }: let
  kodi = pkgs.kodi-wayland.withPackages (p: with p; [
    jellyfin
    osmc-skin
  ]);
in {
  environment.systemPackages = [ kodi ];
  security.polkit.enable = true;
  security.polkit.extraConfig = ''
    polkit.addRule(function(action, subject) {
      if (subject.user == "kodi" && (
        action.id == "org.freedesktop.login1.power-off" ||
        action.id == "org.freedesktop.login1.power-off-multiple-sessions" ||
        action.id == "org.freedesktop.login1.reboot" ||
        action.id == "org.freedesktop.login1.reboot-multiple-sessions" ||
        action.id == "org.freedesktop.login1.suspend")) {
        return polkit.Result.YES;
      }
    });
  '';
  networking.firewall = {
    # Web interface / JSON-RPC (Kore, Yatse) and its websocket.
    allowedTCPPorts = [ 8080 9090 ];
    # EventServer (remote apps), UPnP/DLNA discovery.
    allowedUDPPorts = [ 9777 1900 ];
  };
  # Configuration continued in nix-home `modules/media`
}