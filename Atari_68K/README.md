<div align="center">

**[GAME BUB COLLECTION](https://bazset.github.io/GameBub_BAZSET/)**

<img src="artwork/marquee-color.jpg" alt="Atari 68K Multicore marquee" width="800">

# Atari 68K Multicore - Game Bub

[Download core](https://github.com/bazset/GameBub_BAZSET/raw/refs/heads/main/Atari_68K/Atari68K_GameBub.zip) - [Windows ROM Builder](https://github.com/bazset/GameBub_BAZSET/raw/refs/heads/main/Atari_68K/BAZSET_Atari68K_GameBub_ROM_Builder.exe)

</div>

Atari's 68000 arcade boards in one core: Food Fight, Gauntlet, Marble Madness, Klax, Road Blasters, Xybots and more. 17 main games, 93 versions.

## Installation

1. **You need.** A Game Bub rev4 with firmware 1.1 or newer and a FAT32 microSD card (MBR).
2. **Copy the core.** Extract the core ZIP to the root of the card.
3. **Build your ROMs.** Run the ROM Builder on Windows with your own MAME ZIPs and choose the card. It names each file with the game title under roms/atari68k/: main games at the top, other versions in the Alternatives folders.
4. **Play.** Choose Cores, then Atari 68K Multicore, and pick a .rom file. Press Home for settings.

The Game Bub lists at most 100 files per folder, so keep the Alternatives folders as the builder makes them. No game ROMs are included.

## Controls

D-pad moves; assign the game buttons in the settings menu. Select is coin, Start is 1P. Marble Madness: D-pad rolls the ball. Bad Lands and Blasteroids: left and right steer or rotate. Road Blasters: D-pad steers, A or Up is the pedal, B and X fire. Vindicators: D-pad up and down is the left tread, X and B the right tread, buttons on A, Y, R and L. Xybots: L and R twist, Y is 2P start. In Vindicators and Xybots, pause from the Home menu. Home also has reset, rotation, volume and service mode settings.

## Screenshots

<table>
<tr><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/badlands.png" alt="Bad Lands arcade screenshot" width="220"><br><b>Bad Lands</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/blstroid.png" alt="Blasteroids arcade screenshot" width="220"><br><b>Blasteroids</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/eprom.png" alt="Escape From The Planet Of The Robot Monsters arcade screenshot" width="220"><br><b>Escape From The Planet Of The Robot Monsters</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/foodf.png" alt="Food Fight arcade screenshot" width="220"><br><b>Food Fight</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/gauntlet.png" alt="Gauntlet arcade screenshot" width="220"><br><b>Gauntlet</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/gaunt2.png" alt="Gauntlet II arcade screenshot" width="220"><br><b>Gauntlet II</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/guts.png" alt="Guts N&#x27; Glory arcade screenshot" width="220"><br><b>Guts N&#x27; Glory</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/indytemp.png" alt="Indiana Jones And The Temple Of Doom arcade screenshot" width="220"><br><b>Indiana Jones And The Temple Of Doom</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/klax.png" alt="Klax arcade screenshot" width="220"><br><b>Klax</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/marble.png" alt="Marble Madness arcade screenshot" width="220"><br><b>Marble Madness</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/peterpak.png" alt="Peter Pack Rat arcade screenshot" width="220"><br><b>Peter Pack Rat</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/roadblst2.png" alt="Road Blasters (Upright, Rev 2) arcade screenshot" width="220"><br><b>Road Blasters (Upright, Rev 2)</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/roadrunn.png" alt="Road Runner arcade screenshot" width="220"><br><b>Road Runner</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/skullxbo.png" alt="Skull &amp; Crossbones arcade screenshot" width="220"><br><b>Skull &amp; Crossbones</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/vindictr.png" alt="Vindicators arcade screenshot" width="220"><br><b>Vindicators</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/vindctr2.png" alt="Vindicators Part II arcade screenshot" width="220"><br><b>Vindicators Part II</b></td><td align="center" width="33%"><img src="../docs/assets/references/atari68_k/mame/xybots.png" alt="Xybots arcade screenshot" width="220"><br><b>Xybots</b></td></tr>
</table>

*Historical MAME arcade images, not Game Bub captures. Source: [Spludlow Data Web](https://data.spludlow.co.uk/).*

## Testing and known limits

Built for Game Bub rev4. Not every one of the 93 sets has been played. Marble Madness, Road Runner, Road Blasters, Blasteroids and Bad Lands had analog controls and use the D-pad here. Autofire settings are not in this version. High scores are not saved. DIP switches are fixed at the arcade defaults. Player 2 and dock play are not verified.

## Supported games

Split sets also need their parent archive.

| Game | MAME archives | Output |
|---|---|---|
| Food Fight | foodf.zip | Food Fight.rom |
| Bad Lands | badlands.zip | Bad Lands.rom |
| Blasteroids | blstroid.zip | Blasteroids.rom |
| Blasteroids (German, Rev 2) | blstroidg.zip, blstroid.zip | Alternatives/Blasteroids (German, Rev 2).rom |
| Blasteroids (Rev 2) | blstroid2.zip, blstroid.zip | Alternatives/Blasteroids (Rev 2).rom |
| Blasteroids (Rev 3) | blstroid3.zip, blstroid.zip | Alternatives/Blasteroids (Rev 3).rom |
| Blasteroids (With Heads) | blstroidh.zip, blstroid.zip | Alternatives/Blasteroids (With Heads).rom |
| Escape From The Planet Of The Robot Monsters | eprom.zip | Escape From The Planet Of The Robot Monsters.rom |
| Escape From The Planet Of The Robot Monsters (Set 2) | eprom2.zip, eprom.zip | Alternatives/Escape From The Planet Of The Robot Monsters (Set 2).rom |
| Food Fight (Cocktail) | foodfc.zip, foodf.zip | Alternatives/Food Fight (Cocktail).rom |
| Food Fight (Rev 1) | foodf1.zip, foodf.zip | Alternatives/Food Fight (Rev 1).rom |
| Food Fight (Rev 2) | foodf2.zip, foodf.zip | Alternatives/Food Fight (Rev 2).rom |
| Gauntlet | gauntlet.zip | Gauntlet.rom |
| Gauntlet (2 Players, German, Rev 1) | gauntlet2pg1.zip, gauntlet.zip | Alternatives/Gauntlet (2 Players, German, Rev 1).rom |
| Gauntlet (2 Players, German, Rev 4) | gauntlet2pg.zip, gauntlet.zip | Alternatives/Gauntlet (2 Players, German, Rev 4).rom |
| Gauntlet (2 Players, Japanese, Rev 2) | gauntlet2pj2.zip, gauntlet.zip | Alternatives/Gauntlet (2 Players, Japanese, Rev 2).rom |
| Gauntlet (2 Players, Japanese, Rev 5) | gauntlet2pj.zip, gauntlet.zip | Alternatives/Gauntlet (2 Players, Japanese, Rev 5).rom |
| Gauntlet (2 Players, Rev 3) | gauntlet2pr3.zip, gauntlet.zip | Alternatives/Gauntlet (2 Players, Rev 3).rom |
| Gauntlet (2 Players, Rev 6) | gauntlet2p.zip, gauntlet.zip | Alternatives/Gauntlet (2 Players, Rev 6).rom |
| Gauntlet (German, Rev 10) | gauntletg.zip, gauntlet.zip | Alternatives/Gauntlet (German, Rev 10).rom |
| Gauntlet (German, Rev 3) | gauntletgr3.zip, gauntlet.zip | Alternatives/Gauntlet (German, Rev 3).rom |
| Gauntlet (German, Rev 6) | gauntletgr6.zip, gauntlet.zip | Alternatives/Gauntlet (German, Rev 6).rom |
| Gauntlet (German, Rev 8) | gauntletgr8.zip, gauntlet.zip | Alternatives/Gauntlet (German, Rev 8).rom |
| Gauntlet (Japanese, Rev 12) | gauntletj12.zip, gauntlet.zip | Alternatives/Gauntlet (Japanese, Rev 12).rom |
| Gauntlet (Japanese, Rev 13) | gauntletj.zip, gauntlet.zip | Alternatives/Gauntlet (Japanese, Rev 13).rom |
| Gauntlet (Rev 1) | gauntletr1.zip, gauntlet.zip | Alternatives/Gauntlet (Rev 1).rom |
| Gauntlet (Rev 2) | gauntletr2.zip, gauntlet.zip | Alternatives/Gauntlet (Rev 2).rom |
| Gauntlet (Rev 4) | gauntletr4.zip, gauntlet.zip | Alternatives/Gauntlet (Rev 4).rom |
| Gauntlet (Rev 5) | gauntletr5.zip, gauntlet.zip | Alternatives/Gauntlet (Rev 5).rom |
| Gauntlet (Rev 7) | gauntletr7.zip, gauntlet.zip | Alternatives/Gauntlet (Rev 7).rom |
| Gauntlet (Rev 9) | gauntletr9.zip, gauntlet.zip | Alternatives/Gauntlet (Rev 9).rom |
| Gauntlet (Spanish, Rev 15) | gauntlets.zip, gauntlet.zip | Alternatives/Gauntlet (Spanish, Rev 15).rom |
| Gauntlet II | gaunt2.zip | Gauntlet II.rom |
| Gauntlet II (2 Players, German) | gaunt22pg.zip, gaunt2.zip | Alternatives/Gauntlet II (2 Players, German).rom |
| Gauntlet II (2 Players, Rev 1) | gaunt22p1.zip, gaunt2.zip | Alternatives/Gauntlet II (2 Players, Rev 1).rom |
| Gauntlet II (2 Players, Rev 2) | gaunt22p.zip, gaunt2.zip | Alternatives/Gauntlet II (2 Players, Rev 2).rom |
| Gauntlet II (German) | gaunt2g.zip, gaunt2.zip | Alternatives/Gauntlet II (German).rom |
| Guts N' Glory | guts.zip | Guts N' Glory.rom |
| Indiana Jones And The Temple Of Doom | indytemp.zip, atarisy1.zip | Indiana Jones And The Temple Of Doom.rom |
| Indiana Jones And The Temple Of Doom (Cocktail) | indytempc.zip, indytemp.zip, atarisy1.zip | Alternatives/Indiana Jones And The Temple Of Doom (Cocktail).rom |
| Indiana Jones And The Temple Of Doom (German) | indytempd.zip, indytemp.zip, atarisy1.zip | Alternatives/Indiana Jones And The Temple Of Doom (German).rom |
| Indiana Jones And The Temple Of Doom (Set 2) | indytemp2.zip, indytemp.zip, atarisy1.zip | Alternatives/Indiana Jones And The Temple Of Doom (Set 2).rom |
| Indiana Jones And The Temple Of Doom (Set 3) | indytemp3.zip, indytemp.zip, atarisy1.zip | Alternatives/Indiana Jones And The Temple Of Doom (Set 3).rom |
| Indiana Jones And The Temple Of Doom (Set 4) | indytemp4.zip, indytemp.zip, atarisy1.zip | Alternatives/Indiana Jones And The Temple Of Doom (Set 4).rom |
| Klax | klax.zip | Klax.rom |
| Klax (Germany, Version 2) | klaxd2.zip, klax.zip | Alternatives/Klax (Germany, Version 2).rom |
| Klax (Japan, Version 3) | klaxj3.zip, klax.zip | Alternatives/Klax (Japan, Version 3).rom |
| Klax (Japan, Version 4) | klaxj4.zip, klax.zip | Alternatives/Klax (Japan, Version 4).rom |
| Klax (Prototype Set 1) | klaxp1.zip, klax.zip | Alternatives/Klax (Prototype Set 1).rom |
| Klax (Prototype Set 2) | klaxp2.zip, klax.zip | Alternatives/Klax (Prototype Set 2).rom |
| Klax (Version 4) | klax4.zip, klax.zip | Alternatives/Klax (Version 4).rom |
| Klax (Version 5) | klax5.zip, klax.zip | Alternatives/Klax (Version 5).rom |
| Marble Madness | marble.zip, atarisy1.zip | Marble Madness.rom |
| Marble Madness (Set 2) | marble2.zip, marble.zip, atarisy1.zip | Alternatives/Marble Madness (Set 2).rom |
| Marble Madness (Set 3) | marble3.zip, marble.zip, atarisy1.zip | Alternatives/Marble Madness (Set 3).rom |
| Marble Madness (Set 4) | marble4.zip, marble.zip, atarisy1.zip | Alternatives/Marble Madness (Set 4).rom |
| Marble Madness (Set 5 - LSI Cartridge) | marble5.zip, marble.zip, atarisy1.zip | Alternatives/Marble Madness (Set 5 - LSI Cartridge).rom |
| Peter Pack Rat | peterpak.zip, atarisy1.zip | Peter Pack Rat.rom |
| Road Blasters | roadblst.zip, atarisy1.zip | Alternatives/Road Blasters (Upright, Rev 2).rom |
| Road Blasters (Cockpit, German, Rev 1) | roadblstcg.zip, roadblst.zip, atarisy1.zip | Alternatives/Road Blasters (Cockpit, German, Rev 1).rom |
| Road Blasters (Cockpit, Rev 1) | roadblstc1.zip, roadblst.zip, atarisy1.zip | Alternatives/Road Blasters (Cockpit, Rev 1).rom |
| Road Blasters (Cockpit, Rev 2) | roadblstc.zip, roadblst.zip, atarisy1.zip | Alternatives/Road Blasters (Cockpit, Rev 2).rom |
| Road Blasters (Upright, German, Rev ) | roadblstgu.zip, roadblst.zip, atarisy1.zip | Alternatives/Road Blasters (Upright, German, Rev ).rom |
| Road Blasters (Upright, German, Rev 1) | roadblstg1.zip, roadblst.zip, atarisy1.zip | Alternatives/Road Blasters (Upright, German, Rev 1).rom |
| Road Blasters (Upright, German, Rev 2) | roadblstg2.zip, roadblst.zip, atarisy1.zip | Alternatives/Road Blasters (Upright, German, Rev 2).rom |
| Road Blasters (Upright, German, Rev 3) | roadblstg.zip, roadblst.zip, atarisy1.zip | Alternatives/Road Blasters (Upright, German, Rev 3).rom |
| Road Blasters (Upright, Rev 1) | roadblst1.zip, roadblst.zip, atarisy1.zip | Alternatives/Road Blasters (Upright, Rev 1).rom |
| Road Blasters (Upright, Rev 2) | roadblst2.zip, roadblst.zip, atarisy1.zip | Road Blasters.rom |
| Road Blasters (Upright, Rev 3) | roadblst3.zip, roadblst.zip, atarisy1.zip | Alternatives/Road Blasters (Upright, Rev 3).rom |
| Road Runner | roadrunn.zip, atarisy1.zip | Road Runner.rom |
| Road Runner (Rev 1) | roadrunn1.zip, roadrunn.zip, atarisy1.zip | Alternatives/Road Runner (Rev 1).rom |
| Road Runner (Rev 1+) | roadrunn2.zip, roadrunn.zip, atarisy1.zip | Alternatives/Road Runner (Rev 1+).rom |
| Skull & Crossbones | skullxbo.zip | Skull & Crossbones.rom |
| Skull & Crossbones (Rev 1) | skullxbo1.zip, skullxbo.zip | Alternatives/Skull & Crossbones (Rev 1).rom |
| Skull & Crossbones (Rev 2) | skullxbo2.zip, skullxbo.zip | Alternatives/Skull & Crossbones (Rev 2).rom |
| Skull & Crossbones (Rev 3) | skullxbo3.zip, skullxbo.zip | Alternatives/Skull & Crossbones (Rev 3).rom |
| Skull & Crossbones (Rev 4) | skullxbo4.zip, skullxbo.zip | Alternatives/Skull & Crossbones (Rev 4).rom |
| Vindicators | vindictr.zip | Vindicators.rom |
| Vindicators (Europe, Rev 3) | vindictre3.zip, vindictr.zip | Alternatives/Vindicators (Europe, Rev 3).rom |
| Vindicators (Europe, Rev 4) | vindictre4.zip, vindictr.zip | Alternatives/Vindicators (Europe, Rev 4).rom |
| Vindicators (Europe, Rev 5) | vindictre.zip, vindictr.zip | Alternatives/Vindicators (Europe, Rev 5).rom |
| Vindicators (German, Rev 1) | vindictrg.zip, vindictr.zip | Alternatives/Vindicators (German, Rev 1).rom |
| Vindicators (Rev 1) | vindictr1.zip, vindictr.zip | Alternatives/Vindicators (Rev 1).rom |
| Vindicators (Rev 2) | vindictr2.zip, vindictr.zip | Alternatives/Vindicators (Rev 2).rom |
| Vindicators (Rev 4) | vindictr4.zip, vindictr.zip | Alternatives/Vindicators (Rev 4).rom |
| Vindicators Part II | vindctr2.zip | Vindicators Part II.rom |
| Vindicators Part II (Rev 1) | vindctr2r1.zip, vindctr2.zip | Alternatives/Vindicators Part II (Rev 1).rom |
| Vindicators Part II (Rev 2) | vindctr2r2.zip, vindctr2.zip | Alternatives/Vindicators Part II (Rev 2).rom |
| Xybots | xybots.zip | Xybots.rom |
| Xybots (French, Rev 3) | xybotsf.zip, xybots.zip | Alternatives/Xybots (French, Rev 3).rom |
| Xybots (German, Rev 3) | xybotsg.zip, xybots.zip | Alternatives/Xybots (German, Rev 3).rom |
| Xybots (Rev 0) | xybots0.zip, xybots.zip | Alternatives/Xybots (Rev 0).rom |
| Xybots (Rev 1) | xybots1.zip, xybots.zip | Alternatives/Xybots (Rev 1).rom |

## Credits

- Atari 68K arcade core: **RodimusFVC**, released with permission.
- Game Bub framework: **Eli Lipsitz**. Video rotation: **Alan Steremberg**.
- Game Bub port and ROM Builder: BAZSET. See [NOTICE](NOTICE.txt).

**Support RodimusFVC:** [tip him on Ko-fi](https://ko-fi.com/rodimusfvc).

[Source](source/) - [Build instructions](BUILD.md) - [Patreon](https://www.patreon.com/c/bazset)
