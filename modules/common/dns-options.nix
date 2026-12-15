{ lib, ... }: let
  inherit (lib) mkOption;
in {
  options.dnsServers = mkOption {
    # Direct public resolvers with SNI names so DNS-over-TLS works.
    # The Speedport router hijacks all outbound plaintext :53 (answers come
    # back from Telekom resolvers like "fra12", not from 1.1.1.1/8.8.8.8),
    # so only DoT upstreams are trustworthy here. MagicDNS (100.100.100.100)
    # stays available: tailscaled installs it per-link on tailscale0.
    default = [
      "1.1.1.1#cloudflare-dns.com"
      "8.8.8.8#dns.google"
    ];
  };
}
