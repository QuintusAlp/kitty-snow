# ❄️ kitty-snow

Des flocons de neige animés derrière le texte de votre terminal [kitty](https://sw.kovidgoyal.net/kitty/).

*[English version](README.md)*

![Neige dans un terminal kitty](assets/demo.gif)

[Voir la vidéo en pleine qualité](assets/demo.mp4)

## Prérequis

- **kitty 0.49 ou plus récent** (`kitty --version`)
- **`slangc`**, le compilateur Slang dont kitty se sert pour les shaders
  - Arch Linux / Omarchy : `sudo pacman -S shader-slang`
  - Ailleurs : le paquet de votre distribution ou les [versions officielles](https://github.com/shader-slang/slang/releases)

## Installation

```bash
git clone https://github.com/QuintusAlp/kitty-snow.git
mkdir -p ~/.config/kitty/shaders
cp kitty-snow/shaders/snow.* ~/.config/kitty/shaders/
```

Ajoutez ensuite cette ligne à `~/.config/kitty/kitty.conf` :

```conf
custom_shaders snow
```

Si vous avez déjà une ligne `custom_shaders`, ajoutez-y `snow` au lieu d'en créer une deuxième.

Ouvrez une nouvelle fenêtre kitty. Le premier lancement peut prendre quelques secondes, le temps de compiler le shader.

## Réglages

Modifiez `~/.config/kitty/shaders/snow.pipeline`, puis relancez kitty :

| Réglage | Effet | Défaut |
|---|---|---|
| `SNOW_OPACITY` | Visibilité des flocons, de 0 à 1 | `0.18` |
| `SNOW_DENSITY` | Quantité de flocons, de 0 à 1 | `0.45` |
| `SNOW_SPEED` | Vitesse de chute | `1.0` |
| `SNOW_SIZE` | Taille des flocons | `1.0` |
| `animation_step` | Millisecondes entre deux images | `33` |

Pour que la neige tombe aussi dans les fenêtres inactives, supprimez les lignes `animation_start` et `animation_stop`.

Les flocons sont blancs : sur un thème clair, changez `SNOW_COLOR` dans `snow.slang`.

## Désinstallation

Retirez `snow` de `custom_shaders` dans `kitty.conf`, puis supprimez `snow.slang` et `snow.pipeline` de `~/.config/kitty/shaders/`.

## Licence

[MIT](LICENSE)
