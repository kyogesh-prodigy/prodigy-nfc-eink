   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  76                     ; 15 void ADC_Initialize( void ) {
  78                     .text:	section	.text,new
  79  0000               _ADC_Initialize:
  83                     ; 16 	ADC_DeInit( ADC_IN );
  85  0000 ae5340        	ldw	x,#21312
  86  0003 cd0000        	call	_ADC_DeInit
  88                     ; 18 	CLK_PeripheralClockConfig( ADC_CLK_PPL, ENABLE );
  90  0006 ae0001        	ldw	x,#1
  91  0009 a610          	ld	a,#16
  92  000b 95            	ld	xh,a
  93  000c cd0000        	call	_CLK_PeripheralClockConfig
  95                     ; 20 	GPIO_Init( ADC_GPIO_CH1, ADC_CH1_PIN, GPIO_Mode_In_FL_No_IT );  
  97  000f 4b00          	push	#0
  98  0011 4b02          	push	#2
  99  0013 ae5000        	ldw	x,#20480
 100  0016 cd0000        	call	_GPIO_Init
 102  0019 85            	popw	x
 103                     ; 22 	GPIO_ExternalPullUpConfig( ADC_GPIO_CH1, ADC_CH1_PIN, ENABLE );
 105  001a 4b01          	push	#1
 106  001c 4b02          	push	#2
 107  001e ae5000        	ldw	x,#20480
 108  0021 cd0000        	call	_GPIO_ExternalPullUpConfig
 110  0024 85            	popw	x
 111                     ; 24 	ADC_Init( ADC_IN,
 111                     ; 25 						ADC_CONVERSION_MODE,
 111                     ; 26 						ADC_RESOLUTION,
 111                     ; 27 						ADC_PRESCALER );
 113  0025 4b00          	push	#0
 114  0027 4b00          	push	#0
 115  0029 4b00          	push	#0
 116  002b ae5340        	ldw	x,#21312
 117  002e cd0000        	call	_ADC_Init
 119  0031 5b03          	addw	sp,#3
 120                     ; 28 	ADC_Cmd( ADC_IN, ENABLE );
 122  0033 4b01          	push	#1
 123  0035 ae5340        	ldw	x,#21312
 124  0038 cd0000        	call	_ADC_Cmd
 126  003b ae5340        	ldw	x,#21312
 127  003e 84            	pop	a
 128                     ; 31   ADC_SoftwareStartConv( ADC_IN );
 131                     ; 32 }
 134  003f cc0000        	jp	_ADC_SoftwareStartConv
 161                     ; 34 void ADC_DeInitialize( void ) {
 162                     .text:	section	.text,new
 163  0000               _ADC_DeInitialize:
 167                     ; 35 	ADC_DeInit( ADC_IN );
 169  0000 ae5340        	ldw	x,#21312
 170  0003 cd0000        	call	_ADC_DeInit
 172                     ; 37 	CLK_PeripheralClockConfig( ADC_CLK_PPL, DISABLE );
 174  0006 5f            	clrw	x
 175  0007 a610          	ld	a,#16
 176  0009 95            	ld	xh,a
 177  000a cd0000        	call	_CLK_PeripheralClockConfig
 179                     ; 38 	GPIO_ExternalPullUpConfig( ADC_GPIO_CH1, ADC_CH1_PIN, DISABLE );
 181  000d 4b00          	push	#0
 182  000f 4b02          	push	#2
 183  0011 ae5000        	ldw	x,#20480
 184  0014 cd0000        	call	_GPIO_ExternalPullUpConfig
 186  0017 85            	popw	x
 187                     ; 41 	ADC_Cmd( ADC_IN, DISABLE );
 189  0018 4b00          	push	#0
 190  001a ae5340        	ldw	x,#21312
 191  001d cd0000        	call	_ADC_Cmd
 193  0020 84            	pop	a
 194                     ; 42 }
 197  0021 81            	ret	
 210                     	xdef	_ADC_DeInitialize
 211                     	xdef	_ADC_Initialize
 212                     	xref	_GPIO_ExternalPullUpConfig
 213                     	xref	_GPIO_Init
 214                     	xref	_CLK_PeripheralClockConfig
 215                     	xref	_ADC_SoftwareStartConv
 216                     	xref	_ADC_Cmd
 217                     	xref	_ADC_Init
 218                     	xref	_ADC_DeInit
 237                     	end
