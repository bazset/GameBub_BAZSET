<div align="center">

<a href="https://bazset.github.io/GameBub_BAZSET/"><img src="../docs/assets/bazset-logo-transparent.png" width="68" alt="BAZSET"></a>

**[GAME BUB COLLECTION](https://bazset.github.io/GameBub_BAZSET/)**

<img src="artwork/marquee-color.jpg" alt="Capcom Z80 Multicore marquee" width="800">

# Capcom Z80 Multicore

**Capcom Z80 arcade hardware - GAME BUB**

![PLATFORM](https://img.shields.io/badge/PLATFORM-Game_Bub_rev4-555?style=for-the-badge) ![STATUS](https://img.shields.io/badge/STATUS-RELEASED-16a34a?style=for-the-badge) ![CORE](https://img.shields.io/badge/CORE-1.0.0-555?style=for-the-badge)

[![Download core](https://img.shields.io/badge/DOWNLOAD-CORE_ZIP-233336?style=for-the-badge)](https://github.com/bazset/GameBub_BAZSET/raw/refs/heads/main/Capcom_Z80/CapcomZ80_GameBub.zip) [![ROM Builder](https://img.shields.io/badge/DOWNLOAD-Windows_ROM_Builder-233336?style=for-the-badge)](https://github.com/bazset/GameBub_BAZSET/raw/refs/heads/main/Capcom_Z80/BAZSET_CapcomZ80_GameBub_ROM_Builder.exe)

</div>

## Welcome

1942, 1943, Avengers, Black Tiger, Commando, Gun.Smoke, Trojan and more: 19 Capcom Z80 arcade games in one Game Bub core. The T13 release includes the vertical-display fix and supports upright or sideways play for vertical games.

## Installation

1. You need a Game Bub rev4 with firmware 1.1 or newer, and a microSD card formatted FAT32 with an MBR partition table (not exFAT).
2. Extract CapcomZ80_GameBub.zip to the root of the microSD card. It installs cores/bazset.CapcomZ80/.
3. Run the Windows ROM Builder, choose a game and your own MAME ZIP or folder, and choose the SD card as the output. ROM files go to roms/capcomz80/.
4. On the Game Bub choose Cores, then Capcom Z80 Multicore, and select a .rom file. Press Home for settings.

No game ROMs are included. The core ZIP contains only core metadata and the bitstream. The ROM Builder assembles each game from your own MAME archives and checks the result against its known-good SHA-256.

## Supported games

| Game | MAME archive |
|---|---|
| 1942 | 1942.zip |
| 1943 Kai: Midway Kaisen | 1943kai.zip |
| 1943: The Battle Of Midway Mark II | 1943mii.zip |
| 1943: The Battle Of Midway | 1943.zip |
| Avengers | avengers.zip |
| Black Tiger | blktiger.zip |
| Commando | commando.zip |
| Dyger | dyger.zip |
| Exed Exes | exedexes.zip |
| Fire Ball | fball.zip |
| Gun.Smoke | gunsmoke.zip |
| Hyper Dyne Side Arms | sidearms.zip |
| Legendary Wings | lwings.zip |
| Pirate Ship Higemaru | higemaru.zip |
| Section Z | sectionz.zip |
| Trojan | trojan.zip |
| Turtle Ship | turtship.zip |
| Twin Falcons | twinfalc.zip |
| Vulgus | vulgus.zip |

The ROM Builder includes 85 variants in total: 19 main game sets plus 66 alternate revisions. It checks every output against the expected size and SHA-256 before writing.

## Controls

| Game Bub | Game action |
|---|---|
| D-pad | Move |
| A / B / X / Y / R / L | Configurable game buttons |
| Select | Coin |
| Start | Player 1 start |
| Home | Game Bub menu and core settings |

## Core settings

| Setting | What it does |
|---|---|
| Reset | Restarts the game |
| Vertical games | Upright, sideways turned left, or sideways turned right |
| Volume | Normal, 2x, or 4x |
| Button 1 to 4 | Assign a Game Bub button to each arcade button |
| 2P start | Choose the Game Bub button for player 2 start |
| Service mode | Opens arcade service / test mode where supported |
| Autofire setup | Configure autofire for available buttons |
| Diagnostics | Show status squares for troubleshooting |

## Testing and known limits

The exact T13 bitstream in the release ZIP is the owner's hardware-tested build. Its Vivado post-route timing report records WNS +0.191 ns and WHS +0.033 ns, with no failing setup or hold endpoints. The owner confirmed the T13 vertical-display test pack works correctly. Game behavior can vary by MAME revision; not every variant has been individually played.

Built for Game Bub rev4. High scores and operator settings may not persist between ROM loads.

## Build from source

See BUILD.md. The complete Game Bub framework, Chisel top, generated RTL, HDL sources, upstream attributions and applicable licenses are included under source/.

## Credits and licensing

Original Capcom Z80 FPGA core by RodimusFVC. Game Bub port and release packaging by BAZSET. The upstream project and chip modules retain their respective license notices; Game Bub framework and HDMI license files are included with source/. The game ROMs remain the user's responsibility and are not redistributed here.

[Support RodimusFVC on Ko-fi](https://ko-fi.com/rodimusfvc).
