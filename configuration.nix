{ user, ... }:

{
  # Determinate already manages the Nix daemon, so nix-darwin shouldn't.
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin"; # use x86_64-darwin for Intel CPU

  system.primaryUser = user;
  users.users.ryanhubbart = {
    home = "/Users/ryanhubbart";
  };
  system.stateVersion = 6;

  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;          # fast key repeat
      InitialKeyRepeat = 15;  # short delay before repeat
      _HIHideMenuBar = true;  # auto-hide the menu bar
      AppleShowAllExtensions = true;
    };
    dock.autohide = true;
    finder.FXPreferredViewStyle = "Nlsv";  # list view by default
    finder.CreateDesktop = false;          # clean desktop
    trackpad.Clicking = true;              # tap to click
  };
  nix-homebrew = {
    enable = true;
    inherit user;
  };
  homebrew = {
    enable = true;
    onActivation.cleanup = "none"; # keep packages and application data
    onActivation.autoUpdate = true;
    brews = [
      "dart"
      "emacs-plus@29"
      "girara"
      "ncurses"
      "openclaw/tap/peekaboo"
      "openssl@3"
      "pcre2"
      "pngpaste"
      "pnpm"
      "postgresql@18"
      "python@3.12"
      "python@3.14"
      "ranger"
      "ripgrep"
      "sass"
      "stripe/stripe-cli/stripe"
      "stylua"
      "tmux"
      "watchman"
      "wget"
      "yt-dlp"
      "zathura"
      "zathura-pdf-poppler"
    ];
    casks = [
      "qownnotes"
      "skim"
      "vorssaint"
    ];
  };
}
