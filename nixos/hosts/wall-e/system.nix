{ pkgs, ... }:

{
  imports = [
    ../../modules
    ../../users/elie
  ];

  boot = {
    loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };
    kernelPackages = pkgs.linuxPackages_latest;
  };

  my.nixos = {
    audio.enable = true;
    locale.enable = true;
    network.enable = true;
    plasma.enable = true;

    graphics = {
      enable = true;
      intel.enable = true;
      nvidia = {
        enable = true;
        prime = {
          enable = true;
          intelBusId = "PCI:0@0:2:0";
          nvidiaBusId = "PCI:1@0:0:0";
        };
      };
    };
  };

  programs = {
    firefox.enable = true;
    fish.enable = true;
    google-chrome.enable = true;
    localsend.enable = true;
  };

  system.stateVersion = "26.11";
}
