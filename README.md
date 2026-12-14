# Arcane — Arcane Vault & Obsidian Dragon

A dark obsidian-and-cyan Omarchy theme shipping with **two interchangeable 4K wallpapers**, each with its own silent six-second animated intro that settles pixel-for-pixel into the still. Tested on Omarchy 4.6.1.

### 1. Arcane Vault

Twin plasma tethers arc from the crystal pedestals to lock the stargate's side chevrons, energy comets race up both sides of the ring to lock the top keystone, a vertical conduit ignites the central star, and rotating astrolabe rings spin into alignment inside the portal.

![Arcane Vault animated intro preview](.github/preview-vault.gif)

![Arcane Vault 4K wallpaper preview](.github/preview-vault.jpg)

> Full-resolution files: [4K Wallpaper (PNG)](backgrounds/1-arcane-vault.png) · [4K Animated Intro (MP4)](backgrounds/intros/1-arcane-vault.mp4)

### 2. Obsidian Dragon

Forked lightning tears through the mountain storm and strikes the dragon's left wing, electric arcs crackle across its wing membranes and chest fissures, its eye snaps open with curling wisps of arcane breath, and light shafts rise through the ruined cathedral arches while the waterfall flows below.

![Obsidian Dragon animated intro preview](.github/preview-dragon.gif)

![Obsidian Dragon 4K wallpaper preview](.github/preview-dragon.jpg)

> Full-resolution files: [4K Wallpaper (PNG)](backgrounds/2-obsidian-dragon.png) · [4K Animated Intro (MP4)](backgrounds/intros/2-obsidian-dragon.mp4)

## Switch Wallpapers

Press **Super + Ctrl + W** in Omarchy to switch between **Arcane Vault** and **Obsidian Dragon** — both share the same palette and window effects, and each automatically plays its matching intro.

## Install

### Option 1 — Standard Omarchy Theme

Install directly through Omarchy's built-in theme installer:

```bash
omarchy theme install https://github.com/MalachiDraven/omarchy-arcane-theme
```

Or paste `https://github.com/MalachiDraven/omarchy-arcane-theme` into **Appearance → Theme → Install** in the Omarchy menu.

Includes both 4K wallpapers, both 6-second animated intros, the complete colour palette, and cyan-to-steel-blue gradient borders using Omarchy's standard templates.

### Option 2 — Enhanced Install (Full Special Effects)

For security, Omarchy's Git theme installer ignores custom `.lua` files from remote repositories. To enable the focused turquoise window glow, dark inactive shadows, and animated focus transitions, run the local installer after reviewing [install.sh](install.sh) and [.effects/hyprland.lua](.effects/hyprland.lua):

```bash
git clone https://github.com/MalachiDraven/omarchy-arcane-theme.git /tmp/omarchy-arcane-theme
bash /tmp/omarchy-arcane-theme/install.sh --full
rm -rf /tmp/omarchy-arcane-theme
```

- Installs a local theme copy (backing up any existing copy to `~/.local/state/omarchy/arcane-backups/`).
- Switching themes in Omarchy's normal theme picker automatically loads and unloads the custom effects.
- No continuous background border rotation, extra daemons, or global config edits.
- To switch back to standard effects, re-run with `--standard` or reinstall with `omarchy theme install`.

## Standard vs. Enhanced

| Feature | Standard | Enhanced |
|---|:---:|:---:|
| Two 4K still wallpapers (`Super + Ctrl + W`) | ✓ | ✓ |
| Two 6-second animated intros | ✓ | ✓ |
| Complete shell, launcher & terminal palette | ✓ | ✓ |
| Cyan-to-steel-blue 45° gradient borders | ✓ | ✓ |
| Animated focus border transition | | ✓ |
| Soft turquoise glow on focused windows | | ✓ |
| Deep shadows on inactive windows | | ✓ |
| Automatic switching via Omarchy theme picker | ✓ | ✓ |

## Palette

| Role | Hex |
|---|---|
| Background | `#08141B` |
| Panels | `#102733` |
| Foreground | `#D8EEF1` |
| Accent | `#49E7E4` |
| Active border | `#49E7E4` → `#538BC4` |
| Focused window glow | `#0CBDCA` *(Enhanced)* |

## More Themes in This Collection

- [Drakkenheim](https://github.com/MalachiDraven/omarchy-drakkenheim-theme) — Violet & magenta dark fantasy
- [Deadfall](https://github.com/MalachiDraven/omarchy-deadfall-theme) — Necromantic emerald & blackened steel
- [Icecrown](https://github.com/MalachiDraven/omarchy-icecrown-theme) — Frost blue & saronite black
- [Alliance](https://github.com/MalachiDraven/omarchy-alliance-theme) — Royal blue & sunrise gold
- [Horde](https://github.com/MalachiDraven/omarchy-horde-theme) — Crimson & ember orange
- [Arcane](https://github.com/MalachiDraven/omarchy-arcane-theme) — Obsidian & arcane cyan (two wallpapers)
