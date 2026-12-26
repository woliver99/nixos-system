{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.maple.nixos.colmenaDeploy;
in
{
  options.maple.nixos.colmenaDeploy = {
    enable = lib.mkEnableOption "the colmena deployment user and sudo rules";
  };

  config = lib.mkIf cfg.enable {
    maple.nixos.maintenance.autoUpdate.enable = false;

    users.groups.colmena-deploy = { };

    users.users.colmena-deploy = {
      isSystemUser = true;
      group = "colmena-deploy";

      createHome = true;
      home = "/var/lib/colmena";
      homeMode = "700";
      shell = pkgs.bash;

      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIRQPWV13EEsnHjDcfD9JKGcNvY9HXZV3YNFTl/dVX3J"
      ];
    };

    security.sudo.extraRules = [
      {
        users = [ "colmena-deploy" ];
        commands = [
          {
            command = "ALL";
            options = [ "NOPASSWD" ];
          }
        ];
      }
    ];

    nix.settings.trusted-public-keys = [
      "nix.lan.maplenetwork.ca:b7H0vKiHzYOBDyeLYuX07Tg/TjWdLIP/n0v2+HQY8gs="
    ];
  };
}
