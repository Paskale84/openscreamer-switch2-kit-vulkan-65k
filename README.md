# OpenScreamer Vulkan for Nintendo Switch 2 (65K colours)

Patch and scripts to build [OpenScreamer](https://github.com/ItsDanik/openscreamer) as Switch 2 homebrew
for kaiHEN, with the 3D drawn by the GPU through Vulkan and Screamer 2's 65,000-colour artwork
(the set made for 3Dfx cards). Built and tested on real hardware.

This repository **contains no games, game data or binaries**: you need the files from your own original copy.

The plain version, without the GPU renderer, is
[openscreamer-switch2-kit](https://github.com/Paskale84/openscreamer-switch2-kit).

## What it adds (Screamer 2)

- 3D drawn by a Vulkan compute rasterizer at 1280x800, about 60 fps in our tests
- 65,000-colour tracks, cars, skies, reflections, track objects, dashboard and menu backdrops
- Filtered textures: less shimmering in the distance, sharper edges up close
- Smooth outlines for trees, fences and other cut-out pictures
- Right stick: look around and behind the car
- Controller vibration, sent straight to the console: walls and cars, grass, skids, braking and gear changes
- Vibration with sides: a knock or grass on the right is felt in the right Joy-Con
- Vibration fix: the player's car no longer shakes at speed

Text, icons, needles and other moving HUD elements are still 256 colours.
Screamer (the first game) has not been tested with this build.

## Building (Linux or WSL, with git and Docker)

    bash build.sh

If Docker requires root: `sudo bash build.sh`. The result is `out/openscreamer-vk.nro`.

## SD card

    /switch/openscreamer-vk/openscreamer-vk.nro
    /switch/openscreamer-vk/screamer2/    (DATA, GFX, ANIMS, optional music)

For the 65K colours, `GFX` must also hold the second artwork set of your copy
(`GAME2.DAT`, `GRAF2.DAT`, `MAP*02.DAT`, `CARS*02.DAT` and the other `*2.DAT` files).
Whatever is missing is shown in 256 colours.

Launch from hbmenu.

## Controls

A confirms and accelerates, B goes back and brakes; ZR and ZL also accelerate and brake.
The right stick moves the camera.

## Logs and switches

Logs are written to `/switch/openscreamer-vk/`: `vulkan.log` and `openscreamer.log`.
To compare or troubleshoot, create a file with one of these names in the same folder (empty, except `rumble.txt`):

| File | Effect |
|------|--------|
| `cpu.txt` | the CPU draws instead of the GPU |
| `256.txt` | 256-colour artwork only |
| `nofilter.txt` | no texture filtering |
| `texture_vecchie.txt` | the earlier, simpler filtering |
| `lores.txt` | 3D at the game's own resolution |
| `novibra.txt` | no controller vibration |
| `rumble.txt` | vibration strength in percent: the file holds one number (`100` is normal, `0` is off) |

## Shaders

The GLSL sources are in `shaders/`. The patch already contains them compiled, so building does not
need a shader compiler. After changing one, regenerate its header with
[glslang](https://github.com/KhronosGroup/glslang):

    glslangValidator -V --vn raster_spv -o raster_spv.h shaders/raster.comp
    glslangValidator -V --vn compose_spv -o compose_spv.h shaders/compose.comp

## Warning

Using a modified console can get you banned online, and homebrew can damage it.
Use at your own risk, with no warranty. Not affiliated with Nintendo or the game rights holders.
The icon was generated with AI. Screamer and Screamer 2, Vulkan and all other names and marks
belong to their owners.

## Thanks

- [ItsDanik](https://github.com/ItsDanik/openscreamer): OpenScreamer, which all of this is built on
- [ouncebrew](https://github.com/ouncebrew): kaiHEN, libounce, ounce-devkit, OunceVK
- [devkitPro](https://devkitpro.org) and [switchbrew](https://github.com/switchbrew/libnx): devkitA64 and libnx
- [SDL](https://libsdl.org) and [Mesa](https://mesa3d.org)
- [Khronos](https://github.com/KhronosGroup/glslang) (glslang) and [Google](https://github.com/google/swiftshader) (SwiftShader, used for testing)
- **Claude** (Anthropic): wrote the Switch 2 adaptation, the Vulkan renderer and the scripts;
  building and console testing were done by the repository author

## License

GPL-3.0 (see `LICENSE`), same as OpenScreamer.
