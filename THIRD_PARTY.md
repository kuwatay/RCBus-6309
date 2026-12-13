# Third-party material and acknowledgements

Review date: 2026-12-14. Hardware release v1.0.
The modified CPU card is licensed under CERN-OHL-P-2.0 with the original
designer's permission. Other third-party terms remain applicable.

## EtchedPixels — 6809 CPU Card for RC2014

Author: Alan Cox (EtchedPixels). Published 2020-05-28.
- https://hackaday.io/project/172025-6809-cpu-card-for-rc2014
- https://hackaday.io/project/172025/files
- https://groups.google.com/g/retro-comp/c/dkPe9Qm3ubg

RCBus-6309 is based on this design, including the Motorola-to-RCBus bus
interface and $FE00–$FEFF I/O decoding. Local changes include HD63C09E
external E/Q clock generation and reset circuitry. On 2026-12-13, Alan Cox explicitly agreed in the retro-comp discussion to
publication of the modified hardware design under CERN-OHL-P-2.0 with full
credit to his original design. His permission concerns this modified design,
not a blanket relicensing of unrelated hardware or software. The original
notices must be retained. See hardware/cpu-board/NOTICE.md.

## Small Computer Central — SC708 v1.0

- https://smallcomputercentral.com/rcbus/sc700-series/sc708-rcbus-z80-sbc-module/
- https://oshwlab.com/sccousins/sc706-v1-0-z80-cpu-for-rcbus_copy_copy

The linked OSHWLab hardware project is marked Public Domain. The withheld local
SC708 modification notes describe a test-memory configuration; the original
SC708 PCB and firmware are not distributed as part of this project. Reference:
SC708 schematic v1.0.0 (2023-04-04), as identified in the local notes.
The hardware designation does not establish licensing of monitor firmware or
other separate material. Credit Small Computer Central.

## KiCad libraries

https://www.kicad.org/libraries/license/

Official libraries use CC BY-SA 4.0 with the KiCad libraries exception.
Using library data in a design does not by itself impose CC BY-SA on that
design or its generated outputs. Standalone redistribution of library data,
including modified collections, must retain applicable license and attribution.
The four Custom symbols are believed to have been authored locally; verify
provenance of those and both custom footprints before publishing the hardware design. If derived
from official libraries, preserve the KiCad terms and notices.

## External hardware and software

RCBus/RC2014, peripheral modules, component names and manufacturer documents
are referenced for compatibility and identification. No permission to reuse
third-party logos, manuals, firmware or design files is asserted.
FUZIX and GAME09/GAME09C are separate projects; their code and ROM images are
not included. Remove GAME09-specific dumps, patch details and binaries from
this repository's public history. Verify provenance of diagnostic firmware
and tools before applying MIT.

Thanks to Alan Cox, Small Computer Central, the KiCad library contributors,
and the retrocomputing community.
