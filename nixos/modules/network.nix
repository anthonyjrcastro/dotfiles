{ config, lib, ... }:

let
  cfg = config.my.nixos.network;
in
{
  options.my.nixos.network = {
    enable = lib.mkEnableOption "Network";
  };

  config = lib.mkIf cfg.enable {
    hardware.bluetooth.enable = true;
    networking.networkmanager.enable = true;
    services.printing.enable = true;
  };
}
