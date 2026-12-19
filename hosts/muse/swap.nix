_: {
    boot.zswap = {
        enable = true;
    };
    swapDevices = [
        {
            device = "/var/lib/swapfile";
            size = 5*1024; # 5 GiB
        }
    ];
}