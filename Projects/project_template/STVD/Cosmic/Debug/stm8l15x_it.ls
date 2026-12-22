   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  42                     	switch	.data
  43  0000               L71_USART_TxEmpty:
  44  0000 01            	dc.b	1
 119                     ; 53 INTERRUPT_HANDLER(NonHandledInterrupt,0)
 119                     ; 54 {
 120                     .text:	section	.text,new
 121  0000               f_NonHandledInterrupt:
 125                     ; 58 }
 128  0000 80            	iret	
 150                     ; 68 INTERRUPT_HANDLER_TRAP(TRAP_IRQHandler)
 150                     ; 69 {
 151                     .text:	section	.text,new
 152  0000               f_TRAP_IRQHandler:
 156                     ; 73 }
 159  0000 80            	iret	
 181                     ; 80 INTERRUPT_HANDLER(FLASH_IRQHandler,1)
 181                     ; 81 {
 182                     .text:	section	.text,new
 183  0000               f_FLASH_IRQHandler:
 187                     ; 85 }
 190  0000 80            	iret	
 213                     ; 92 INTERRUPT_HANDLER(DMA1_CHANNEL0_1_IRQHandler,2)
 213                     ; 93 {
 214                     .text:	section	.text,new
 215  0000               f_DMA1_CHANNEL0_1_IRQHandler:
 219                     ; 97 }
 222  0000 80            	iret	
 245                     ; 104 INTERRUPT_HANDLER(DMA1_CHANNEL2_3_IRQHandler,3)
 245                     ; 105 {
 246                     .text:	section	.text,new
 247  0000               f_DMA1_CHANNEL2_3_IRQHandler:
 251                     ; 109 }
 254  0000 80            	iret	
 277                     ; 116 INTERRUPT_HANDLER(RTC_CSSLSE_IRQHandler,4)
 277                     ; 117 {
 278                     .text:	section	.text,new
 279  0000               f_RTC_CSSLSE_IRQHandler:
 283                     ; 121  RTC->ISR2 &= (uint8_t)(~0x04);
 285  0000 7215514d      	bres	20813,#2
 286                     ; 122 }
 289  0004 80            	iret	
 312                     ; 129 INTERRUPT_HANDLER(EXTIE_F_PVD_IRQHandler,5)
 312                     ; 130 {
 313                     .text:	section	.text,new
 314  0000               f_EXTIE_F_PVD_IRQHandler:
 318                     ; 134 }
 321  0000 80            	iret	
 343                     ; 141 INTERRUPT_HANDLER(EXTIB_G_IRQHandler,6)
 343                     ; 142 {
 344                     .text:	section	.text,new
 345  0000               f_EXTIB_G_IRQHandler:
 349                     ; 146 }
 352  0000 80            	iret	
 374                     ; 153 INTERRUPT_HANDLER(EXTID_H_IRQHandler,7)
 374                     ; 154 {
 375                     .text:	section	.text,new
 376  0000               f_EXTID_H_IRQHandler:
 380                     ; 158 }
 383  0000 80            	iret	
 405                     ; 165 INTERRUPT_HANDLER(EXTI0_IRQHandler,8)
 405                     ; 166 {
 406                     .text:	section	.text,new
 407  0000               f_EXTI0_IRQHandler:
 411                     ; 170 }
 414  0000 80            	iret	
 436                     ; 177 INTERRUPT_HANDLER(EXTI1_IRQHandler,9)
 436                     ; 178 {
 437                     .text:	section	.text,new
 438  0000               f_EXTI1_IRQHandler:
 442                     ; 182 }
 445  0000 80            	iret	
 467                     ; 189 INTERRUPT_HANDLER(EXTI2_IRQHandler,10)
 467                     ; 190 {
 468                     .text:	section	.text,new
 469  0000               f_EXTI2_IRQHandler:
 473                     ; 194 }
 476  0000 80            	iret	
 498                     ; 201 INTERRUPT_HANDLER(EXTI3_IRQHandler,11)
 498                     ; 202 {
 499                     .text:	section	.text,new
 500  0000               f_EXTI3_IRQHandler:
 504                     ; 207 }
 507  0000 80            	iret	
 532                     ; 214 INTERRUPT_HANDLER(EXTI4_IRQHandler,12)
 532                     ; 215 {
 533                     .text:	section	.text,new
 534  0000               f_EXTI4_IRQHandler:
 536  0000 8a            	push	cc
 537  0001 84            	pop	a
 538  0002 a4bf          	and	a,#191
 539  0004 88            	push	a
 540  0005 86            	pop	cc
 541  0006 3b0002        	push	c_x+2
 542  0009 be00          	ldw	x,c_x
 543  000b 89            	pushw	x
 544  000c 3b0002        	push	c_y+2
 545  000f be00          	ldw	x,c_y
 546  0011 89            	pushw	x
 549                     ; 219 		EINK_BUSY();
 551  0012 4b08          	push	#8
 552  0014 ae5000        	ldw	x,#20480
 553  0017 cd0000        	call	_GPIO_ResetBits
 555  001a ae0010        	ldw	x,#16
 556  001d 84            	pop	a
 557                     ; 220 		if( EXTI_GetITStatus( EXTI_IT_Pin4 ) != RESET ) {
 559  001e cd0000        	call	_EXTI_GetITStatus
 561  0021 4d            	tnz	a
 562  0022 2706          	jreq	L332
 563                     ; 221 			EXTI_ClearITPendingBit( EXTI_IT_Pin4 );
 565  0024 ae0010        	ldw	x,#16
 566  0027 cd0000        	call	_EXTI_ClearITPendingBit
 568  002a               L332:
 569                     ; 223 }
 572  002a 85            	popw	x
 573  002b bf00          	ldw	c_y,x
 574  002d 320002        	pop	c_y+2
 575  0030 85            	popw	x
 576  0031 bf00          	ldw	c_x,x
 577  0033 320002        	pop	c_x+2
 578  0036 80            	iret	
 600                     ; 230 INTERRUPT_HANDLER(EXTI5_IRQHandler,13)
 600                     ; 231 {
 601                     .text:	section	.text,new
 602  0000               f_EXTI5_IRQHandler:
 606                     ; 235 }
 609  0000 80            	iret	
 631                     ; 242 INTERRUPT_HANDLER(EXTI6_IRQHandler,14)
 631                     ; 243 {
 632                     .text:	section	.text,new
 633  0000               f_EXTI6_IRQHandler:
 637                     ; 247 }
 640  0000 80            	iret	
 662                     ; 254 INTERRUPT_HANDLER(EXTI7_IRQHandler,15)
 662                     ; 255 {
 663                     .text:	section	.text,new
 664  0000               f_EXTI7_IRQHandler:
 668                     ; 259 }
 671  0000 80            	iret	
 693                     ; 266 INTERRUPT_HANDLER(LCD_AES_IRQHandler,16)
 693                     ; 267 {
 694                     .text:	section	.text,new
 695  0000               f_LCD_AES_IRQHandler:
 699                     ; 271 }
 702  0000 80            	iret	
 725                     ; 278 INTERRUPT_HANDLER(SWITCH_CSS_BREAK_DAC_IRQHandler,17)
 725                     ; 279 {
 726                     .text:	section	.text,new
 727  0000               f_SWITCH_CSS_BREAK_DAC_IRQHandler:
 731                     ; 283 }
 734  0000 80            	iret	
 757                     ; 290 INTERRUPT_HANDLER(ADC1_COMP_IRQHandler,18)
 757                     ; 291 {
 758                     .text:	section	.text,new
 759  0000               f_ADC1_COMP_IRQHandler:
 763                     ; 295 }
 766  0000 80            	iret	
 790                     ; 302 INTERRUPT_HANDLER(TIM2_UPD_OVF_TRG_BRK_USART2_TX_IRQHandler,19)
 790                     ; 303 {
 791                     .text:	section	.text,new
 792  0000               f_TIM2_UPD_OVF_TRG_BRK_USART2_TX_IRQHandler:
 796                     ; 307 }
 799  0000 80            	iret	
 822                     ; 314 INTERRUPT_HANDLER(TIM2_CC_USART2_RX_IRQHandler,20)
 822                     ; 315 {
 823                     .text:	section	.text,new
 824  0000               f_TIM2_CC_USART2_RX_IRQHandler:
 828                     ; 319 }
 831  0000 80            	iret	
 855                     ; 326 INTERRUPT_HANDLER(TIM3_UPD_OVF_TRG_BRK_USART3_TX_IRQHandler,21)
 855                     ; 327 {
 856                     .text:	section	.text,new
 857  0000               f_TIM3_UPD_OVF_TRG_BRK_USART3_TX_IRQHandler:
 861                     ; 331 }
 864  0000 80            	iret	
 887                     ; 338 INTERRUPT_HANDLER(TIM3_CC_USART3_RX_IRQHandler,22)
 887                     ; 339 {
 888                     .text:	section	.text,new
 889  0000               f_TIM3_CC_USART3_RX_IRQHandler:
 893                     ; 343 }
 896  0000 80            	iret	
 919                     ; 350 INTERRUPT_HANDLER(TIM1_UPD_OVF_TRG_COM_IRQHandler,23)
 919                     ; 351 {
 920                     .text:	section	.text,new
 921  0000               f_TIM1_UPD_OVF_TRG_COM_IRQHandler:
 925                     ; 355 }
 928  0000 80            	iret	
 950                     ; 362 INTERRUPT_HANDLER(TIM1_CC_IRQHandler,24)
 950                     ; 363 {
 951                     .text:	section	.text,new
 952  0000               f_TIM1_CC_IRQHandler:
 956                     ; 367 }
 959  0000 80            	iret	
 982                     ; 374 INTERRUPT_HANDLER(TIM4_UPD_OVF_TRG_IRQHandler,25)
 982                     ; 375 {
 983                     .text:	section	.text,new
 984  0000               f_TIM4_UPD_OVF_TRG_IRQHandler:
 988                     ; 379 }
 991  0000 80            	iret	
1013                     ; 386 INTERRUPT_HANDLER(SPI1_IRQHandler,26)
1013                     ; 387 {
1014                     .text:	section	.text,new
1015  0000               f_SPI1_IRQHandler:
1019                     ; 391 }
1022  0000 80            	iret	
1047                     ; 398 INTERRUPT_HANDLER(USART1_TX_TIM5_UPD_OVF_TRG_BRK_IRQHandler,27)
1047                     ; 399 {
1048                     .text:	section	.text,new
1049  0000               f_USART1_TX_TIM5_UPD_OVF_TRG_BRK_IRQHandler:
1051  0000 8a            	push	cc
1052  0001 84            	pop	a
1053  0002 a4bf          	and	a,#191
1054  0004 88            	push	a
1055  0005 86            	pop	cc
1056  0006 3b0002        	push	c_x+2
1057  0009 be00          	ldw	x,c_x
1058  000b 89            	pushw	x
1059  000c 3b0002        	push	c_y+2
1060  000f be00          	ldw	x,c_y
1061  0011 89            	pushw	x
1064                     ; 403 		USART_InterruptHandler();
1066  0012 cd0000        	call	_USART_InterruptHandler
1068                     ; 404 }
1071  0015 85            	popw	x
1072  0016 bf00          	ldw	c_y,x
1073  0018 320002        	pop	c_y+2
1074  001b 85            	popw	x
1075  001c bf00          	ldw	c_x,x
1076  001e 320002        	pop	c_x+2
1077  0021 80            	iret	
1102                     ; 411 INTERRUPT_HANDLER(USART1_RX_TIM5_CC_IRQHandler,28)
1102                     ; 412 {
1103                     .text:	section	.text,new
1104  0000               f_USART1_RX_TIM5_CC_IRQHandler:
1106  0000 8a            	push	cc
1107  0001 84            	pop	a
1108  0002 a4bf          	and	a,#191
1109  0004 88            	push	a
1110  0005 86            	pop	cc
1111  0006 3b0002        	push	c_x+2
1112  0009 be00          	ldw	x,c_x
1113  000b 89            	pushw	x
1114  000c 3b0002        	push	c_y+2
1115  000f be00          	ldw	x,c_y
1116  0011 89            	pushw	x
1119                     ; 416 	EINK_BUSY();
1121  0012 4b08          	push	#8
1122  0014 ae5000        	ldw	x,#20480
1123  0017 cd0000        	call	_GPIO_ResetBits
1125  001a 84            	pop	a
1126                     ; 417 	USART_InterruptHandler();
1128  001b cd0000        	call	_USART_InterruptHandler
1130                     ; 419 }
1133  001e 85            	popw	x
1134  001f bf00          	ldw	c_y,x
1135  0021 320002        	pop	c_y+2
1136  0024 85            	popw	x
1137  0025 bf00          	ldw	c_x,x
1138  0027 320002        	pop	c_x+2
1139  002a 80            	iret	
1162                     ; 426 INTERRUPT_HANDLER(I2C1_SPI2_IRQHandler,29)
1162                     ; 427 {
1163                     .text:	section	.text,new
1164  0000               f_I2C1_SPI2_IRQHandler:
1168                     ; 431 }
1171  0000 80            	iret	
1183                     	xref	_USART_InterruptHandler
1184                     	xdef	f_I2C1_SPI2_IRQHandler
1185                     	xdef	f_USART1_RX_TIM5_CC_IRQHandler
1186                     	xdef	f_USART1_TX_TIM5_UPD_OVF_TRG_BRK_IRQHandler
1187                     	xdef	f_SPI1_IRQHandler
1188                     	xdef	f_TIM4_UPD_OVF_TRG_IRQHandler
1189                     	xdef	f_TIM1_CC_IRQHandler
1190                     	xdef	f_TIM1_UPD_OVF_TRG_COM_IRQHandler
1191                     	xdef	f_TIM3_CC_USART3_RX_IRQHandler
1192                     	xdef	f_TIM3_UPD_OVF_TRG_BRK_USART3_TX_IRQHandler
1193                     	xdef	f_TIM2_CC_USART2_RX_IRQHandler
1194                     	xdef	f_TIM2_UPD_OVF_TRG_BRK_USART2_TX_IRQHandler
1195                     	xdef	f_ADC1_COMP_IRQHandler
1196                     	xdef	f_SWITCH_CSS_BREAK_DAC_IRQHandler
1197                     	xdef	f_LCD_AES_IRQHandler
1198                     	xdef	f_EXTI7_IRQHandler
1199                     	xdef	f_EXTI6_IRQHandler
1200                     	xdef	f_EXTI5_IRQHandler
1201                     	xdef	f_EXTI4_IRQHandler
1202                     	xdef	f_EXTI3_IRQHandler
1203                     	xdef	f_EXTI2_IRQHandler
1204                     	xdef	f_EXTI1_IRQHandler
1205                     	xdef	f_EXTI0_IRQHandler
1206                     	xdef	f_EXTID_H_IRQHandler
1207                     	xdef	f_EXTIB_G_IRQHandler
1208                     	xdef	f_EXTIE_F_PVD_IRQHandler
1209                     	xdef	f_RTC_CSSLSE_IRQHandler
1210                     	xdef	f_DMA1_CHANNEL2_3_IRQHandler
1211                     	xdef	f_DMA1_CHANNEL0_1_IRQHandler
1212                     	xdef	f_FLASH_IRQHandler
1213                     	xdef	f_TRAP_IRQHandler
1214                     	xdef	f_NonHandledInterrupt
1215                     	xref	_GPIO_ResetBits
1216                     	xref	_EXTI_ClearITPendingBit
1217                     	xref	_EXTI_GetITStatus
1218                     	xref.b	c_x
1219                     	xref.b	c_y
1238                     	end
