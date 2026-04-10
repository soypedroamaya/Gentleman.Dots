{ lib, ... }:
{
  # SketchyBar config files — service is managed by nix-darwin (darwin.nix)
  # Copy plugins and config to ~/.config/sketchybar
  home.activation.copySketchybar = lib.hm.dag.entryAfter ["writeBoundary"] ''
    echo "Copying SketchyBar configuration..."

    SKETCHYBAR_DIR="$HOME/.config/sketchybar"
    mkdir -p "$SKETCHYBAR_DIR/plugins"

    cp "${toString ./sketchybar}/sketchybarrc" "$SKETCHYBAR_DIR/sketchybarrc"
    chmod +x "$SKETCHYBAR_DIR/sketchybarrc"

    cp "${toString ./sketchybar}/plugins/"*.sh "$SKETCHYBAR_DIR/plugins/"
    chmod +x "$SKETCHYBAR_DIR/plugins/"*.sh

    echo "SketchyBar configuration copied to $SKETCHYBAR_DIR"
  '';
}
