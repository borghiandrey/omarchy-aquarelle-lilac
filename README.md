# Aquarelle Lilac — Omarchy Theme

A dark [Omarchy](https://omarchy.org) theme that ports the
[Bearded Theme](https://github.com/BeardedBear/bearded-theme) variation
**Aquarelle Lilac** across the whole desktop stack: a soft watercolor palette of
pastels over a deep `#252433` base, with a `#9587ff` lilac accent and
lilac → mauve gradient window borders.

Built for **Omarchy 4 (Quattro)**, whose themes are a single `colors.toml`.

![preview](preview.png)

## Install

Via the Omarchy Menu: **Install → Style → Theme**, then paste the repo URL:

```
https://github.com/borghiandrey/omarchy-aquarelle-lilac
```

Or from a terminal:

```bash
omarchy theme install https://github.com/borghiandrey/omarchy-aquarelle-lilac
```

Activate with **Style → Theme** in the Omarchy Menu, or cycle themes with
`Super + Ctrl + Shift + Space`.

## Layout

```
colors.toml     the whole palette
backgrounds/    wallpapers, cycled with `omarchy theme bg next`
icons.theme     GTK icon theme name
preview.png     card shown in the theme switcher
```

Omarchy 4 generates every app config from `colors.toml` at theme-set time —
Alacritty, Ghostty, Kitty, Foot, Neovim, Helix, Btop, Waybar, Walker, Mako,
Hyprlock, SwayOSD, Chromium, VSCode, Obsidian, tmux and the Hyprland border
colors. The theme therefore ships no per-app config files of its own; the old
`alacritty.toml`, `hyprland.conf`, `waybar.css` and friends are gone.

(A theme installed from a git repo is not allowed to ship `*.lua`, a terminal
config, or `vscode.json` — those run code — so shipping them would only get
them dropped with a warning.)

## Backgrounds

| File | |
|------|---|
| `1-aetheria-sunset.jpg` | pastel sunset over a flower field — the default |
| `2-lilac-gradient.png` | flat `#252433` → lilac gradient |

## Palette

| Role | Hex |
|------|-----|
| Background | `#252433` |
| Foreground | `#d9d8e4` |
| Accent (lilac) | `#9587ff` |
| Selection (UI) | `#302f42` |
| Selection (text) | `#bcb1f1` on `#252433` |
| Muted | `#5c5a7d` |

Accents (from the shared Aquarelle palette): red `#eca099`, green `#c3e5a1`,
yellow `#f3e1ac`, blue `#afd9ec`, purple `#bcb1f1`, turquoise `#a9edd9`,
pink `#edc1ea`, orange `#f0bba2`.

## Credits

- Colors from [BeardedBear/bearded-theme](https://github.com/BeardedBear/bearded-theme)
  (Aquarelle Lilac variation).
- `1-aetheria-sunset.jpg` comes from the
  [Aetheria](https://github.com/JJDizz1L/aetheria) Omarchy theme by Dizziee
  (MIT).

## License

MIT — see [LICENSE](LICENSE).
