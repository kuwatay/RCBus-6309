# Hardware design notice

SPDX-License-Identifier: CERN-OHL-P-2.0

Original design: **6809 CPU Card for RC2014**, Alan Cox (EtchedPixels), 2020.
https://hackaday.io/project/172025-6809-cpu-card-for-rc2014

Modified design: Yoshitaka Kuwata, 2026. Modifications documented from
2026-09-14 through 2026-12-14 include external quadrature E/Q generation
for HD63C09E using 74HCT74, a replaceable DIP-8/DIP-14 oscillator, DS1232N
power-on/manual reset, and PCB adaptation for the RCBus CPU card.

Alan Cox granted permission on 2026-12-13 to release the modified hardware
under CERN-OHL-P-2.0 with attribution. Existing third-party notices remain
applicable. The licence text is in ../../LICENSES/CERN-OHL-P-2.0.txt.
Source location: https://github.com/kuwatay/RCBus-6309

The hardware is provided as-is under the licence. The 4 MHz test is
experimental and does not establish a guaranteed operating specification.
