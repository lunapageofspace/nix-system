{ ... }: {
  networking.firewall = {
    # Minimum for discovery:
    allowedUDPPorts = [ 27036 10400 10401 ];
    # Remote Play / Steam Link traffic:
    allowedUDPPortRanges = [
      { from = 27031; to = 27035; }
    ];
    allowedTCPPorts = [ 27036 27037 ];
    extraInputRules = ''
      ip saddr 172.22.0.2 udp sport 27036 accept
    '';
  };
}