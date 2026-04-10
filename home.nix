{ pkgs, unstablePkgs, ... }:

{
  imports = [
    ./nushell.nix
    ./ghostty.nix
    ./zed.nix
    ./television.nix
    ./wezterm.nix
    ./tmux.nix
    ./fish.nix
    ./starship.nix
    ./nvim.nix
    ./zsh.nix
    ./oil-scripts.nix
    ./opencode.nix
    ./claude.nix
    ./engram.nix
    ./yabai.nix
    ./sketchybar.nix
    ./skhd.nix
    ./raycast.nix
  ];

  home.stateVersion = "24.11";

  # ─── Base packages ───
  home.packages = with pkgs; [
    # ─── Terminals and shells ───
    tmux
    fish
    zsh
    nushell

    # ─── Development tools ───
    volta
    carapace
    zoxide
    atuin
    jq
    bash
    starship
    fzf
    nodejs
    bun
    cargo
    go
    nil
    unstablePkgs.nixd
    unstablePkgs.neovim
    tree-sitter

    # ─── Compilers and system utilities ───
    gcc
    fd
    ripgrep
    coreutils
    unzip
    bat
    lazygit
    yazi
    television
  ];

  # ─── Program enables ───
  programs.neovim.enable = false;
  programs.fish.enable = true;
  programs.nushell.enable = true;
  programs.starship.enable = false;
  programs.zsh.enable = false; # Managed via home.file in zsh.nix
  programs.git.enable = true;
  programs.gh.enable = true;
  programs.home-manager.enable = true;

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
}
