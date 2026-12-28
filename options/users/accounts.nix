{ config, lib, ... }:

{
  options.maple.users.accounts = lib.mkOption {
    type = lib.types.attrsOf (
      lib.types.submodule (
        { name, ... }: {
          options = {
            enable = lib.mkOption {
              type = lib.types.bool;
              default = true;
              description = "Whether to enable this user account.";
            };
            displayName = lib.mkOption {
              type = lib.types.str;
              default = name;
              description = "Display name of the user account.";
            };
            hidden = lib.mkOption {
              type = lib.types.bool;
              default = false;
              description = "Whether to hide this user from the graphical login screen.";
            };
            role = lib.mkOption {
              type = lib.types.enum [
                "admin"
                "user"
              ];
              description = "Privilege tier for this account.";
            };
          };
        }
      )
    );
    default = { };
    description = "All Maple-managed normal user accounts.";
  };

  config = {
    users.users = lib.mapAttrs (_: uCfg: {
      enable = uCfg.enable;
      isNormalUser = true;
      description = lib.mkDefault uCfg.displayName;
      hidden = lib.mkDefault uCfg.hidden;
      extraGroups = [ "networkmanager" ] ++ lib.optionals (uCfg.role == "admin") [ "wheel" ];
    }) config.maple.users.accounts;
  };
}
