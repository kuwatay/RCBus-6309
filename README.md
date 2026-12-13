# RCBus-6309

[日本語版](README-jp.md)

An HD63C09E CPU card for the 40-pin RC2014/RCBus backplane, designed to build a modular 6809-family computer using existing RCBus peripheral cards.

The design is based on the **6809 CPU Card for RC2014 by EtchedPixels (Alan Cox)**. This project extends the design with external E/Q clock generation for the E-series processor, a replaceable oscillator, and reset circuitry. The CPU card was first brought up at 1.8432 MHz with a simple memory and serial configuration, and later tested at 3 MHz with banked memory and FUZIX. Experimental 4 MHz operation with a 16 MHz oscillator has also been demonstrated, including a successful 2 MiB CompactFlash read test.


> **Hardware release v1.0:** Alan Cox granted permission on December 13, 2026 to publish the modified CPU card design under CERN-OHL-P-2.0. The release includes hardware design files, diagnostic firmware, photographs and technical documentation.

Companion project: [RCBus-6309-FUZIX](https://github.com/kuwatay/RCBus-6309-FUZIX)

<p align="center">
  <img src="images/RCBus-6309E.jpg" width="48%" alt="HD63C09E CPU card">
  <img src="images/RCBus-6309E2.jpg" width="48%" alt="HD63C09E CPU card">
</p>
<p align="center"><em>HD63C09E CPU card</em></p>

## Features

- Hitachi HD63C09E processor, operating in 6809-compatible mode at 3 MHz (standard configuration).
- **Experimental 4 MHz operation:** FUZIX boots and runs with a 16 MHz oscillator; sequential CF read throughput of approximately 93.1 KiB/s was observed.
- 40-pin RC2014/RCBus interface and 16-bit address / 8-bit data bus.
- Memory-mapped I/O window at `$FE00–$FEFF`, translating to RCBus I/O ports `$00–$FF`.
- Bus control signal generation from E and R/W.
- External E/Q clock generation using 74HCT74 logic; tested with 12 MHz and 16 MHz oscillators (the latter for experimental overclocking).
- Replaceable oscillator with a combined DIP-8/DIP-14 footprint (fit only one oscillator).
- Power-on and manual reset circuitry using a DS1232N reset supervisor in the current design.
- Interrupt interface for RCBus peripherals.
- Editable KiCad schematic and PCB design, with project-local custom libraries.
- Dedicated diagnostic firmware for hardware bring-up and testing.

## System architecture

The CPU card is intentionally separate from memory and peripheral functions. The following is the tested system configuration, not a list of components fitted on the CPU card itself.

```text
RC2014 / RCBus backplane
├── RCBus-6309 CPU card (HD63C09E, 3 MHz)
├── 512 KiB Flash / 512 KiB SRAM card
│   └── 74HCT670-based MMU, four 16 KiB windows
├── 16C2552 dual UART card
├── IDE / CompactFlash interface (8-bit mode)
└── TMS9918A VDP card
    └── Vertical blank interrupt used as the FUZIX system timer
```

| Component | Tested configuration |
| --- | --- |
| CPU | HD63C09E, 6809-compatible mode |
| Oscillator / E and Q | 12 MHz / 3 MHz (standard); 16 MHz / 4 MHz (experimental) |
| Supply | +5 V |
| Flash ROM | 512 KiB, SST39SF040 |
| SRAM | 512 KiB |
| MMU | 74HCT670, four 16 KiB CPU address windows |
| Serial console | 16C2552, channel A, 115200 baud, 8N1 |
| Storage | CompactFlash, 8-bit IDE |
| Video / system timer | TMS9918A VDP, VBlank interrupts divided to approximately 10 Hz for FUZIX |

Other RCBus modules are not part of the CPU card design. The original design study also considered non-E CPUs and an MC6840 timer. These should not be interpreted as verified configurations of the current PCB. The tested FUZIX system does not require an MC6840.


<p align="center">
  <img src="images/FUZIXSetup01.jpg" width="48%" alt="FUZIX hardware configuration">
  <img src="images/FUZIXSetup02.jpg" width="48%" alt="FUZIX hardware configuration">
</p>
<p align="center"><em>FUZIX hardware configuration</em></p>

## Memory and I/O

The CPU card decodes the upper eight address bits to select the `$FE00–$FEFF` I/O window. The remaining address space is used for memory. In the tested system, the separate memory card maps four 16 KiB windows:

| CPU address window | MMU register |
| --- | --- |
| `$0000–$3FFF` | `$FE78` |
| `$4000–$7FFF` | `$FE79` |
| `$8000–$BFFF` | `$FE7A` |
| `$C000–$FFFF` | `$FE7B` |

Flash pages are `$00–$1F` and SRAM pages are `$20–$3F`. Writing `1` to `$FE7C` enables paging in the tested memory configuration. The I/O window remains reserved even when paging is enabled. At reset, Flash bank 0 is mirrored; the reset vector is stored at physical Flash offsets `$3FFE–$3FFF`.

| Peripheral | CPU MMIO address |
| --- | --- |
| IDE / CF registers | `$FE10–$FE17` |
| MMU page registers | `$FE78–$FE7B` |
| MMU enable | `$FE7C` |
| TMS9918A data / control-status | `$FE98–$FE99` |
| UART channel A | `$FEC0–$FEC7` |
| UART channel B | `$FEC8–$FECF` |

These addresses describe the tested system; peripheral card settings must match them.

## Hardware design and fabrication

The KiCad project is in `hardware/cpu-board/`. See the [schematic PDF](docs/schematics/rcbus-6309e-schematic.pdf), [BOM](hardware/cpu-board/bom/BOM.md), [assembly notes](hardware/cpu-board/bom/ASSEMBLY.md) and [fabrication archive](hardware/cpu-board/fabrication/gerber.zip). Before ordering a board, verify the PCB revision, KiCad version, ERC/DRC and Gerber/drill consistency. Standard operation is 3 MHz; 4 MHz is experimental, beyond the rated CPU speed.

## Hardware validation

### Stage 1 — CPU bring-up (November 2026)

The initial test system used the HD63C09E, a 7.3728 MHz oscillator (E/Q at 1.8432 MHz), a modified SC708 as a memory card, and a separate 6850 ACIA at `$FE80` (control/status) and `$FE81` (data), running at 115200 baud, 8N1, polling, without flow control. The SC708 was used without its Z80 CPU. Its modified memory decoding provided 32 KiB RAM at `$0000–$7FFF` and ROM at `$8000–$FDFF` and `$FF00–$FFFF`.


<p align="center">
  <img src="images/MinimumSetup.jpg" width="75%" alt="Initial hardware test setup">
</p>
<p align="center"><em>Initial hardware test setup</em></p>

| Test | Result |
| --- | --- |
| E/Q clock generation | Frequency and 90° phase relationship verified; Q leads E |
| Reset and ROM execution | BRA loop executed after correcting ROM placement |
| RAM write timing | Alternating `$55`/`$AA` writes; observed timing consistent with the expected 7/10 CPU cycles (3.798/5.425 µs) |
| I/O decoding | Repeated reads at `$FE80` used to check I/O and ACIA selection |
| 6850 ACIA echo | Passed at 115200 baud, 8N1 |
| Full 32 KiB RAM diagnostic | Passed all six patterns on November 30, 2026 |
| Application-level test | GAME09 interpreter ran successfully |

Measurements were made using an oscilloscope, Digilent Digital Discovery with WaveForms, and a ZEROPLUS Logic Cube LAP-C(16032). Signals examined included RESET, E, Q, address lines, R/W, `/RD`, `/WR`, `/MREQ`, `/IORQ`, ROM select and ACIA chip select.

The detailed SC708 modification notes remain private pending separate third-party material review. The original Flash-based proposal and the actual W27C512 installation with A15 held low use different ROM offsets.


<p align="center">
  <img src="images/SC708ModMemory.jpg" width="48%" alt="Modified SC708 test memory card">
  <img src="images/SC708ModMemory2.jpg" width="48%" alt="Modified SC708 test memory card">
</p>
<p align="center"><em>Modified SC708 test memory card</em></p>

The initial ROM execution failure was traced to the W27C512 A15 pin being held low in the modified SC708 configuration. The CPU reset vector at `$FFFE–$FFFF` had to be stored at ROM offsets `$7FFE–$7FFF`, not `$FFFE–$FFFF`. Correcting the image placement resolved the problem without changing the CPU card's basic circuitry. This mapping applies only to the initial test memory card, not the later MMU configuration.

The 32 KiB diagnostic runs without using a RAM-based stack or workspace during testing. Each of six patterns is written to the entire RAM region and then read back for comparison. The recorded output was:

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

A total of 196,608 byte writes and the same number of read-back comparisons succeeded. A brief RESET transition observed during early measurements remains unexplained in the November report; stable execution after reset was confirmed.

### Stage 2 — Banked-memory system and diagnostic ROM v1.0

The diagnostic ROM v1.0 was developed to verify the hardware before the FUZIX port. Real-hardware testing included:

- Serial console communication and interrupt operation.
- Banked RAM access and execution from an all-RAM mapping.
- CompactFlash sector access.
- TMS9918A VBlank interrupt operation and coexistence with UART interrupts.
- SWI/RTI operation.

The diagnostic firmware source and built ROM images are included under `firmware/diagnostic/`.

### Test documentation and reproducibility

| Location | Contents |
| --- | --- |
| [firmware/tests/](firmware/tests/README.md) | Initial bring-up sources and ROMs |
| [firmware/ram-diagnostic/](firmware/ram-diagnostic/README.md) | 32 KiB RAM diagnostic |
| [firmware/diagnostic/](firmware/diagnostic/README.md) | Diagnostic ROM v1.0, 16 KiB and 512 KiB images, build tools |
| [tests/measurements/](tests/measurements/README.md) | Logic analyzer captures (large raw CSV excluded) |
| [docs/TEST_REPORT.md](docs/TEST_REPORT.md) | Hardware validation report |

Use the ROM image appropriate to the memory and serial configuration. The initial 64 KiB W27C512 images and the later banked Flash images are not interchangeable. RAM diagnostics overwrite RAM; back up any required contents before running them. Retain the original November development report privately or prepare a hardware-only edition before publication, since it also contains detailed GAME09 material.

## Software projects

### FUZIX

FUZIX 0.5 was successfully brought up using the upstream `rcbus-6809` platform as the basis. The port uses the TMS9918A VBlank interrupt instead of the originally planned MC6840 timer. Automatic CF boot, root filesystem mounting, login, shell commands, filesystem operations and basic multitasking were tested on real hardware.

The separate [RCBus-6309-FUZIX](https://github.com/kuwatay/RCBus-6309-FUZIX) project provides the porting patches, boot ROM and Docker-based cross-build environment. Its v1.0-rc1 build reproduced the previously tested kernel and boot ROM byte-for-byte; the newly generated complete CF image has not yet been confirmed by a separate hardware regression test.


<p align="center">
  <img src="images/FUZIX_screen.png" width="75%" alt="FUZIX 0.5 serial console on real hardware (December 12, 2026)">
</p>
<p align="center"><em>FUZIX 0.5 serial console on real hardware (December 12, 2026)</em></p>

The screenshot confirms `uname -a` reports `Fuzix 0.5 rcbus-6309`, 464 KiB of the 512 KiB RAM is available to processes, `/dev/hda1` is mounted as the root filesystem, and `df`, `free`, `date`, `who`, `uptime`, and `ps` work. No SD card is detected; date and time are entered manually at startup. The screenshot alone does not identify the exact CF image build.

### Experimental 4 MHz operation (December 13, 2026)

Replacing the 12 MHz oscillator with a 16 MHz oscillator increases the E/Q frequency from 3 MHz to 4 MHz (33.3% higher). FUZIX booted successfully and the following sequential CompactFlash read test completed on real hardware.

```text
# uptime
 20:51:38 up 00:01, 1 user, load average: 0.75 0.92 0.96
# time dd if=/dev/hda1 of=/dev/null bs=512 count=4096
0+4096 records in
0+4096 records out

real       22.0
user        0.6
sys        20.5
#
```

| Benchmark | Result |
| --- | --- |
| Oscillator / CPU clock | 16 MHz / 4 MHz |
| Data read | 4,096 × 512 bytes = 2 MiB |
| Elapsed time | 22.0 s |
| Effective read throughput | 93.1 KiB/s (95.3 kB/s) |
| User / system CPU time | 0.6 s / 20.5 s |

This is an end-to-end FUZIX read benchmark, not a measurement of the raw CF interface speed. The 4 MHz configuration is experimental and outside the CPU's rated operating frequency. The standard configuration remains 3 MHz. Long-duration stability, full diagnostic coverage at 4 MHz, and read-back data integrity have not yet been established. No equivalent 3 MHz benchmark has been measured for comparison.

### GAME09 and GAME09C

GAME09 was not part of the original hardware design objectives. A GAME09 interpreter adaptation was prepared later as an application-level hardware test and ran successfully on the initial SC708/6850 system. GAME09 and GAME09C are planned for a separate repository after copyright and redistribution review. ROM binaries, dumps, patch scripts and detailed porting documentation are outside the scope of this hardware repository.

GAME09 repository links will be added if and when published.

## Technical documentation

The technical documents are primarily written in Japanese.

- [Hardware specification](docs/HARDWARE.md)
- [Memory map](docs/MEMORY_MAP.md)
- [I/O map](docs/IO_MAP.md)
- [Hardware validation report](docs/TEST_REPORT.md)
- [Changelog](CHANGELOG.md)

## Repository layout

Hardware release layout (overview):

```text
RCBus-6309/
├── README.md
├── README-jp.md
├── LICENSE
├── LICENSES/
├── THIRD_PARTY.md
├── CHANGELOG.md
├── hardware/
│   └── cpu-board/
├── firmware/
│   ├── tests/
│   ├── ram-diagnostic/
│   └── diagnostic/
├── docs/
│   ├── HARDWARE.md
│   ├── schematics/
│   ├── IO_MAP.md
│   ├── MEMORY_MAP.md
│   └── TEST_REPORT.md
├── images/
└── tests/
    └── measurements/
```

`docs/history/` is retained privately. The SC708 modification notes remain private pending separate review.

## Design history

The September 14, 2026 design study (document v1.1) initially aimed at a general 6809/6309 CPU card supporting both E and non-E variants, with a monitor and FUZIX as software targets. The November 30, 2026 development report records the initial 1.8432 MHz bring-up, SC708 modification, 6850 communication and full 32 KiB RAM test. The project subsequently progressed to the 3 MHz banked-memory configuration, diagnostic ROM v1.0 and FUZIX port. GAME09 was added later as a testing environment. Document v1.1 is a design-stage specification, not the final PCB revision.

## Credits and licensing

Many thanks to Alan Cox (EtchedPixels) for the original 6809 CPU card design and FUZIX, and to the RCBus / RC2014 community for its modular hardware ecosystem. The system uses separate memory and peripheral modules, including the IDE interface of Karl's Serial and Storage Module in the original system design.

Upstream FUZIX: <https://www.fuzix.org/>

This is an independent community project, not an official RC2014 or FUZIX release. With Alan Cox’s permission of December 13, 2026, the modified CPU card design is released under CERN-OHL-P-2.0. Independently authored firmware uses MIT; independently authored general documentation, photographs and measurements use CC BY 4.0. Third-party material retains its own terms. See [LICENSE](LICENSE), [THIRD_PARTY.md](THIRD_PARTY.md) and the [hardware notice](hardware/cpu-board/NOTICE.md). FUZIX and GAME09 software are subject to their own licensing terms.

