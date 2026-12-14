{ pkgs, ... }:

{
  imports = [
    ./audio.nix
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
    file
    p7zip
    parted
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
