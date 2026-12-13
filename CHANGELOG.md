# Changelog / 開発履歴

All dates refer to development records, not necessarily PCB fabrication dates. Hardware revision, diagnostic firmware version and FUZIX port version are independent.

日付は開発記録に基づく。PCB Revision、診断ROM版、FUZIX移植版は独立して管理する。

## v1.0 — Hardware design release (2026-12-14)

- Alan Cox granted permission on 2026-12-13 for the modified hardware design to be released under CERN-OHL-P-2.0 with attribution.
- Hardware design, schematic and fabrication documentation prepared for publication.
- Experimental 4 MHz FUZIX operation with a 16 MHz oscillator: 2 MiB CF sequential read in 22.0 seconds (93.1 KiB/s).
- Internal history and SC708 modification notes remain private. FUZIX upstream contribution remains under consideration.
- Release label does not imply a new PCB revision or completion of all 4 MHz diagnostic tests.

## 2026-12-13 — GitHub preparation

- Organized KiCad project, custom footprints and four custom symbols; KiCad loading confirmed by the designer.
- Prepared BOM and assembly notes; RN2 confirmed as 4.7 kΩ.
- Added bilingual README, schematic PDF, SC708 modification notes and technical documentation.
- Photographed CPU card, modified memory card, initial setup and FUZIX setup.
- Prepared provisional licensing documentation; upstream hardware redistribution terms were subsequently clarified on 2026-12-13.
- Separate FUZIX and GAME09/GAME09C projects; no GAME09 ROM or implementation details in this hardware release.
- PCB revision, fabrication archive consistency, final ERC/DRC, firmware and evidence placement remain to be confirmed.

## 2026-12 — Banked-memory system validation

- Expanded from the modified SC708 to 512 KiB Flash and 512 KiB SRAM with four 16 KiB MMU windows.
- Validated 3 MHz E/Q operation with a 12 MHz oscillator.
- Added 16C2552 dual UART, 8-bit CF/IDE and TMS9918A VDP to the test system.
- Developed diagnostic ROM v0.1–v1.0: bank tests, all-RAM execution, SWI/RTI, CF, VRAM and shared IRQ tests. v1.0 operation subsequently confirmed by the designer.
- FUZIX 0.5 port achieved shell, filesystem and multitasking tests; port v0.5 added automatic CF boot and root selection. Separate v1.0-rc1 build verified byte-identical kernel and boot ROM against v0.5; new CF image hardware regression remains unconfirmed.

## 2026-11-30 — Initial hardware bring-up

- Built and tested the HD63C09E CPU card with 7.3728 MHz oscillator and 1.8432 MHz E/Q.
- Implemented DS1232 reset circuit and verified ROM execution, bus timing and 6850 serial echo at 115200 bps.
- Modified SC708 for fixed 32 KiB RAM and ROM mapping; corrected W27C512 image placement for grounded A15.
- Passed all six 32 KiB RAM diagnostic patterns.
- Ran GAME09 as an additional application-level test; its implementation is maintained separately.

## 2026-09-14 — Design study v1.1

- Evaluated an RC2014/RCBus 6809-family CPU module based on Alan Cox's original design.
- Considered E/non-E CPU support, replaceable oscillator, external E/Q generation and integrated reset.
- Planned monitor and FUZIX operation with separate memory, UART, IDE/CF and MC6840 modules.
- The implemented board targets HD63C09E; non-E support and MC6840 were design-stage plans, not validated features.
