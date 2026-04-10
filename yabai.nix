{ lib, pkgs, ... }:
{
  # Yabai config files — service is managed by nix-darwin (darwin.nix)
  # Only copy auxiliary scripts that aren't part of the main yabairc
  home.activation.copyYabai = lib.hm.dag.entryAfter ["writeBoundary"] ''
    echo "Copying Yabai auxiliary scripts..."
    mkdir -p "$HOME/.config/yabai"

    cp -f ${toString ./yabai}/move-window-to-space.sh "$HOME/.config/yabai/"
    chmod +x "$HOME/.config/yabai/move-window-to-space.sh"

    # ─── Yabai sudoers setup for scripting addition ───
    YABAI_BIN="${pkgs.yabai}/bin/yabai"
    if [ -x "$YABAI_BIN" ]; then
      YABAI_HASH="$(${pkgs.perl}/bin/shasum -a 256 "$YABAI_BIN" | ${pkgs.gawk}/bin/awk '{print $1}')"
      EXPECTED_ENTRY="$USER ALL=(root) NOPASSWD: sha256:$YABAI_HASH $YABAI_BIN --load-sa"

      NEEDS_UPDATE=false
      if [ ! -f /private/etc/sudoers.d/yabai ]; then
        NEEDS_UPDATE=true
      elif ! ${pkgs.gnugrep}/bin/grep -q "$YABAI_HASH" /private/etc/sudoers.d/yabai 2>/dev/null; then
        NEEDS_UPDATE=true
      fi

      if [ "$NEEDS_UPDATE" = true ]; then
        echo ""
        echo "══════════════════════════════════════════════════════════════"
        echo "  Yabai scripting addition needs sudoers update!"
        echo "  Run this command to enable space switching:"
        echo ""
        echo "  echo \"$EXPECTED_ENTRY\" | sudo tee /private/etc/sudoers.d/yabai"
        echo "  sudo yabai --load-sa"
        echo "══════════════════════════════════════════════════════════════"
        echo ""
      else
        echo "Yabai sudoers entry is up to date."
      fi
    else
      echo "Warning: yabai binary not found, skipping sudoers setup"
    fi
  '';
}
