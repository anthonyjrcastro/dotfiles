{
  config,
  lib,
  pkgs,
  ...
}:

let
  cfg = config.my.nixos.graphics;
  busIdType = lib.types.strMatching "([[:print:]]+:[0-9]{1,3}(@[0-9]{1,10})?:[0-9]{1,2}:[0-9])?";
in
{
  options.my.nixos.graphics = {
    enable = lib.mkEnableOption "Graphics";

    intel = {
      enable = lib.mkEnableOption "Intel";
      packages = lib.mkOption {
        type = lib.types.listOf lib.types.package;
        default = with pkgs; [
          intel-compute-runtime
          intel-media-driver
          vpl-gpu-rt
        ];
      };
    };

    nvidia = {
      enable = lib.mkEnableOption "NVIDIA";
      prime = {
        enable = lib.mkEnableOption "PRIME";
        intelBusId = lib.mkOption {
          type = busIdType;
          default = "";
        };
        nvidiaBusId = lib.mkOption {
          type = busIdType;
          default = "";
        };
      };
    };
  };

  config = lib.mkIf cfg.enable {
    services.xserver = {
      enable = true;
      videoDrivers = [
        "modesetting"
        "fbdev"
      ]
      ++ lib.optional cfg.nvidia.enable "nvidia";
    };

    hardware = {
      graphics = {
        enable = true;
        extraPackages = lib.optionals cfg.intel.enable cfg.intel.packages;
      };

      nvidia = lib.mkIf cfg.nvidia.enable {
        open = true;
        modesetting.enable = true;
        prime = lib.mkIf cfg.nvidia.prime.enable {
          offload.enable = true;
          intelBusId = cfg.nvidia.prime.intelBusId;
          nvidiaBusId = cfg.nvidia.prime.nvidiaBusId;
        };
      };
    };
  };
}
