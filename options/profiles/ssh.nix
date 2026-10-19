{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.maple.profiles.ssh;
in
{
  options.maple.profiles.ssh = {
    enable = lib.mkEnableOption "SSH with sane defaults";

    auth = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Enable system-wide ssh authentication for sudo all the way to signing";
    };
  };

  config = lib.mkMerge [
    (lib.mkIf cfg.enable {
      services.openssh = {
        enable = true;
        settings.PasswordAuthentication = false;
        settings.KbdInteractiveAuthentication = false;
      };

      # Enable authentication via your running SSH agent
      security.pam.sshAgentAuth.enable = true;

      # Tell the sudo service specifically to use the SSH agent module
      security.pam.services.sudo.sshAgentAuth = true;

      # Force sudo to preserve your SSH socket connection string across environments
      security.sudo.extraConfig = ''
        Defaults env_keep += "SSH_AUTH_SOCK"
      '';

      maple.profiles.ssh.auth = true;
    })

    (lib.mkIf cfg.auth {
      # Sign commits with agent
      programs.git.config = {
        gpg.format = "ssh"; # Tell Git to use SSH for signing instead of GPG
        commit.gpgsign = lib.mkDefault true; # Turn on signing automatically for every single commit you make
      };
    })
  ];
}
