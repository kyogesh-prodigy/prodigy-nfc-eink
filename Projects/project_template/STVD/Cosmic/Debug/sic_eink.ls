   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  42                     	switch	.data
  43  0000               L71_USART_TxEmpty:
  44  0000 01            	dc.b	1
  91                     	switch	.data
  92  0001               _lineCounter:
  93  0001 b1            	dc.b	177
  94  0002               _halfbreak:
  95  0002 01            	dc.b	1
 125                     ; 21 void EINK_Initialize( void ) {
 127                     .text:	section	.text,new
 128  0000               _EINK_Initialize:
 132                     ; 22 	GPIO_Init(
 132                     ; 23 		EINK_CONTROL_PORT, 
 132                     ; 24 		EINK_CONTROL, 
 132                     ; 25 		GPIO_Mode_Out_PP_Low_Slow
 132                     ; 26 	);	
 134  0000 4bc0          	push	#192
 135  0002 4b08          	push	#8
 136  0004 ae5000        	ldw	x,#20480
 137  0007 cd0000        	call	_GPIO_Init
 139  000a 85            	popw	x
 140                     ; 27 }
 143  000b 81            	ret	
 228                     ; 29 void EINK_Process( uint8_t idx, uint8_t *data, uint8_t length ) {
 229                     .text:	section	.text,new
 230  0000               _EINK_Process:
 232  0000 88            	push	a
 233  0001 5203          	subw	sp,#3
 234       00000003      OFST:	set	3
 237                     ; 32 	if ( halfbreak ) {
 239  0003 c60002        	ld	a,_halfbreak
 240  0006 2603cc00c7    	jreq	L711
 241                     ; 33 		EINK_Reset();
 243  000b cd0000        	call	_EINK_Reset
 245                     ; 34 		EPD_InitDisplay(USE_EPD_Type);
 247  000e a602          	ld	a,#2
 248  0010 cd0000        	call	_EPD_InitDisplay
 250                     ; 35 		EPD_CleanScreen(USE_EPD_Type);
 252  0013 a602          	ld	a,#2
 253  0015 cd0000        	call	_EPD_CleanScreen
 255  0018 cc00c7        	jra	L711
 256  001b               L511:
 257                     ; 39 		einkBuffer[indexBuffer++] = *data++;
 259  001b 1e07          	ldw	x,(OFST+4,sp)
 260  001d f6            	ld	a,(x)
 261  001e 5c            	incw	x
 262  001f 1f07          	ldw	(OFST+4,sp),x
 263  0021 ce02d6        	ldw	x,_indexBuffer
 264  0024 d70000        	ld	(_einkBuffer,x),a
 265  0027 5c            	incw	x
 266                     ; 40 		indexBuffer %= EINK_BUFFER_SIZE;
 268  0028 90ae02d6      	ldw	y,#726
 269  002c 65            	divw	x,y
 270  002d 93            	ldw	x,y
 271  002e cf02d6        	ldw	_indexBuffer,x
 272                     ; 41 		bCounter++;
 274  0031 725c02da      	inc	_bCounter
 275                     ; 42 		if ( bCounter >= EINK_HORIZONTAL_SIZE ) {
 277  0035 5f            	clrw	x
 278  0036 c602da        	ld	a,_bCounter
 279  0039 97            	ld	xl,a
 280  003a bf00          	ldw	c_x,x
 281  003c ce002d        	ldw	x,_COG_parameters+45
 282  003f b300          	cpw	x,c_x
 283  0041 22d5          	jrugt	L711
 284                     ; 43 			line = lineCounter;
 286  0043 c60001        	ld	a,_lineCounter
 287  0046 6b03          	ld	(OFST+0,sp),a
 289                     ; 44 			buffer = firstBuffer;
 291  0048 c602d9        	ld	a,_firstBuffer
 292  004b 6b02          	ld	(OFST-1,sp),a
 294                     ; 45 			for (i = 0; i < EINK_STEP_SIZE; ++i) {
 296  004d 0f01          	clr	(OFST-2,sp)
 298  004f               L521:
 299                     ; 46 				nothing_frame_line_by_line (USE_EPD_Type, line);
 301  004f 7b03          	ld	a,(OFST+0,sp)
 302  0051 5f            	clrw	x
 303  0052 4d            	tnz	a
 304  0053 2a01          	jrpl	L22
 305  0055 53            	cplw	x
 306  0056               L22:
 307  0056 97            	ld	xl,a
 308  0057 89            	pushw	x
 309  0058 a602          	ld	a,#2
 310  005a cd0000        	call	_nothing_frame_line_by_line
 312  005d 85            	popw	x
 313                     ; 47 				EPD_ScanLine(USE_EPD_Type, &einkBuffer[buffer * EINK_HORIZONTAL_SIZE], line);
 315  005e 7b03          	ld	a,(OFST+0,sp)
 316  0060 88            	push	a
 317  0061 ce002d        	ldw	x,_COG_parameters+45
 318  0064 7b03          	ld	a,(OFST+0,sp)
 319  0066 905f          	clrw	y
 320  0068 4d            	tnz	a
 321  0069 2a02          	jrpl	L62
 322  006b 9053          	cplw	y
 323  006d               L62:
 324  006d 9097          	ld	yl,a
 325  006f cd0000        	call	c_imul
 327  0072 1c0000        	addw	x,#_einkBuffer
 328  0075 89            	pushw	x
 329  0076 a602          	ld	a,#2
 330  0078 cd0000        	call	_EPD_ScanLine
 332  007b 5b03          	addw	sp,#3
 333                     ; 48 				if (line == 0) break;
 335  007d 0d03          	tnz	(OFST+0,sp)
 336  007f 271b          	jreq	L131
 339                     ; 49 				if (buffer == 0) {
 341  0081 0d02          	tnz	(OFST-1,sp)
 342  0083 260b          	jrne	L531
 343                     ; 50 					buffer = EINK_BLOCK_SIZE;
 345  0085 ae02d6        	ldw	x,#726
 346  0088 90ce002d      	ldw	y,_COG_parameters+45
 347  008c 65            	divw	x,y
 348  008d 01            	rrwa	x,a
 349  008e 6b02          	ld	(OFST-1,sp),a
 351  0090               L531:
 352                     ; 52 				line--;
 354  0090 0a03          	dec	(OFST+0,sp)
 356                     ; 53 				buffer--;
 358  0092 0a02          	dec	(OFST-1,sp)
 360                     ; 45 			for (i = 0; i < EINK_STEP_SIZE; ++i) {
 362  0094 0c01          	inc	(OFST-2,sp)
 366  0096 7b01          	ld	a,(OFST-2,sp)
 367  0098 a110          	cp	a,#16
 368  009a 2fb3          	jrslt	L521
 369  009c               L131:
 370                     ; 55 			firstBuffer++;
 372  009c 725c02d9      	inc	_firstBuffer
 373                     ; 56 			firstBuffer %= EINK_BLOCK_SIZE; 
 375  00a0 ae02d6        	ldw	x,#726
 376  00a3 c602d9        	ld	a,_firstBuffer
 377  00a6 ad48          	call	LC001
 378  00a8 c702d9        	ld	_firstBuffer,a
 379                     ; 57 			if ( firstBuffer == endBuffer ) {
 381  00ab c102d8        	cp	a,_endBuffer
 382  00ae 260f          	jrne	L731
 383                     ; 58 				endBuffer++;
 385  00b0 725c02d8      	inc	_endBuffer
 386                     ; 59 				endBuffer %= EINK_BLOCK_SIZE; 
 388  00b4 ae02d6        	ldw	x,#726
 389  00b7 c602d8        	ld	a,_endBuffer
 390  00ba ad34          	call	LC001
 391  00bc c702d8        	ld	_endBuffer,a
 392  00bf               L731:
 393                     ; 61 			bCounter ^= bCounter;
 395  00bf 725f02da      	clr	_bCounter
 396                     ; 62 			lineCounter++;
 398  00c3 725c0001      	inc	_lineCounter
 399  00c7               L711:
 400                     ; 38 	while ( length-- ) {
 402  00c7 7b09          	ld	a,(OFST+6,sp)
 403  00c9 0a09          	dec	(OFST+6,sp)
 404  00cb 4d            	tnz	a
 405  00cc 2703cc001b    	jrne	L511
 406                     ; 67 	if (lineCounter >= EINK_VERTICAL_SIZE ) {
 408  00d1 c60001        	ld	a,_lineCounter
 409  00d4 5f            	clrw	x
 410  00d5 97            	ld	xl,a
 411  00d6 bf00          	ldw	c_x,x
 412  00d8 ce002f        	ldw	x,_COG_parameters+47
 413  00db b300          	cpw	x,c_x
 414  00dd 220e          	jrugt	L141
 415                     ; 69 		EPD_PowerOff ( USE_EPD_Type );
 417  00df a602          	ld	a,#2
 418  00e1 cd0000        	call	_EPD_PowerOff
 420                     ; 70 		EINK_READY();
 422  00e4 4b08          	push	#8
 423  00e6 ae5000        	ldw	x,#20480
 424  00e9 cd0000        	call	_GPIO_SetBits
 426  00ec 84            	pop	a
 427  00ed               L141:
 428                     ; 73 }
 431  00ed 5b04          	addw	sp,#4
 432  00ef 81            	ret	
 433  00f0               LC001:
 434  00f0 90ce002d      	ldw	y,_COG_parameters+45
 435  00f4 65            	divw	x,y
 436  00f5 9093          	ldw	y,x
 437  00f7 5f            	clrw	x
 438  00f8 97            	ld	xl,a
 439  00f9 65            	divw	x,y
 440  00fa 909f          	ld	a,yl
 441  00fc 81            	ret	
 471                     ; 75 void EINK_Reset( void ) {
 472                     .text:	section	.text,new
 473  0000               _EINK_Reset:
 477                     ; 76 	lineCounter ^= lineCounter;
 479  0000 725f0001      	clr	_lineCounter
 480                     ; 77 	bCounter ^= bCounter;
 482  0004 725f02da      	clr	_bCounter
 483                     ; 78 	indexBuffer ^= indexBuffer;
 485  0008 5f            	clrw	x
 486  0009 cf02d6        	ldw	_indexBuffer,x
 487                     ; 79 	firstBuffer ^= firstBuffer;
 489  000c 725f02d9      	clr	_firstBuffer
 490                     ; 80 	endBuffer = EINK_BLOCK_SIZE - 1;
 492  0010 ae02d6        	ldw	x,#726
 493  0013 90ce002d      	ldw	y,_COG_parameters+45
 494  0017 65            	divw	x,y
 495  0018 01            	rrwa	x,a
 496  0019 4a            	dec	a
 497  001a c702d8        	ld	_endBuffer,a
 498                     ; 81 	halfbreak ^= halfbreak;
 500  001d 725f0002      	clr	_halfbreak
 501                     ; 82 }
 504  0021 81            	ret	
 529                     ; 84 void EINK_DefaultScreen( void ) {
 530                     .text:	section	.text,new
 531  0000               _EINK_DefaultScreen:
 535                     ; 85 	EPD_display_from_pointer( USE_EPD_Type, NULL, (uint8_t *)image_array_270 );
 537  0000 ae0000        	ldw	x,#_image_array_270
 538  0003 89            	pushw	x
 539  0004 5f            	clrw	x
 540  0005 89            	pushw	x
 541  0006 a602          	ld	a,#2
 542  0008 cd0000        	call	_EPD_display_from_pointer
 544  000b 5b04          	addw	sp,#4
 545                     ; 86 }
 548  000d 81            	ret	
 615                     	xdef	_halfbreak
 616                     	switch	.bss
 617  0000               _einkBuffer:
 618  0000 000000000000  	ds.b	726
 619                     	xdef	_einkBuffer
 620  02d6               _indexBuffer:
 621  02d6 0000          	ds.b	2
 622                     	xdef	_indexBuffer
 623  02d8               _endBuffer:
 624  02d8 00            	ds.b	1
 625                     	xdef	_endBuffer
 626  02d9               _firstBuffer:
 627  02d9 00            	ds.b	1
 628                     	xdef	_firstBuffer
 629  02da               _bCounter:
 630  02da 00            	ds.b	1
 631                     	xdef	_bCounter
 632                     	xdef	_lineCounter
 633                     	xdef	_EINK_DefaultScreen
 634                     	xdef	_EINK_Reset
 635                     	xdef	_EINK_Process
 636                     	xdef	_EINK_Initialize
 637                     	xref	_image_array_270
 638                     	xref	_EPD_display_from_pointer
 639                     	xref	_EPD_InitDisplay
 640                     	xref	_nothing_frame_line_by_line
 641                     	xref	_EPD_ScanLine
 642                     	xref	_EPD_CleanScreen
 643                     	xref	_EPD_PowerOff
 644                     	xref	_COG_parameters
 645                     	xref	_GPIO_SetBits
 646                     	xref	_GPIO_Init
 647                     	xref.b	c_x
 667                     	xref	c_imul
 668                     	end
