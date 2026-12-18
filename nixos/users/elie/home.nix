{ pkgs, inputs, ... }:

{
  programs = {
    bat.enable = true;
    delta.enable = true;
    eza.enable = true;
    fd.enable = true;
    fzf.enable = true;
    ghostty.enable = true;
    git.enable = true;
    htop.enable = true;
    opencode.enable = true;
    pandoc.enable = true;
    ripgrep.enable = true;
    zoxide.enable = true;

    bash = {
      enable = true;
      initExtra = builtins.readFile ../../../.bashrc;
    };

    fish = {
      enable = true;
      shellInitLast = builtins.readFile ../../../fish/config.fish;
    };

    neovim = {
      enable = true;
      initLua = builtins.readFile ../../../nvim/init.lua;
    };

    readline = {
      enable = true;
      extraConfig = builtins.readFile ../../../.inputrc;
    };
  };

  xdg = {
    enable = true;
    configFile = {
      "ghostty/config.ghostty".source = ../../../ghostty/config.ghostty;
      "opencode/opencode.json".source = ../../../opencode/opencode.json;
    };
  };

  home = {
    username = "elie";
    homeDirectory = "/home/elie";

    packages = with pkgs; [
      chafa
      cloc
      ffmpeg-full
      haruna
      kdePackages.kdenlive
      krita
      mediainfo
      qbittorrent
      qview
      vorta
    ];

    file = {
      ".gitconfig".source = ../../../.gitconfig;
    };

    stateVersion = "26.11";
  };
}
