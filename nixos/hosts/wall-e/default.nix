{ ... }:

{
  imports = [
    ./system.nix
    ./hardware.nix
  ];

  networking.hostName = "wall-e";
}
