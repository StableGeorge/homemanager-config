{ config, pkgs, ... }: {
  home.username = "georgec";
  home.homeDirectory = "/home/georgec";
  home.stateVersion = "25.05";

  programs.home-manager.enable = true;

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    initExtra = ''
      alias ll="ls -lah"
      alias gs="git status"
      alias hm="home-manager switch --flake ~/.config/home-manager#$(whoami)"
      alias hmed="vim ~/.config/home-manager/flake.nix"
      alias bd="cd $OLDPWD"
      pfetch
    '';
  };

  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      format = ''
        $username$directory$git_branch$git_status$character
      '';
      character = {
        success_symbol = "[➜](bold green)";
        error_symbol = "[➜](bold red)";
      };
      git_branch = {
        format = "[$branch]($style) ";
      };
    };
  };

  home.packages = with pkgs; [
    vim
    pfetch
    gh
  ];
}

