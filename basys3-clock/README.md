# Basys 3 digital clock in VHDL

A 24-hour FPGA clock with switch-controlled time setting, multiplexed seven-segment displays and an accelerated simulation mode. The onboard display shows minutes and seconds. A two-digit Pmod SSD shows hours.

This coursework project demonstrates synchronous counters, terminal-count enables, binary-to-BCD conversion, combinational decoding and hierarchical RTL integration. The implementation uses the Basys 3 board's 100 MHz oscillator. Board specifications and display interfaces are documented in the official manuals listed below.

## Project files

| File | Role |
| --- | --- |
| [clock.vhd](rtl/clock.vhd) | Timebase, modulo-60 seconds and minutes, modulo-24 hours, and field loading |
| [top_level_clock.vhd](rtl/top_level_clock.vhd) | Module integration and display scanning |
| [Conversion_to_bdc.vhd](rtl/Conversion_to_bdc.vhd) | Binary input to decimal tens and units |
| [bcd_to_ssg_ON_basys3.vhd](rtl/bcd_to_ssg_ON_basys3.vhd) | Active-low segment patterns for the onboard display |
| [bcd_to_ssg_ON_PMOD_SSD.vhd](rtl/bcd_to_ssg_ON_PMOD_SSD.vhd) | Active-high segment patterns for the Pmod SSD |
| [basys3.xdc](constraints/basys3.xdc) | 10 ns clock constraint and physical I/O assignments |
| [tb_top_level_clock.vhd](sim/tb_top_level_clock.vhd) | Clock, reset and time-setting stimulus for waveform inspection |

## Implemented behavior

| Function | Behavior derived from the RTL |
| --- | --- |
| Normal counting | One time increment per 100,000,000 input clock cycles |
| Accelerated mode | One time increment per 10 input clock cycles while `TEST_MODE` is high |
| Rollover | Seconds and minutes wrap after 59, and hours wrap after 23 |
| Display scanning | One digit slot every 100,000 cycles, or 1 ms at 100 MHz |
| Onboard display | Four slots form a 4 ms frame showing `MMSS` |
| Pmod display | Alternating slots show the two digits of `HH` |
| Loading | The selected field loads on each rising clock edge while `LOAD` is high |
| Invalid value | An out-of-range load clears the selected field to zero |

The timebase produces a registered enable pulse. The time counters consume that pulse on a subsequent rising edge of the same input clock. Loading has priority over incrementing the selected field. Other fields retain their normal counting behavior.

## Set the time on the board

Use SW7 and SW6 to select the field. Set its value in binary on SW5 through SW0, then press the left button. The center button resets the clock. The upper button enables accelerated counting while held.

| SW7 | SW6 | Field | Valid decimal value |
| --- | --- | --- | --- |
| 0 | 0 | Hours | 0–23 |
| 0 | 1 | Minutes | 0–59 |
| 1 | 0 | Seconds | 0–59 |
| 1 | 1 | No field selected | — |

For example, set SW7 through SW0 to `00010111` and press the left button to load hour 23. Release the button after loading. The load input is level-sensitive at the clock edge.

## Pmod SSD wiring

The supplied XDC routes the display across the first four signal pins of ports JB and JC. Match the module's two six-pin headers to this mapping using suitable wiring. The following assignments come from the project XDC and the official connector pinouts.

| Pmod SSD signal | Module pin | Basys 3 connection | FPGA pin |
| --- | --- | --- | --- |
| AA | J1.1 | JB1 | A14 |
| AB | J1.2 | JB2 | A16 |
| AC | J1.3 | JB3 | B15 |
| AD | J1.4 | JB4 | B16 |
| AE | J2.1 | JC1 | K17 |
| AF | J2.2 | JC2 | M18 |
| AG | J2.3 | JC3 | N17 |
| C | J2.4 | JC4 | P18 |
| GND | J1.5 and J2.5 | Board GND | — |
| VCC | J1.6 and J2.6 | Board 3.3 V | — |

The Pmod SSD has a common-cathode display, so its segments use active-high drive. The Basys 3 onboard display uses active-low segment and digit-enable signals. The two decoder files implement these polarities. [Basys 3 manual](https://digilent.com/reference/_media/basys3:basys3_rm.pdf) · [Pmod SSD manual](https://digilent.com/reference/_media/pmod:pmod:pmodssd_rm.pdf)

## Build and program in Vivado

1. Create an RTL project for the Digilent Basys 3 or select part `xc7a35tcpg236-1`.
2. Add the five files under `rtl/` as VHDL design sources.
3. Add `constraints/basys3.xdc` as the constraints file.
4. Set `top_level_clock` as the synthesis top.
5. Run synthesis and implementation, review the messages and timing report, and generate the bitstream.
6. Connect the board through its USB-JTAG port and program the device from Vivado Hardware Manager. Apply reset before setting the time.

The source uses the Synopsys `std_logic_unsigned` package. A simulator used for this project must support that package.

## Inspect the supplied simulation

Add `sim/tb_top_level_clock.vhd` as a simulation source and select `TB_top_level_clock` as the simulation top. Run a behavioral simulation for 1 µs and inspect `HOUR_OUT`, `MIN_OUT` and `SEC_OUT` inside `DUT`.

The bench supplies a 10 ns input clock, releases reset at 20 ns and enables accelerated counting. It loads hours, minutes and seconds with 23, 58 and 0 in sequence. `LOAD` and `DATA_IN` receive their first assignments at 417 ns, so these inputs initially appear as unknown values in the waveform.

The display refresh counter keeps its hardware rate in accelerated mode. A simulation of at least 4 ms is required to observe a complete onboard display scan. The existing testbench contains stimulus for manual waveform inspection and has no automatic pass/fail assertions.

## Verification and current limits

Static review checked module connections, counter thresholds, display decoding and the correspondence between top-level ports and the 31 unique pin assignments in the XDC. Vivado, an HDL simulator and the physical board were unavailable during preparation of this portfolio, so synthesis, timing closure, simulation execution and board operation remain unverified here.

The design samples the switches and buttons directly. Hardware qualification should include input synchronization, button debouncing, time-setting during rollover and transitions into and out of accelerated mode. These behaviors follow the supplied coursework RTL.

## Academic background and hardware references

1. **MIT OpenCourseWare, 6.004 Computation Structures, Spring 2017, Unit 5 — Sequential Logic.** Background on registers, synchronous state updates and timing, relevant to the clock's counters and enable signals. [Course unit](https://ocw.mit.edu/courses/6-004-computation-structures-spring-2017/pages/c5/)
2. **Digilent, Basys 3 FPGA Board Reference Manual, revision C, April 8, 2016.** Board clock, FPGA, onboard display, buttons, switches and Pmod connector pinouts. [Official manual](https://digilent.com/reference/_media/basys3:basys3_rm.pdf)
3. **Digilent, PmodSSD Reference Manual, revision A, May 24, 2016.** Segment polarity, digit selection and both module header pinouts. [Official manual](https://digilent.com/reference/_media/pmod:pmod:pmodssd_rm.pdf)

The academic link supplies background for readers. The hardware manuals specify the interfaces used by this implementation.
