   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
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
 137  000b ae0002        	ldw	x,#2
 138  000e a610          	ld	a,#16
 139  0010 95            	ld	xh,a
 141                     ; 22 }
 144  0011 cc0000        	jp	_EXTI_SetPinSensitivity
 168                     ; 24 void EXTI_DeInitialize( void ) {
 169                     .text:	section	.text,new
 170  0000               _EXTI_DeInitialize:
 174                     ; 25 	GPIO_Init(
 174                     ; 26 		EXTI_GPIO_CHx, 
 174                     ; 27 		EXTI_CHx_INT, 
 174                     ; 28 		GPIO_Mode_In_PU_No_IT
 174                     ; 29 	);
 176  0000 4b40          	push	#64
 177  0002 4b10          	push	#16
 178  0004 ae500a        	ldw	x,#20490
 179  0007 cd0000        	call	_GPIO_Init
 181  000a 85            	popw	x
 182                     ; 30 }
 185  000b 81            	ret	
 198                     	xdef	_EXTI_DeInitialize
 199                     	xdef	_EXTI_Initialize
 200                     	xref	_GPIO_Init
 201                     	xref	_EXTI_SetPinSensitivity
 220                     	end
