# Build

Target: Game Bub rev4 (xc7a100tcsg324-1).

## Requirements

- Windows 10/11
- Java JDK compatible with Mill 1.4.1
- Mill bootstrap (source/mill.bat is included)
- AMD/Xilinx Vivado 2025.2
- Python 3 for firmware hash stamping
- .NET Framework 4.x and the Windows compiler to rebuild the ROM Builder

## Regenerate Chisel RTL

From the repository root:

    cd source
    mill.bat root.runMain platform.handheld.HandheldTop CapcomZ80Core 4 --target-dir=vivado/gen

## Build the FPGA bitstream

Run source/vivado/BUILD_VIVADO.bat. The script runs the checked-in Vivado implementation flow, creates capcomz80-rev4-raw.bit, then applies the Game Bub firmware hash to produce capcomz80-rev4.bit.

## ROM Builder

The Windows ROM Builder is built from tools/Builder.cs and tools/manifest.json:

    powershell -ExecutionPolicy Bypass -File tools/build.ps1

The manifest contains MRA assembly recipes, expected lengths and SHA-256 hashes. It contains no ROM bytes and requires the user's own MAME ZIP archives.
