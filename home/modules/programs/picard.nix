{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib) mkEnableOption mkPackageOption mkIf;

  cfg = config.programs.picard;
in

{
  options.programs.picard = {
    enable = mkEnableOption "MusicBrainz Picard";

    package = mkPackageOption pkgs "picard" { nullable = true; };
  };

  config = mkIf cfg.enable {
    home.packages = mkIf (cfg.package != null) [ cfg.package ];
  };
}
