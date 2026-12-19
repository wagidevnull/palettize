# palettize

Recolour an image (a wallpaper, usually) to a small palette: two-tone dithering,
retro ordered dither, flat posterise, or a smooth gradient map. One POSIX shell
script on top of ImageMagick 7.

```sh
palettize photo.jpg -c "#1b2230,#d8ceb3"            # 2 colours: brightness → palette, Floyd-Steinberg
palettize photo.jpg -c "#1b2230,#d8ceb3" -m ordered -s 3   # chunky 8x8 Bayer pattern
palettize photo.jpg -c "#000,#5a4a3a,#c9b28f,#fff" -m flat # 4-colour posterise
palettize photo.jpg -t sand --set                   # theme "sand", and make it the wallpaper
```

Output goes next to the input as `NAME-<theme>.png` (or `-o FILE`).
`palettize --help` lists every option.

## Modes

| `-m`      | look |
|-----------|------|
| `dither`  | Floyd-Steinberg error diffusion (default) |
| `ordered` | 8x8 Bayer pattern (`--luma` only) |
| `flat`    | hard threshold, no dithering |
| `smooth`  | continuous gradient between the colours (`--luma` only) |

`--luma` maps brightness darkest→lightest onto the palette (default for 2 colours);
`--remap` picks the nearest palette colour and keeps some hue (default for 3+).
`-s N` dithers at 1/N size and scales back up with hard edges, so the pattern
stays visible on big screens.

## dithershell integration (optional)

Without `-c`, the palette comes from [dithershell](https://github.com/wagidevnull/dithershell)'s
`~/.config/dithershell/theme.lua`: the active `local theme = "..."`, or `-t NAME`.
Themes can be `two_tone("#a", "#b")` or a `{ ... }` table of hex colours. `--set`
points `~/.config/dithershell/wallpaper` at the result and restarts swaybg if it
is running.

## Install

```sh
git clone https://github.com/wagidevnull/palettize ~/palettize
~/palettize/install.sh      # symlinks into ~/.local/bin
```

## Licence

MIT, see [LICENSE](LICENSE).
