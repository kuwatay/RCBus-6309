# Initial CPU board bring-up tests

These four standalone ROMs target the HD63C09E with the modified SC708 memory board (32 KiB RAM, W27C512 with A15 tied low) and, for I/O tests, a 6850 ACIA at `$FE80/$FE81`. They are not intended for the later banked-memory FUZIX configuration.

## Tests

| ROM (prefix `W27C512_A15Low_`) | Expected behavior |
|---|---|
| `BRA_Test.bin` | Repeated reads of the branch loop at CPU `$E000`; no intentional RAM writes. |
| `RAM55AA_Test.bin` | Alternating `$55` and `$AA` writes to `$0000`; destroys that byte. |
| `FE80_ReadLoop.bin` | Repeated reads of ACIA status at `$FE80`; observe `/IORQ`, `/RD` and chip select. |
| `6850_Echo_115200.bin` | Polled serial echo, 115200 baud, 8N1, no flow control, ACIA clock 7.3728 MHz. |

## ROM layout

All images are 65536 bytes. CPU `$E000` maps to physical ROM `$6000`; CPU reset vector `$FFFE/$FFFF` maps to physical `$7FFE/$7FFF` and contains `E0 00`. The upper 32 KiB is filled with `$FF`. The original archive contained earlier images with the code at physical `$E000` and vector at `$FFFE`; those are unsuitable for the A15-low setup. The supplied images are the original corrected binaries preserved in `6809E-CARD-TEST.zip` (2026-11-29). All four match the previously reconstructed images byte for byte.

Verify with `shasum -a 256 -c SHA256SUMS` (macOS) or `sha256sum -c SHA256SUMS` (Linux). Confirm the actual ROM wiring before programming. The archived files have been checked structurally, not retested on hardware in this packaging step.

## Sources

The echo and read-loop assembly files are preserved from the archive. BRA and RAM55AA assembly files are reconstructed from the original binary and test notes. All source addresses are CPU addresses; when generating a full 64 KiB image from assembly, apply the physical mapping above. No assembler rebuild was performed for this package.

See [SC708 modification notes](../../docs/SC708_6309E_TestMemory_Modification.md) and [hardware test report](../../docs/TEST_REPORT.md).

See [32 KiB RAM diagnostic](../ram-diagnostic/README.md) for the separate six-pattern test. The later MMU diagnostic is not included in this package. Original ROM images, third-party PDFs and raw measurement captures remain in the private development archive. Confirm redistribution rights before publishing.
