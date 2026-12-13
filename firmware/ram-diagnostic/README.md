# 32 KiB RAM diagnostic (SC708)

Original assembly and ROM from `6809E-CARD-TEST.zip`, dated 2026-11-29. This is the initial flat-memory diagnostic, not the later MMU diagnostic v1.0.

## Requirements and operation

- HD63C09E CPU board, modified SC708, 32 KiB RAM at `$0000-$7FFF`.
- W27C512 with A15 tied low; program the complete 65536-byte BIN file.
- 6850 ACIA at `$FE80/$FE81`, 7.3728 MHz ACIA clock, 115200 baud, 8N1, no flow control.
- Reset the system to start. **The test overwrites all 32 KiB of RAM.**
- The test uses no RAM stack or workspace and masks IRQ/FIRQ.

The six patterns are `$00`, `$FF`, `$55`, `$AA`, address low byte and address high byte. Each is written to the entire RAM and read back. Expected success output (recorded in the development report dated 2026-11-30):

```text
HD63C09E RAM TEST 0000-7FFF
00 ... OK
FF ... OK
55 ... OK
AA ... OK
ADDR LOW ... OK
ADDR HIGH ... OK
PASS: ALL 32768 BYTES
```

On mismatch the program reports the failing address. CPU entry `$E000` is stored at ROM offset `$6000`; reset vector `E0 00` is stored at `$7FFE`. Upper 32 KiB is filled with `$FF`. Check physical wiring before programming. Source addresses are CPU addresses, not physical ROM offsets.

Verify using `shasum -a 256 -c SHA256SUMS` (macOS) or `sha256sum -c SHA256SUMS` (Linux). The original source and binary are preserved unchanged; no new assembly or hardware test was performed during packaging.

See [SC708 modification](../../docs/SC708_6309E_TestMemory_Modification.md) and [test report](../../docs/TEST_REPORT.md). Confirm redistribution rights before publication.
