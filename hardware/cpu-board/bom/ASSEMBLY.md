# Assembly notes / 実装上の注意

## Before ordering / 購入前の確認

- RN2: schematic value is 4.7K ohm. PCB pin 1 is VCC, pins 2–7 are pull-up connections, pins 8–9 are unconnected. Confirm the actual resistance and use a commoned SIP-9 network. / 抵抗値は実機または設計者に確認すること。
- X1: fit only one oscillator, 7.3728 MHz (E/Q 1.8432 MHz) or 12 MHz (E/Q 3 MHz). Verify voltage, pinout and orientation against the actual footprint and oscillator datasheet. / 同時実装禁止。
- R9/R10: 0 Ω nominal; 22–47 Ω is an optional alternative indicated in the schematic, not a confirmed fitted value. / 実装値は要確認。
- JP4 (internal clock) and JP5 (external clock): do not close both; avoid driving two clock sources together. / 排他的に設定する。
- JP1: E output; JP2: R/W output; JP3: reset enable. Check compatibility with the backplane and other modules before closing jumpers.
- C1–C7: 100 nF, 2.50 mm lead pitch; voltage rating and tolerance are not specified.

## Optional accessories / 回路図外の付属部品

| Item | Suggested quantity | Notes |
|---|---:|---|
| DIP-40 socket | 1 | U1, 15.24 mm |
| DIP-14 socket | 2 | U3, U5, 7.62 mm |
| DIP-20 socket | 1 | U4, 7.62 mm |
| DIP-8 socket | 1 | U6, 7.62 mm |
| Oscillator socket | 1 set | Match selected oscillator and combined footprint |
| 2.54 mm jumper shunt | Up to 4 | JP1–JP3 and either JP4 or JP5 |
| M3 mounting hardware | As needed | One unnumbered 3.2 mm PCB mounting hole |

Sockets are optional recommendations, not separate schematic components. No manufacturer-specific ordering numbers, tolerances or actual installed component values beyond those in the design have been verified. This document does not certify ERC/DRC, electrical safety or hardware compatibility.
