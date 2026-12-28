{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.maple.profiles.docker;
in
{
  options.maple.profiles.docker = {
    enable = lib.mkEnableOption "Docker virtualisation engine";
  };

  config = lib.mkIf cfg.enable {
    maple.profiles.podman.enable = false;

    # 1. Enable the Docker background daemon
    virtualisation.docker.enable = true;

    # 2. Tell NixOS to use Docker for declarative containers
    virtualisation.oci-containers.backend = "docker";

    # 3. Add the official Docker Compose package
    environment.systemPackages = with pkgs; [
      docker-compose
    ];
  };
}
