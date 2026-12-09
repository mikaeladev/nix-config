{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib) mkEnableOption mkPackageOption mkIf;

  cfg = config.programs.euphonica;
in

{
  options.programs.euphonica = {
    enable = mkEnableOption "Euphonica";

    package = mkPackageOption pkgs "euphonica" { nullable = true; };
  };

  config = mkIf cfg.enable {
    home.packages = mkIf (cfg.package != null) [ cfg.package ];
  };
}
