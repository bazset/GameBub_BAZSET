# BAZSET Game Bub Builder

Windows desktop utility for installing Game Bub cores and assembling/transferring ROM images from the user's own MAME archives.

## Packages
This repository stores the ZIP packages as base64 text parts because the connected GitHub file writer accepts UTF-8 files. To reconstruct either ZIP, concatenate its numbered `.b64.partNN` files in ascending order into one base64 text file, then decode that file to a ZIP (PowerShell: `[IO.File]::WriteAllBytes('package.zip',[Convert]::FromBase64String((Get-Content package.b64 -Raw)))`).

- Source: `BAZSET_GameBub_Builder_Source_v0.8.6.zip.b64.partNN`
- Windows test build: `BAZSET_GameBub_Builder_Windows_v0.8.6_TEST.zip.b64.partNN`

## Highlights
- Community core discovery and BAZSET core package support.
- Category selection and one-click core + ROM workflows.
- MRA-based ROM assembly and BAZSET manifest processing.
- PC-side staging/cache, checksums, retry-safe copies and durable SD flush.
- Physical microSD identity confirmation and whole-transfer free-space preflight.
- Existing matching files are verified and left untouched; conflicting files require explicit replacement.
- Progress bars, animated activity indicators, live activity log and diagnostics.

## Validation and limitations
The v0.8.6 test build passed 24/24 automated regression tests. Catalog audits validated 654 ROM variants across 17 systems, including 445 BAZSET manifest variants.

Physical Game Bub microSD acceptance testing is still outstanding, as is a full build test against the user's own MAME ROM collection. The SD tests were automated/simulated; they do not replace hardware validation.

No ROM collection or SD-card backup is included.