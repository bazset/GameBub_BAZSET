# Build

Vivado 2025.2 (free edition), part xc7a100tcsg324-1 (Game Bub rev4).

1. Run `source/vivado/BUILD_VIVADO.bat`. It writes `source/vivado/williams-rev4.bit`.
2. Run `python source/stamp_fwhash.py source/vivado/williams-rev4.bit williams-rev4.bit`.

`source/vivado/gen` is the generated framework. To regenerate it: `./mill root.runMain platform.handheld.HandheldTop WilliamsCore 4 --target-dir=vivado/gen`.

`source/rtl/gen/18_m6809sv_core.sv` carries a correction for a Vivado synthesis problem (stack pulls through U); see `source/bazframe_gamebub/README.md`.
