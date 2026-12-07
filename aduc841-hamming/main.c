/*
 * File: main.C
 * Students: Nirel Sarusi, Yair Keisar
 * Reviewed by Professor Shlomo Engelberg
 * Date: 15/07/2026
 * Description: Main loop for the implement a Hamming code (7,4) in the ADuC841 microcontroller. 
 * Initializes the hardware components and waits for ADC interrupts.
 */
#include <aduc841.h>
#include "ISR.h"

void main(void)
{
  //Initialize the UART 
    init_uart();
	
   //Initialize the imer1   
    init_timer1();
  // Enable global interrupts 
    init_global_interrupt();
	
  // Ask the user to enter four data bits 
    send_string("Enter 4 data bits:\r\n");
    while (1)
    {
  //Check whether a new binary bit was received 
        if (FLAG == 1)
        {
            FLAG = 0;
            user_input();
        }
    }
}