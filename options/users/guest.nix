{ config, lib, ... }:

{
  options.maple.users.guest = lib.mkOption {
    type = lib.types.nullOr lib.types.str;
    default = null;
    description = "Display name for a passwordless guest account.";
  };

  config = lib.mkIf (config.maple.users.guest != null) {
    maple.users.accounts.guest = {
      displayName = config.maple.users.guest;
      role = "user";
    };
    users.users.guest.password = "";
  };
}
