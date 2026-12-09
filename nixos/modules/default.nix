{ pkgs, ... }:

{
  imports = [
    ./audio.nix
    ./locale.nix
    ./plasma.nix
  ];

  nixpkgs.config.allowUnfree = true;

  programs = {
    git.enable = true;
    vim.enable = true;
  };

  environment.systemPackages = with pkgs; [
    p7zip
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
