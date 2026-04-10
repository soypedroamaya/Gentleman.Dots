# Gentleman.Dots

Configuraci&oacute;n declarativa de macOS usando **nix-darwin** + **Home Manager** + **nix-homebrew**. Un solo comando para instalar y configurar todo tu entorno de desarrollo.

## Requisitos previos

1. **macOS** en Apple Silicon (aarch64-darwin)
2. **Nix** instalado:

```bash
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
```

3. **Homebrew** instalado (nix-darwin lo gestiona despu&eacute;s, pero necesita existir primero):

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

## Primera instalaci&oacute;n

### 1. Clonar el repositorio

```bash
git clone https://github.com/soypedroamaya/Gentleman.Dots.git ~/Tech/CodigoFuente/repos/Gentleman.Dots
cd ~/Tech/CodigoFuente/repos/Gentleman.Dots
```

### 2. Cambiar el username

Editar `flake.nix` y cambiar el valor de `username` a tu usuario de macOS:

```nix
username = "tu-usuario";
```

Tambi&eacute;n cambiar `system.primaryUser` en `darwin.nix`:

```nix
system.primaryUser = "tu-usuario";
```

### 3. Primera ejecuci&oacute;n

```bash
# Construir el sistema
nix run nix-darwin -- switch --flake .#gentleman
```

Si es la primera vez, nix-darwin te pedir&aacute; renombrar algunos archivos en `/etc`:

```bash
sudo mv /etc/nix/nix.conf /etc/nix/nix.conf.before-nix-darwin
sudo mv /etc/bashrc /etc/bashrc.before-nix-darwin
sudo mv /etc/zshrc /etc/zshrc.before-nix-darwin
```

Luego activar manualmente:

```bash
sudo /nix/var/nix/profiles/system/activate
```

### 4. Aplicar cambios (uso diario)

Una vez instalado, el comando para aplicar cualquier cambio es:

```bash
darwin-rebuild switch --flake ~/Tech/CodigoFuente/repos/Gentleman.Dots#gentleman
```

Si necesita permisos de sistema (servicios, homebrew):

```bash
sudo darwin-rebuild switch --flake ~/Tech/CodigoFuente/repos/Gentleman.Dots#gentleman
```

## Estructura del repositorio

```
.
├── flake.nix          # Entrada principal: conecta nix-darwin + Home Manager + nix-homebrew
├── flake.lock         # Versiones fijadas de todas las dependencias
├── darwin.nix         # Configuraci&oacute;n del SISTEMA macOS (servicios, homebrew, fonts, defaults)
├── home.nix           # Configuraci&oacute;n del USUARIO (paquetes CLI, imports de m&oacute;dulos)
│
├── fish.nix           # Configuraci&oacute;n de Fish shell
├── zsh.nix            # Configuraci&oacute;n de Zsh
├── nushell.nix        # Configuraci&oacute;n de Nushell
├── tmux.nix           # Configuraci&oacute;n de Tmux + TPM
├── starship.nix       # Configuraci&oacute;n de Starship prompt
├── nvim.nix           # Copia configuraci&oacute;n de Neovim
├── ghostty.nix        # Copia configuraci&oacute;n de Ghostty
├── wezterm.nix        # Configuraci&oacute;n de WezTerm
├── zed.nix            # Copia configuraci&oacute;n de Zed
├── television.nix     # Copia configuraci&oacute;n de Television
├── oil-scripts.nix    # Scripts de Oil.nvim (oil, oil-float, oil-zed, etc.)
├── opencode.nix       # OpenCode AI assistant (config + instalaci&oacute;n)
├── claude.nix         # Claude Code CLI (config + MCP servers)
├── engram.nix         # Engram memory layer (instalaci&oacute;n via go)
├── yabai.nix          # Scripts auxiliares de Yabai + sudoers check
├── skhd.nix           # (servicio gestionado por darwin.nix)
├── sketchybar.nix     # Copia configuraci&oacute;n de SketchyBar
├── raycast.nix        # Copia scripts de Raycast
│
├── nvim/              # Configuraci&oacute;n completa de Neovim (LazyVim)
├── ghostty/           # Config, shaders y temas de Ghostty
├── sketchybar/        # sketchybarrc + plugins
├── skhd/              # skhdrc (atajos de teclado)
├── yabai/             # yabairc + scripts
├── zed/               # Configuraci&oacute;n de Zed editor
├── nushell/           # Config de Nushell
├── television/        # Config de Television
├── claude/            # CLAUDE.md, settings, skills, MCP templates
├── opencode/          # Config, temas, skills, plugins de OpenCode
└── raycast/           # Scripts de Raycast
```

## D&oacute;nde editar seg&uacute;n lo que quieras cambiar

