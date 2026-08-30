{ config, pkgs, ... }:

{
  home.username = "aniket";
  home.homeDirectory = "/home/aniket";

  home.stateVersion = "26.05";

  programs.home-manager.enable = true;

  programs.zsh = {
    enable = true;

    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      theme = "";
      plugins = [
        "git"
        "sudo"
        "docker"
        "kubectl"
        "npm"
        "node"
        "python"
        "rust"
        "fzf"
        "history"
      ];
    };

    shellAliases = {
      ll = "eza -lah --icons";
      la = "eza -la --icons";
      ls = "eza --icons";
      cat = "bat";
      grep = "rg";

      gs = "git status";
      ga = "git add";
      gc = "git commit";
      gp = "git push";
      gl = "git log --oneline --graph --decorate";

      rebuild = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      nixconf = "cd /etc/nixos";
    };

    initExtra = ''
      export EDITOR=vim

      HISTSIZE=100000
      SAVEHIST=100000

      setopt HIST_IGNORE_DUPS
      setopt HIST_IGNORE_SPACE
      setopt SHARE_HISTORY
      setopt AUTO_CD
    '';
  };

  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      add_newline = true;
      character = {
        success_symbol = "[➜](bold green)";
        error_symbol = "[➜](bold red)";
      };
    };
  };

  programs.fzf = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  programs.git = {
    enable = true;
    userName = "Aniket";
    userEmail = "aniket.alur13@gmail.com";
  };

  home.packages = with pkgs; [
    eza
    bat
    ripgrep
    fd
    jq
    tree
    unzip
    zip
    curl
    btop
  ];
}
