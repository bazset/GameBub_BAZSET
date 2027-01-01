# Repository rules

1. NO GAME ROMS. Never commit or upload arcade ROMs, converted .rom files, ROM-bearing test packs or memory dumps, here or in releases or Pages. Test packs stay on the owner's PC.
2. Each core lives in its own folder, named as in OpenFPGA_BAZSET.
3. The release ZIP holds only cores/<author.core>/. The ROM Builder sits beside it.
4. Release only the exact bitstream the owner tested.
5. Ship the complete source of each build (the framework is CERN-OHL-S) and keep all upstream notices.
6. A core using RodimusFVC's work links https://ko-fi.com/rodimusfvc.
7. Follow RELEASE_PROCESS.md for every new or updated GameBub core. Publish stable GitHub Releases with all current `*_GameBub.zip` assets; the Core Directory scans release assets, not ZIPs committed only to the repository tree.
8. Register `bazset/GameBub_BAZSET` once in `gamebub/core-directory/repos.toml` with the `^.*_GameBub\.zip$` asset filter. Keep the directory entry up to date and verify its dry-run and GemOSUpdater discovery after each release.
9. Every new build task and release checklist must include the Core Directory/GemOSUpdater distribution step. Never omit unchanged core ZIPs from a newer collection release, or those cores may drop out of the directory listing.
10. Keep the detailed procedure and release gate checklist in `RELEASE_PROCESS.md`; update that guide whenever the Core Directory submission or packaging rules change.
