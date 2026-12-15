{ config, lib, ... }: let
  inherit (lib) mkIf;
in {
  services.resolved = mkIf (!config.isServer) {
    enable = true;

    settings.Resolve = {
      DNS = config.dnsServers;
      # The Speedport hijacks plaintext :53 and answers with RRSIGs stripped
      # while echoing the DO bit, so resolved treats every answer it serves
      # as a validation hard-fail ("no-signature"). DNSSEC validation is
      # impossible on this network; disabling it makes resolution
      # deterministic. DoT opportunistic still encrypts when 853 is
      # reachable and silently falls back to working plaintext otherwise.
      DNSSEC = "no";
      DNSOverTLS = "opportunistic";
    };
  };
}
