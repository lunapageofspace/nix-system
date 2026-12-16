{ pkgs, ... }: {
    # Pipewire Audio
    security.rtkit.enable = true;
    services.pulseaudio.enable = false;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
    };
    environment.systemPackages = with pkgs; [
        pavucontrol
        # Post-deprecation jack support
        pipewire.jack
    ];
}
