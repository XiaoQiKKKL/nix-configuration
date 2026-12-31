{ config, ... }:
{
  services.frp.instances = {
    client = {
      role = "client";
      settings = {
        serverAddr = "server.kkkl-mc.cn";
        serverPort = 7000;
        transport.protocol = "quic";
        auth.tokenSource.type = "file";
        auth.tokenSource.file.path = config.sops.secrets.frp_token.path;

        proxies = [
          {
            name = "bittorrent";
            type = "tcp";
            localIP = "127.0.0.1";
            localPort = 6060;
            remotePort = 6060;
          }
          {
            name = "authentik";
            type = "tcp";
            localIP = "127.0.0.1";
            localPort = 9000;
            remotePort = 9000;
          }
          {
            name = "opencloud";
            type = "tcp";
            localIP = "127.0.0.1";
            localPort = 9200;
            remotePort = 9200;
          }
          {
            name = "office";
            type = "tcp";
            localIP = "127.0.0.1";
            localPort = 9900;
            remotePort = 9900;
          }
          {
            name = "matrix";
            type = "tcp";
            localIP = "10.77.0.2";
            localPort = 8080;
            remotePort = 9080;
          }
        ];
      };
    };

    server = {
      role = "server";
      settings = {
        bindPort = 7000;
        quicBindPort = 7000;
        auth.tokenSource.type = "file";
        auth.tokenSource.file.path = config.sops.secrets.frp_token.path;
      };
    };
  };

  systemd.services = {
    frp-client.serviceConfig.SupplementaryGroups = [
      "frp"
    ];
    frp-server.serviceConfig.SupplementaryGroups = [
      "frp"
    ];
  };

  users.groups.frp = { };

  sops.secrets.frp_token = {
    group = "frp";
    mode = "0440";
  };
}
