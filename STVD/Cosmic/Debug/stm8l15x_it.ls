   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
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
 536  0000 3b0002        	push	c_x+2
 537  0003 be00          	ldw	x,c_x
 538  0005 89            	pushw	x
 539  0006 3b0002        	push	c_y+2
 540  0009 be00          	ldw	x,c_y
 541  000b 89            	pushw	x
 544                     ; 219 		EINK_BUSY();
 546  000c 4b08          	push	#8
 547  000e ae5000        	ldw	x,#20480
 548  0011 cd0000        	call	_GPIO_ResetBits
 550  0014 ae0010        	ldw	x,#16
 551  0017 84            	pop	a
 552                     ; 220 		if( EXTI_GetITStatus( EXTI_IT_Pin4 ) != RESET ) {
 554  0018 cd0000        	call	_EXTI_GetITStatus
 556  001b 4d            	tnz	a
 557  001c 2706          	jreq	L332
 558                     ; 221 			EXTI_ClearITPendingBit( EXTI_IT_Pin4 );
 560  001e ae0010        	ldw	x,#16
 561  0021 cd0000        	call	_EXTI_ClearITPendingBit
 563  0024               L332:
 564                     ; 223 }
 567  0024 85            	popw	x
 568  0025 bf00          	ldw	c_y,x
 569  0027 320002        	pop	c_y+2
 570  002a 85            	popw	x
 571  002b bf00          	ldw	c_x,x
 572  002d 320002        	pop	c_x+2
 573  0030 80            	iret	
 595                     ; 230 INTERRUPT_HANDLER(EXTI5_IRQHandler,13)
 595                     ; 231 {
 596                     .text:	section	.text,new
 597  0000               f_EXTI5_IRQHandler:
 601                     ; 235 }
 604  0000 80            	iret	
 626                     ; 242 INTERRUPT_HANDLER(EXTI6_IRQHandler,14)
 626                     ; 243 {
 627                     .text:	section	.text,new
 628  0000               f_EXTI6_IRQHandler:
 632                     ; 247 }
 635  0000 80            	iret	
 657                     ; 254 INTERRUPT_HANDLER(EXTI7_IRQHandler,15)
 657                     ; 255 {
 658                     .text:	section	.text,new
 659  0000               f_EXTI7_IRQHandler:
 663                     ; 259 }
 666  0000 80            	iret	
 688                     ; 266 INTERRUPT_HANDLER(LCD_AES_IRQHandler,16)
 688                     ; 267 {
 689                     .text:	section	.text,new
 690  0000               f_LCD_AES_IRQHandler:
 694                     ; 271 }
 697  0000 80            	iret	
 720                     ; 278 INTERRUPT_HANDLER(SWITCH_CSS_BREAK_DAC_IRQHandler,17)
 720                     ; 279 {
 721                     .text:	section	.text,new
 722  0000               f_SWITCH_CSS_BREAK_DAC_IRQHandler:
 726                     ; 283 }
 729  0000 80            	iret	
 752                     ; 290 INTERRUPT_HANDLER(ADC1_COMP_IRQHandler,18)
 752                     ; 291 {
 753                     .text:	section	.text,new
 754  0000               f_ADC1_COMP_IRQHandler:
 758                     ; 295 }
 761  0000 80            	iret	
 785                     ; 302 INTERRUPT_HANDLER(TIM2_UPD_OVF_TRG_BRK_USART2_TX_IRQHandler,19)
 785                     ; 303 {
 786                     .text:	section	.text,new
 787  0000               f_TIM2_UPD_OVF_TRG_BRK_USART2_TX_IRQHandler:
 791                     ; 307 }
 794  0000 80            	iret	
 817                     ; 314 INTERRUPT_HANDLER(TIM2_CC_USART2_RX_IRQHandler,20)
 817                     ; 315 {
 818                     .text:	section	.text,new
 819  0000               f_TIM2_CC_USART2_RX_IRQHandler:
 823                     ; 319 }
 826  0000 80            	iret	
 850                     ; 326 INTERRUPT_HANDLER(TIM3_UPD_OVF_TRG_BRK_USART3_TX_IRQHandler,21)
 850                     ; 327 {
 851                     .text:	section	.text,new
 852  0000               f_TIM3_UPD_OVF_TRG_BRK_USART3_TX_IRQHandler:
 856                     ; 331 }
 859  0000 80            	iret	
 882                     ; 338 INTERRUPT_HANDLER(TIM3_CC_USART3_RX_IRQHandler,22)
 882                     ; 339 {
 883                     .text:	section	.text,new
 884  0000               f_TIM3_CC_USART3_RX_IRQHandler:
 888                     ; 343 }
 891  0000 80            	iret	
 914                     ; 350 INTERRUPT_HANDLER(TIM1_UPD_OVF_TRG_COM_IRQHandler,23)
 914                     ; 351 {
 915                     .text:	section	.text,new
 916  0000               f_TIM1_UPD_OVF_TRG_COM_IRQHandler:
 920                     ; 355 }
 923  0000 80            	iret	
 945                     ; 362 INTERRUPT_HANDLER(TIM1_CC_IRQHandler,24)
 945                     ; 363 {
 946                     .text:	section	.text,new
 947  0000               f_TIM1_CC_IRQHandler:
 951                     ; 367 }
 954  0000 80            	iret	
 977                     ; 374 INTERRUPT_HANDLER(TIM4_UPD_OVF_TRG_IRQHandler,25)
 977                     ; 375 {
 978                     .text:	section	.text,new
 979  0000               f_TIM4_UPD_OVF_TRG_IRQHandler:
 983                     ; 379 }
 986  0000 80            	iret	
