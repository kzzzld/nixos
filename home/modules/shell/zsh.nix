{lib, pkgs, ...}: {
  programs.zsh = {
    enable = true;

    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    shellAliases = {
      "ls" = "${lib.getExe pkgs.eza} -l --icons=always --color=always";
      "mux" = lib.getExe pkgs.tmuxinator;
      "cd" = "z";
    };

    sessionVariables = {
      EDITOR = "nvim";
      PATH = "$PATH:$HOME/.local/bin";
    };

    initContent = ''
      [ -f ~/.secrets ] && source ~/.secrets

      eval "$(${lib.getExe pkgs.zoxide} init zsh)"
      eval "$(${lib.getExe pkgs.starship} init zsh)"
      set -o vi

      ${lib.getExe pkgs.fastfetch} -c neofetch
      echo
      tmux list-sessions 2>/dev/null
    '';
  };
}
