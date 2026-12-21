   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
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
 288                     ; 44 			buffer = firstBuffer;
 290  0048 c602d9        	ld	a,_firstBuffer
 291  004b 6b02          	ld	(OFST-1,sp),a
 292                     ; 45 			for (i = 0; i < EINK_STEP_SIZE; ++i) {
 294  004d 0f01          	clr	(OFST-2,sp)
 295  004f               L521:
 296                     ; 46 				nothing_frame_line_by_line (USE_EPD_Type, line);
 298  004f 7b03          	ld	a,(OFST+0,sp)
 299  0051 5f            	clrw	x
 300  0052 4d            	tnz	a
 301  0053 2a01          	jrpl	L22
 302  0055 53            	cplw	x
 303  0056               L22:
 304  0056 97            	ld	xl,a
 305  0057 89            	pushw	x
 306  0058 a602          	ld	a,#2
 307  005a cd0000        	call	_nothing_frame_line_by_line
 309  005d 85            	popw	x
 310                     ; 47 				EPD_ScanLine(USE_EPD_Type, &einkBuffer[buffer * EINK_HORIZONTAL_SIZE], line);
 312  005e 7b03          	ld	a,(OFST+0,sp)
 313  0060 88            	push	a
 314  0061 ce002d        	ldw	x,_COG_parameters+45
 315  0064 7b03          	ld	a,(OFST+0,sp)
 316  0066 905f          	clrw	y
 317  0068 4d            	tnz	a
 318  0069 2a02          	jrpl	L62
 319  006b 9053          	cplw	y
 320  006d               L62:
 321  006d 9097          	ld	yl,a
 322  006f cd0000        	call	c_imul
 324  0072 1c0000        	addw	x,#_einkBuffer
 325  0075 89            	pushw	x
 326  0076 a602          	ld	a,#2
 327  0078 cd0000        	call	_EPD_ScanLine
 329  007b 5b03          	addw	sp,#3
 330                     ; 48 				if (line == 0) break;
 332  007d 0d03          	tnz	(OFST+0,sp)
 333  007f 271b          	jreq	L131
 336                     ; 49 				if (buffer == 0) {
 338  0081 0d02          	tnz	(OFST-1,sp)
 339  0083 260b          	jrne	L531
 340                     ; 50 					buffer = EINK_BLOCK_SIZE;
 342  0085 ae02d6        	ldw	x,#726
 343  0088 90ce002d      	ldw	y,_COG_parameters+45
 344  008c 65            	divw	x,y
 345  008d 01            	rrwa	x,a
 346  008e 6b02          	ld	(OFST-1,sp),a
 347  0090               L531:
 348                     ; 52 				line--;
 350  0090 0a03          	dec	(OFST+0,sp)
 351                     ; 53 				buffer--;
 353  0092 0a02          	dec	(OFST-1,sp)
 354                     ; 45 			for (i = 0; i < EINK_STEP_SIZE; ++i) {
 356  0094 0c01          	inc	(OFST-2,sp)
 359  0096 7b01          	ld	a,(OFST-2,sp)
 360  0098 a110          	cp	a,#16
 361  009a 2fb3          	jrslt	L521
 362  009c               L131:
 363                     ; 55 			firstBuffer++;
 365  009c 725c02d9      	inc	_firstBuffer
 366                     ; 56 			firstBuffer %= EINK_BLOCK_SIZE; 
 368  00a0 ae02d6        	ldw	x,#726
 369  00a3 c602d9        	ld	a,_firstBuffer
 370  00a6 ad48          	call	LC001
 371  00a8 c702d9        	ld	_firstBuffer,a
 372                     ; 57 			if ( firstBuffer == endBuffer ) {
 374  00ab c102d8        	cp	a,_endBuffer
 375  00ae 260f          	jrne	L731
 376                     ; 58 				endBuffer++;
 378  00b0 725c02d8      	inc	_endBuffer
 379                     ; 59 				endBuffer %= EINK_BLOCK_SIZE; 
 381  00b4 ae02d6        	ldw	x,#726
 382  00b7 c602d8        	ld	a,_endBuffer
 383  00ba ad34          	call	LC001
 384  00bc c702d8        	ld	_endBuffer,a
 385  00bf               L731:
 386                     ; 61 			bCounter ^= bCounter;
 388  00bf 725f02da      	clr	_bCounter
 389                     ; 62 			lineCounter++;
 391  00c3 725c0001      	inc	_lineCounter
 392  00c7               L711:
 393                     ; 38 	while ( length-- ) {
 395  00c7 7b09          	ld	a,(OFST+6,sp)
 396  00c9 0a09          	dec	(OFST+6,sp)
 397  00cb 4d            	tnz	a
 398  00cc 2703cc001b    	jrne	L511
 399                     ; 67 	if (lineCounter >= EINK_VERTICAL_SIZE ) {
 401  00d1 c60001        	ld	a,_lineCounter
 402  00d4 5f            	clrw	x
 403  00d5 97            	ld	xl,a
 404  00d6 bf00          	ldw	c_x,x
 405  00d8 ce002f        	ldw	x,_COG_parameters+47
 406  00db b300          	cpw	x,c_x
 407  00dd 220e          	jrugt	L141
 408                     ; 69 		EPD_PowerOff ( USE_EPD_Type );
 410  00df a602          	ld	a,#2
 411  00e1 cd0000        	call	_EPD_PowerOff
 413                     ; 70 		EINK_READY();
 415  00e4 4b08          	push	#8
 416  00e6 ae5000        	ldw	x,#20480
 417  00e9 cd0000        	call	_GPIO_SetBits
 419  00ec 84            	pop	a
 420  00ed               L141:
 421                     ; 73 }
 424  00ed 5b04          	addw	sp,#4
 425  00ef 81            	ret	
 426  00f0               LC001:
 427  00f0 90ce002d      	ldw	y,_COG_parameters+45
 428  00f4 65            	divw	x,y
 429  00f5 9093          	ldw	y,x
 430  00f7 5f            	clrw	x
 431  00f8 97            	ld	xl,a
 432  00f9 65            	divw	x,y
 433  00fa 909f          	ld	a,yl
 434  00fc 81            	ret	
 464                     ; 75 void EINK_Reset( void ) {
 465                     .text:	section	.text,new
 466  0000               _EINK_Reset:
 470                     ; 76 	lineCounter ^= lineCounter;
 472  0000 725f0001      	clr	_lineCounter
 473                     ; 77 	bCounter ^= bCounter;
 475  0004 725f02da      	clr	_bCounter
 476                     ; 78 	indexBuffer ^= indexBuffer;
 478  0008 5f            	clrw	x
 479  0009 cf02d6        	ldw	_indexBuffer,x
 480                     ; 79 	firstBuffer ^= firstBuffer;
 482  000c 725f02d9      	clr	_firstBuffer
 483                     ; 80 	endBuffer = EINK_BLOCK_SIZE - 1;
 485  0010 ae02d6        	ldw	x,#726
 486  0013 90ce002d      	ldw	y,_COG_parameters+45
 487  0017 65            	divw	x,y
 488  0018 01            	rrwa	x,a
 489  0019 4a            	dec	a
 490  001a c702d8        	ld	_endBuffer,a
 491                     ; 81 	halfbreak ^= halfbreak;
 493  001d 725f0002      	clr	_halfbreak
 494                     ; 82 }
 497  0021 81            	ret	
 522                     ; 84 void EINK_DefaultScreen( void ) {
 523                     .text:	section	.text,new
 524  0000               _EINK_DefaultScreen:
 528                     ; 85 	EPD_display_from_pointer( USE_EPD_Type, NULL, (uint8_t *)image_array_270 );
 530  0000 ae0000        	ldw	x,#_image_array_270
 531  0003 89            	pushw	x
 532  0004 5f            	clrw	x
 533  0005 89            	pushw	x
 534  0006 a602          	ld	a,#2
 535  0008 cd0000        	call	_EPD_display_from_pointer
 537  000b 5b04          	addw	sp,#4
 538                     ; 86 }
 541  000d 81            	ret	
 608                     	xdef	_halfbreak
 609                     	switch	.bss
 610  0000               _einkBuffer:
 611  0000 000000000000  	ds.b	726
 612                     	xdef	_einkBuffer
 613  02d6               _indexBuffer:
 614  02d6 0000          	ds.b	2
 615                     	xdef	_indexBuffer
 616  02d8               _endBuffer:
 617  02d8 00            	ds.b	1
 618                     	xdef	_endBuffer
 619  02d9               _firstBuffer:
 620  02d9 00            	ds.b	1
 621                     	xdef	_firstBuffer
 622  02da               _bCounter:
 623  02da 00            	ds.b	1
 624                     	xdef	_bCounter
 625                     	xdef	_lineCounter
 626                     	xdef	_EINK_DefaultScreen
 627                     	xdef	_EINK_Reset
 628                     	xdef	_EINK_Process
 629                     	xdef	_EINK_Initialize
 630                     	xref	_image_array_270
 631                     	xref	_EPD_display_from_pointer
 632                     	xref	_EPD_InitDisplay
 633                     	xref	_nothing_frame_line_by_line
 634                     	xref	_EPD_ScanLine
 635                     	xref	_EPD_CleanScreen
 636                     	xref	_EPD_PowerOff
 637                     	xref	_COG_parameters
 638                     	xref	_GPIO_SetBits
 639                     	xref	_GPIO_Init
 640                     	xref.b	c_x
 660                     	xref	c_imul
 661                     	end
