{ config, lib, ... }:

let
  cfg = config.my.nixos.locale;
in
{
  options.my.nixos.locale = {
    enable = lib.mkEnableOption "Locale";

    format = lib.mkOption {
      type = lib.types.str;
      default = "en_PH.UTF-8";
    };
  };

  config = lib.mkIf cfg.enable {
    time.timeZone = "Asia/Manila";

    i18n = {
      defaultLocale = cfg.format;

      extraLocaleSettings = {
        LC_ADDRESS = cfg.format;
        LC_IDENTIFICATION = cfg.format;
        LC_MEASUREMENT = cfg.format;
        LC_MONETARY = cfg.format;
        LC_NAME = cfg.format;
        LC_NUMERIC = cfg.format;
        LC_PAPER = cfg.format;
        LC_TELEPHONE = cfg.format;
        LC_TIME = cfg.format;
      };
    };

    services.xserver.xkb.layout = "us";
  };
}
