   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  42                     	switch	.data
  43  0000               L71_USART_TxEmpty:
  44  0000 01            	dc.b	1
  72                     	switch	.data
  73  0001               L33_TIM3_CCR1_Val:
  74  0001 186a          	dc.w	6250
 104                     	switch	.data
 105  0003               _tapitData:
 106  0003 00            	dc.b	0
 107  0004 000000000000  	ds.b	319
 138                     ; 29 void TAPIT_Initialize( void ) {
 140                     .text:	section	.text,new
 141  0000               _TAPIT_Initialize:
 145                     ; 30 	GPIO_Init(
 145                     ; 31 		TAPIT_GPIOB, 
 145                     ; 32 		TAPIT_GPIOB_PIN, 
 145                     ; 33 		GPIO_Mode_Out_PP_Low_Slow
 145                     ; 34 	);
 147  0000 4bc0          	push	#192
 148  0002 4bff          	push	#255
 149  0004 ae5005        	ldw	x,#20485
 150  0007 cd0000        	call	_GPIO_Init
 152  000a 85            	popw	x
 153                     ; 36 	GPIO_Init(
 153                     ; 37 		TAPIT_GPIOD, 
 153                     ; 38 		TAPIT_GPIOD_PIN, 
 153                     ; 39 		GPIO_Mode_Out_PP_Low_Slow
 153                     ; 40 	);
 155  000b 4bc0          	push	#192
 156  000d 4b7f          	push	#127
 157  000f ae500f        	ldw	x,#20495
 158  0012 cd0000        	call	_GPIO_Init
 160  0015 85            	popw	x
 161                     ; 42 	TIM3_Initialize();
 164                     ; 43 }
 167  0016 cc0000        	jp	_TIM3_Initialize
 194                     ; 45 void TAPIT_Running( void ) {
 195                     .text:	section	.text,new
 196  0000               _TAPIT_Running:
 200                     ; 46 	TAPIT_Reset( );
 202  0000 cd0000        	call	_TAPIT_Reset
 204                     ; 48 	TIM3_SetCompare1( TIM3_CCR1_Val * 2 );	
 206  0003 ce0001        	ldw	x,L33_TIM3_CCR1_Val
 207  0006 58            	sllw	x
 208  0007 cd0000        	call	_TIM3_SetCompare1
 210                     ; 49 	TIM3_StartTimer();
 213                     ; 51 }
 216  000a cc0000        	jp	_TIM3_StartTimer
 271                     .const:	section	.text
 272  0000               L23:
 273  0000 00001010      	dc.l	4112
 274                     ; 53 void TAPIT_Reset( void ) {
 275                     .text:	section	.text,new
 276  0000               _TAPIT_Reset:
 278  0000 520a          	subw	sp,#10
 279       0000000a      OFST:	set	10
 282                     ; 55 	uint8_t *ptrData = tapitData;
 284  0002 ae0003        	ldw	x,#_tapitData
 285  0005 1f01          	ldw	(OFST-9,sp),x
 286                     ; 56 	maxSize = FLASH_ReadWord( ADDRESS_LENGTH );
 288  0007 ae1000        	ldw	x,#4096
 289  000a 89            	pushw	x
 290  000b 5f            	clrw	x
 291  000c 89            	pushw	x
 292  000d cd0000        	call	_FLASH_ReadWord
 294  0010 5b04          	addw	sp,#4
 295  0012 ae0005        	ldw	x,#_maxSize
 296  0015 cd0000        	call	c_rtol
 298                     ; 57 	maxTime = FLASH_ReadWord( ADDRESS_TIME );
 300  0018 ae1004        	ldw	x,#4100
 301  001b 89            	pushw	x
 302  001c 5f            	clrw	x
 303  001d 89            	pushw	x
 304  001e cd0000        	call	_FLASH_ReadWord
 306  0021 5b04          	addw	sp,#4
 307  0023 ae0009        	ldw	x,#_maxTime
 308  0026 cd0000        	call	c_rtol
 310                     ; 58 	timeCounter = 0;
 312  0029 5f            	clrw	x
 313  002a cf000d        	ldw	_timeCounter,x
 314                     ; 59 	if ( maxSize == 0 || maxTime == 0 ) {
 316  002d ae0005        	ldw	x,#_maxSize
 317  0030 cd0000        	call	c_lzmp
 319  0033 274f          	jreq	L63
 321  0035 ae0009        	ldw	x,#_maxTime
 322  0038 cd0000        	call	c_lzmp
 324                     ; 60 		return;
 326  003b 2747          	jreq	L63
 327                     ; 62 	endAddress = ADDRESS_DATA + maxSize;
 329  003d ae0005        	ldw	x,#_maxSize
 330  0040 cd0000        	call	c_ltor
 332  0043 ae0000        	ldw	x,#L23
 333  0046 cd0000        	call	c_ladd
 335  0049 96            	ldw	x,sp
 336  004a 1c0003        	addw	x,#OFST-7
 337  004d cd0000        	call	c_rtol
 339                     ; 63 	for ( i = ADDRESS_DATA; i < endAddress; ++i ) {
 341  0050 ae1010        	ldw	x,#4112
 342  0053 1f09          	ldw	(OFST-1,sp),x
 343  0055 5f            	clrw	x
 344  0056 1f07          	ldw	(OFST-3,sp),x
 346  0058 201a          	jra	L131
 347  005a               L521:
 348                     ; 64 		*ptrData++ = FLASH_ReadByte( i );
 350  005a 1e09          	ldw	x,(OFST-1,sp)
 351  005c 89            	pushw	x
 352  005d 1e09          	ldw	x,(OFST-1,sp)
 353  005f 89            	pushw	x
 354  0060 cd0000        	call	_FLASH_ReadByte
 356  0063 5b04          	addw	sp,#4
 357  0065 1e01          	ldw	x,(OFST-9,sp)
 358  0067 f7            	ld	(x),a
 359  0068 5c            	incw	x
 360  0069 1f01          	ldw	(OFST-9,sp),x
 361                     ; 63 	for ( i = ADDRESS_DATA; i < endAddress; ++i ) {
 363  006b 96            	ldw	x,sp
 364  006c 1c0007        	addw	x,#OFST-3
 365  006f a601          	ld	a,#1
 366  0071 cd0000        	call	c_lgadc
 368  0074               L131:
 371  0074 96            	ldw	x,sp
 372  0075 1c0007        	addw	x,#OFST-3
 373  0078 cd0000        	call	c_ltor
 375  007b 96            	ldw	x,sp
 376  007c 1c0003        	addw	x,#OFST-7
 377  007f cd0000        	call	c_lcmp
 379  0082 25d6          	jrult	L521
 380                     ; 66 }
 381  0084               L63:
 384  0084 5b0a          	addw	sp,#10
 385  0086 81            	ret	
 409                     ; 68 void TAPIT_Pause( void ) {
 410                     .text:	section	.text,new
 411  0000               _TAPIT_Pause:
 415                     ; 69 	TIM3_StopTimer();
 418                     ; 70 }
 421  0000 cc0000        	jp	_TIM3_StopTimer
 545                     	switch	.const
 546  0004               L25:
 547  0004 00001017      	dc.l	4119
 548  0008               L45:
 549  0008 00001019      	dc.l	4121
 550                     ; 72 void TAPIT_Pattern( void ) {
 551                     .text:	section	.text,new
 552  0000               _TAPIT_Pattern:
 554  0000 5214          	subw	sp,#20
 555       00000014      OFST:	set	20
 558                     ; 76 	uint32_t maxBlock = maxSize / BLOCK_SIZE;
 560  0002 ae0005        	ldw	x,#_maxSize
 561  0005 cd0000        	call	c_ltor
 563  0008 a604          	ld	a,#4
 564  000a cd0000        	call	c_lursh
 566  000d 96            	ldw	x,sp
 567  000e 1c0003        	addw	x,#OFST-17
 568  0011 cd0000        	call	c_rtol
 570                     ; 79 	for ( i ^= i; i < CHANNEL_SIZE; ++i ) {
 572  0014 5f            	clrw	x
 573  0015               L712:
 574                     ; 80 		chSetBit[i] = 0;
 576  0015 724f0000      	clr	(_chSetBit,x)
 577                     ; 79 	for ( i ^= i; i < CHANNEL_SIZE; ++i ) {
 579  0019 5c            	incw	x
 582  001a a30005        	cpw	x,#5
 583  001d 25f6          	jrult	L712
 584                     ; 83 	for ( i ^= i; i < maxBlock; ++i ) {
 586  001f 5f            	clrw	x
 588  0020 cc00cc        	jra	L132
 589  0023               L522:
 590                     ; 84 		index = i * BLOCK_SIZE;
 592  0023 1e11          	ldw	x,(OFST-3,sp)
 593  0025 58            	sllw	x
 594  0026 58            	sllw	x
 595  0027 58            	sllw	x
 596  0028 58            	sllw	x
 597  0029 cd0000        	call	c_uitolx
 599  002c 96            	ldw	x,sp
 600  002d 1c000d        	addw	x,#OFST-7
 601  0030 cd0000        	call	c_rtol
 603                     ; 85 		ptrPort = &tapitData[index + TAPIT_ADDR_CHANNEL];
 605  0033 1e0f          	ldw	x,(OFST-5,sp)
 606  0035 1c0004        	addw	x,#_tapitData+1
 607  0038 1f07          	ldw	(OFST-13,sp),x
 608                     ; 86 			ptrPin = &tapitData[index + TAPIT_ADDR_GPIO];
 610  003a 1e0f          	ldw	x,(OFST-5,sp)
 611  003c 1c0005        	addw	x,#_tapitData+2
 612  003f 1f13          	ldw	(OFST-1,sp),x
 613                     ; 87 		ptrDataStart = (int*)&tapitData[index + TAPIT_ADDR_START];
 615  0041 1e0f          	ldw	x,(OFST-5,sp)
 616  0043 1c0006        	addw	x,#_tapitData+3
 617  0046 1f0b          	ldw	(OFST-9,sp),x
 618                     ; 88 		ptrDataFreq = (int*)&tapitData[index + TAPIT_ADDR_FREQUANCY];
 620  0048 1e0f          	ldw	x,(OFST-5,sp)
 621  004a 1c0008        	addw	x,#_tapitData+5
 622  004d 1f09          	ldw	(OFST-11,sp),x
 623                     ; 89 		if ( *ptrDataStart <= timeCounter && *ptrDataFreq > 0 ) {
 625  004f 160b          	ldw	y,(OFST-9,sp)
 626  0051 90fe          	ldw	y,(y)
 627  0053 90c3000d      	cpw	y,_timeCounter
 628  0057 2270          	jrugt	L722
 630  0059 5f            	clrw	x
 631  005a 1f01          	ldw	(OFST-19,sp),x
 632  005c 1e09          	ldw	x,(OFST-11,sp)
 633  005e fe            	ldw	x,(x)
 634  005f 1301          	cpw	x,(OFST-19,sp)
 635  0061 2d66          	jrsle	L722
 636                     ; 90 			ptrDataHigh = (int*)&tapitData[index + TAPIT_ADDR_HIGH];
 638  0063 1e0f          	ldw	x,(OFST-5,sp)
 639  0065 1c000a        	addw	x,#_tapitData+7
 640                     ; 91 			if ((*ptrDataHigh)-- > 0 ) {
 642  0068 9093          	ldw	y,x
 643  006a 1f0b          	ldw	(OFST-9,sp),x
 644  006c 90fe          	ldw	y,(y)
 645  006e e601          	ld	a,(1,x)
 646  0070 2601          	jrne	L64
 647  0072 7a            	dec	(x)
 648  0073               L64:
 649  0073 6a01          	dec	(1,x)
 650  0075 9c            	rvf	
 651  0076 905d          	tnzw	y
 652  0078 2d0e          	jrsle	L732
 653                     ; 92 				TAPIT_SetBit(*ptrPort, *ptrPin);
 655  007a 1e13          	ldw	x,(OFST-1,sp)
 656  007c f6            	ld	a,(x)
 657  007d 1607          	ldw	y,(OFST-13,sp)
 658  007f 97            	ld	xl,a
 659  0080 90f6          	ld	a,(y)
 660  0082 95            	ld	xh,a
 661  0083 cd0000        	call	_TAPIT_SetBit
 663                     ; 93 				continue;
 665  0086 2041          	jra	L722
 666  0088               L732:
 667                     ; 96 			ptrDataLow = (int*)&tapitData[index + TAPIT_ADDR_LOW];
 669  0088 1e0f          	ldw	x,(OFST-5,sp)
 670  008a 1c000c        	addw	x,#_tapitData+9
 671  008d 1f13          	ldw	(OFST-1,sp),x
 672                     ; 97 			if (--(*ptrDataLow) > 0 ) {
 674  008f 9093          	ldw	y,x
 675  0091 fe            	ldw	x,(x)
 676  0092 5a            	decw	x
 677  0093 90ff          	ldw	(y),x
 678  0095 2c32          	jrsgt	L722
 679                     ; 98 				continue;
 681                     ; 101 			if (--(*ptrDataFreq) > 0 ) {
 683  0097 1e09          	ldw	x,(OFST-11,sp)
 684  0099 9093          	ldw	y,x
 685  009b fe            	ldw	x,(x)
 686  009c 5a            	decw	x
 687  009d 90ff          	ldw	(y),x
 688  009f 2d28          	jrsle	L722
 689                     ; 102 				*ptrDataHigh = *(int*)( ADDRESS_DATA + index + TAPIT_ADDR_HIGH );
 691  00a1 96            	ldw	x,sp
 692  00a2 1c000d        	addw	x,#OFST-7
 693  00a5 cd0000        	call	c_ltor
 695  00a8 ae0004        	ldw	x,#L25
 696  00ab cd0000        	call	c_ladd
 698  00ae be02          	ldw	x,c_lreg+2
 699  00b0 160b          	ldw	y,(OFST-9,sp)
 700  00b2 fe            	ldw	x,(x)
 701  00b3 90ff          	ldw	(y),x
 702                     ; 103 				*ptrDataLow = *(int*)( ADDRESS_DATA + index + TAPIT_ADDR_LOW );
 704  00b5 96            	ldw	x,sp
 705  00b6 1c000d        	addw	x,#OFST-7
 706  00b9 cd0000        	call	c_ltor
 708  00bc ae0008        	ldw	x,#L45
 709  00bf cd0000        	call	c_ladd
 711  00c2 be02          	ldw	x,c_lreg+2
 712  00c4 1613          	ldw	y,(OFST-1,sp)
 713  00c6 fe            	ldw	x,(x)
 714  00c7 90ff          	ldw	(y),x
 715  00c9               L722:
 716                     ; 83 	for ( i ^= i; i < maxBlock; ++i ) {
 718  00c9 1e11          	ldw	x,(OFST-3,sp)
 719  00cb 5c            	incw	x
 720  00cc               L132:
 721  00cc 1f11          	ldw	(OFST-3,sp),x
 724  00ce cd0000        	call	c_uitolx
 726  00d1 96            	ldw	x,sp
 727  00d2 1c0003        	addw	x,#OFST-17
 728  00d5 cd0000        	call	c_lcmp
 730  00d8 2403cc0023    	jrult	L522
 731                     ; 108 	for ( i ^= i; i < CHANNEL_SIZE; ++i ) {
 733  00dd 5f            	clrw	x
 734  00de 1f11          	ldw	(OFST-3,sp),x
 735  00e0               L542:
 736                     ; 109 		for ( j ^= j; j < PIN_SIZE; ++j ) {
 738  00e0 5f            	clrw	x
 739  00e1 1f13          	ldw	(OFST-1,sp),x
 740  00e3               L352:
 741                     ; 110 			if ((chSetBit[i] & (1 << j)) == 0x00) {
 743  00e3 1e11          	ldw	x,(OFST-3,sp)
 744  00e5 d60000        	ld	a,(_chSetBit,x)
 745  00e8 5f            	clrw	x
 746  00e9 97            	ld	xl,a
 747  00ea 1f01          	ldw	(OFST-19,sp),x
 748  00ec ae0001        	ldw	x,#1
 749  00ef 7b14          	ld	a,(OFST+0,sp)
 750  00f1 2704          	jreq	L65
 751  00f3               L06:
 752  00f3 58            	sllw	x
 753  00f4 4a            	dec	a
 754  00f5 26fc          	jrne	L06
 755  00f7               L65:
 756  00f7 01            	rrwa	x,a
 757  00f8 1402          	and	a,(OFST-18,sp)
 758  00fa 01            	rrwa	x,a
 759  00fb 1401          	and	a,(OFST-19,sp)
 760  00fd 01            	rrwa	x,a
 761  00fe 5d            	tnzw	x
 762  00ff 2618          	jrne	L162
 763                     ; 111 				GPIO_ResetBits(TAPIT_GetPort(i, j), TAPIT_GetPin(i, j));
 765  0101 7b14          	ld	a,(OFST+0,sp)
 766  0103 97            	ld	xl,a
 767  0104 7b12          	ld	a,(OFST-2,sp)
 768  0106 95            	ld	xh,a
 769  0107 cd0000        	call	_TAPIT_GetPin
 771  010a 88            	push	a
 772  010b 7b15          	ld	a,(OFST+1,sp)
 773  010d 97            	ld	xl,a
 774  010e 7b13          	ld	a,(OFST-1,sp)
 775  0110 95            	ld	xh,a
 776  0111 cd0000        	call	_TAPIT_GetPort
 778  0114 cd0000        	call	_GPIO_ResetBits
 781  0117 2016          	jra	L362
 782  0119               L162:
 783                     ; 113 				GPIO_SetBits(TAPIT_GetPort(i, j), TAPIT_GetPin(i, j));
 785  0119 7b14          	ld	a,(OFST+0,sp)
 786  011b 97            	ld	xl,a
 787  011c 7b12          	ld	a,(OFST-2,sp)
 788  011e 95            	ld	xh,a
 789  011f cd0000        	call	_TAPIT_GetPin
 791  0122 88            	push	a
 792  0123 7b15          	ld	a,(OFST+1,sp)
 793  0125 97            	ld	xl,a
 794  0126 7b13          	ld	a,(OFST-1,sp)
 795  0128 95            	ld	xh,a
 796  0129 cd0000        	call	_TAPIT_GetPort
 798  012c cd0000        	call	_GPIO_SetBits
 800  012f               L362:
 801  012f 84            	pop	a
 802                     ; 109 		for ( j ^= j; j < PIN_SIZE; ++j ) {
 804  0130 1e13          	ldw	x,(OFST-1,sp)
 805  0132 5c            	incw	x
 806  0133 1f13          	ldw	(OFST-1,sp),x
 809  0135 a30003        	cpw	x,#3
 810  0138 25a9          	jrult	L352
 811                     ; 108 	for ( i ^= i; i < CHANNEL_SIZE; ++i ) {
 813  013a 1e11          	ldw	x,(OFST-3,sp)
 814  013c 5c            	incw	x
 815  013d 1f11          	ldw	(OFST-3,sp),x
 818  013f a30005        	cpw	x,#5
 819  0142 259c          	jrult	L542
 820                     ; 119 	timeCounter++;
 822  0144 ce000d        	ldw	x,_timeCounter
 823  0147 5c            	incw	x
 824  0148 cf000d        	ldw	_timeCounter,x
 825                     ; 120 	if ( timeCounter > maxTime ) {
 827  014b cd0000        	call	c_uitolx
 829  014e ae0009        	ldw	x,#_maxTime
 830  0151 cd0000        	call	c_lcmp
 832  0154 2303          	jrule	L562
 833                     ; 121 		TAPIT_Pause();
 835  0156 cd0000        	call	_TAPIT_Pause
 837  0159               L562:
 838                     ; 123 }
 841  0159 5b14          	addw	sp,#20
 842  015b 81            	ret	
 882                     ; 125 void TAPIT_SetBit(uint8_t port, uint8_t pin) {
 883                     .text:	section	.text,new
 884  0000               _TAPIT_SetBit:
 886  0000 89            	pushw	x
 887       00000000      OFST:	set	0
 890                     ; 126 	chSetBit[port] |= pin;
 892  0001 9e            	ld	a,xh
 893  0002 5f            	clrw	x
 894  0003 97            	ld	xl,a
 895  0004 7b02          	ld	a,(OFST+2,sp)
 896  0006 da0000        	or	a,(_chSetBit,x)
 897  0009 d70000        	ld	(_chSetBit,x),a
 898                     ; 127 }
 901  000c 85            	popw	x
 902  000d 81            	ret	
 996                     ; 129 GPIO_TypeDef* TAPIT_GetPort(uint8_t port, uint8_t pin) {
 997                     .text:	section	.text,new
 998  0000               _TAPIT_GetPort:
1000  0000 89            	pushw	x
1001       00000000      OFST:	set	0
1004                     ; 130 	switch ( port ) {
1006  0001 9e            	ld	a,xh
1008                     ; 142 		case 0x04:
1008                     ; 143 		return TAPIT_GRB5;
1009  0002 4d            	tnz	a
1010  0003 270b          	jreq	L503
1011  0005 4a            	dec	a
1012  0006 2714          	jreq	L513
1013  0008 4a            	dec	a
1014  0009 270b          	jreq	L373
1015  000b 4a            	dec	a
1016  000c 2708          	jreq	L373
1017  000e 200c          	jra	L513
1018  0010               L503:
1019                     ; 131 		case 0x00:
1019                     ; 132 		if ((pin & 0x01) == 0x01) {
1021  0010 7b02          	ld	a,(OFST+2,sp)
1022  0012 a401          	and	a,#1
1023                     ; 133 			return TAPIT_GXX1;
1025  0014 2606          	jrne	L513
1026  0016               L373:
1027                     ; 135 		return TAPIT_XRB1;
1031  0016 ae5005        	ldw	x,#20485
1033  0019               L401:
1035  0019 5b02          	addw	sp,#2
1036  001b 81            	ret	
1037                     ; 136 		case 0x01:
1037                     ; 137 		return TAPIT_GRB2;
1039                     ; 138 		case 0x02:
1039                     ; 139 		return TAPIT_GRB3;
1041                     ; 140 		case 0x03:
1041                     ; 141 		return TAPIT_GRB4;
1043  001c               L513:
1044                     ; 142 		case 0x04:
1044                     ; 143 		return TAPIT_GRB5;
1049  001c ae500f        	ldw	x,#20495
1051  001f 20f8          	jra	L401
1052                     ; 145 	return TAPIT_GRB5;
1092                     ; 148 uint8_t TAPIT_GetPin(uint8_t port, uint8_t pin) {
1093                     .text:	section	.text,new
1094  0000               _TAPIT_GetPin:
1096  0000 89            	pushw	x
1097       00000000      OFST:	set	0
1100                     ; 149 	switch ( port ) {
1102  0001 9e            	ld	a,xh
1104                     ; 192 				case 0x02:
1104                     ; 193 				return TAPIT_B5;
1105  0002 4d            	tnz	a
1106  0003 270e          	jreq	L573
1107  0005 4a            	dec	a
1108  0006 2722          	jreq	L504
1109  0008 4a            	dec	a
1110  0009 2736          	jreq	L514
1111  000b 4a            	dec	a
1112  000c 2747          	jreq	L524
1113  000e 4a            	dec	a
1114  000f 275c          	jreq	L534
1115  0011 2072          	jra	L564
1116  0013               L573:
1117                     ; 150 		case 0x00:
1117                     ; 151 			switch ( pin ) {
1119  0013 7b02          	ld	a,(OFST+2,sp)
1121                     ; 156 				case 0x02:
1121                     ; 157 				return TAPIT_B1;
1122  0015 2708          	jreq	L773
1123  0017 4a            	dec	a
1124  0018 2708          	jreq	L104
1125  001a 4a            	dec	a
1126  001b 2709          	jreq	L304
1127  001d 200b          	jra	L504
1128  001f               L773:
1129                     ; 152 				case 0x00:
1129                     ; 153 				return TAPIT_R1;
1131  001f 4c            	inc	a
1133  0020 2002          	jra	L211
1134  0022               L104:
1135                     ; 154 				case 0x01:
1135                     ; 155 				return TAPIT_G1;
1138  0022 a608          	ld	a,#8
1140  0024               L211:
1142  0024 85            	popw	x
1143  0025 81            	ret	
1144  0026               L304:
1145                     ; 156 				case 0x02:
1145                     ; 157 				return TAPIT_B1;
1147  0026 a602          	ld	a,#2
1149  0028 20fa          	jra	L211
1150  002a               L504:
1151                     ; 159 		case 0x01:
1151                     ; 160 			switch ( pin ) {
1153  002a 7b02          	ld	a,(OFST+2,sp)
1155                     ; 165 				case 0x02:
1155                     ; 166 				return TAPIT_B2;
1156  002c 2708          	jreq	L704
1157  002e 4a            	dec	a
1158  002f 2709          	jreq	L114
1159  0031 4a            	dec	a
1160  0032 2709          	jreq	L314
1161  0034 200b          	jra	L514
1162  0036               L704:
1163                     ; 161 				case 0x00:
1163                     ; 162 				return TAPIT_R2;
1165  0036 a602          	ld	a,#2
1167  0038 20ea          	jra	L211
1168  003a               L114:
1169                     ; 163 				case 0x01:
1169                     ; 164 				return TAPIT_G2;
1171  003a 4c            	inc	a
1173  003b 20e7          	jra	L211
1174  003d               L314:
1175                     ; 165 				case 0x02:
1175                     ; 166 				return TAPIT_B2;
1177  003d a604          	ld	a,#4
1179  003f 20e3          	jra	L211
1180  0041               L514:
1181                     ; 168 		case 0x02:
1181                     ; 169 			switch ( pin ) {
1183  0041 7b02          	ld	a,(OFST+2,sp)
1185                     ; 174 				case 0x02:
1185                     ; 175 				return TAPIT_B3;
1186  0043 27dd          	jreq	L104
1187  0045 4a            	dec	a
1188  0046 2705          	jreq	L124
1189  0048 4a            	dec	a
1190  0049 2706          	jreq	L324
1191  004b 2008          	jra	L524
1192                     ; 170 				case 0x00:
1192                     ; 171 				return TAPIT_R3;
1194  004d               L124:
1195                     ; 172 				case 0x01:
1195                     ; 173 				return TAPIT_G3;
1197  004d a604          	ld	a,#4
1199  004f 20d3          	jra	L211
1200  0051               L324:
1201                     ; 174 				case 0x02:
1201                     ; 175 				return TAPIT_B3;
1203  0051 a610          	ld	a,#16
1205  0053 20cf          	jra	L211
1206  0055               L524:
1207                     ; 177 		case 0x03:
1207                     ; 178 			switch ( pin ) {
1209  0055 7b02          	ld	a,(OFST+2,sp)
1211                     ; 183 				case 0x02:
1211                     ; 184 				return TAPIT_B4;
1212  0057 2708          	jreq	L724
1213  0059 4a            	dec	a
1214  005a 2709          	jreq	L134
1215  005c 4a            	dec	a
1216  005d 270a          	jreq	L334
1217  005f 200c          	jra	L534
1218  0061               L724:
1219                     ; 179 				case 0x00:
1219                     ; 180 				return TAPIT_R4;
1221  0061 a640          	ld	a,#64
1223  0063 20bf          	jra	L211
1224  0065               L134:
1225                     ; 181 				case 0x01:
1225                     ; 182 				return TAPIT_G4;
1227  0065 a620          	ld	a,#32
1229  0067 20bb          	jra	L211
1230  0069               L334:
1231                     ; 183 				case 0x02:
1231                     ; 184 				return TAPIT_B4;
1233  0069 a680          	ld	a,#128
1235  006b 200e          	jra	L411
1236  006d               L534:
1237                     ; 186 		case 0x04:
1237                     ; 187 			switch ( pin ) {
1239  006d 7b02          	ld	a,(OFST+2,sp)
1241                     ; 192 				case 0x02:
1241                     ; 193 				return TAPIT_B5;
1242  006f 2708          	jreq	L734
1243  0071 4a            	dec	a
1244  0072 2709          	jreq	L144
1245  0074 4a            	dec	a
1246  0075 270a          	jreq	L344
1247  0077 200c          	jra	L564
1248  0079               L734:
1249                     ; 188 				case 0x00:
1249                     ; 189 				return TAPIT_R5;
1251  0079 a620          	ld	a,#32
1253  007b               L411:
1255  007b 85            	popw	x
1256  007c 81            	ret	
1257  007d               L144:
1258                     ; 190 				case 0x01:
1258                     ; 191 				return TAPIT_G5;
1260  007d a610          	ld	a,#16
1262  007f 20fa          	jra	L411
1263  0081               L344:
1264                     ; 192 				case 0x02:
1264                     ; 193 				return TAPIT_B5;
1266  0081 a640          	ld	a,#64
1268  0083 20f6          	jra	L411
1269  0085               L564:
1270                     ; 196 	return GPIO_Pin_All;
1272  0085 a6ff          	ld	a,#255
1274  0087 20f2          	jra	L411
1330                     	xdef	_TAPIT_SetBit
1331                     	xdef	_TAPIT_Reset
1332                     	xdef	_TAPIT_GetPin
1333                     	xdef	_TAPIT_GetPort
1334                     	switch	.bss
1335  0000               _chSetBit:
1336  0000 0000000000    	ds.b	5
1337                     	xdef	_chSetBit
1338                     	xdef	_tapitData
1339  0005               _maxSize:
1340  0005 00000000      	ds.b	4
1341                     	xdef	_maxSize
1342  0009               _maxTime:
1343  0009 00000000      	ds.b	4
1344                     	xdef	_maxTime
1345  000d               _timeCounter:
1346  000d 0000          	ds.b	2
1347                     	xdef	_timeCounter
1348                     	xref	_TIM3_StopTimer
1349                     	xref	_TIM3_StartTimer
1350                     	xref	_TIM3_Initialize
1351                     	xref	_FLASH_ReadWord
1352                     	xdef	_TAPIT_Pattern
1353                     	xdef	_TAPIT_Pause
1354                     	xdef	_TAPIT_Running
1355                     	xdef	_TAPIT_Initialize
1356                     	xref	_TIM3_SetCompare1
1357                     	xref	_GPIO_ResetBits
1358                     	xref	_GPIO_SetBits
1359                     	xref	_GPIO_Init
1360                     	xref	_FLASH_ReadByte
1361                     	xref.b	c_lreg
1381                     	xref	c_uitolx
1382                     	xref	c_lursh
1383                     	xref	c_lcmp
1384                     	xref	c_lgadc
1385                     	xref	c_ladd
1386                     	xref	c_ltor
1387                     	xref	c_lzmp
1388                     	xref	c_rtol
1389                     	end
