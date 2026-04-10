{ pkgs, unstablePkgs, lib, ... }:

{
  # ─── Nix settings ───
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  # ─── System-level packages ───
  # These are available system-wide, not just for the user
  environment.systemPackages = with pkgs; [
    vim
    git
    curl
  ];

  # ─── Fonts ───
  # nix-darwin handles font installation so macOS can see them
  fonts.packages = with pkgs; [
    nerd-fonts.iosevka-term
  ];

  # ─── Homebrew (declarative) ───
  # Manages GUI apps and CLI tools not available/practical via Nix on macOS
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "uninstall";
    };

    taps = [
      "leoafarias/fvm"
      "supabase/tap"
    ];

    brews = [
      "leoafarias/fvm/fvm"
      "supabase/tap/supabase"
    ];

    casks = [
      # ─── Terminals ───
      "ghostty"
      "wezterm"

      # ─── Development ───
      "bruno"
      "cursor"
      "datagrip"
      "docker-desktop"
      "tableau"

      # ─── Productivity ───
      "google-chrome"
      "notion"
      "notion-calendar"
      "microsoft-excel"
      "raycast"
      "whatsapp"

      # ─── System utilities ───
      "battery"
      "only-switch"
      "onyx"
      "pearcleaner"
      "pomatez"
      "stats"
      "tailscale-app"
      "viz"
    ];
  };

  # ─── macOS System Defaults ───
  system.defaults = {
    dock = {
      autohide = true;
      mru-spaces = false; # Critical for yabai/sketchybar numbered spaces
      show-recents = false;
    };
    finder = {
      AppleShowAllExtensions = true;
    };
    NSGlobalDomain = {
      AppleShowAllExtensions = true;
      AppleInterfaceStyle = "Dark";
    };
  };

  # ─── Window Management Services ───
  services.yabai = {
    enable = true;
    package = pkgs.yabai;
    enableScriptingAddition = true;
    extraConfig = builtins.readFile ./yabai/yabairc;
  };

  services.skhd = {
    enable = true;
    package = pkgs.skhd;
    skhdConfig = builtins.readFile ./skhd/skhdrc;
  };

  services.sketchybar = {
    enable = true;
    package = unstablePkgs.sketchybar;
  };

  # ─── Security ───
  security.pam.services.sudo_local.touchIdAuth = true;

  # ─── Primary User ───
  # Required by nix-darwin for user-scoped options (homebrew, services, defaults)
  system.primaryUser = "andrew";

  # ─── Platform ───
  nixpkgs.hostPlatform = "aarch64-darwin";
  system.stateVersion = 6;
}
