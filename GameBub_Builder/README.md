# BAZSET Game Bub Builder

Windows desktop utility for installing Game Bub cores and assembling/transferring ROM images from the user's own MAME archives.

## Packages

The ZIP packages are stored as numbered base64 text parts. To reconstruct a ZIP in PowerShell, run this from the `GameBub_Builder` folder, using the matching prefix:

```powershell
$prefix = "BAZSET_GameBub_Builder_Windows_v0.8.6_TEST.zip.b64"
$parts = Get-ChildItem "$prefix.part*" | Sort-Object Name
$b64 = [string]::Concat(($parts | ForEach-Object { [IO.File]::ReadAllText($_.FullName) }))
[IO.File]::WriteAllBytes("BAZSET_GameBub_Builder_Windows_v0.8.6_TEST.zip", [Convert]::FromBase64String($b64))
```

For the source package, use prefix `BAZSET_GameBub_Builder_Source_v0.8.6.zip.b64` and change the output filename accordingly.

- Source package: 8 parts, `BAZSET_GameBub_Builder_Source_v0.8.6.zip.b64.part01` through `part08`.
- Windows test build: 7 parts, `BAZSET_GameBub_Builder_Windows_v0.8.6_TEST.zip.b64.part01` through `part07`.

Extract the Windows ZIP and run `Start_Builder.bat` or `BAZSET_GameBub_Builder.exe`.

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