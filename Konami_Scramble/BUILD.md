# Build

Vivado 2025.2 (free edition), part xc7a100tcsg324-1 (Game Bub rev4).

Run `source/vivado/BUILD_VIVADO.bat`; it writes `source/vivado/scramble-rev4.bit`.

`source/vivado/gen` is the generated framework. To regenerate: `mill root.runMain platform.handheld.HandheldTop ScrambleCore 4 --target-dir=vivado/gen`.

`source/rtl/gen` already has the changes Vivado needs; `setup.py` records how they were made.
