# RCBus HD63C09E CPU module – schematic revision

This project is a modified version of the supplied EtchedPixels-derived `6809.kicad_sch`.

Changes included in this revision:

- CPU fixed to HD63C09E / 6809E-style clocking.
- CPU pin roles updated: BUSY, AVMA, LIC, TSC, E input, Q input.
- RCBus CLK is no longer connected to CPU pin 38.
- 74HCT00 and 74HCT688 values/symbol identities used for the bus logic.
- X1 is a socketed 4-pin oscillator accepting either 7.3728 MHz or 12.000 MHz.
- Custom X1 footprint accepts DIP-8 half-size and DIP-14 full-size oscillators.
- 74HCT74 Johnson counter generates quadrature E/Q at OSC/4; U5 is drawn in KiCad-standard style as U5A/U5B D flip-flops plus U5C power unit.
- E and Q include 0-ohm series resistor positions; 22–47 ohm can be fitted if signal integrity requires it.
- DS1232N provides power-on/manual reset. ST is driven from E, so the watchdog is continuously serviced and is not used as a watchdog function.
- RN1 is a 4.7 kOhm x6 bussed SIP-7 network: NMI, IRQ/INT, FIRQ, HALT, RESET, and one spare pull-up.
- Original R1 10 kOhm is retained.
- Three additional 0.1 uF decoupling capacitors are included for oscillator / clock generator / supervisor.

Clock options:

- 7.3728 MHz oscillator -> E/Q = 1.8432 MHz
- 12.000 MHz oscillator -> E/Q = 3.000 MHz

Note: this file was structurally edited and parenthesis-checked in an environment without KiCad installed. Open it in KiCad and run ERC before PCB layout. Verify the exact pinout of the specific HD63C09E, DS1232N, oscillator, and resistor network parts in hand before fabrication.
