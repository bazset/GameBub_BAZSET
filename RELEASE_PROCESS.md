# BAZSET GameBub Core Release Process

This is the standard release procedure for every new or updated BAZSET GameBub core. Follow it for all future builds; do not treat Core Directory submission as a one-time task that is forgotten after the first submission.

## Distribution targets

- BAZSET source and per-core documentation: https://github.com/bazset/GameBub_BAZSET
- Official Game Bub Core Directory: https://github.com/gamebub/core-directory
- Public core catalogue: https://cores.gamebub.net/
- GemOSUpdater discovers cores from the official Core Directory. Do not submit a core by modifying GemOSUpdater itself.

## A. Prepare the core package

For each core, before publishing:

1. Test the exact Game Bub bitstream on hardware. Release that exact tested bitstream, not a later untested rebuild.
2. Keep the core metadata in `<CoreFolder>/metadata/core.json`. Confirm:
   - `metadata.id` uses `bazset.CoreName` and matches the core folder name inside the ZIP.
   - `metadata.name`, `metadata.author`, and `metadata.version` are present.
   - `min_firmware` is at the top level and is a valid version string.
   - `bitstreams[].target` is correct and `bitstreams[].filename` exactly matches the bitstream filename in the ZIP.
   - Keep optional description/URL/release date valid and within Game Bub Core Directory limits.
3. Build the public core ZIP with exactly the installable core folder, normally:
   `cores/<author.core>/core.json`, `files.json`, `settings.json`, and the bitstream plus any genuinely required runtime data.
4. Confirm the ZIP is no larger than 64 MiB and passes an archive integrity test.
5. Confirm that every bitstream path referenced in `core.json` exists in the ZIP.
6. Audit the public ZIP, source folders, release assets and GitHub Pages: NO game ROMs, converted `.rom` files, MAME archives, CHDs, memory dumps or ROM-bearing private test packs.
7. Include the complete build source, framework files, upstream notices/licenses, build instructions, ROM Builder source/EXE and a release receipt with hashes. ROM Builders must build from users' own MAME archives; never embed copyrighted game data.
8. Use a stable core ZIP asset filename ending in `_GameBub.zip` (for example `CapcomZ80_GameBub.zip`). Keep this naming convention so the Core Directory asset filter catches it.
9. Update that core's `RELEASE_RECEIPT.json` with the core version, target, ZIP SHA-256, bitstream SHA-256, ROM-free status, builder hash and test/verification status.

## B. First-time BAZSET Core Directory registration

BAZSET's repository is registered once, not once per core.

1. Fork `gamebub/core-directory` under the BAZSET GitHub account.
2. In the fork, edit `repos.toml` and add this entry in alphabetical order:

```toml
[[repos]]
repo = "bazset/GameBub_BAZSET"
assets = [
  '^.*_GameBub\.zip$',
]
```

3. Do not add multiple entries for individual BAZSET cores. One repository entry discovers every valid core ZIP in the latest stable release.
4. Run the directory checks before opening the PR:

```bash
python3 scripts/sync.py --check-repos
python3 scripts/sync.py --dry-run --strict --only bazset/GameBub_BAZSET
```

5. Confirm the dry run discovers every expected core and reports no metadata, ZIP layout, bitstream or download errors.
6. Open a pull request from the fork to `gamebub/core-directory:main`. Include the dry-run result and the list of BAZSET core IDs in the PR description.
7. After the PR is merged, allow the directory's scheduled sync (normally every 30 minutes) to index the new repository. Check https://cores.gamebub.net/ and test discovery in GemOSUpdater.

## C. Every new or updated BAZSET core release

The Core Directory scans GitHub Release ZIP assets, not ZIP files committed in the repository tree. A committed ZIP or a GitHub Pages download link alone is not enough.

1. Create a **published stable GitHub Release** in `bazset/GameBub_BAZSET`. Do not mark it Draft or Pre-release.
2. Attach the current clean `*_GameBub.zip` for **every released core in the repository**, not only the core that changed. The Core Directory selects the latest stable release containing valid cores; older releases are not combined into the current listing. Omitting an unchanged core's ZIP from the newest release can make that core disappear from the directory.
3. Also attach the matching ROM Builder EXEs if useful for convenient user downloads. The directory indexes ZIP assets only; it ignores EXEs.
4. The release ZIP asset names must end in `_GameBub.zip`, matching the `repos.toml` filter.
5. Keep each core's `metadata.version` synchronized with the release being shipped for that core. The overall GitHub Release tag can be a BAZSET collection release identifier; the per-core versions remain in each core's metadata.
6. After publishing, run the Core Directory dry-run against the repository (or ask the directory maintainer to check the PR/run) and confirm the expected core IDs are discovered.
7. After the scheduled Core Directory sync, verify the public listing and GemOSUpdater visibility. Record the release URL, tag, asset names, hashes and verification result.

## D. Release gate checklist

- [ ] Exact release bitstream tested on a Game Bub.
- [ ] `core.json` ID, version, min firmware and bitstream filename validated.
- [ ] ZIP contains the expected `cores/<author.core>/` folder and all referenced files.
- [ ] ZIP integrity check passes and size is under 64 MiB.
- [ ] No ROMs, MAME archives, CHDs, memory dumps or ROM-bearing test packs in public files.
- [ ] Complete build source, notices/licenses, build guide and ROM Builder provided.
- [ ] ROM Builder tested using the owner's/local MAME archives and output hashes checked.
- [ ] Release receipt updated with hashes and test evidence.
- [ ] Repository tree and Pages catalogue updated.
- [ ] New/updated stable GitHub Release is published (not draft or prerelease).
- [ ] All current released `*_GameBub.zip` packages are attached to that release.
- [ ] Core Directory dry-run discovers every expected BAZSET core.
- [ ] Public Core Directory and GemOSUpdater listing verified after sync.

## Core Directory validation rules to remember

- The Core Directory ignores draft and prerelease GitHub Releases.
- It scans ZIP assets attached to GitHub Releases; repository-tree ZIPs are not enough.
- It accepts a single-core layout of `<CoreID>/core.json` or the multi-core layout `cores/<CoreID>/core.json`. BAZSET uses `cores/<CoreID>/core.json`.
- `metadata.id` must exactly match `<CoreID>`; required metadata includes name, author and version, and `min_firmware` is a top-level field.
- Referenced `.bit` files must be present in the same core folder in the ZIP.
- ZIP assets are limited to 64 MiB.
- The Core Directory's repo allowlist is alphabetically formatted and validated by CI.

Last reviewed: 2027-01-01.
