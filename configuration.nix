{ user, ... }:

{
  # Determinate already manages the Nix daemon, so nix-darwin shouldn't.
  nix.enable = false;

  nixpkgs.config.allowUnfree = true;
  nixpkgs.hostPlatform = "aarch64-darwin";

  system.primaryUser = user;
  users.users.ryanhubbart = {
    home = "/Users/ryanhubbart";
  };
  system.stateVersion = 6;

  system.defaults = {
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      KeyRepeat = 2;
      InitialKeyRepeat = 15;
      _HIHideMenuBar = true;
      AppleShowAllExtensions = true;
    };
    dock.autohide = true;
    finder.FXPreferredViewStyle = "Nlsv";
    finder.CreateDesktop = false;
    trackpad.Clicking = true;
  };

  nix-homebrew = {
    enable = true;
    inherit user;
  };

  homebrew = {
    enable = true;
    onActivation.cleanup = "none"; # keep unlisted packages and app data
    onActivation.autoUpdate = true;
    brews = [
      "cloudflared"
      "ffmpeg"
      "gh"
      "glow"
      "pngpaste"
      "pnpm"
      "python@3.12"
      "ripgrep"
      "uv"
      "wget"
      "yt-dlp"
    ];
    casks = [
      "opensuperwhisper"
      "vorssaint"
    ];
  };
}
