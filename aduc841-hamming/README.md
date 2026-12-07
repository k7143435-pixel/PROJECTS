# Hamming (7,4) on the ADuC841

Embedded C laboratory project by **Nirel Sarusi and Yair Keisar**, combining error-control coding with UART communication on the Analog Devices ADuC841. The source headers identify the laboratory date as 15 July 2026.

A user enters four data bits and a seven-bit error mask through the serial interface. The program generates three even-parity bits, applies the mask using XOR, calculates a syndrome and displays the corrected seven-bit word. The decoder corrects any one flipped bit in the codeword.

## Demonstration

| Step | Bits in display order |
| --- | --- |
| Enter four data bits | `1011` |
| Encoded word | `0110011` |
| Enter an error mask that flips position 5 | `0000100` |
| Corrupted word | `0110111` |
| Corrected word | `0110011` |

Positions run from 1 at the left to 7 at the right. The data bits occupy positions 3, 5, 6 and 7, and the parity bits occupy positions 1, 2 and 4. The decoder computes even-parity checks over the following positions.

| Syndrome bit | Checked positions | Weight in the error position |
| --- | --- | --- |
| `s1` | 1, 3, 5, 7 | 1 |
| `s2` | 2, 3, 6, 7 | 2 |
| `s3` | 4, 5, 6, 7 | 4 |

The expression `error_location = s1 + 2*s2 + 4*s3` identifies the position to flip when a single-bit error occurs. A zero syndrome leaves the received word unchanged. With two or more flipped bits, this decoder can return a different valid codeword. Its correction guarantee therefore applies to at most one error per seven-bit word.

The academic foundation is Hamming's original paper on error-detecting and error-correcting codes. [Hamming, 1950](https://doi.org/10.1002/j.1538-7305.1950.tb00463.x)

## Project files

| File | Purpose |
| --- | --- |
| [main.c](./main.c) | Initializes the peripherals and processes the received-input flag in the main loop. |
| [HAMMING.C](./HAMMING.C) | UART interrupt, parity generation, error injection, syndrome decoding and serial output. |
| [ISR.h](./ISR.h) | Shared flag declaration and function prototypes. |
| [HAMING.uvproj](./HAMING.uvproj) | Keil µVision project for the ADuC841, with relative source paths and the simulator selected. |

## Build and run

1. Install Keil µVision with the C51 compiler and ADuC841 device support, including the vendor register header `aduc841.h`.
2. Open `HAMING.uvproj` and build `Target 1`.
3. Start a debug session. Open **View → Serial Windows → UART #1**, then run the program. The serial window supplies input to and displays output from the simulated CPU. [Keil serial-window documentation](https://www.keil.com/support/man/docs/uv4/uv4_db_dbg_serialwin.asp)
4. At `Enter 4 data bits`, type four binary digits individually. After the encoded word appears and the error-vector prompt is printed, type seven binary digits individually. Each group is processed as soon as its final digit arrives.
5. For a hardware run, check the board clock and UART baud configuration against the data sheet, enable HEX output if required by the board programmer, and select the appropriate programming/debugging connection. The supplied project selects a 12 MHz target clock, Timer 1 uses `TH1 = 0xFD`, and HEX generation is disabled in the saved project. [ADuC841 data sheet](https://www.analog.com/media/en/technical-documentation/data-sheets/aduc841_842_843.pdf)

## Verification and implementation limits

The isolated parity and correction expressions passed a host-compiler check over all 16 data messages, with zero errors and each of the seven possible single-bit errors, for **128 cases**. Every case produced the expected error position and recovered the original codeword. The check was rerun during portfolio preparation.

The complete Keil build, peripheral simulation and operation on a physical ADuC841 board still require verification. The input handler uses a single flag and reads `SBUF` in the main loop, so the current demonstration expects manually paced input. Sustained or pasted input requires separate timing and buffering validation.

The publication copy retains the laboratory source and both author credits. Student identification numbers were removed from source-header comments.

## Academic and technical references

| Reference | Relevance and link |
| --- | --- |
| R. W. Hamming, “Error Detecting and Error Correcting Codes,” *Bell System Technical Journal*, vol. 29, no. 2, pp. 147–160, April 1950. | Original research paper for the coding principle. [DOI and publisher record](https://doi.org/10.1002/j.1538-7305.1950.tb00463.x) |
| Analog Devices, *ADuC841/ADuC842/ADuC843 Data Sheet*, Rev. B. | Device registers, timers, UART and clock configuration. [Official PDF](https://www.analog.com/media/en/technical-documentation/data-sheets/aduc841_842_843.pdf) |
| Arm/Keil, *Cx51 User's Guide — Interrupt Functions*. | Compiler extension used by `UART(void) interrupt 4`. [Official documentation](https://support.arm.com/documentation/101655/latest/Cx51-User-s-Guide/Language-Extensions/Function-Declarations/Interrupt-Functions) |
| Arm/Keil, *Cx51 User's Guide — Memory Types*. | C51 memory qualifiers used by declarations such as `char code *s`. [Official documentation](https://support.arm.com/documentation/101655/latest/Cx51-User-s-Guide/Language-Extensions/Memory-Types) |
| Keil, *µVision User's Guide — Serial Window*. | Entering serial data and observing simulated UART output. [Official documentation](https://www.keil.com/support/man/docs/uv4/uv4_db_dbg_serialwin.asp) |
