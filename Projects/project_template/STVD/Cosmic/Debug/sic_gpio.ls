   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  42                     	switch	.data
  43  0000               L71_USART_TxEmpty:
  44  0000 01            	dc.b	1
 118                     ; 14 void GPIO_Initialize( void ) {
 120                     .text:	section	.text,new
 121  0000               _GPIO_Initialize:
 125                     ; 30 }
 128  0000 81            	ret	
 151                     ; 32 void GPIO_DeInitialize( void ) {
 152                     .text:	section	.text,new
 153  0000               _GPIO_DeInitialize:
 157                     ; 48 }
 160  0000 81            	ret	
 173                     	xdef	_GPIO_DeInitialize
 174                     	xdef	_GPIO_Initialize
 193                     	end
