# Frogs and Flies

**Runs on Windows, Mac and Linux.** Ready-made downloads for each are on the [Releases page](https://github.com/NeHeGL/Frogs-and-Flies/releases/latest). The Mac version hasn't been tried on a real Mac: if you have one, please test it and open an issue.

> An unofficial fan remake, free and not affiliated with or endorsed by Atari. *Frogs and Flies* (Mattel Electronics,
> M Network, 1982), its name and its graphics belong to their owner, Atari. If you hold those rights and object, please open an issue and I will remove it.

## Setup (from the source code)

You only need this if you'd rather build it yourself: download the source code (**Code**, then **Download ZIP**, or `git clone`).

Run `setup.bat` (Windows) or `sh setup.sh` (Linux, macOS). It prepares everything the first time, then lets you **start the app** or **build an .exe**.

## What's New

### v2.0.0

- **Fixed:** the game now starts, without sound, when there is no audio device (before, it failed).
- **Added:** Linux and Mac support.

## Features

- Exact physics and game logic ported from 6502 assembly
- CRT scanline effect (toggleable)
- Keyboard and joystick/gamepad support for both players
- Easy / Normal difficulty per player (saved to config)
- Resizable window and fullscreen mode
- Authentic Atari NTSC color palette
- Attract mode AI when idle

## Controls

| Action    | Player 1 (left frog) | Player 2 (right frog) |
|-----------|----------------------|-----------------------|
| Hop       | WASD                 | Arrow keys            |
| Tongue    | Q                    | Right Shift           |
| Joystick  | Joystick 0           | Joystick 1            |

**Keyboard shortcuts:**
- `1` / `2` — Toggle Easy/Normal difficulty for Player 1 / Player 2
- `F` — Toggle fullscreen
- `C` — Toggle CRT scanline effect
- `B` — Toggle bounding boxes (debug)
- `ESC` — Quit

## Configuration

Settings are saved automatically to `frogs and flies.cfg` (JSON) next to the exe:

```json
{
    "PLAYER_0_EASY_MODE": true,
    "PLAYER_1_EASY_MODE": true,
    "FULLSCREEN": false,
    "CRT": true
}
```

## Project Structure

| File                    | Description                                           |
|-------------------------|-------------------------------------------------------|
| `setup.bat` / `setup.sh` | Setup menu: install, start, build, shortcuts |
| `main.py`               | Main game loop, input handling, game-over sequence    |
| `display_kernel.py`     | TIA-accurate scanline renderer                        |
| `frog_state_machine.py` | Frog state machine (sitting, hopping, tongue, jump-off) |
| `physics.py`            | Velocity/position physics matching 6502 ASM           |
| `firefly.py`            | Firefly (fly) movement and spawning                   |
| `collision.py`          | Frog–fly collision detection                          |
| `sound_system.py`       | Sound playback                                        |
| `config.py`             | Config load/save                                      |
| `tia_emulator.py`       | TIA memory/register emulation                         |
| `atari_ntsc_palette.py` | Atari NTSC color palette                              |
| `atari_rng.py`          | Atari 2600 LFSR random number generator               |
| `graphics_data.py`      | Sprite and graphics data                              |
| `sounds/`               | WAV sound effects                                     |

## Credits

Original game: **Frogs and Flies** by Mattel Electronics, released under its M Network label (1982)  
Python reimplementation by [NeHe Productions](https://nehe.gamedev.net)

## Support

If you find this project useful, you can support my work on [Ko-fi](https://ko-fi.com/nehegl).

[![Support me on Ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/nehegl)

