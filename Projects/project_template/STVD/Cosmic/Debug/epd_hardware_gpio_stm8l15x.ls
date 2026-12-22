   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  74                     ; 37 void EPD_GPIO_Initialize( void ) {
  76                     .text:	section	.text,new
  77  0000               _EPD_GPIO_Initialize:
  81                     ; 38 	EPD_WakeUp();
  83  0000 cd0000        	call	_EPD_WakeUp
  85                     ; 39 	GPIO_Init( EPD_PORTB, EPD_NRESET_PIN, GPIO_Mode_Out_PP_High_Slow );
  87  0003 4bd0          	push	#208
  88  0005 4b08          	push	#8
  89  0007 ae5005        	ldw	x,#20485
  90  000a cd0000        	call	_GPIO_Init
  92  000d 85            	popw	x
  93                     ; 40 	EPD_PWR_ON();
  95  000e 4b01          	push	#1
  96  0010 ae500a        	ldw	x,#20490
  97  0013 cd0000        	call	_GPIO_SetBits
  99  0016 84            	pop	a
 100                     ; 41 	EPD_PANEL_ON();
 102  0017 4b20          	push	#32
 103  0019 ae500f        	ldw	x,#20495
 104  001c cd0000        	call	_GPIO_SetBits
 106  001f 84            	pop	a
 107                     ; 42 }
 110  0020 81            	ret	
 134                     ; 44 void EPD_PrepareSleep( void ) 
 134                     ; 45 {
 135                     .text:	section	.text,new
 136  0000               _EPD_PrepareSleep:
 140                     ; 46 	GPIO_Init( EPD_PORTB, EPD_BUSY_PIN, GPIO_Mode_In_FL_No_IT );
 142  0000 4b00          	push	#0
 143  0002 4b04          	push	#4
 144  0004 ae5005        	ldw	x,#20485
 145  0007 cd0000        	call	_GPIO_Init
 147  000a 85            	popw	x
 148                     ; 47 	GPIO_Init( EPD_PORTD, EPD_BORDER_PIN | EPD_PANEL_PIN | EPD_PWM_PIN | EPD_DISCHARGE_PIN, GPIO_Mode_In_FL_No_IT );
 150  000b 4b00          	push	#0
 151  000d 4bf0          	push	#240
 152  000f ae500f        	ldw	x,#20495
 153  0012 cd0000        	call	_GPIO_Init
 155  0015 85            	popw	x
 156                     ; 48 	GPIO_Init( EPD_PORTC, EPD_POWER_PIN, GPIO_Mode_In_FL_No_IT );
 158  0016 4b00          	push	#0
 159  0018 4b01          	push	#1
 160  001a ae500a        	ldw	x,#20490
 161  001d cd0000        	call	_GPIO_Init
 163  0020 85            	popw	x
 164                     ; 49 }
 167  0021 81            	ret	
 191                     ; 51 void EPD_WakeUp( void ) 
 191                     ; 52 {
 192                     .text:	section	.text,new
 193  0000               _EPD_WakeUp:
 197                     ; 53 	GPIO_Init( EPD_PORTB, EPD_BUSY_PIN, GPIO_Mode_In_FL_No_IT );
 199  0000 4b00          	push	#0
 200  0002 4b04          	push	#4
 201  0004 ae5005        	ldw	x,#20485
 202  0007 cd0000        	call	_GPIO_Init
 204  000a 85            	popw	x
 205                     ; 54 	GPIO_Init( EPD_PORTD, EPD_BORDER_PIN , GPIO_Mode_Out_PP_Low_Slow );
 207  000b 4bc0          	push	#192
 208  000d 4b40          	push	#64
 209  000f ae500f        	ldw	x,#20495
 210  0012 cd0000        	call	_GPIO_Init
 212  0015 85            	popw	x
 213                     ; 55 	GPIO_Init( EPD_PORTD, EPD_DISCHARGE_PIN, GPIO_Mode_Out_OD_Low_Slow );
 215  0016 4b80          	push	#128
 216  0018 4b10          	push	#16
 217  001a ae500f        	ldw	x,#20495
 218  001d cd0000        	call	_GPIO_Init
 220  0020 85            	popw	x
 221                     ; 56 	GPIO_Init( EPD_PORTD, EPD_PANEL_PIN , GPIO_Mode_Out_PP_High_Slow );
 223  0021 4bd0          	push	#208
 224  0023 4b20          	push	#32
 225  0025 ae500f        	ldw	x,#20495
 226  0028 cd0000        	call	_GPIO_Init
 228  002b 85            	popw	x
 229                     ; 57 	GPIO_Init( EPD_PORTC, EPD_POWER_PIN, GPIO_Mode_Out_PP_High_Slow );
 231  002c 4bd0          	push	#208
 232  002e 4b01          	push	#1
 233  0030 ae500a        	ldw	x,#20490
 234  0033 cd0000        	call	_GPIO_Init
 236  0036 85            	popw	x
 237                     ; 58 	GPIO_Init( EPD_PORTD, EPD_PWM_PIN, GPIO_Mode_In_FL_No_IT );
 239  0037 4b00          	push	#0
 240  0039 4b80          	push	#128
 241  003b ae500f        	ldw	x,#20495
 242  003e cd0000        	call	_GPIO_Init
 244  0041 85            	popw	x
 245                     ; 59 }
 248  0042 81            	ret	
 261                     	xdef	_EPD_WakeUp
 262                     	xdef	_EPD_PrepareSleep
 263                     	xdef	_EPD_GPIO_Initialize
 264                     	xref	_GPIO_SetBits
 265                     	xref	_GPIO_Init
 284                     	end
