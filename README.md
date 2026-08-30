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
extras/nvim/    optional Neovim drop-in (see below)
vencord.theme.css   Discord / Vesktop, applied by the thpm theme hook
```

Omarchy 4 generates every app config from `colors.toml` at theme-set time —
Alacritty, Ghostty, Kitty, Foot, Neovim, Helix, Btop, Waybar, Walker, Mako,
Hyprlock, SwayOSD, Chromium, VSCode, Obsidian, tmux and the Hyprland border
colors. The theme therefore ships no per-app config files of its own; the old
`alacritty.toml`, `hyprland.conf`, `waybar.css` and friends are gone.

(A theme installed from a git repo is not allowed to ship `*.lua`, a terminal
config, or `vscode.json` — those run code — so shipping them would only get
them dropped with a warning.)

## Neovim

Out of the box you get Omarchy's generated colorscheme: `colors.toml` feeds
[aether.nvim](https://github.com/bjarneo/aether.nvim) through
`~/.config/nvim/lua/plugins/theme.lua`. The palette is exactly this theme's, but
aether derives its own highlight groups, so syntax highlighting is close to
Bearded rather than identical to it.

For a pixel-exact match, copy the drop-in that pins the real Bearded colorscheme:

```bash
cp extras/nvim/bearded.lua ~/.config/nvim/lua/plugins/bearded.lua
```

This can't be shipped as part of the theme itself: `omarchy-theme-set` drops
every `*.lua` from a theme installed from a git repo, since Neovim loads a
theme's `neovim.lua` at startup. Copying it in by hand is the supported path.

Note that the drop-in pins the flavor and reasserts it after LazyVim applies
Omarchy's choice, so Neovim keeps these colors even after you switch Omarchy to
another theme. Delete the file to go back to the generated colorscheme.

## Discord

`vencord.theme.css` is picked up by [thpm](https://github.com/imbypass/omarchy-theme-hook)'s
`theme-set.d/10-discord.sh` hook, which copies it into Vencord, Vesktop,
Equicord and their Flatpak equivalents. It extends
[base16-discord](https://github.com/imbypass/base16-Discord), pinning the
surface and foreground steps explicitly rather than letting the parent sheet
derive them from the background — the derived values leave channel icons and
headers nearly invisible on a base this dark. Restart Discord after switching
themes. If you don't use the hook, the file is inert.

Note that the palette also spells out the legacy `color0`..`color15` ANSI
aliases. Omarchy resolves those itself, but thpm's `theme-env.sh` scans
`colors.toml` as plain text and finds nothing when only semantic names are
present, which silently empties the colors for every hook that sources it.

## Backgrounds

| File | |
|------|---|
| `1-aetheria-sunset.jpg` | pastel sunset over a flower field — the default |
| `2-lilac-gradient.png` | flat `#252433` → lilac gradient |

## Palette

| Role | Hex |
|------|-----|
| Background | `#252433` |
| Foreground | `#d9d9e3` |
| Accent (lilac) | `#9587ff` |
| Selection (UI) | `#302f42` |
| Selection (text) | `#252433` on `#bcb1f1` |
| Muted | `#5c5a7d` |

Background, foreground and their shades are taken verbatim from the upstream
Bearded `aquarelle-lilac` palette (`ui.uibackground`, `ui.uibackgroundalt`,
`ui.border`, `ui.primaryalt`, `ui.default`, `ui.defaultMain`, `ui.defaultalt`),
so Neovim and the rest of the desktop agree.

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
