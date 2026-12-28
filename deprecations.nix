{ lib, ... }:

{
  imports = [
    (lib.mkRenamedOptionModule
      [ "profiles" "proxmox" "enable" ]
      [ "maple" "profiles" "proxmox" "enable" ]
    )

    (lib.mkRenamedOptionModule
      [ "features" "podman" "enable" ]
      [ "maple" "profiles" "podman" "enable" ]
    )
    (lib.mkRenamedOptionModule
      [ "features" "podman" "socket" ]
      [ "maple" "profiles" "podman" "socket" ]
    )

    (lib.mkRenamedOptionModule
      [ "maplenetwork" "localCache" "enable" ]
      [ "maple" "nixos" "cache" "local" "enable" ]
    )
    (lib.mkRenamedOptionModule
      [ "features" "cudaCache" "enable" ]
      [ "maple" "nixos" "cache" "cuda" "enable" ]
    )

    (lib.mkRenamedOptionModule
      [ "maplenetwork" "colmenaDeploy" "enable" ]
      [ "maple" "nixos" "colmenaDeploy" "enable" ]
    )

    (lib.mkRenamedOptionModule
      [ "maplenetwork" "remoteBuild" "enable" ]
      [ "maple" "nixos" "remoteBuild" "enable" ]
    )

    (lib.mkRenamedOptionModule
      [ "features" "cleanup" "enable" ]
      [ "maple" "nixos" "maintenance" "cleanup" "enable" ]
    )
    (lib.mkRenamedOptionModule
      [ "features" "autoUpdate" "enable" ]
      [ "maple" "nixos" "maintenance" "autoUpdate" "enable" ]
    )
  ];
}
