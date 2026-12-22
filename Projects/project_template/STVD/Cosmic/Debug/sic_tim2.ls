   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  42                     	switch	.data
  43  0000               L51_TIM2_CCR1_Val:
  44  0000 186a          	dc.w	6250
 107                     ; 15 void TIM2_Initialize(void) {
 109                     .text:	section	.text,new
 110  0000               _TIM2_Initialize:
 114                     ; 19   CLK_PeripheralClockConfig(CLK_Peripheral_TIM2, ENABLE);
 116  0000 ad26          	call	LC001
 117  0002 cd0000        	call	_CLK_PeripheralClockConfig
 119                     ; 42 	TIM2_TimeBaseInit(
 119                     ; 43 		TIM2_PRESCALER,
 119                     ; 44 		TIM2_COUNTERMODE,
 119                     ; 45 		TIM2_PERIOD
 119                     ; 46 	);
 121  0005 aeffff        	ldw	x,#65535
 122  0008 89            	pushw	x
 123  0009 5f            	clrw	x
 124  000a 4f            	clr	a
 125  000b 95            	ld	xh,a
 126  000c cd0000        	call	_TIM2_TimeBaseInit
 128  000f 85            	popw	x
 129                     ; 49 	TIM2_PrescalerConfig(TIM2_PRESCALER, TIM2_PSCReloadMode_Immediate);
 131  0010 ad16          	call	LC001
 132  0012 cd0000        	call	_TIM2_PrescalerConfig
 134                     ; 60 	TIM2_OC1Init(
 134                     ; 61 		TIM2_OCMODE,
 134                     ; 62 		TIM2_OUTSTATE,
 134                     ; 63 		TIM2_PULSE,
 134                     ; 64 		TIM2_OCPOLARITY,
 134                     ; 65 		TIM2_OCIDLE
 134                     ; 66 		);
 136  0015 4b00          	push	#0
 137  0017 4b00          	push	#0
 138  0019 ce0000        	ldw	x,L51_TIM2_CCR1_Val
 139  001c 89            	pushw	x
 140  001d ad09          	call	LC001
 141  001f cd0000        	call	_TIM2_OC1Init
 143  0022 5b04          	addw	sp,#4
 144                     ; 67 		TIM2_OC1PreloadConfig(DISABLE);
 146  0024 4f            	clr	a
 148                     ; 68 }
 151  0025 cc0000        	jp	_TIM2_OC1PreloadConfig
 152  0028               LC001:
 153  0028 ae0001        	ldw	x,#1
 154  002b 4f            	clr	a
 155  002c 95            	ld	xh,a
 156  002d 81            	ret	
 181                     ; 69 void TIM2_StartTimer(void) {
 182                     .text:	section	.text,new
 183  0000               _TIM2_StartTimer:
 187                     ; 71   TIM2_ITConfig(TIM2_IT_CC1 , ENABLE);
 189  0000 ae0001        	ldw	x,#1
 190  0003 a602          	ld	a,#2
 191  0005 95            	ld	xh,a
 192  0006 cd0000        	call	_TIM2_ITConfig
 194                     ; 73   TIM2_Cmd(ENABLE);
 196  0009 a601          	ld	a,#1
 198                     ; 74 }
 201  000b cc0000        	jp	_TIM2_Cmd
 226                     ; 75 void TIM2_StopTimer(void) {
 227                     .text:	section	.text,new
 228  0000               _TIM2_StopTimer:
 232                     ; 77   TIM2_ITConfig(TIM2_IT_CC1 , DISABLE);
 234  0000 5f            	clrw	x
 235  0001 a602          	ld	a,#2
 236  0003 95            	ld	xh,a
 237  0004 cd0000        	call	_TIM2_ITConfig
 239                     ; 79   TIM2_Cmd(DISABLE);
 241  0007 4f            	clr	a
 243                     ; 80 }
 246  0008 cc0000        	jp	_TIM2_Cmd
 259                     	xdef	_TIM2_StopTimer
 260                     	xdef	_TIM2_StartTimer
 261                     	xdef	_TIM2_Initialize
 262                     	xref	_TIM2_ITConfig
 263                     	xref	_TIM2_OC1PreloadConfig
 264                     	xref	_TIM2_OC1Init
 265                     	xref	_TIM2_Cmd
 266                     	xref	_TIM2_PrescalerConfig
 267                     	xref	_TIM2_TimeBaseInit
 268                     	xref	_CLK_PeripheralClockConfig
 287                     	end
