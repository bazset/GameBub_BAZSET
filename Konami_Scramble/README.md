<div align="center">

**[GAME BUB COLLECTION](https://bazset.github.io/GameBub_BAZSET/)**

<img src="artwork/marquee-color.jpg" alt="Konami Scramble marquee" width="800">

# Konami Scramble Multicore - Game Bub

[Download core](https://github.com/bazset/GameBub_BAZSET/raw/refs/heads/main/Konami_Scramble/KonamiScramble_GameBub.zip) - [Windows ROM Builder](https://github.com/bazset/GameBub_BAZSET/raw/refs/heads/main/Konami_Scramble/BAZSET_KonamiScramble_GameBub_ROM_Builder.exe)

</div>

22 games from Konami's Scramble hardware family in one core.

## Installation

1. **You need.** A Game Bub rev4 with firmware 1.1 or newer and a FAT32 microSD card (MBR).
2. **Copy the core.** Extract the core ZIP to the root of the card.
3. **Build your ROMs.** Run the ROM Builder on Windows with your own MAME ZIPs and choose the card. Files go to roms/scramble/.
4. **Play.** Choose Cores, then Konami Scramble Multicore, and pick a .rom file. Press Home for settings.

No game ROMs are included.

## Controls

D-pad moves (and turns the dial). A / B / X / Y are buttons 1 to 4. Select is coin, Start is 1P, R is 2P start. Home opens reset, rotation, volume and button settings.

## Screenshots

<table>
<tr><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/superbona.png" alt="Agent Super Bond (Super Cobra conversion, not encrypted) arcade screenshot" width="220"><br><b>Agent Super Bond (Super Cobra conversion, not encrypted)</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/amidars.png" alt="Amidar (Scramble) arcade screenshot" width="220"><br><b>Amidar (Scramble)</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/anteater.png" alt="Anteater arcade screenshot" width="220"><br><b>Anteater</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/armorcar.png" alt="Armored Car arcade screenshot" width="220"><br><b>Armored Car</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/atlantis2.png" alt="Battle of Atlantis arcade screenshot" width="220"><br><b>Battle of Atlantis</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/calipso.png" alt="Calipso arcade screenshot" width="220"><br><b>Calipso</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/cavelon.png" alt="Cavelon arcade screenshot" width="220"><br><b>Cavelon</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/darkplnt.png" alt="Dark Planet arcade screenshot" width="220"><br><b>Dark Planet</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/frogger.png" alt="Frogger (Konami Bugfixed) arcade screenshot" width="220"><br><b>Frogger (Konami Bugfixed)</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/losttomb.png" alt="Lost Tomb arcade screenshot" width="220"><br><b>Lost Tomb</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/mars.png" alt="Mars arcade screenshot" width="220"><br><b>Mars</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/mimonscr.png" alt="Mighty Monkey (Scramble Hardware) [bl] arcade screenshot" width="220"><br><b>Mighty Monkey (Scramble Hardware) [bl]</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/minefld.png" alt="Minefield arcade screenshot" width="220"><br><b>Minefield</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/moonwar.png" alt="Moon War arcade screenshot" width="220"><br><b>Moon War</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/rescue.png" alt="Rescue arcade screenshot" width="220"><br><b>Rescue</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/scramble.png" alt="Scramble (Stern, Set 1) arcade screenshot" width="220"><br><b>Scramble (Stern, Set 1)</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/spdcoin.png" alt="Speed Coin arcade screenshot" width="220"><br><b>Speed Coin</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/stratgyx.png" alt="Strategy X arcade screenshot" width="220"><br><b>Strategy X</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/scobra.png" alt="Super Cobra arcade screenshot" width="220"><br><b>Super Cobra</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/tazmania.png" alt="Tazz-Mania (Set 1) arcade screenshot" width="220"><br><b>Tazz-Mania (Set 1)</b></td><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/theend.png" alt="The End arcade screenshot" width="220"><br><b>The End</b></td></tr>
<tr><td align="center" width="33%"><img src="../docs/assets/references/konami_scramble/mame/turtles.png" alt="Turtles arcade screenshot" width="220"><br><b>Turtles</b></td></tr>
</table>

*Historical MAME arcade images, not Game Bub captures. Source: [Spludlow Data Web](https://data.spludlow.co.uk/).*

## Testing and known limits

Built for Game Bub rev4. Owner-tested; not every game individually verified. Dial games use the D-pad. High scores are not saved and there is no DIP switch menu. Player 2 and dock play are not verified.

## Supported games

Split sets also need their parent archive.

| Game | MAME archives | Output |
|---|---|---|
| Agent Super Bond (Super Cobra conversion, not encrypted) | superbon.zip, superbona.zip | Agent Super Bond (Super Cobra conversion, not encrypted).rom |
| Amidar (Scramble) | amidar.zip, amidars.zip | Amidar (Scramble).rom |
| Anteater | anteater.zip | Anteater.rom |
| Armored Car | armorcar.zip | Armored Car.rom |
| Battle of Atlantis | atlantis.zip, atlantis2.zip | Battle of Atlantis.rom |
| Calipso | calipso.zip | Calipso.rom |
| Cavelon | cavelon.zip | Cavelon.rom |
| Dark Planet | darkplnt.zip | Dark Planet.rom |
| Frogger (Konami Bugfixed) | frogger.zip, froggers2.zip | Frogger (Konami Bugfixed).rom |
| Lost Tomb | losttomb.zip | Lost Tomb.rom |
| Mars | mars.zip | Mars.rom |
| Mighty Monkey (Scramble Hardware) [bl] | mimonkey.zip | Mighty Monkey (Scramble Hardware) [bl].rom |
| Minefield | minefld.zip | Minefield.rom |
| Moon War | moonwar.zip | Moon War.rom |
| Rescue | rescue.zip | Rescue.rom |
| Scramble (Stern, Set 1) | scramble.zip, scrambles.zip | Scramble (Stern, Set 1).rom |
| Speed Coin | spdcoin.zip | Speed Coin.rom |
| Strategy X | stratgyx.zip | Strategy X.rom |
| Super Cobra | scobra.zip | Super Cobra.rom |
| Tazz-Mania (Set 1) | tazmania.zip | Tazz-Mania (Set 1).rom |
| The End | theend.zip | The End.rom |
| Turtles | turtles.zip | Turtles.rom |

## Credits

- Scramble hardware model: **MikeJ**. MiSTer port: **Sorgelig** ([Arcade-Scramble_MiSTer](https://github.com/MiSTer-devel/Arcade-Scramble_MiSTer)).
- Game Bub framework: **Eli Lipsitz**. Video rotation: **Alan Steremberg**.
- Game Bub port and ROM Builder: BAZSET. See [NOTICE](NOTICE.txt).

[Source](source/) - [Build instructions](BUILD.md) - [Patreon](https://www.patreon.com/c/bazset)
