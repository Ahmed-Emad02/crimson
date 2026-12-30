# Crimson

A fast front end for KDE System Settings, written in [Blood](https://github.com/anomalyco/blood).

![Crimson showing KDE's settings pages](docs/screenshot.png)

Crimson replaces the System Settings window, not the pages inside it. It lists every settings page
installed on your computer, lets you search them, and opens the one you pick in its own window with
KDE's `kcmshell6`. The pages are KDE's own, so they work exactly as before.

## Speed

Time from starting the program to its first frame, median of 5 runs:

| | Crimson | System Settings |
|---|---|---|
| Open the app | **219 ms** | 2324 ms |
| Open the Mouse page directly | 586 ms (`kcmshell6`) | 2493 ms |
| Memory (PSS) | 65 MB | 125 MB |

Measured on an HP ZBook 15 G6 with a Quadro T2000, Plasma 6.8.3 on Wayland, with files already in
the disk cache. Icons finish loading about 0.1 s after the first frame.

Crimson is quick because it never loads the settings plugins. Each one carries its name, icon,
category and keywords in a small block of data, and Crimson reads only that, in about 4 ms for all of
them.

## Use

Start typing to search. Tab and the arrow keys move between results, Enter opens one, and Escape
clears the search or closes the window.

```sh
crimson               # open the window
crimson --list        # print every page
crimson --bench       # time the first frame, then exit
```

Colors and icons come from your KDE theme.

## Build

You need:

- Plasma 6
- Blood 0.0.28
- Clang 19 or newer. Blood warns that Clang 23.1.5 can miscompile; 22.1.8 works.
- [`wgpu-native`](https://github.com/gfx-rs/wgpu-native) v29 and a Vulkan driver
- the development packages for Wayland, XCB, xkbcommon, FreeType, HarfBuzz and Fontconfig

If `wgpu-native` is not in `/usr/local`, follow
[Blood's instructions](https://github.com/anomalyco/blood/blob/v0.0.28/pkg/ui/README.md#linux-install-wgpu-native-outside-the-system-search-paths)
to make a Clang wrapper, and add `'-Wl,-rpath,$ORIGIN/../lib/crimson'` to it. Copy the `webgpu`
headers into the `include` folder next to that Clang, because Blood refuses headers from elsewhere.

```sh
blood test
BLOOD_CC=/path/to/wgpu-clang WGPU_LIB=/path/to/wgpu/lib ./install.sh
```

This installs to `~/.local`. Set `PREFIX` to change that.

## Limits

- Blood is pre-alpha, so a newer version may not build this code.
- Page names are in English only.
- Each page opens in its own window.

## License

MIT. Crimson is not affiliated with KDE.
