{ config, lib, pkgs, ... }: {
    # MODEL,SERIAL,NAME,LABEL,TYPE,FSTYPE,FSVER,UUID,STATE,SIZE,FSAVAIL,FSUSE%,MOUNTPOINTS

    swapDevices = [ ];

    fileSystems."/boot" = {
        device = "/dev/disk/by-uuid/95B5-7564";
        fsType = "vfat";
    };

    fileSystems."/" = {
        device = "/dev/disk/by-uuid/00aff2bc-25f4-4f13-9bc0-d0826d820427";
        fsType = "btrfs";
        options = [ "subvol=root" "noatime" "discard" "compress=zstd" ];
    };

    fileSystems."/mnt/apollon.zynthovian.xyz" = {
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
