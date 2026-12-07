# Electrical and Electronics Engineering Projects

Academic engineering projects by **Yair Keisar**, an Electrical and Electronics Engineering student at the **Jerusalem College of Technology**.

## Explore the projects

| Project | Engineering area | Available materials |
| --- | --- | --- |
| [Basys 3 digital clock](./basys3-clock/) | FPGA design and VHDL | A 24-hour clock with switch-controlled time setting, multiplexed displays, five RTL modules, a simulation testbench and pin constraints. |
| [Hamming (7,4) on the ADuC841](./aduc841-hamming/) | Embedded C and error-control coding | UART data entry, encoding, user-defined error injection and single-bit correction, with a Keil project and a worked example. |
| [Yagi–Uda antenna report (PDF)](https://github.com/k7143435-pixel/-/blob/main/Yagi-Uda%20%20Antenna%20.pdf) | Antennas and RF | The academic report already published in the antenna repository. |

Each source project's README explains its purpose, file structure, operating procedure, build instructions and verification status. The Hamming project credits **Nirel Sarusi and Yair Keisar**, as recorded in the supplied source files.

## Academic references

The following sources provide background for readers of the projects.

| Project | Academic source | Connection to the project |
| --- | --- | --- |
| Hamming coding | R. W. Hamming, “Error Detecting and Error Correcting Codes,” *Bell System Technical Journal*, 29(2), 147–160, April 1950. [DOI and publisher record](https://doi.org/10.1002/j.1538-7305.1950.tb00463.x) | Parity checks and the principles of single-error correction. |
| FPGA clock | MIT OpenCourseWare, *6.004 Computation Structures*, Spring 2017, Unit 5 — Sequential Logic. [Course materials](https://ocw.mit.edu/courses/6-004-computation-structures-spring-2017/pages/c5/) | Registers, synchronous state updates and timing, relevant to the clock's counters and enable signals. |
| Yagi–Uda antenna | H. Yagi and S. Uda, “Projector of the Sharpest Beam of Electric Waves,” *Proceedings of the Imperial Academy*, 2(2), 49–52, 1926. [Original open-access paper](https://doi.org/10.2183/pjab1912.2.49) | The original research on directive antennas using parasitic elements. |

The individual project READMEs also link to official Analog Devices, Arm/Keil and Digilent documentation for the hardware and development tools.

## Verification status

| Project | Checks completed during preparation | Verification still required |
| --- | --- | --- |
| Hamming firmware | Isolated parity and correction expressions passed 128 host-compiler cases covering all 16 input words with zero or one error. | Full Keil build, peripheral simulation, physical-board operation and sustained UART reception. |
| FPGA clock | Static review of module interfaces, counter thresholds, display decoding and 31 unique XDC pin assignments. | HDL simulation execution, synthesis, timing closure and physical-board operation. |
| Antenna report | The existing public report link was verified. | The report's numerical results were outside the verification performed for this portfolio. |

Detailed implementation limits are recorded in each project's README.
