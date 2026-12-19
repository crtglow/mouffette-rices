# The Sea Is a Good Place to Think of the Future

![sea](screenshot.png)

mouffette rice based on winslow homer's *"Northeaster"* (1895) & *"The Sea Is a Good Place to Think of the Future"* by Los Campesinos!. the colors all come from the painting, and the windows are just floating terminals snapped together by hand (lyrics in `less`, `cmus`, `cava`, `fastfetch`, `tty-clock` and `cal`).

## details

| | |
|---|---|
| compositor | mouffette (built without scenefx) |
| bar | Waybar, `dwl/tags` module |
| terminal | foot |
| launcher | rofi |
| font | sony fixed in the terminal, jetbrains mono nerd font for the rest |
| music | cmus |
| visualizer | cava |
| wallpaper | *Northeaster* by Winslow Homer, 1895 (public domain, from the Met's open access collection) |

## palette

i got these by running `magick wallpaper.png -colors 8 -unique-colors txt:-` on the wallpaper.

| role | color |
|---|---|
| background | `#12191E` |
| dark teal | `#2C4C56` |
| borders | `#5C6A6E` |
| blue | `#687B85` |
| cyan | `#728B93` |
| grey-green | `#808774` |
| focus | `#97A5A9` |
| text | `#C3CFD5` |

the red, yellow and magenta in `foot.ini` aren't from the wallpaper, i just toned them down so they don't stand out too much.

## packages

from the Arch repos:

```
foot waybar rofi fastfetch cmus cava grim slurp xorg-fonts-misc xwayland-satellite
```

& from the AUR:

```
tty-clock
```

you can also optionally install: `asciiquarium` (AUR), `btop`, `imv`.

obviously, you can add anything else you use, for example a cursor theme etc.

## installation

1. build and install mouffette, with the [IPC patch](../patches/ipc-outputs.patch) if it hasn't been fixed yet. in `config.mk`, comment out the two `SCENEFX` lines unless you have scenefx 0.5.
2. copy the files in:
   ```bash
   cp -r .config/* ~/.config/
   mkdir -p ~/.local/bin && cp .local/bin/* ~/.local/bin/
   ```
3. edit the absolute paths in `~/.config/mouffette/config.kdl`:
   ```bash
   sed -i "s|/home/YOURUSER|$HOME|g" ~/.config/mouffette/config.kdl
   ```
   the wallpaper path expects `~/Pictures/Wallpapers/Northeaster_by_Winslow_Homer_1895.jpg`. download the original from the Met's website (or Wikipedia), since it's not in this repo.
4. make sure the font works, and that's it! then you pick mouffette at your login screen.

## the bitmap font

sony fixed is a bitmap font, and arch turns those off by default. if you skip this, foot just quietly uses a different font and you won't get an error.

```bash
sudo pacman -S xorg-fonts-misc
sudo rm -f /etc/fonts/conf.d/70-no-bitmaps*.conf
sudo ln -sf /usr/share/fontconfig/conf.avail/70-yes-bitmaps.conf /etc/fonts/conf.d/
fc-cache -f
fc-list | grep -i sony
```

## keybinds i added

apart from the standard mouffette keybinds, i added the following:

| keys | action |
|---|---|
| SUPER + P (or Print) | screenshot the whole screen |
| SUPER + SHIFT + P | screenshot an area |

## notes

- **Waybar's `num-tags`** has to match mouffette's workspace count, or the buttons will look off.
- all windows float by default. drag with SUPER + LMB, resize with SUPER + RMB. magnet snap lines edges up with a 5 px gap. SUPER + I switches to tiling if you want that.
- **`cal-widget`** is a small script that centers `cal` in its window and keeps it open. it's in `.local/bin/`.
- **tty-clock** runs with `-c -C 7 -D` (centered, light text color, no date).

## credits

- *Northeaster* by Winslow Homer, The Metropolitan Museum of Art (public domain)
- mouffette by adok
