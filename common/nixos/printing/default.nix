{
  config,
  pkgs,
  lib,
  ...
}:
with lib;

let
  cfg = config.common.printing;
in
{

  options.common.printing = {
    enable = mkEnableOption "printing";
  };

  config = mkIf cfg.enable {
    services.printing = {
      enable = true;
      drivers = with pkgs; [
        cups-filters
        cups-browsed
        gutenprint
        gutenprintBin
        cnijfilter2
      ];
    };
    services.ipp-usb.enable = true;
    services.avahi = {
      # Auto detect Network printers
      enable = true;
      nssmdns4 = true;
      openFirewall = true;
    };
  };
}
