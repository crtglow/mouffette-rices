# mouffette-rices

a collection of my [mouffette](https://git.divine.gift/adok/mouffette) rices that i posted on reddit. each rice has its own folder with its configs.

## preview

<table align="center">
<tr>
<td align="center">"The Sea Is a Good Place To Think of the Future" <sub>(aka "sea")</sub></td><td align="center">tba</td>
</tr>
<tr>
<td align="center"><img src="sea/screenshot.png" alt="sea" width="600"></td><td align="center">tba</td>
</tr>
<tr>
<td align="center"><sub>named after <a href="https://www.youtube.com/watch?v=uoIr60buB1I">the los campesinos! song</a>, slate and foam colors</sub></td><td align="center">tba</td>
</tr>
</table>

## prerequisites

i might change how i do my rices over time, so each rice has its own README with the packages and fonts you need. **please** read it, otherwise the rice won't look right.

## installation

each rice folder mirrors your home directory, so the files under `.config/` go in `~/.config/`.

```bash
git clone https://github.com/crtglow/mouffette-rices
cd mouffette-rices
cp -r sea/.config/* ~/.config/
cp -r sea/.local ~/
```

back up your existing configs first, because `cp -r` overwrites files with the same name. if you use [GNU Stow](https://www.gnu.org/software/stow/), `stow sea` links the files instead, but it won't touch files that already exist.

some paths in the configs (wallpaper, autostart lines) are absolute, and each rice's README says which ones you need to change.

## patch

mouffette tells bars about workspaces through the dwl-ipc protocol. when i wrote this, upstream destroyed the IPC output objects as soon as a client (waybar, for example) released the manager. because of that, waybar's `dwl/tags` module never updated, and clicking a tag disconnected it with `invalid object`.

i fixed it in mouffette's source, and you can apply the same fix with [`patches/ipc-outputs.patch`](patches/ipc-outputs.patch). it keeps outputs in a global list so they survive the release:

```bash
cd mouffette
git apply /path/to/mouffette-rices/patches/ipc-outputs.patch
make && sudo make install PREFIX=/usr
```

i made it against upstream as of mid-december 2026, so it may not apply later on. check the [mouffette repo](https://git.divine.gift/adok/mouffette) first, since it might already be fixed.

## issues

if something is broken in one of my rices (**not** in mouffette itself), feel free to open an issue. i'll try to help, but i'm far from an expert at ricing.

## credits

- [mouffette](https://git.divine.gift/adok/mouffette) by adok
- the other rices in mouffette's showcase and on reddit, for inspiration

## license

my configs are MIT licensed (see [LICENSE](LICENSE)). wallpapers and other third-party stuff belong to their authors.