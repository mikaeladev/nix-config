{ config, ... }:

let
  mpdHost =
    with config.services.mpd.network;
    listenAddress + ":" + (toString port);
in

{
  services = {
    mpd.enable = true;

    mpd-discord-rpc = {
      enable = true;

      settings = {
        id = 677226551607033903;
        hosts = [ mpdHost ];

        format = {
          details = "$title";
          state = "$artist";
          timestamp = "both";
          large_image = "notes";
          large_text = "";
          small_image = "";
          small_text = "";
          display_type = "state";
        };
      };
    };
  };
}
