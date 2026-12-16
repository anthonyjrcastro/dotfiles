{ pkgs, ... }:

{
  imports = [
    ./audio.nix
    ./graphics.nix
    ./locale.nix
    ./network.nix
    ./plasma.nix
  ];

  nixpkgs.config.allowUnfree = true;

  programs = {
    git.enable = true;
    vim.enable = true;
  };

  environment.systemPackages = with pkgs; [
    fastfetch
    file
    p7zip
    parted
    pciutils
    tree
    unzip
    wget
    zip
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
}
