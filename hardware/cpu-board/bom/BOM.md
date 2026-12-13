# RCBus-6309 CPU card — Bill of Materials

Source: `rcbus-6309e.kicad_sch` and `rcbus-6309e.kicad_pcb` (KiCad 10.0). All 24 component references, values and footprint IDs match. Multi-unit ICs are counted once. Power symbols and the unnumbered PCB mounting hole are excluded. This is a design-derived BOM, not an audit of installed parts.

**RN2 resistance is not specified in the design. Confirm it before ordering.**

| Reference | Quantity | Schematic value | Part / value | Description | Footprint | Package | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |
| U1 | 1 | HD63C09E | HD63C09E | CPU | Package_DIP:DIP-40_W15.24mm | DIP-40, 15.24 mm | E-series external clock CPU |
| U3 | 1 | 74HCT00 | 74HCT00 | Quad NAND | Package_DIP:DIP-14_W7.62mm | DIP-14, 7.62 mm |  |
| U4 | 1 | 74HCT688 | 74HCT688 | 8-bit equality comparator | Package_DIP:DIP-20_W7.62mm | DIP-20, 7.62 mm |  |
| U5 | 1 | 74HCT74 | 74HCT74 | Dual D flip-flop | Package_DIP:DIP-14_W7.62mm | DIP-14, 7.62 mm |  |
| U6 | 1 | DS1232N | DS1232N | Reset supervisor | Package_DIP:DIP-8_W7.62mm | DIP-8, 7.62 mm |  |
| X1 | 1 | 7.3728/12MHz OSC | 7.3728 or 12 MHz OSC | Oscillator | RCBus_6309E:Oscillator_DIP8_DIP14_Combo | DIP-8/14 combo | Fit one only; verify 5 V and pinout |
| C1, C2, C3, C4, C5, C6, C7 | 7 | 0.1uF | 0.1 uF | Ceramic capacitor | Capacitor_THT:C_Disc_D3.0mm_W2.0mm_P2.50mm | THT, pitch 2.50 mm | Voltage rating not specified |
| RN2 | 1 | R_Network08 | 4.7K ohm | 8-resistor bussed network | Resistor_THT:R_Array_SIP9 | SIP-9 | Common pin 1 = VCC; resistance unspecified; confirm before purchase |
| R9, R10 | 2 | 0R (22-47R OPT) | 0 ohm | Axial resistor / link | Resistor_THT:R_Axial_DIN0204_L3.6mm_D1.6mm_P5.08mm_Horizontal | DIN0204, pitch 5.08 mm | 22–47 ohm optional per schematic |
| JP1, JP2, JP3, JP4, JP5 | 5 | Jumper_2_Open / RESET ENABLE / INTERNAL CLOCK / EXTERNAL CLOCK | 2-pin header | Jumper header | Connector_PinHeader_2.54mm:PinHeader_1x02_P2.54mm_Vertical | 1x02, pitch 2.54 mm | JP4/JP5 mutually exclusive |
| J1 | 1 | Conn_01x40 | 40-pin header | RCBus connector | Connector_PinHeader_2.54mm:PinHeader_1x40_P2.54mm_Horizontal | 1x40 right angle, pitch 2.54 mm |  |
| J3 | 1 | Conn_01x07_Pin | 7-pin header | Signal header | Connector_PinHeader_2.54mm:PinHeader_1x07_P2.54mm_Vertical | 1x07 vertical, pitch 2.54 mm |  |
| SW1 | 1 | RESET | RESET | Momentary pushbutton | Button_Switch_THT:SW_PUSH_6mm | 6 mm THT | Normally open; verify pin layout |

Total: **24 components**, excluding optional assembly accessories. See [ASSEMBLY.md](ASSEMBLY.md).
