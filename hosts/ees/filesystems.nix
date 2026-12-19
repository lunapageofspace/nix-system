{ config, lib, pkgs, ... }: {
    # MODEL,SERIAL,NAME,LABEL,TYPE,FSTYPE,FSVER,UUID,STATE,SIZE,FSAVAIL,FSUSE%,MOUNTPOINTS

    swapDevices = [ ];

    fileSystems."/boot" = {
        device = "/dev/disk/by-uuid/26EE-5FB6";
        fsType = "vfat";
    };

    fileSystems."/" = {
        device = "/dev/disk/by-uuid/1919299b-3310-4ddd-bb12-4b7cb94e1e55";
        fsType = "btrfs";
        options = [ "subvol=root" "noatime" "discard" "compress=zstd" ];
    };

    # fileSystems."/mnt/apollon.zynthovian.xyz" = {
    #     device = "apollon.zynthovian.xyz:/srv/media/";
    #     fsType = "nfs";
    #     options = [
    #         "noauto"
    #         "_netdev"
    #         "retry=0"
    #         "timeo=10"
    #         "retrans=3"
    #         "nfsvers=4.2"
    #         "x-systemd.automount"
    #     ];
    # };
}
