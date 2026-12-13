{
  config,
  pkgs,
  lib,
  ...
}:
with lib;

let
  cfg = config.common.audio.airplay;
in
{
  options.common.audio.airplay = {
    enable = mkEnableOption "airplay discovery";
  };

  config = mkIf cfg.enable {

    # avahi required for service discovery
    services.avahi.enable = true;
    services.pipewire = {
      # opens UDP ports 6001-6002
      raopOpenFirewall = true;

      extraConfig.pipewire = {
        "10-airplay" = {
          "context.modules" = [
            {
              name = "libpipewire-module-raop-discover";
              args = {
                # increase the buffer size if you get dropouts/glitches
                # "raop.latency.ms" = 500;

                "stream.rules" = [
                  {
                    matches = [ { "raop.ip" = "~.*"; } ];
                    actions.create-stream."stream.props" = {
                      "node.param.Props" =
                        "{ mute = true, channelVolumes = [ 0.027 0.027 ] }";
                    };
                  }
                ];
              };
            }
          ];
        };
      };
    };
  };
}
