   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  42                     	switch	.data
  43  0000               L71_USART_TxEmpty:
  44  0000 01            	dc.b	1
 120                     ; 14 void EXTI_Initialize( void ) {
 122                     .text:	section	.text,new
 123  0000               _EXTI_Initialize:
 127                     ; 15 	GPIO_Init(
 127                     ; 16 		EXTI_GPIO_CHx, 
 127                     ; 17 		EXTI_CHx_INT, 
 127                     ; 18 		GPIO_Mode_In_PU_IT
 127                     ; 19 	);
 129  0000 4b60          	push	#96
 130  0002 4b10          	push	#16
 131  0004 ae500a        	ldw	x,#20490
 132  0007 cd0000        	call	_GPIO_Init
 134  000a 85            	popw	x
 135                     ; 21 	EXTI_SetPinSensitivity( EXTI_PIN, EXTI_TRIGGER );
 137  000b ae1002        	ldw	x,#4098
 139                     ; 22 }
 142  000e cc0000        	jp	_EXTI_SetPinSensitivity
 166                     ; 24 void EXTI_DeInitialize( void ) {
 167                     .text:	section	.text,new
 168  0000               _EXTI_DeInitialize:
 172                     ; 25 	GPIO_Init(
 172                     ; 26 		EXTI_GPIO_CHx, 
 172                     ; 27 		EXTI_CHx_INT, 
 172                     ; 28 		GPIO_Mode_In_PU_No_IT
 172                     ; 29 	);
 174  0000 4b40          	push	#64
 175  0002 4b10          	push	#16
 176  0004 ae500a        	ldw	x,#20490
 177  0007 cd0000        	call	_GPIO_Init
 179  000a 85            	popw	x
 180                     ; 30 }
 183  000b 81            	ret	
 196                     	xdef	_EXTI_DeInitialize
 197                     	xdef	_EXTI_Initialize
 198                     	xref	_GPIO_Init
 199                     	xref	_EXTI_SetPinSensitivity
 218                     	end
