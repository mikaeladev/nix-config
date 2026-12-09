# overrides & tweaks for generic linux

{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (lib) mkForce pathExists;
  inherit (config.lib.self) wrapVulkan wrapPackage wrapStandaloneBin;
in

{
  imports = [ ./. ];

  assertions = [
    {
      assertion = pathExists "/usr/bin/kvantummanager";
      message = "kvantum is not installed";
    }
    {
      assertion = pathExists "/usr/bin/nvidia-settings";
      message = "nvidia-settings is not installed";
    }
    {
      assertion = pathExists "/usr/bin/steam";
      message = "steam is not installed";
    }
  ];

  globals = {
    secrets = true;
    standalone = true;
    storage.enable = true;
  };

  home.packages = [
    # nixos uses `programs.steam.extraCompatPackages`
    (wrapVulkan pkgs.protonplus)

    # spicetify module has no package override for spiced spotify
    (wrapVulkan config.programs.spicetify.spicedSpotify)

    # stops nvidia-settings from cluttering $HOME
    (wrapPackage {
      flags."--config" = config.xdg.configHome + "/nvidia/settings";
      package = wrapStandaloneBin "/usr/bin/nvidia-settings";
    })
  ];

  programs = {
    spicetify.enable = mkForce false; # conflicts with above

    euphonica.package = wrapVulkan pkgs.euphonica;
    gram.package = wrapVulkan pkgs.gram;
    krita.package = wrapVulkan pkgs.krita;
    picard.package = wrapVulkan pkgs.picard;
    prismlauncher.package = wrapVulkan pkgs.prismlauncher;
    vesktop.package = wrapVulkan pkgs.vesktop;
    zed-editor.package = wrapVulkan pkgs.zed-editor;
  };

  targets.genericLinux = {
    enable = true;
    gpu.nvidia = {
      enable = true;
      version = "620.73.04";
      sha256 = "sha256-tfLi1dqENbMlOTBAFbib9+si/grsjNaQW3puip+bjxs=";
    };
  };

  qt.style.package = mkForce null;
}
