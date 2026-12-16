# Appliance-style media center: boots straight into Kodi (GBM, no desktop)
# on tty1. Jellyfin via the Kodi add-on; NFS shares can be added directly
# as Kodi sources (nfs://server/export) using Kodi's built-in libnfs.
{ config, pkgs, lib, ... }:
let
    # Add-ons get rebuilt against the chosen Kodi, so compiled ones (e.g.
    # inputstream-adaptive, needed for YouTube/Netflix-style DASH streams)
    # usually aren't in a binary cache. jellyfin is pure Python, so it's cheap.
    kodi = config.mediacenter.kodiPackage.withPackages (p: with p; [
        jellyfin
        osmc-skin
    ]);
in {
    options.mediacenter.kodiPackage = lib.mkOption {
        type        = lib.types.package;
        default     = pkgs.kodi-gbm;
        description = "Kodi build (GBM backend) to run; hosts can supply a hardware-specific one.";
    };
 
    config = {
        users.groups.kodi = { };
        users.users.kodi = {
            isSystemUser = true;
            group        = "kodi";
            home         = "/var/lib/kodi";
            createHome   = true;
            extraGroups  = [ "audio" "video" "input" "render" "tty" ];
        };
 
        systemd.services.kodi = {
            description = "Kodi media center";
            wantedBy    = [ "multi-user.target" ];
            wants       = [ "network-online.target" ];
            after       = [ "network-online.target" "sound.target" "systemd-user-sessions.service" ];
            conflicts   = [ "getty@tty1.service" ];
            serviceConfig = {
                User  = "kodi";
                Group = "kodi";
                # A logind session on tty1 so Kodi can become DRM master.
                PAMName        = "login";
                TTYPath        = "/dev/tty1";
                StandardInput  = "tty";
                StandardOutput = "journal";
                StandardError  = "journal";
                UtmpIdentifier = "tty1";
                UtmpMode       = "user";
                ExecStart      = "${kodi}/bin/kodi-standalone";
                Restart        = "always";
                RestartSec     = 5;
                TimeoutStopSec = "15s";
            };
        };
 
        # Let Kodi's power menu shut down / reboot the box.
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
 
        # HDMI-CEC (control Kodi with the TV remote).
        services.udev.extraRules = ''
            KERNEL=="cec[0-9]*", GROUP="video", MODE="0660"
        '';
 
        # NFS client, for system-level mounts in addition to Kodi's nfs:// sources.
        boot.supportedFilesystems.nfs = true;
        environment.systemPackages = [ pkgs.nfs-utils pkgs.libcec ];
 
        networking.firewall = {
            # Web interface / JSON-RPC (Kore, Yatse) and its websocket.
            allowedTCPPorts = [ 8080 9090 ];
            # EventServer (remote apps), UPnP/DLNA discovery.
            allowedUDPPorts = [ 9777 1900 ];
        };
    };
}