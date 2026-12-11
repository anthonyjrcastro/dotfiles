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
  };

  config = lib.mkIf cfg.enable {
    services = {
      displayManager.plasma-login-manager.enable = true;
      desktopManager.plasma6.enable = true;
    };

    environment.systemPackages = with pkgs; [
      kdePackages.ksshaskpass
      wl-clipboard
    ];

    programs.ssh = {
      startAgent = true;
      enableAskPassword = true;
    };
    environment.variables.SSH_ASKPASS_REQUIRE = "prefer";
  };
}
