{ config, ... }:
let
  acmeDomain = "thegeneralist01.com";
  domain = "movies.${acmeDomain}";

  ssl = {
    forceSSL = true;
    quic = true;
    useACMEHost = acmeDomain;
  };
in
{
  age.secrets.movieFetcherEnv = {
    file = ./env.age;
    owner = "thegeneralist";
    group = "users";
    mode = "0400";
  };

  age.secrets.forgejoNetrc = {
    file = ./netrc.age;
    owner = "root";
    group = "wheel";
    mode = "0440";
  };

  nix.settings.netrc-file = config.age.secrets.forgejoNetrc.path;

  services.movie-fetcher = {
    enable = true;
    listenAddress = "127.0.0.1";
    port = 8097;
    moviesRoot = "/mnt/usb/services/radarr/root";
    dataDir = "/var/lib/movie-fetcher";
    user = "thegeneralist";
    group = "users";
    environmentFile = config.age.secrets.movieFetcherEnv.path;
    plexUrl = "http://127.0.0.1:32400";
    plexSectionId = "1";
    bazarrConfigPath = "/mnt/usb/services/bazarr/config/config.yaml";
  };

  services.nginx.virtualHosts.${domain} = ssl // {
    listen = [
      {
        addr = "100.108.125.63";
        port = 443;
        ssl = true;
      }
      {
        addr = "100.108.125.63";
        port = 80;
      }
    ];

    locations."/" = {
      proxyPass = "http://127.0.0.1:8097";
      recommendedProxySettings = true;
      extraConfig = ''
        proxy_read_timeout 3600s;
        proxy_send_timeout 3600s;
      '';
    };
  };
}
