# BAZFRAME Game Bub adapter (Joust runs on a Game Bub rev4, 2026-12-31)
Shared by Game Bub cores; copy these into the core project's `rtl/` (setup.py does it).
- bf_gb_clocks.sv    50 MHz -> system / display / SPI
- bf_gb_host.sv      framework commands and ROM download as bytes
- bf_gb_sram_rom.sv  program ROM in the 512 KiB SRAM
- bf_gb_video.sv     pixel strobe and centring
- dpram_dc.sv        Xilinx replacement for the MiSTer block RAM wrapper
Target: Game Bub rev4, framework 1.1 (https://docs.gamebub.net/developing-cores/overview/).
Framework changes (the rotation patch) must be published with the source (CERN-OHL-S). Full guide: docs/GAMEBUB_PORTING.md
- vivado_fixes/      corrected copies of sources Vivado 2025.2 builds wrongly (m6809sv_core.sv)

Rule: before any hardware test, check each CPU's Vivado netlist against its source (method: WILLIAMS_GAMEBUB/diag/cpueq).
Avoid mixing whole-word and part-word writes to one register in a clocked block: Vivado can drop the whole-word write.

## Menu settings and rotation
- A core's in-game menu comes from settings.json next to core.json (max 16: list, checkbox, action). bf_gb_host passes writes at 0x1000_00xx out on reg_we/reg_a/reg_d.
- Vertical games need patches/framework-video-rotation.patch (from alanswx/framework, CERN-OHL-S) applied to framework/.
