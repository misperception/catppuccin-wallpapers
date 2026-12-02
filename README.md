# Catppuccin Wallpapers
<p align="center">
	<img src="https://raw.githubusercontent.com/catppuccin/catppuccin/main/assets/logos/exports/1544x1544_circle.png" width="100" alt="Logo"/><br/>
</p>
<p align="center">
    <a href="https://github.com/misperception/catppuccin-wallpapers/blob/master/LICENSE">
        <img src="https://img.shields.io/badge/%25-GPL--3.0-%25?style=for-the-badge&label=LICENSE&labelColor=%23313244&color=%23cba6f7">
    </a>
</p>
<p align="center">
    <img src="https://raw.githubusercontent.com/catppuccin/catppuccin/main/assets/palette/macchiato.png" width="400" />
</p>

***

This repository serves as a collection of my wallpapers, using the Catppuccin color scheme.

The repo is divided in several directories, one per distinct wallpaper. Inside them, you will find a directory per flavor: `latte`, `frappe`, `macchiato` and `mocha`, alongside a preview of the wallpaper in all 4 flavors. Each flavor directory contains a `{wallpaper}-{flavor}.png` file, which is the rendered wallpaper, in 4K resolution, along with the SVG file needed to render it.

All wallpapers in the repo are generated from the [Tera](https://keats.github.io/tera/) templates found in `templates` using [Whiskers](https://whiskers.catppuccin.com/), a tool developed by the Catppuccin organisation.

# Dependencies

- [`whiskers`](https://whiskers.catppuccin.com/), for creating SVG files from the templates.
- [`inkscape`](https://inkscape.org/), for rasterising the wallpapers in the Makefile.
- [`catwalk`](https://github.com/catppuccin/catwalk), for generating the preview images.

# Building

If you wish to build the wallpapers yourself, I provide several methods.

## [Nix](https://nixos.org)

Simply clone the repo, then build the wallpapers using the [Nix flake syntax](https://wiki.nixos.org/wiki/Flakes#Build_specific_attributes_in_a_flake_repository):

```sh
git clone "https://github.com/misperception/catppuccin-wallpapers.git"
cd catppuccin-wallpapers
nix build
```

The resulting wallpapers will be located in the `result` directory.

>[!NOTE]
> Cloning the repository is optional, you could very well run `nix build github:misperception/catppuccin-wallpapers` and get the same result

## GNU Make

Clone the repo, then build the desired flavors. By default, all flavors are built.

```sh
git clone "https://github.com/misperception/catppuccin-wallpapers.git"
cd catppuccin-wallpapers
make {flavors}
```

## Manually

First, clone the repo:

```sh
git clone "https://github.com/misperception/catppuccin-wallpapers.git"
cd catppuccin-wallpapers
```

Then, generate the SVG files from the templates with `whiskers`:

```sh
whiskers templates/{wallpaper}.tera
```

Finally, rasterise the wallpapers using whatever vector graphics program you desire. For the Inkscape CLI tool, for instance:

```sh
inkscape -o "{wallpaper}/{flavor}/{wallpaper}-{flavor}.png" "{wallpaper}/{flavor}/{wallpaper}-{flavor}.svg"
```

This command exports the wallpapers in 4K resolution by default, you can increase or decrease it with the `-h` flag.


***

Special thanks to the [Catppuccin Project](https://catppuccin.org) for their amazing palette, as well as for their super duper useful tooling.

These wallpapers are licensed under the [GPL-3.0-or-later license](https://spdx.org/licenses/GPL-3.0-or-later.html). Contributions are accepted and welcome, and all forks are permitted, except for closed source or for-profit uses of the wallpapers.

The Catppuccin Project is licensed under the [MIT license](https://spdx.org/licenses/MIT.html).


<p align="center">
	<img src="https://raw.githubusercontent.com/catppuccin/catppuccin/main/assets/footers/gray0_ctp_on_line.svg?sanitize=true" />
</p>
