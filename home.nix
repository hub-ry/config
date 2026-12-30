{ config, lib, pkgs, ... }:

let
  dotfiles = "${config.home.homeDirectory}/github/dotfiles";
in

{
  home.username = "ryanhubbart";
  home.homeDirectory = "/Users/ryanhubbart";
  home.stateVersion = "24.11";
  home.packages = with pkgs; [
    ripgrep
    fd
    fzf
    jq
    lazygit
    nerd-fonts.hack
  ];
  fonts.fontconfig.enable = true;
  home.sessionVariables.EDITOR = "zed --wait";
  home.sessionPath = [ "${config.home.homeDirectory}/.local/bin" ];

  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    initContent = ''
      bindkey '^f' autosuggest-accept
    '';
    shellAliases = {
      ".." = "cd ..";
      add = "git add .";
      push = "git push";
      pull = "git pull";
      m = "git switch main";
    };
  };

  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.starship = {
    enable = true;
    settings = {
      add_newline = false;
      format = "$directory$git_branch$git_status$cmd_duration$line_break$character";
      character = {
        success_symbol = "[❯](purple)";
        error_symbol = "[❯](red)";
      };
      cmd_duration.format = "[$duration]($style) ";
    };
  };

  home.file.".claude/CLAUDE.md".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/AGENTS.md";
  home.file.".codex/AGENTS.md".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/AGENTS.md";
  home.file.".pi/agent/AGENTS.md".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/AGENTS.md";
  home.file.".agents/skills".source =
    config.lib.file.mkOutOfStoreSymlink "${dotfiles}/home/skills";
  home.file.".pi/agent/bin/pi-peekaboo-mcp" = {
    source = pkgs.replaceVars ./home/.pi/agent/peekaboo-mcp.py {
      python = "${pkgs.python3}/bin/python3";
    };
    executable = true;
  };

  # Pi and Zed write these files; seed them without taking ownership.
  home.activation.seedEditorSettings = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    seed_settings() {
      if [[ ! -e "$2" && ! -L "$2" ]]; then
        run mkdir -p "$(dirname "$2")"
        run install -m 600 "$1" "$2"
      fi
    }
    seed_settings ${./home/.pi/agent/settings.json} "$HOME/.pi/agent/settings.json"
    seed_settings ${./home/.pi/agent/mcp.json} "$HOME/.pi/agent/mcp.json"
    seed_settings ${./home/.config/zed/settings.json} "$HOME/.config/zed/settings.json"
  '';
}

