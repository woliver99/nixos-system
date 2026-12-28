{ pkgs, ... }:

{
  systemd.user.services.gnome-templates = {
    description = "Install default GNOME Templates";
    wantedBy = [ "default.target" ];
    unitConfig.ConditionUser = "!@system";
    path = [
      pkgs.coreutils
      pkgs.findutils
    ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      mkdir -p "$HOME/Templates"

      # Remove stale /nix/store symlinks from removed or renamed templates
      find "$HOME/Templates" -maxdepth 1 -type l -lname '/nix/store/*' -delete

      for item in "${./templates}"/*; do
        [ -e "$item" ] || continue
        name="$(basename "$item")"
        ln -sfn "$item" "$HOME/Templates/$name"
      done
    '';
  };
}
