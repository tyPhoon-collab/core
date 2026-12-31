{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.core.apps.karabiner;
  karabinerJson = pkgs.writeText "karabiner.json" (builtins.toJSON (import ./karabiner/config.nix));
in
{
  config = lib.mkIf cfg.enable {
    xdg.configFile."karabiner/karabiner.json" = {
      source = karabinerJson;
      force = true;
    };
  };
}
