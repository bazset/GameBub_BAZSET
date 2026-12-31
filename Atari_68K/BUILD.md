# Build

Vivado 2025.2 (free edition), part xc7a100tcsg324-1 (Game Bub rev4).

Run `source/vivado/BUILD_VIVADO.bat`; it writes `source/vivado/atari68k-rev4.bit`. Then add the framework hash `;FwHash=412d0c65d125` to the .bit header (see Williams/source/stamp_fwhash.py).

`source/vivado/gen` is the generated framework. To regenerate: `mill root.runMain platform.handheld.HandheldTop Atari68kCore 4 --target-dir=vivado/gen`.

`source/rtl/gen` already has the changes Vivado needs; `setup.py` records how they were made.
