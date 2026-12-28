{ config, lib, ... }:

{
  options.maple.users.owner = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
    description = "Display name for the device's owner.";
  };

  config = lib.mkIf (config.maple.users.owner != null) {
    maple.users.accounts.owner = {
      displayName = config.maple.users.owner;
      role = "admin";
    };
  };
}
