# Verification

- Target: Game Bub rev4.
- Exact release binary: T13 bitstream copied from the owner's private hardware-tested test pack.
- Owner hardware result: T13 vertical-display test pack confirmed working.
- Vivado 2025.2 post-route timing: WNS +0.191 ns, WHS +0.033 ns; setup/hold failing endpoints 0.
- ROM Builder: all 19 primary outputs verified against private known-good ROM hashes using the owner's own MAME ZIP archives. Neither the ROMs nor archives are included here.

The public core ZIP contains only cores/bazset.CapcomZ80/.
