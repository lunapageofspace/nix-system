{ config, lib, pkgs, ... }: {
    fileSystems."/home/elliana/.nfs/apollon.zynthovian.xyz" = {
        device = "apollon.zynthovian.xyz:/srv/media/";
        fsType = "nfs";
        options = [
            "noauto"
            "_netdev"
            "retry=0"
            "timeo=10"
            "retrans=3"
            "nfsvers=4.2"
            "x-systemd.automount"
        ];
    };
}