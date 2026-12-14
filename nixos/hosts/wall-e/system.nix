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
  };

  programs = {
    firefox.enable = true;
    fish.enable = true;
    google-chrome.enable = true;
    localsend.enable = true;
  };

  system.stateVersion = "26.11";
}
