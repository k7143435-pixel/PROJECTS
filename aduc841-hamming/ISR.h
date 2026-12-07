/*
* File: ISR.h
* Students: Nirel Sarousi, Yair Keiser
* Reviewed by Professor Shlomo Engelberg
* Date: 15/07/2026
* Description: Header file containing the shared variable declaration
* and function prototypes for the Hamming code (7,4) program.
*/

#ifndef ISR_H
#define ISR_H

//Shared variable 
extern bit FLAG;

//Initialization functions 
void init_uart(void);
void init_global_interrupt(void);
void init_timer1(void);

//Input-processing function 
void user_input(void);

// UART transmission functions 
void send_4_bits(void);
void send_7_bits(void);
void send_7_bits_error(void);
void send_string(char code *s);
#endif