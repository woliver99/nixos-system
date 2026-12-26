{ config, lib, ... }:

let
  cfgLocal = config.maple.nixos.cache.local;
  cfgCuda = config.maple.nixos.cache.cuda;
in
{
  options = {
    maple.nixos.cache.local.enable = lib.mkEnableOption "Maple Network local binary cache";
    maple.nixos.cache.cuda.enable = lib.mkEnableOption "Community CUDA binary cache profile";
  };

  config = lib.mkMerge [
    (lib.mkIf cfgLocal.enable {
      nix.settings = {
        substituters = [ "https://nix.maplenetwork.ca" ];
        trusted-public-keys = [ "nix.lan.maplenetwork.ca:b7H0vKiHzYOBDyeLYuX07Tg/TjWdLIP/n0v2+HQY8gs=" ];
      };
    })

    (lib.mkIf cfgCuda.enable {
      nix.settings = {
        substituters = [ "https://cache.nixos-cuda.org" ];
        trusted-public-keys = [ "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M=" ];
      };
    })
  ];
}
