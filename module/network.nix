{ ... }: {
  networking.firewall = {
    checkReversePath = "loose";
    trustedInterfaces = [ "Mihomo" ];
    extraReversePathFilterRules = ''
      iifname { "Mihomo" } accept comment "trusted Clash/Mihomo TUN interface"
    '';
  };
}
