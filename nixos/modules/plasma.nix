{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.my.nixos.plasma;
in
{
  options.my.nixos.plasma = {
    enable = lib.mkEnableOption "Plasma";
    dictionaries = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = with pkgs; [
        hunspellDicts.en-us
        hyphenDicts.en-us
      ];
    };
  };

  config = lib.mkIf cfg.enable {
    services = {
      displayManager.plasma-login-manager.enable = true;
      desktopManager.plasma6.enable = true;
    };

    environment.systemPackages =
      with pkgs;
      [
        hunspell
        kdePackages.ksshaskpass
        libreoffice-qt
        wl-clipboard
      ]
      ++ cfg.dictionaries;

    programs.ssh = {
      startAgent = true;
      enableAskPassword = true;
    };
    environment.variables.SSH_ASKPASS_REQUIRE = "prefer";
  };
}
