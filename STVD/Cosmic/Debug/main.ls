   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  61                     	switch	.data
  62  0000               L13_USART_TxEmpty:
  63  0000 01            	dc.b	1
 189                     ; 60 void main(void)
 189                     ; 61 {
 191                     .text:	section	.text,new
 192  0000               _main:
 194  0000 5245          	subw	sp,#69
 195       00000045      OFST:	set	69
 198                     ; 70   system_configure( );
 200  0002 cd0000        	call	_system_configure
 202                     ; 71 	SIC_SetBootloader( DISABLE );
 204  0005 4f            	clr	a
 205  0006 cd0000        	call	_SIC_SetBootloader
 207                     ; 75 	Init_GPIO();
 209  0009 cd0000        	call	_Init_GPIO
 211                     ; 80 	length ^= length;
 213  000c 0f44          	clr	(OFST-1,sp)
 214                     ; 81 	command ^= command;
 216  000e 0f01          	clr	(OFST-68,sp)
 217                     ; 82 	index ^= index;
 219  0010 0f02          	clr	(OFST-67,sp)
 220                     ; 83 	checksum ^= checksum;
 222                     ; 84 	clock ^= clock;
 224  0012 0f45          	clr	(OFST+0,sp)
 225                     ; 85 	lineCounter = EINK_VERTICAL_SIZE;
 227  0014 5500300000    	mov	_lineCounter,_COG_parameters+48
 228                     ; 86 	halfbreak = 1; 
 230  0019 35010000      	mov	_halfbreak,#1
 231                     ; 90 	AfterWakeup( );
 233  001d cd0000        	call	_AfterWakeup
 235                     ; 96 	enableInterrupts( );
 238  0020 9a            	rim	
 240                     ; 98 	EINK_READY( );
 243  0021 cd00fa        	call	LC002
 244  0024               L501:
 245                     ; 103 		if ( USART_IRQ_RecvByte( &command ) == ERR_OK ) {
 247  0024 96            	ldw	x,sp
 248  0025 5c            	incw	x
 249  0026 cd0000        	call	_USART_IRQ_RecvByte
 251  0029 4d            	tnz	a
 252  002a 2703cc00b1    	jrne	L111
 253                     ; 104 			SIC_GetInfoBoard ( command );
 255  002f 7b01          	ld	a,(OFST-68,sp)
 256  0031 cd0000        	call	_SIC_GetInfoBoard
 258                     ; 105 			if ( command == CMD_EINK ) {
 260  0034 7b01          	ld	a,(OFST-68,sp)
 261  0036 a12e          	cp	a,#46
 262  0038 2670          	jrne	L311
 263                     ; 106 				USART_IRQ_RecvByte( &length );
 265  003a 96            	ldw	x,sp
 266  003b 1c0044        	addw	x,#OFST-1
 267  003e cd0000        	call	_USART_IRQ_RecvByte
 269                     ; 107 				USART_IRQ_RecvByte( &index );
 271  0041 96            	ldw	x,sp
 272  0042 1c0002        	addw	x,#OFST-67
 273  0045 cd0000        	call	_USART_IRQ_RecvByte
 275                     ; 108 				checksum = (length ^ index);
 277  0048 7b44          	ld	a,(OFST-1,sp)
 278  004a 1802          	xor	a,(OFST-67,sp)
 279  004c 6b03          	ld	(OFST-66,sp),a
 280                     ; 109 				for ( i = 0; i < length; ++i ) {
 282  004e 0f45          	clr	(OFST+0,sp)
 284  0050 201d          	jra	L121
 285  0052               L511:
 286                     ; 110 					USART_IRQ_RecvByte( &RxRecv[i] );
 288  0052 cd0104        	call	LC003
 289  0055 1b45          	add	a,(OFST+0,sp)
 290  0057 2401          	jrnc	L23
 291  0059 5c            	incw	x
 292  005a               L23:
 293  005a 02            	rlwa	x,a
 294  005b cd0000        	call	_USART_IRQ_RecvByte
 296                     ; 111 					checksum ^= RxRecv[i];
 298  005e 96            	ldw	x,sp
 299  005f cd0104        	call	LC003
 300  0062 1b45          	add	a,(OFST+0,sp)
 301  0064 2401          	jrnc	L43
 302  0066 5c            	incw	x
 303  0067               L43:
 304  0067 02            	rlwa	x,a
 305  0068 7b03          	ld	a,(OFST-66,sp)
 306  006a f8            	xor	a,(x)
 307  006b 6b03          	ld	(OFST-66,sp),a
 308                     ; 109 				for ( i = 0; i < length; ++i ) {
 310  006d 0c45          	inc	(OFST+0,sp)
 311  006f               L121:
 314  006f 7b45          	ld	a,(OFST+0,sp)
 315  0071 1144          	cp	a,(OFST-1,sp)
 316  0073 96            	ldw	x,sp
 317  0074 25dc          	jrult	L511
 318                     ; 113 				USART_IRQ_RecvByte( &RxRecv[length] );
 320  0076 cd0104        	call	LC003
 321  0079 1b44          	add	a,(OFST-1,sp)
 322  007b 2401          	jrnc	L04
 323  007d 5c            	incw	x
 324  007e               L04:
 325  007e 02            	rlwa	x,a
 326  007f cd0000        	call	_USART_IRQ_RecvByte
 328                     ; 114 				EINK_READY();
 330  0082 ad76          	call	LC002
 331                     ; 116 				if ( checksum == RxRecv[length] ) {
 333  0084 96            	ldw	x,sp
 334  0085 ad7d          	call	LC003
 335  0087 1b44          	add	a,(OFST-1,sp)
 336  0089 2401          	jrnc	L44
 337  008b 5c            	incw	x
 338  008c               L44:
 339  008c 02            	rlwa	x,a
 340  008d f6            	ld	a,(x)
 341  008e 1103          	cp	a,(OFST-66,sp)
 342  0090 2613          	jrne	L521
 343                     ; 117 					EINK_Process( index, RxRecv, length );
 345  0092 7b44          	ld	a,(OFST-1,sp)
 346  0094 88            	push	a
 347  0095 96            	ldw	x,sp
 348  0096 1c0005        	addw	x,#OFST-64
 349  0099 89            	pushw	x
 350  009a 7b05          	ld	a,(OFST-64,sp)
 351  009c cd0000        	call	_EINK_Process
 353  009f 5b03          	addw	sp,#3
 354                     ; 118 					USART_SendByte( CMD_EINK );
 356  00a1 a62e          	ld	a,#46
 359  00a3 2002          	jp	LC001
 360  00a5               L521:
 361                     ; 121 					USART_SendByte( CMD_GET_ERROR );
 363  00a5 a61f          	ld	a,#31
 364  00a7               LC001:
 365  00a7 cd0000        	call	_USART_SendByte
 367  00aa               L311:
 368                     ; 125 			clock = 24;
 370  00aa a618          	ld	a,#24
 371  00ac 6b45          	ld	(OFST+0,sp),a
 373  00ae cc0024        	jra	L501
 374  00b1               L111:
 375                     ; 126 		} else if (clock == 0) {
 377  00b1 7b45          	ld	a,(OFST+0,sp)
 378  00b3 263e          	jrne	L331
 379                     ; 127 			if (lineCounter < EINK_VERTICAL_SIZE) {
 381  00b5 c60000        	ld	a,_lineCounter
 382  00b8 5f            	clrw	x
 383  00b9 97            	ld	xl,a
 384  00ba bf00          	ldw	c_x,x
 385  00bc ce002f        	ldw	x,_COG_parameters+47
 386  00bf b300          	cpw	x,c_x
 387  00c1 2312          	jrule	L531
 388                     ; 128 				lineCounter = EINK_VERTICAL_SIZE;
 390  00c3 5500300000    	mov	_lineCounter,_COG_parameters+48
 391                     ; 129 				EINK_DefaultScreen( );
 393  00c8 cd0000        	call	_EINK_DefaultScreen
 395                     ; 130 				halfbreak = 1;
 397  00cb 35010000      	mov	_halfbreak,#1
 398                     ; 131 				length ^= length;
 400  00cf 0f44          	clr	(OFST-1,sp)
 401                     ; 132 				command ^= command;
 403  00d1 0f01          	clr	(OFST-68,sp)
 404                     ; 133 				index ^= index;
 406  00d3 0f02          	clr	(OFST-67,sp)
 407                     ; 134 				checksum ^= checksum;
 409                     ; 135 				clock ^= clock;
 411  00d5               L531:
 412                     ; 138 			USART_IRQ_RecvBytes( RxRecv );
 414  00d5 96            	ldw	x,sp
 415  00d6 1c0004        	addw	x,#OFST-65
 416  00d9 cd0000        	call	_USART_IRQ_RecvBytes
 418                     ; 139 			PrepareToSleep();
 420  00dc cd0000        	call	_PrepareToSleep
 422                     ; 140 			halt(); // Enter Halt mode
 425  00df 8e            	halt	
 427                     ; 141 			AfterWakeup();
 430  00e0 cd0000        	call	_AfterWakeup
 432                     ; 142 			if (!halfbreak) halfbreak = 1;
 434  00e3 c60000        	ld	a,_halfbreak
 435  00e6 2604          	jrne	L731
 438  00e8 35010000      	mov	_halfbreak,#1
 439  00ec               L731:
 440                     ; 143 			clock = 24;
 442  00ec a618          	ld	a,#24
 443  00ee 6b45          	ld	(OFST+0,sp),a
 445  00f0 cc0024        	jra	L501
 446  00f3               L331:
 447                     ; 145 			EINK_READY();
 449  00f3 ad05          	call	LC002
 450                     ; 146 			clock--;
 452  00f5 0a45          	dec	(OFST+0,sp)
 453  00f7 cc0024        	jra	L501
 454  00fa               LC002:
 455  00fa 4b08          	push	#8
 456  00fc ae5000        	ldw	x,#20480
 457  00ff cd0000        	call	_GPIO_SetBits
 459  0102 84            	pop	a
 460  0103 81            	ret	
 461  0104               LC003:
 462  0104 1c0004        	addw	x,#OFST-65
 463  0107 9f            	ld	a,xl
 464  0108 5e            	swapw	x
 465  0109 81            	ret	
 493                     ; 151 void PrepareToSleep(void) {
 494                     .text:	section	.text,new
 495  0000               _PrepareToSleep:
 499                     ; 152 	SIC_UARTDisable();
 501  0000 cd0000        	call	_USART_DeInitialize
 505  0003 4f            	clr	a
 506  0004 cd0000        	call	_USART_ReceiveNotEmptyInterrupt
 508                     ; 153 	Init_GPIO();
 510  0007 cd0000        	call	_Init_GPIO
 512                     ; 154 	SIC_EXTIEnable();
 514  000a cd0000        	call	_EXTI_Initialize
 516                     ; 155 	EINK_READY();
 518  000d 4b08          	push	#8
 519  000f ae5000        	ldw	x,#20480
 520  0012 cd0000        	call	_GPIO_SetBits
 522  0015 84            	pop	a
 523                     ; 156 }
 526  0016 81            	ret	
 553                     ; 159 void AfterWakeup(void) {
 554                     .text:	section	.text,new
 555  0000               _AfterWakeup:
 559                     ; 160 	SIC_Initialize();
 561  0000 cd0000        	call	_SIC_Initialize
 563                     ; 161 	EINK_Initialize();
 565  0003 cd0000        	call	_EINK_Initialize
 567                     ; 162 	SIC_UARTEnable();
 569  0006 cd0000        	call	_USART_Initialize
 573  0009 a601          	ld	a,#1
 575                     ; 163 }
 578  000b cc0000        	jp	_USART_ReceiveNotEmptyInterrupt
 601                     ; 171 void Init_GPIO(void) {
 602                     .text:	section	.text,new
 603  0000               _Init_GPIO:
 607                     ; 173   GPIOA->DDR |= 0x00;
 609  0000 c65002        	ld	a,20482
 610                     ; 174   GPIOB->DDR = 0x00;
 612  0003 725f5007      	clr	20487
 613                     ; 175   GPIOC->DDR = 0x00;
 615  0007 725f500c      	clr	20492
 616                     ; 176   GPIOD->DDR = 0x00;
 618  000b 725f5011      	clr	20497
 619                     ; 177   GPIOE->DDR = 0x00;
 621  000f 725f5016      	clr	20502
 622                     ; 180   GPIOA->CR1 |= 0x00; 
 624  0013 c65003        	ld	a,20483
 625                     ; 181   GPIOB->CR1 = 0x00;
 627  0016 725f5008      	clr	20488
 628                     ; 182   GPIOC->CR1 = 0x00;
 630  001a 725f500d      	clr	20493
 631                     ; 183   GPIOD->CR1 = 0x00;
 633  001e 725f5012      	clr	20498
 634                     ; 184   GPIOE->CR1 = 0x00;
 636  0022 725f5017      	clr	20503
 637                     ; 187   GPIOA->ODR &= 0x01; // without SWIM
 639  0026 c65000        	ld	a,20480
 640  0029 a401          	and	a,#1
 641  002b c75000        	ld	20480,a
 642                     ; 188   GPIOB->ODR = 0;
 644  002e 725f5005      	clr	20485
 645                     ; 189   GPIOC->ODR = 0;
 647  0032 725f500a      	clr	20490
 648                     ; 190   GPIOD->ODR = 0;
 650  0036 725f500f      	clr	20495
 651                     ; 191   GPIOE->ODR = 0;
 653  003a 725f5014      	clr	20500
 654                     ; 193 }
 657  003e 81            	ret	
 695                     ; 200 void RTC_SoftWakeup(uint16_t counter)
 695                     ; 201 {
 696                     .text:	section	.text,new
 697  0000               _RTC_SoftWakeup:
 699  0000 89            	pushw	x
 700       00000000      OFST:	set	0
 703                     ; 203   CLK_PeripheralClockConfig(CLK_Peripheral_RTC, ENABLE);
 705  0001 ae0001        	ldw	x,#1
 706  0004 a612          	ld	a,#18
 707  0006 95            	ld	xh,a
 708  0007 cd0000        	call	_CLK_PeripheralClockConfig
 710                     ; 204   CLK_RTCClockConfig(CLK_RTCCLKSource_LSI,CLK_RTCCLKDiv_1); // LSI used for RTC (38kHz in datasheet)
 712  000a 5f            	clrw	x
 713  000b a604          	ld	a,#4
 714  000d 95            	ld	xh,a
 715  000e cd0000        	call	_CLK_RTCClockConfig
 717                     ; 207   RTC_WakeUpCmd(DISABLE); // Wake Up Unit must be disabled to configure RTC
 719  0011 4f            	clr	a
 720  0012 cd0000        	call	_RTC_WakeUpCmd
 722                     ; 208   RTC_WakeUpClockConfig(RTC_WakeUpClock_RTCCLK_Div16); // RTC clock divised by 16
 724  0015 4f            	clr	a
 725  0016 cd0000        	call	_RTC_WakeUpClockConfig
 727                     ; 210   RTC_SetWakeUpCounter(counter); // to obtain freq acq = 8 Hz
 729  0019 1e01          	ldw	x,(OFST+1,sp)
 730  001b cd0000        	call	_RTC_SetWakeUpCounter
 732                     ; 211   RTC_ITConfig(RTC_IT_WUT, ENABLE); // Activate RTC interrupt
 734  001e 4b01          	push	#1
 735  0020 ae0040        	ldw	x,#64
 736  0023 cd0000        	call	_RTC_ITConfig
 738  0026 84            	pop	a
 739                     ; 212 }
 742  0027 85            	popw	x
 743  0028 81            	ret	
 756                     	xdef	_main
 757                     	xdef	_AfterWakeup
 758                     	xdef	_PrepareToSleep
 759                     	xdef	_RTC_SoftWakeup
 760                     	xdef	_Init_GPIO
 761                     	xref	_halfbreak
 762                     	xref	_lineCounter
 763                     	xref	_SIC_SetBootloader
 764                     	xref	_SIC_GetInfoBoard
 765                     	xref	_SIC_Initialize
 766                     	xref	_EINK_DefaultScreen
 767                     	xref	_EINK_Process
 768                     	xref	_EINK_Initialize
 769                     	xref	_USART_IRQ_RecvBytes
 770                     	xref	_USART_IRQ_RecvByte
 771                     	xref	_USART_SendByte
 772                     	xref	_USART_ReceiveNotEmptyInterrupt
 773                     	xref	_USART_DeInitialize
 774                     	xref	_USART_Initialize
 775                     	xref	_EXTI_Initialize
 776                     	xref	_COG_parameters
 777                     	xref	_system_configure
 778                     	xref	_RTC_ITConfig
 779                     	xref	_RTC_WakeUpCmd
 780                     	xref	_RTC_SetWakeUpCounter
 781                     	xref	_RTC_WakeUpClockConfig
 782                     	xref	_GPIO_SetBits
 783                     	xref	_CLK_PeripheralClockConfig
 784                     	xref	_CLK_RTCClockConfig
 785                     	xref.b	c_x
 804                     	end