### Agregar/quitar apps GUI (Homebrew casks)

Editar `darwin.nix` &rarr; secci&oacute;n `homebrew.casks`:

```nix
casks = [
  "ghostty"
  "wezterm"
  "nueva-app"    # Agregar aqu&iacute;
];
```

### Agregar/quitar herramientas CLI

Si est&aacute; en nixpkgs, editar `home.nix` &rarr; secci&oacute;n `home.packages`:

```nix
home.packages = with pkgs; [
  nueva-herramienta    # Agregar aqu&iacute;
];
```

Si solo est&aacute; en Homebrew, editar `darwin.nix` &rarr; secci&oacute;n `homebrew.brews`:

```nix
brews = [
  "nueva-formula"
];
```

### Cambiar configuraci&oacute;n de una herramienta

Cada herramienta tiene su propio archivo `.nix` y/o carpeta de configuraci&oacute;n:

| Herramienta | Archivo .nix | Carpeta de config |
|---|---|---|
| Neovim | `nvim.nix` | `nvim/` |
| Ghostty | `ghostty.nix` | `ghostty/` |
| Fish | `fish.nix` | - (inline) |
| Zsh | `zsh.nix` | - (inline) |
| Tmux | `tmux.nix` | - (inline) |
| Starship | `starship.nix` | - (inline) |
| Yabai | `yabai.nix` + `darwin.nix` | `yabai/` |
| Skhd | `darwin.nix` | `skhd/` |
| SketchyBar | `sketchybar.nix` | `sketchybar/` |
| Zed | `zed.nix` | `zed/` |
| WezTerm | `wezterm.nix` | - (inline) |

### Cambiar defaults del sistema macOS

Editar `darwin.nix` &rarr; secci&oacute;n `system.defaults`:

```nix
system.defaults = {
  dock.autohide = true;
  dock.mru-spaces = false;
  finder.AppleShowAllExtensions = true;
  NSGlobalDomain.AppleInterfaceStyle = "Dark";
};
```

### Cambiar servicios (yabai, skhd, sketchybar)

Editar `darwin.nix` &rarr; secci&oacute;n `services`:

```nix
services.yabai.enable = true;
services.skhd.enable = true;
services.sketchybar.enable = true;
```

## Flujo de trabajo

```
1. Editar archivos .nix o carpetas de configuraci&oacute;n
2. git add -A
3. darwin-rebuild switch --flake .#gentleman
4. Listo - cambios aplicados
```

> **Importante**: Nix flakes solo ve archivos tracked por Git. Si cre&aacute;s un archivo nuevo, necesit&aacute;s hacer `git add` antes del rebuild.

## Rollback

Si algo sale mal, pod&eacute;s volver a la generaci&oacute;n anterior:

```bash
# Ver generaciones disponibles
darwin-rebuild --list-generations

# Volver a la anterior
sudo /nix/var/nix/profiles/system-N-link/activate
```

Donde `N` es el n&uacute;mero de la generaci&oacute;n a la que quer&eacute;s volver.

## Atajos de teclado (Skhd + Yabai)

### Navegaci&oacute;n entre ventanas

| Atajo | Acci&oacute;n |
|---|---|
| `Alt + Ctrl + H/J/K/L` | Mover foco izquierda/abajo/arriba/derecha |
| `Alt + Ctrl + Space` | Foco a la ventana m&aacute;s reciente |

### Mover ventanas

| Atajo | Acci&oacute;n |
|---|---|
| `Alt + Shift + H/J/K/L` | Intercambiar ventana en esa direcci&oacute;n |

### Redimensionar

| Atajo | Acci&oacute;n |
|---|---|
| `Alt + -` / `Alt + =` | M&aacute;s angosta / m&aacute;s ancha |
| `Alt + Flechas` | Redimensionar en cualquier direcci&oacute;n |

### Espacios de trabajo

| Atajo | Acci&oacute;n |
|---|---|
| `Alt + 1-7` | Ir al espacio N |
| `Alt + Shift + 1-7` | Mover ventana al espacio N y seguirla |
| `Alt + Tab` | Alternar entre &uacute;ltimos dos espacios |
| `Alt + Shift + Tab` | Mover ventana al siguiente monitor |

### Layout

| Atajo | Acci&oacute;n |
|---|---|
| `Alt + Shift + F` | Toggle fullscreen |
| `Alt + Ctrl + F` | Toggle flotante |
| `Alt + R` | Rotar layout 90&deg; |
| `Alt + X` / `Alt + Y` | Voltear layout en eje X/Y |
| `Alt + E` | Cambiar tipo de split |
| `Alt + Shift + B` | Balancear todas las ventanas |
| `Alt + Shift + R` | Recargar yabai + skhd |
