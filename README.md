# GDShare for Geometry Dash 2.2091 (unofficial port)

Adds buttons to import and export Geometry Dash levels and lists as `.gmd` / `.gmdl` files.

**This is an unofficial port. I did not make GDShare.** It is a fork of [GDShare by HJfod](https://github.com/HJfod/GDShare), updated to build for Geometry Dash 2.2091 and [Geode](https://geode-sdk.org) 6.2.0. Once an official version for 2.2091 is out, [use that instead](https://geode-sdk.org/mods/hjfod.gdshare). Please don't report problems with this port to the original developers.

## Installation

1. Download `hjfod.gdshare.geode` from the [latest release](https://github.com/MichiHax/GDShare-2.2091/releases/latest)
2. Put it in the `geode/mods` folder inside your Geometry Dash folder
3. Restart the game

Needs Geometry Dash 2.2091 on Windows, Geode 6.2.0 or newer, and the Node IDs mod.

## Credits

All credit for the mod goes to its original creators:

- **[HJfod](https://github.com/HJfod)**: creator of [GDShare](https://github.com/HJfod/GDShare) and [GMD API](https://github.com/HJfod/GMD-API)
- **GDShare contributors**: [altalk23](https://github.com/altalk23), [RayDeeUx](https://github.com/RayDeeUx) (exporting multiple levels), [FijiAura](https://github.com/FijiAura) (importing old formats), [rgc-exists](https://github.com/rgc-exists) (list exporting) and [Cvolton](https://github.com/Cvolton) (invalid level name crash fix)
- **GMD API contributors**: [hiimjasmine00](https://github.com/hiimjasmine00), [Cvolton](https://github.com/Cvolton), [altalk23](https://github.com/altalk23), [matcool](https://github.com/matcool), [FireMario211](https://github.com/FireMario211), [TechStudent10](https://github.com/TechStudent10), [Nightcaat](https://github.com/Nightcaat) and [everyone else who worked on it](https://github.com/HJfod/GMD-API/graphs/contributors)

This fork is based on [geode-sdk/GDShare](https://github.com/geode-sdk/GDShare). The code in `src/gmd-api` is copied from [HJfod/GMD-API](https://github.com/HJfod/GMD-API) and adapted.

## What this port changes

- Updated for 2.2091 and Geode 6
- GMD API is built in, as it has no 2.2091 release
- Imported levels get their own automatic backup ID, like with the game's own importing

The porting work was done with AI assistance (Claude Code).

## Status

Importing `.gmd` files is confirmed working in-game on Windows. Exporting and lists haven't been confirmed yet, and other platforms haven't been built. Back up your save before using it.

## Building (Windows)

You need CMake and Visual Studio 2026 with C++. `build.ps1` expects the Geode SDK in `.geode-sdk`:

1. Clone [Geode](https://github.com/geode-sdk/geode) at tag `v6.2.0` into `.geode-sdk`
2. Extract the Windows files of the [6.2.0 release](https://github.com/geode-sdk/geode/releases/tag/v6.2.0) into `.geode-sdk/bin/6.2.0`
3. Put `geode.exe` from [Geode CLI](https://github.com/geode-sdk/cli/releases) 4.0.1 or newer into `.geode-sdk/cli`
4. Run `build.ps1`. The mod ends up at `build/hjfod.gdshare.geode`

## License

Neither GDShare nor GMD API has a license, so all rights to the original code stay with its authors. This fork doesn't grant any additional rights to it.
