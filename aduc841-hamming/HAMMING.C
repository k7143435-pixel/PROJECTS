/*
 * File: HAMMING.C
 * Students: Nirel Sarusi, Yair Keisar
 * Reviewed by Professor Shlomo Engelberg
 * Date: 15/07/2026
 * Description: The goal of the lab is to implement a Hamming code (7,4) in the ADuC841 microcontroller, which accepts four bits of information,
 * adds three even bits, creates a seven-bit codeword, simulates an error using an error vector, calculates a syndrome, and automatically
 * corrects a single error.
 */

#include <aduc841.h>
#include "ISR.h"

bit FLAG = 0;

unsigned char counter = 0;
unsigned char error_location;
unsigned char s1, s2, s3;
unsigned char i = 0;
unsigned char k = 0;

unsigned char cod[7] = {0, 0, 0, 0, 0, 0, 0};
unsigned int values[] = {0, 0, 0, 0, 0, 0, 0};

void init_uart(void)
{
    // Configure the UART for mode 1 (8-bit UART with variable baud rate)
    SM0 = 0;
    SM1 = 1;
    TI  = 0;
    RI  = 0;
	  REN=  1 ;
    // Enable the serial interrupt
    ES = 1;  
}

void init_global_interrupt()
{
    // Enable the global interrupt system
    EA = 1;
}

void init_timer1(void) 
{
    // Load Timer 1 values
	  TH1 = 0xFD;
    TL1 = 0xFD;
	  TMOD = 0x20 ;
     
    TCON = 0x00;
  	TR1 = 1 ;

}

void UART(void) interrupt 4
{
 if  ( RI==1 )
	{
		RI=0 ;
	  if ((SBUF == '0') || (SBUF == '1'))
	   {
		counter+=1 ;
			  FLAG=1; 

  	 }
   }
  if (TI == 1) 
	{
		 TI=0 ;
	}
}	
	
		
void user_input(void) 
{
    //Place the value entered by the user in all positions that are not parity-bit positions (counting the positions starting from 1).		

			if (counter==1)
			{
		    cod[2] = SBUF - '0'; 
			}	
			else if (counter==2)
			{
				 cod[4] = SBUF - '0';  
			}
			else if (counter==3)
			{
				 cod[5] = SBUF - '0';  
			}
			else if (counter==4)
			{
				
				cod[6] = SBUF - '0'; 
				
			 send_string("Input bits:");
				send_4_bits( );  
		 /*
      * Calculate the three even-parity bits.
      *
      * cod[0] represents parity position 1.
      * cod[1] represents parity position 2.
      * cod[3] represents parity position 4.
       */
				cod[0] = cod[2] ^cod[4]^ cod[6];
				cod[1] = cod[2] ^ cod[5]^ cod[6];
			 	cod[3] = cod[4] ^ cod[5]^ cod[6];
				
				send_string("Encoded word:");

        send_7_bits();
        send_string("Enter 7-bit error vector:\n\r");

			}
			
			
		 if ((counter > 4) && (counter < 12)) 
	    {
/*
	 An array containing the error vector to display on the screen.			
   We defined a new array called values ??to store the value of the incorrect code 
	and did not put it in a previous array so as not to overwrite the value of the correct code.
*/
		    values[k] = SBUF - '0' ;
		  	 k+=1;
		  	 if ( k == 7 ) 
		  	{
		  		k =0 ;
			  	counter = 0;
		  		send_string("7-bit error vector:");
		      send_7_bits_error();
//The code after the error vector corrupted it			
			  for (i=0 ; i<7 ;i++ )
		  	{
		     cod[ i] =cod[i]^(values[i]); 
		  	}
			  					  
         send_string("Corrupted word:");
			   send_7_bits();  				
				
//The calculation of the syndrome by which the error curve is found				
	       s1 = cod[0] ^ cod[2] ^ cod[4] ^ cod[6];
         s2 = cod[1] ^ cod[2] ^ cod[5] ^ cod[6];
         s3 = cod[3] ^ cod[4] ^ cod[5] ^ cod[6];
//Correcting the Error Location						
         error_location = s1 + 2*s2 + 4*s3; 
			
	      if (error_location!=0)
        	{
           cod[error_location-1]^=	1 ;
					
	       }
			  	 send_string("Corrected word:");

			   	 send_7_bits( ) ;
				   send_string("Enter 4 data bits:");

         }
	     }
}

				
void send_4_bits(void)
{
	/*
	The send function At first we reset the UART interrupts so that we don't get stuck in an infinite loop in the while loop 
	because if it is active because we reset the TI if we don't reset it we get stuck in an infinite loop
 */
    ES = 0;
    TI = 0;
    SBUF = cod[2] + '0';
    while (TI == 0);
    TI = 0;

    SBUF = cod[4] + '0';
    while (TI == 0);
    TI = 0;

    SBUF = cod[5] + '0';
    while (TI == 0);
    TI = 0;

    SBUF = cod[6] + '0';
    while (TI == 0);
    TI = 0;

    SBUF = '\r';
    while (TI == 0);
    TI = 0;

    SBUF = '\n';
    while (TI == 0);
    TI = 0;

    ES = 1;
}



void send_7_bits(void)
{
	  ES = 0;
    TI = 0;
	
	for ( i = 0 ; i <7 ; i++ ) 
	{
		SBUF = cod[i] + '0'; 
		while (TI == 0);
    TI = 0;
		
	}
	  SBUF = '\r';
    while (TI == 0);
    TI = 0;

    SBUF = '\n';
    while (TI == 0);
    TI = 0;

    ES = 1;

}
void send_string(char code *s)
{
    ES = 0;

    while (*s)
    {
        TI = 0;
        SBUF = *s;
        while (TI == 0);
        TI = 0;
        s++;
    }

    ES = 1;
}

void send_7_bits_error(void)
{
	  ES = 0;
    TI = 0;
	
	for ( i = 0 ; i <7 ; i++ ) 
	{
		SBUF = values[i] + '0'; 
		while (TI == 0);
    TI = 0;
		
	}
	  SBUF = '\r';
    while (TI == 0);
    TI = 0;

    SBUF = '\n';
    while (TI == 0);
    TI = 0;

    ES = 1;

}

