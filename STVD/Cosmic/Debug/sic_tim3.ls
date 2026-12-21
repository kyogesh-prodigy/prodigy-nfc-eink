   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  42                     	switch	.data
  43  0000               L51_TIM3_CCR1_Val:
  44  0000 186a          	dc.w	6250
 107                     ; 16 void TIM3_Initialize( void ) {
 109                     .text:	section	.text,new
 110  0000               _TIM3_Initialize:
 114                     ; 19   CLK_PeripheralClockConfig( CLK_Peripheral_TIM3, ENABLE );
 116  0000 ae0001        	ldw	x,#1
 117  0003 a601          	ld	a,#1
 118  0005 95            	ld	xh,a
 119  0006 cd0000        	call	_CLK_PeripheralClockConfig
 121                     ; 22 	TIM3_TimeBaseInit(
 121                     ; 23 		TIM3_PRESCALER,
 121                     ; 24 		TIM3_COUNTERMODE,
 121                     ; 25 		TIM3_PERIOD
 121                     ; 26 	);
 123  0009 aeffff        	ldw	x,#65535
 124  000c 89            	pushw	x
 125  000d 5f            	clrw	x
 126  000e a607          	ld	a,#7
 127  0010 95            	ld	xh,a
 128  0011 cd0000        	call	_TIM3_TimeBaseInit
 130  0014 85            	popw	x
 131                     ; 28 	TIM3_PrescalerConfig( TIM3_PRESCALER, TIM3_PSCReloadMode_Immediate );
 133  0015 ae0001        	ldw	x,#1
 134  0018 a607          	ld	a,#7
 135  001a 95            	ld	xh,a
 136  001b cd0000        	call	_TIM3_PrescalerConfig
 138                     ; 30 	TIM3_OC1Init(
 138                     ; 31 		TIM3_OCMODE,
 138                     ; 32 		TIM3_OUTSTATE,
 138                     ; 33 		TIM3_PULSE,
 138                     ; 34 		TIM3_OCPOLARITY,
 138                     ; 35 		TIM3_OCIDLE
 138                     ; 36 	);
 140  001e 4b00          	push	#0
 141  0020 4b00          	push	#0
 142  0022 ce0000        	ldw	x,L51_TIM3_CCR1_Val
 143  0025 89            	pushw	x
 144  0026 ae0001        	ldw	x,#1
 145  0029 4f            	clr	a
 146  002a 95            	ld	xh,a
 147  002b cd0000        	call	_TIM3_OC1Init
 149  002e 5b04          	addw	sp,#4
 150                     ; 38 	TIM3_OC1PreloadConfig( DISABLE );
 152  0030 4f            	clr	a
 154                     ; 39 }
 157  0031 cc0000        	jp	_TIM3_OC1PreloadConfig
 182                     ; 40 void TIM3_StartTimer( void ) {
 183                     .text:	section	.text,new
 184  0000               _TIM3_StartTimer:
 188                     ; 42   TIM3_ITConfig( TIM3_IT, ENABLE );
 190  0000 ae0001        	ldw	x,#1
 191  0003 a602          	ld	a,#2
 192  0005 95            	ld	xh,a
 193  0006 cd0000        	call	_TIM3_ITConfig
 195                     ; 44   TIM3_Cmd( ENABLE );
 197  0009 a601          	ld	a,#1
 199                     ; 45 }
 202  000b cc0000        	jp	_TIM3_Cmd
 227                     ; 46 void TIM3_StopTimer( void ) {
 228                     .text:	section	.text,new
 229  0000               _TIM3_StopTimer:
 233                     ; 48   TIM3_ITConfig( TIM3_IT, DISABLE );
 235  0000 5f            	clrw	x
 236  0001 a602          	ld	a,#2
 237  0003 95            	ld	xh,a
 238  0004 cd0000        	call	_TIM3_ITConfig
 240                     ; 50   TIM3_Cmd( DISABLE );
 242  0007 4f            	clr	a
 244                     ; 51 }
 247  0008 cc0000        	jp	_TIM3_Cmd
 260                     	xdef	_TIM3_StopTimer
 261                     	xdef	_TIM3_StartTimer
 262                     	xdef	_TIM3_Initialize
 263                     	xref	_TIM3_ITConfig
 264                     	xref	_TIM3_OC1PreloadConfig
 265                     	xref	_TIM3_OC1Init
 266                     	xref	_TIM3_Cmd
 267                     	xref	_TIM3_PrescalerConfig
 268                     	xref	_TIM3_TimeBaseInit
 269                     	xref	_CLK_PeripheralClockConfig
 288                     	end
