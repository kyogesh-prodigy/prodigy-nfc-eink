   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  61                     	switch	.data
  62  0000               L13_USART_TxEmpty:
  63  0000 01            	dc.b	1
 189                     ; 61 void main(void)
 189                     ; 62 {
 191                     .text:	section	.text,new
 192  0000               _main:
 194  0000 5245          	subw	sp,#69
 195       00000045      OFST:	set	69
 198                     ; 71   system_configure( );
 200  0002 cd0000        	call	_system_configure
 202                     ; 72 	SIC_SetBootloader( DISABLE );
 204  0005 4f            	clr	a
 205  0006 cd0000        	call	_SIC_SetBootloader
 207                     ; 76 	Init_GPIO();
 209  0009 cd0000        	call	_Init_GPIO
 211                     ; 81 	length ^= length;
 213  000c 0f44          	clr	(OFST-1,sp)
 215                     ; 82 	command ^= command;
 217  000e 0f01          	clr	(OFST-68,sp)
 219                     ; 83 	index ^= index;
 221  0010 0f02          	clr	(OFST-67,sp)
 223                     ; 84 	checksum ^= checksum;
 225                     ; 85 	clock ^= clock;
 227  0012 0f45          	clr	(OFST+0,sp)
 229                     ; 86 	lineCounter = EINK_VERTICAL_SIZE;
 231  0014 5500300000    	mov	_lineCounter,_COG_parameters+48
 232                     ; 87 	halfbreak = 1; 
 234  0019 35010000      	mov	_halfbreak,#1
 235                     ; 91 	AfterWakeup( );
 237  001d cd0000        	call	_AfterWakeup
 239                     ; 97 	enableInterrupts( );
 242  0020 9a            	rim	
 244                     ; 99 	EINK_READY( );
 247  0021 cd00fa        	call	LC002
 248  0024               L501:
 249                     ; 104 		if ( USART_IRQ_RecvByte( &command ) == ERR_OK ) {
 251  0024 96            	ldw	x,sp
 252  0025 5c            	incw	x
 253  0026 cd0000        	call	_USART_IRQ_RecvByte
 255  0029 4d            	tnz	a
 256  002a 2703cc00b1    	jrne	L111
 257                     ; 105 			SIC_GetInfoBoard ( command );
 259  002f 7b01          	ld	a,(OFST-68,sp)
 260  0031 cd0000        	call	_SIC_GetInfoBoard
 262                     ; 106 			if ( command == CMD_EINK ) {
 264  0034 7b01          	ld	a,(OFST-68,sp)
 265  0036 a12e          	cp	a,#46
 266  0038 2670          	jrne	L311
 267                     ; 107 				USART_IRQ_RecvByte( &length );
 269  003a 96            	ldw	x,sp
 270  003b 1c0044        	addw	x,#OFST-1
 271  003e cd0000        	call	_USART_IRQ_RecvByte
 273                     ; 108 				USART_IRQ_RecvByte( &index );
 275  0041 96            	ldw	x,sp
 276  0042 1c0002        	addw	x,#OFST-67
 277  0045 cd0000        	call	_USART_IRQ_RecvByte
 279                     ; 109 				checksum = (length ^ index);
 281  0048 7b44          	ld	a,(OFST-1,sp)
 282  004a 1802          	xor	a,(OFST-67,sp)
 283  004c 6b03          	ld	(OFST-66,sp),a
 285                     ; 110 				for ( i = 0; i < length; ++i ) {
 287  004e 0f45          	clr	(OFST+0,sp)
 290  0050 201d          	jra	L121
 291  0052               L511:
 292                     ; 111 					USART_IRQ_RecvByte( &RxRecv[i] );
 294  0052 cd0104        	call	LC003
 295  0055 1b45          	add	a,(OFST+0,sp)
 296  0057 2401          	jrnc	L23
 297  0059 5c            	incw	x
 298  005a               L23:
 299  005a 02            	rlwa	x,a
 300  005b cd0000        	call	_USART_IRQ_RecvByte
 302                     ; 112 					checksum ^= RxRecv[i];
 304  005e 96            	ldw	x,sp
 305  005f cd0104        	call	LC003
 306  0062 1b45          	add	a,(OFST+0,sp)
 307  0064 2401          	jrnc	L43
 308  0066 5c            	incw	x
 309  0067               L43:
 310  0067 02            	rlwa	x,a
 311  0068 7b03          	ld	a,(OFST-66,sp)
 312  006a f8            	xor	a,(x)
 313  006b 6b03          	ld	(OFST-66,sp),a
 315                     ; 110 				for ( i = 0; i < length; ++i ) {
 317  006d 0c45          	inc	(OFST+0,sp)
 319  006f               L121:
 322  006f 7b45          	ld	a,(OFST+0,sp)
 323  0071 1144          	cp	a,(OFST-1,sp)
 324  0073 96            	ldw	x,sp
 325  0074 25dc          	jrult	L511
 326                     ; 114 				USART_IRQ_RecvByte( &RxRecv[length] );
 328  0076 cd0104        	call	LC003
 329  0079 1b44          	add	a,(OFST-1,sp)
 330  007b 2401          	jrnc	L04
 331  007d 5c            	incw	x
 332  007e               L04:
 333  007e 02            	rlwa	x,a
 334  007f cd0000        	call	_USART_IRQ_RecvByte
 336                     ; 115 				EINK_READY();
 338  0082 ad76          	call	LC002
 339                     ; 117 				if ( checksum == RxRecv[length] ) {
 341  0084 96            	ldw	x,sp
 342  0085 ad7d          	call	LC003
 343  0087 1b44          	add	a,(OFST-1,sp)
 344  0089 2401          	jrnc	L44
 345  008b 5c            	incw	x
 346  008c               L44:
 347  008c 02            	rlwa	x,a
 348  008d f6            	ld	a,(x)
 349  008e 1103          	cp	a,(OFST-66,sp)
 350  0090 2613          	jrne	L521
 351                     ; 118 					EINK_Process( index, RxRecv, length );
 353  0092 7b44          	ld	a,(OFST-1,sp)
 354  0094 88            	push	a
 355  0095 96            	ldw	x,sp
 356  0096 1c0005        	addw	x,#OFST-64
 357  0099 89            	pushw	x
 358  009a 7b05          	ld	a,(OFST-64,sp)
 359  009c cd0000        	call	_EINK_Process
 361  009f 5b03          	addw	sp,#3
 362                     ; 119 					USART_SendByte( CMD_EINK );
 364  00a1 a62e          	ld	a,#46
 367  00a3 2002          	jp	LC001
 368  00a5               L521:
 369                     ; 122 					USART_SendByte( CMD_GET_ERROR );
 371  00a5 a61f          	ld	a,#31
 372  00a7               LC001:
 373  00a7 cd0000        	call	_USART_SendByte
 375  00aa               L311:
 376                     ; 126 			clock = 24;
 378  00aa a618          	ld	a,#24
 379  00ac 6b45          	ld	(OFST+0,sp),a
 382  00ae cc0024        	jra	L501
 383  00b1               L111:
 384                     ; 127 		} else if (clock == 0) {
 386  00b1 7b45          	ld	a,(OFST+0,sp)
 387  00b3 263e          	jrne	L331
 388                     ; 128 			if (lineCounter < EINK_VERTICAL_SIZE) {
 390  00b5 c60000        	ld	a,_lineCounter
 391  00b8 5f            	clrw	x
 392  00b9 97            	ld	xl,a
 393  00ba bf00          	ldw	c_x,x
 394  00bc ce002f        	ldw	x,_COG_parameters+47
 395  00bf b300          	cpw	x,c_x
 396  00c1 2312          	jrule	L531
 397                     ; 129 				lineCounter = EINK_VERTICAL_SIZE;
 399  00c3 5500300000    	mov	_lineCounter,_COG_parameters+48
 400                     ; 130 				EINK_DefaultScreen( );
 402  00c8 cd0000        	call	_EINK_DefaultScreen
 404                     ; 131 				halfbreak = 1;
 406  00cb 35010000      	mov	_halfbreak,#1
 407                     ; 132 				length ^= length;
 409  00cf 0f44          	clr	(OFST-1,sp)
 411                     ; 133 				command ^= command;
 413  00d1 0f01          	clr	(OFST-68,sp)
 415                     ; 134 				index ^= index;
 417  00d3 0f02          	clr	(OFST-67,sp)
 419                     ; 135 				checksum ^= checksum;
 421                     ; 136 				clock ^= clock;
 423  00d5               L531:
 424                     ; 139 			USART_IRQ_RecvBytes( RxRecv );
 426  00d5 96            	ldw	x,sp
 427  00d6 1c0004        	addw	x,#OFST-65
 428  00d9 cd0000        	call	_USART_IRQ_RecvBytes
 430                     ; 140 			PrepareToSleep();
 432  00dc cd0000        	call	_PrepareToSleep
 434                     ; 141 			halt(); // Enter Halt mode
 437  00df 8e            	halt	
 439                     ; 142 			AfterWakeup();
 442  00e0 cd0000        	call	_AfterWakeup
 444                     ; 143 			if (!halfbreak) halfbreak = 1;
 446  00e3 c60000        	ld	a,_halfbreak
 447  00e6 2604          	jrne	L731
 450  00e8 35010000      	mov	_halfbreak,#1
 451  00ec               L731:
 452                     ; 144 			clock = 24;
 454  00ec a618          	ld	a,#24
 455  00ee 6b45          	ld	(OFST+0,sp),a
 458  00f0 cc0024        	jra	L501
 459  00f3               L331:
 460                     ; 146 			EINK_READY();
 462  00f3 ad05          	call	LC002
 463                     ; 147 			clock--;
 465  00f5 0a45          	dec	(OFST+0,sp)
 467  00f7 cc0024        	jra	L501
 468  00fa               LC002:
 469  00fa 4b08          	push	#8
 470  00fc ae5000        	ldw	x,#20480
 471  00ff cd0000        	call	_GPIO_SetBits
 473  0102 84            	pop	a
 474  0103 81            	ret	
 475  0104               LC003:
 476  0104 1c0004        	addw	x,#OFST-65
 477  0107 9f            	ld	a,xl
 478  0108 5e            	swapw	x
 479  0109 81            	ret	
 507                     ; 152 void PrepareToSleep(void) {
 508                     .text:	section	.text,new
 509  0000               _PrepareToSleep:
 513                     ; 153 	SIC_UARTDisable();
 515  0000 cd0000        	call	_USART_DeInitialize
 519  0003 4f            	clr	a
 520  0004 cd0000        	call	_USART_ReceiveNotEmptyInterrupt
 522                     ; 154 	Init_GPIO();
 524  0007 cd0000        	call	_Init_GPIO
 526                     ; 155 	SIC_EXTIEnable();
 528  000a cd0000        	call	_EXTI_Initialize
 530                     ; 156 	EINK_READY();
 532  000d 4b08          	push	#8
 533  000f ae5000        	ldw	x,#20480
 534  0012 cd0000        	call	_GPIO_SetBits
 536  0015 84            	pop	a
 537                     ; 157 }
 540  0016 81            	ret	
 567                     ; 160 void AfterWakeup(void) {
 568                     .text:	section	.text,new
 569  0000               _AfterWakeup:
 573                     ; 161 	SIC_Initialize();
 575  0000 cd0000        	call	_SIC_Initialize
 577                     ; 162 	EINK_Initialize();
 579  0003 cd0000        	call	_EINK_Initialize
 581                     ; 163 	SIC_UARTEnable();
 583  0006 cd0000        	call	_USART_Initialize
 587  0009 a601          	ld	a,#1
 589                     ; 164 }
 592  000b cc0000        	jp	_USART_ReceiveNotEmptyInterrupt
 615                     ; 172 void Init_GPIO(void) {
 616                     .text:	section	.text,new
 617  0000               _Init_GPIO:
 621                     ; 174   GPIOA->DDR |= 0x00;
 623  0000 c65002        	ld	a,20482
 624                     ; 175   GPIOB->DDR = 0x00;
 626  0003 725f5007      	clr	20487
 627                     ; 176   GPIOC->DDR = 0x00;
 629  0007 725f500c      	clr	20492
 630                     ; 177   GPIOD->DDR = 0x00;
 632  000b 725f5011      	clr	20497
 633                     ; 178   GPIOE->DDR = 0x00;
 635  000f 725f5016      	clr	20502
 636                     ; 181   GPIOA->CR1 |= 0x00; 
 638  0013 c65003        	ld	a,20483
 639                     ; 182   GPIOB->CR1 = 0x00;
 641  0016 725f5008      	clr	20488
 642                     ; 183   GPIOC->CR1 = 0x00;
 644  001a 725f500d      	clr	20493
 645                     ; 184   GPIOD->CR1 = 0x00;
 647  001e 725f5012      	clr	20498
 648                     ; 185   GPIOE->CR1 = 0x00;
 650  0022 725f5017      	clr	20503
 651                     ; 188   GPIOA->ODR &= 0x01; // without SWIM
 653  0026 c65000        	ld	a,20480
 654  0029 a401          	and	a,#1
 655  002b c75000        	ld	20480,a
 656                     ; 189   GPIOB->ODR = 0;
 658  002e 725f5005      	clr	20485
 659                     ; 190   GPIOC->ODR = 0;
 661  0032 725f500a      	clr	20490
 662                     ; 191   GPIOD->ODR = 0;
 664  0036 725f500f      	clr	20495
 665                     ; 192   GPIOE->ODR = 0;
 667  003a 725f5014      	clr	20500
 668                     ; 194 }
 671  003e 81            	ret	
 709                     ; 201 void RTC_SoftWakeup(uint16_t counter)
 709                     ; 202 {
 710                     .text:	section	.text,new
 711  0000               _RTC_SoftWakeup:
 713  0000 89            	pushw	x
 714       00000000      OFST:	set	0
 717                     ; 204   CLK_PeripheralClockConfig(CLK_Peripheral_RTC, ENABLE);
 719  0001 ae1201        	ldw	x,#4609
 720  0004 cd0000        	call	_CLK_PeripheralClockConfig
 722                     ; 205   CLK_RTCClockConfig(CLK_RTCCLKSource_LSI,CLK_RTCCLKDiv_1); // LSI used for RTC (38kHz in datasheet)
 724  0007 ae0400        	ldw	x,#1024
 725  000a cd0000        	call	_CLK_RTCClockConfig
 727                     ; 208   RTC_WakeUpCmd(DISABLE); // Wake Up Unit must be disabled to configure RTC
 729  000d 4f            	clr	a
 730  000e cd0000        	call	_RTC_WakeUpCmd
 732                     ; 209   RTC_WakeUpClockConfig(RTC_WakeUpClock_RTCCLK_Div16); // RTC clock divised by 16
 734  0011 4f            	clr	a
 735  0012 cd0000        	call	_RTC_WakeUpClockConfig
 737                     ; 211   RTC_SetWakeUpCounter(counter); // to obtain freq acq = 8 Hz
 739  0015 1e01          	ldw	x,(OFST+1,sp)
 740  0017 cd0000        	call	_RTC_SetWakeUpCounter
 742                     ; 212   RTC_ITConfig(RTC_IT_WUT, ENABLE); // Activate RTC interrupt
 744  001a 4b01          	push	#1
 745  001c ae0040        	ldw	x,#64
 746  001f cd0000        	call	_RTC_ITConfig
 748                     ; 213 }
 751  0022 5b03          	addw	sp,#3
 752  0024 81            	ret	
 765                     	xdef	_main
 766                     	xdef	_AfterWakeup
 767                     	xdef	_PrepareToSleep
 768                     	xdef	_RTC_SoftWakeup
 769                     	xdef	_Init_GPIO
 770                     	xref	_halfbreak
 771                     	xref	_lineCounter
 772                     	xref	_SIC_SetBootloader
 773                     	xref	_SIC_GetInfoBoard
 774                     	xref	_SIC_Initialize
 775                     	xref	_EINK_DefaultScreen
 776                     	xref	_EINK_Process
 777                     	xref	_EINK_Initialize
 778                     	xref	_USART_IRQ_RecvBytes
 779                     	xref	_USART_IRQ_RecvByte
 780                     	xref	_USART_SendByte
 781                     	xref	_USART_ReceiveNotEmptyInterrupt
 782                     	xref	_USART_DeInitialize
 783                     	xref	_USART_Initialize
 784                     	xref	_EXTI_Initialize
 785                     	xref	_COG_parameters
 786                     	xref	_system_configure
 787                     	xref	_RTC_ITConfig
 788                     	xref	_RTC_WakeUpCmd
 789                     	xref	_RTC_SetWakeUpCounter
 790                     	xref	_RTC_WakeUpClockConfig
 791                     	xref	_GPIO_SetBits
 792                     	xref	_CLK_PeripheralClockConfig
 793                     	xref	_CLK_RTCClockConfig
 794                     	xref.b	c_x
 813                     	end
