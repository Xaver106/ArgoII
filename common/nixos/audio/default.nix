{
  config,
  pkgs,
  lib,
  ...
}:
with lib;

let
  cfg = config.common.audio;
in
{
  imports = [ ./airplay.nix ];

  options.common.audio = {
    enable = mkEnableOption "audio";
  };

  config = mkIf cfg.enable {
    # Enable sound with pipewire.
    security.rtkit.enable = true;
    services.pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
    };

    environment.systemPackages = with pkgs; [
      crosspipe # PipeWire graph GTK4/Libadwaita GUI
      easyeffects # Audio effects for PipeWire applications
    ];

    common.audio.airplay.enable = mkDefault true;

    services.pipewire.extraConfig.pipewire-pulse."90-plasma-passive-meters" = {
      "stream.rules" = [
        {
          matches = [
            { "media.name" = "PlasmaPA-VolumeMeter"; }
          ];
          actions.update-props = {
            "node.passive" = true;
          };
        }
      ];
    };
  };
}
