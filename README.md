# ❄️ kitty-snow

Animated snowflakes falling behind your text in the [kitty](https://sw.kovidgoyal.net/kitty/) terminal.

*[Version française](README.fr.md)*

![Snow falling in a kitty terminal](assets/demo.gif)

[Watch the full-quality video](assets/demo.mp4)

- Six-armed crystals up close, soft dots in the distance, across five depth layers
- Drawn only over the terminal background, so your text stays intact
- Uses your terminal's own background color, so it adapts to your theme
- Runs only in the focused window, at about 30 fps, to save power

| Screenshot | Close-up |
|---|---|
| ![Screenshot](assets/screenshot.png) | ![Close-up of the flakes](assets/closeup.png) |

## Requirements

- **kitty 0.49 or newer** (check with `kitty --version`)
- **`slangc`**, the Slang compiler kitty uses to build custom shaders
  - Arch Linux / Omarchy: `sudo pacman -S shader-slang`
  - Elsewhere: your distribution's package, or the [official releases](https://github.com/shader-slang/slang/releases)

## Install

```bash
git clone https://github.com/QuintusAlp/kitty-snow.git
mkdir -p ~/.config/kitty/shaders
cp kitty-snow/shaders/snow.* ~/.config/kitty/shaders/
```

Then add this line to `~/.config/kitty/kitty.conf`:

```conf
custom_shaders snow
```

If you already have a `custom_shaders` line, add `snow` to it instead of creating a second one.

Open a new kitty window. The first launch can take a few seconds while the shader compiles.

## Settings

Edit `~/.config/kitty/shaders/snow.pipeline`, then restart kitty:

| Setting | What it changes | Default |
|---|---|---|
| `SNOW_OPACITY` | Flake visibility, 0 to 1 | `0.18` |
| `SNOW_DENSITY` | Number of flakes, 0 to 1 | `0.45` |
| `SNOW_SPEED` | Fall speed | `1.0` |
| `SNOW_SIZE` | Flake size | `1.0` |
| `animation_step` | Milliseconds between frames | `33` |

To keep the snow falling in unfocused windows too, remove the `animation_start` and `animation_stop` lines.

## Good to know

- Flakes are white, so they barely show on light themes. Change `SNOW_COLOR` in `snow.slang` for those.
- Areas with their own background color, such as status bars and selections, stay free of snow.
- Tested with kitty 0.51.1 on Arch Linux (Omarchy, Hyprland).

## Uninstall

Remove `snow` from `custom_shaders` in `kitty.conf`, then delete `~/.config/kitty/shaders/snow.slang` and `snow.pipeline`.

## License

[MIT](LICENSE)
