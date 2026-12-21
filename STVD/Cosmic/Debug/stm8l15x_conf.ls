   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  51                     ; 3 void system_configure(void) {
  53                     .text:	section	.text,new
  54  0000               _system_configure:
  58                     ; 4 	CLK_SYSCLKDivConfig( CLK_SYSCLKDiv_1 );
  60  0000 4f            	clr	a
  62                     ; 5 }
  65  0001 cc0000        	jp	_CLK_SYSCLKDivConfig
  78                     	xdef	_system_configure
  79                     	xref	_CLK_SYSCLKDivConfig
  98                     	end
