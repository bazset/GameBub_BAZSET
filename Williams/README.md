<div align="center">

<a href="https://bazset.github.io/GameBub_BAZSET/"><img src="../docs/assets/bazset-logo-transparent.png" width="68" alt="BAZSET"></a>

**[GAME BUB COLLECTION](https://bazset.github.io/GameBub_BAZSET/)**

<img src="artwork/marquee-color.jpg" alt="Williams Multicore marquee" width="800">

# Williams Multicore

**Williams 6809 arcade hardware - GAME BUB**

![PLATFORM](https://img.shields.io/badge/PLATFORM-Game_Bub_rev4-555?style=for-the-badge) ![STATUS](https://img.shields.io/badge/STATUS-RELEASED-16a34a?style=for-the-badge) ![CORE](https://img.shields.io/badge/CORE-1.1.0-555?style=for-the-badge)

[![Download core](https://img.shields.io/badge/DOWNLOAD-CORE_ZIP-233336?style=for-the-badge)](https://github.com/bazset/GameBub_BAZSET/raw/refs/heads/main/Williams/Williams_GameBub.zip) [![ROM Builder](https://img.shields.io/badge/DOWNLOAD-Windows_ROM_Builder-233336?style=for-the-badge)](https://github.com/bazset/GameBub_BAZSET/raw/refs/heads/main/Williams/BAZSET_Williams_GameBub_ROM_Builder.exe)

</div>

## Welcome

Defender, Stargate, Joust, Robotron 2084, Sinistar, Bubbles, Splat, Blaster and more: 20 Williams arcade games in one Game Bub core. It is the first BAZSET core for the Game Bub, built on BAZFRAME.

## Installation

1. **You need.** A Game Bub rev4 (horizontal) with firmware 1.1 or newer, and a microSD card formatted FAT32 with an MBR partition table (not exFAT).
2. **Copy the core.** Extract the core ZIP to the root of the microSD card. You get cores/bazset.Williams/.
3. **Build your ROMs.** Run the ROM Builder on Windows, pick a game and your own MAME ZIP or folder, choose the card as the output. Files go to roms/williams/.
4. **Play.** On the Game Bub choose Cores, then Williams Multicore, and pick a .rom file. Press Home for settings. To change game, go back to the main menu and load the core with another file.

No game ROMs are included.

## Controls

| Game Bub | Game action |
|---|---|
| D-pad | Move; stands in for the Speed Ball trackball, Turkey Shoot gun and Conquest dial. Defender and Stargate: up / down |
| A / B / X / Y | Buttons 1 to 4, as each game uses them (Defender: Thrust, Fire, Smart Bomb, Hyperspace) |
| X / B / Y / A | Robotron 2084, Splat, Inferno: fire or throw up / down / left / right |
| R | Defender and Stargate: Reverse. Other games: 2P start / extra |
| L | Stargate: Inviso. Most other games: pause |
| Select | Coin |
| Start | Player 1 start |
| Home | Game Bub menu and core settings |

## Core settings

| Setting | What it does |
|---|---|
| Reset | Restarts the game |
| Vertical games | Upright, or hold the Game Bub sideways turned left or right (the d-pad turns with it) |
| Flip screen (this game) | Turns the picture 180 degrees, saved for that ROM |
| Autofire setup | Close the menu, then press A, B, X, Y, L or R to turn autofire on or off for it, Left / Right for speed (5 to 30 per second), Start to finish. Saved for that ROM |
| Volume | Normal, 2x or 4x |
| Button 1 to 6 | Choose which of A, B, X, Y, R, L does each job |
| Service: Advance / Auto Up | The arcade operator menu, for difficulty, lives and other options. On Lotto Fun, Auto Up is the memory protect switch: leave it off |
| Reset high scores | Clears the high score table |

## New in 1.1.0

- Autofire on any button, with adjustable speed, saved per ROM.
- Flip screen setting, saved per ROM.
- Play Ball and Jin are the right way up.
- Lotto Fun starts without the memory protect message.
- Existing SD card: copy the new core ZIP over the old one. Your ROM files stay as they are.

## Screenshots

<table>
<tr><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/alienar.png" alt="Alien Arena arcade screenshot" width="220"><br><b>Alien Arena</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/blaster.png" alt="Blaster arcade screenshot" width="220"><br><b>Blaster</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/bubbles.png" alt="Bubbles arcade screenshot" width="220"><br><b>Bubbles</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/colony7.png" alt="Colony 7 arcade screenshot" width="220"><br><b>Colony 7</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/conquest.png" alt="Conquest arcade screenshot" width="220"><br><b>Conquest</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/defender.png" alt="Defender arcade screenshot" width="220"><br><b>Defender</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/inferno.png" alt="Inferno arcade screenshot" width="220"><br><b>Inferno</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/jin.png" alt="Jin arcade screenshot" width="220"><br><b>Jin</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/joust2.png" alt="Joust 2 - Survival Of The Fittest arcade screenshot" width="220"><br><b>Joust 2 - Survival Of The Fittest</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/joust.png" alt="Joust arcade screenshot" width="220"><br><b>Joust</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/lottofun.png" alt="Lotto Fun arcade screenshot" width="220"><br><b>Lotto Fun</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/mayday.png" alt="Mayday arcade screenshot" width="220"><br><b>Mayday</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/mysticm.png" alt="Mystic Marathon arcade screenshot" width="220"><br><b>Mystic Marathon</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/playball.png" alt="PlayBall arcade screenshot" width="220"><br><b>PlayBall</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/robotron.png" alt="Robotron 2084 arcade screenshot" width="220"><br><b>Robotron 2084</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/sinistar.png" alt="Sinistar arcade screenshot" width="220"><br><b>Sinistar</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/spdball.png" alt="Speed Ball arcade screenshot" width="220"><br><b>Speed Ball</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/splat.png" alt="Splat arcade screenshot" width="220"><br><b>Splat</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/stargate.png" alt="Stargate arcade screenshot" width="220"><br><b>Stargate</b></td><td align="center" width="33%"><img src="../docs/assets/references/williams/mame/tshoot.png" alt="Turkey Shoot arcade screenshot" width="220"><br><b>Turkey Shoot</b></td></tr>
</table>

*Historical MAME arcade images, not Game Bub captures. Source: [Spludlow Data Web](https://data.spludlow.co.uk/).*

## Did you know?

- Defender (1981) was Eugene Jarvis's first video game; he had been a pinball programmer. ([source](https://en.wikipedia.org/wiki/Defender_(1981_video_game)))
- Robotron: 2084, by Jarvis and Larry DeMar, popularised twin-stick controls. ([source](https://en.wikipedia.org/wiki/Robotron:_2084))
- Joust (1982) was led by designer John Newcomer. ([source](https://en.wikipedia.org/wiki/Joust_(video_game)))

## Playing tips

- In Defender, watch the scanner as much as the screen.
- In Joust, the higher lance wins: flap to get above your opponent.
- In Robotron, keep moving and rescue the family for points.

## The hardware

Williams' 6809-based arcade boards of the early 1980s.

## Testing and known limits

Built and tested for Game Bub rev4 only. Owner-tested; not every game individually verified. Speed Ball, Turkey Shoot and Conquest use the D-pad in place of trackball, gun and dial. High scores and operator settings are not saved. The alternate and bootleg versions from the MiSTer core are not included. Player 2 and dock play are not verified.

## Supported games

Split sets also need their parent archive.

| Game | Year | MAME archives | Output |
|---|---|---|---|
| Alien Arena | 1985 | alienar.zip | Alien Arena.rom |
| Blaster | 1983 | blaster.zip | Blaster.rom |
| Bubbles | 1982 | bubbles.zip | Bubbles.rom |
| Colony 7 | 1981 | colony7.zip | Colony 7.rom |
| Conquest | 1982 | conquest.zip | Conquest.rom |
| Defender | 1980 | defender.zip | Defender.rom |
| Inferno | 1984 | inferno.zip | Inferno.rom |
| Jin | 1982 | jin.zip | Jin.rom |
| Joust 2 - Survival Of The Fittest | 1986 | joust2.zip | Joust 2 - Survival Of The Fittest.rom |
| Joust | 1982 | joust.zip | Joust.rom |
| Lotto Fun | 1987 | lottofun.zip | Lotto Fun.rom |
| Mayday | 1980 | mayday.zip | Mayday.rom |
| Mystic Marathon | 1983 | mysticm.zip | Mystic Marathon.rom |
| PlayBall | 1983 | playball.zip | PlayBall.rom |
| Robotron 2084 | 1982 | robotron.zip | Robotron 2084.rom |
| Sinistar | 1982 | sinistar.zip | Sinistar.rom |
| Speed Ball | 1985 | spdball.zip | Speed Ball.rom |
| Splat | 1982 | splat.zip | Splat.rom |
| Stargate | 1981 | stargate.zip | Stargate.rom |
| Turkey Shoot | 1984 | tshoot.zip | Turkey Shoot.rom |

## Credits

- Williams arcade core: **RodimusFVC** ([Arcade-Williams_MiSTer](https://github.com/RodimusFVC/Arcade-Williams_MiSTer)), released with permission.
- Game Bub hardware and core framework: **Eli Lipsitz** ([gamebub/framework](https://github.com/gamebub/framework)).
- Video rotation in the framework: **Alan Steremberg** ([alanswx](https://github.com/alanswx/framework)).
- Game Bub port and ROM Builder: BAZSET.
- Upstream component authors are listed in [NOTICE](NOTICE.txt).

**Support RodimusFVC:** this core uses his work. If you enjoy it, you can [tip him on Ko-fi](https://ko-fi.com/rodimusfvc).

The games and their artwork belong to their respective owners. This project is not affiliated with or endorsed by them.

[Source](source/) - [Build instructions](BUILD.md) - [Release receipt](RELEASE_RECEIPT.json)

## Follow BAZSET

Follow my arcade builds on [Patreon](https://www.patreon.com/c/bazset), catch new releases on [X](https://x.com/bazset_), or join me in [Slop Goblins](https://discord.gg/epjZXhukK).

**Happy Gaming!**