1008                     ; 386 INTERRUPT_HANDLER(SPI1_IRQHandler,26)
1008                     ; 387 {
1009                     .text:	section	.text,new
1010  0000               f_SPI1_IRQHandler:
1014                     ; 391 }
1017  0000 80            	iret	
1042                     ; 398 INTERRUPT_HANDLER(USART1_TX_TIM5_UPD_OVF_TRG_BRK_IRQHandler,27)
1042                     ; 399 {
1043                     .text:	section	.text,new
1044  0000               f_USART1_TX_TIM5_UPD_OVF_TRG_BRK_IRQHandler:
1046  0000 3b0002        	push	c_x+2
1047  0003 be00          	ldw	x,c_x
1048  0005 89            	pushw	x
1049  0006 3b0002        	push	c_y+2
1050  0009 be00          	ldw	x,c_y
1051  000b 89            	pushw	x
1054                     ; 403 		USART_InterruptHandler();
1056  000c cd0000        	call	_USART_InterruptHandler
1058                     ; 404 }
1061  000f 85            	popw	x
1062  0010 bf00          	ldw	c_y,x
1063  0012 320002        	pop	c_y+2
1064  0015 85            	popw	x
1065  0016 bf00          	ldw	c_x,x
1066  0018 320002        	pop	c_x+2
1067  001b 80            	iret	
1092                     ; 411 INTERRUPT_HANDLER(USART1_RX_TIM5_CC_IRQHandler,28)
1092                     ; 412 {
1093                     .text:	section	.text,new
1094  0000               f_USART1_RX_TIM5_CC_IRQHandler:
1096  0000 3b0002        	push	c_x+2
1097  0003 be00          	ldw	x,c_x
1098  0005 89            	pushw	x
1099  0006 3b0002        	push	c_y+2
1100  0009 be00          	ldw	x,c_y
1101  000b 89            	pushw	x
1104                     ; 416 	EINK_BUSY();
1106  000c 4b08          	push	#8
1107  000e ae5000        	ldw	x,#20480
1108  0011 cd0000        	call	_GPIO_ResetBits
1110  0014 84            	pop	a
1111                     ; 417 	USART_InterruptHandler();
1113  0015 cd0000        	call	_USART_InterruptHandler
1115                     ; 419 }
1118  0018 85            	popw	x
1119  0019 bf00          	ldw	c_y,x
1120  001b 320002        	pop	c_y+2
1121  001e 85            	popw	x
1122  001f bf00          	ldw	c_x,x
1123  0021 320002        	pop	c_x+2
1124  0024 80            	iret	
1147                     ; 426 INTERRUPT_HANDLER(I2C1_SPI2_IRQHandler,29)
1147                     ; 427 {
1148                     .text:	section	.text,new
1149  0000               f_I2C1_SPI2_IRQHandler:
1153                     ; 431 }
1156  0000 80            	iret	
1168                     	xref	_USART_InterruptHandler
1169                     	xdef	f_I2C1_SPI2_IRQHandler
1170                     	xdef	f_USART1_RX_TIM5_CC_IRQHandler
1171                     	xdef	f_USART1_TX_TIM5_UPD_OVF_TRG_BRK_IRQHandler
1172                     	xdef	f_SPI1_IRQHandler
1173                     	xdef	f_TIM4_UPD_OVF_TRG_IRQHandler
1174                     	xdef	f_TIM1_CC_IRQHandler
1175                     	xdef	f_TIM1_UPD_OVF_TRG_COM_IRQHandler
1176                     	xdef	f_TIM3_CC_USART3_RX_IRQHandler
1177                     	xdef	f_TIM3_UPD_OVF_TRG_BRK_USART3_TX_IRQHandler
1178                     	xdef	f_TIM2_CC_USART2_RX_IRQHandler
1179                     	xdef	f_TIM2_UPD_OVF_TRG_BRK_USART2_TX_IRQHandler
1180                     	xdef	f_ADC1_COMP_IRQHandler
1181                     	xdef	f_SWITCH_CSS_BREAK_DAC_IRQHandler
1182                     	xdef	f_LCD_AES_IRQHandler
1183                     	xdef	f_EXTI7_IRQHandler
1184                     	xdef	f_EXTI6_IRQHandler
1185                     	xdef	f_EXTI5_IRQHandler
1186                     	xdef	f_EXTI4_IRQHandler
1187                     	xdef	f_EXTI3_IRQHandler
1188                     	xdef	f_EXTI2_IRQHandler
1189                     	xdef	f_EXTI1_IRQHandler
1190                     	xdef	f_EXTI0_IRQHandler
1191                     	xdef	f_EXTID_H_IRQHandler
1192                     	xdef	f_EXTIB_G_IRQHandler
1193                     	xdef	f_EXTIE_F_PVD_IRQHandler
1194                     	xdef	f_RTC_CSSLSE_IRQHandler
1195                     	xdef	f_DMA1_CHANNEL2_3_IRQHandler
1196                     	xdef	f_DMA1_CHANNEL0_1_IRQHandler
1197                     	xdef	f_FLASH_IRQHandler
1198                     	xdef	f_TRAP_IRQHandler
1199                     	xdef	f_NonHandledInterrupt
1200                     	xref	_GPIO_ResetBits
1201                     	xref	_EXTI_ClearITPendingBit
1202                     	xref	_EXTI_GetITStatus
1203                     	xref.b	c_x
1204                     	xref.b	c_y
1223                     	end
