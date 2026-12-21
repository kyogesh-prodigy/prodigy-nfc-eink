   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  90                     ; 15 void WAIT_10Cycles( void )
  90                     ; 16 {
  92                     .text:	section	.text,new
  93  0000               _WAIT_10Cycles:
  95  0000 88            	push	a
  96       00000001      OFST:	set	1
  99                     ; 17 	volatile uint8_t x = 0;
 101  0001 0f01          	clr	(OFST+0,sp)
 102                     ; 20 	nop(); 
 105  0003 9d            	nop	
 107                     ; 21 	nop(); nop(); 
 111  0004 9d            	nop	
 117  0005 9d            	nop	
 119                     ; 22 	nop(); nop(); nop(); 
 123  0006 9d            	nop	
 129  0007 9d            	nop	
 135  0008 9d            	nop	
 137                     ; 23 	nop(); nop(); nop(); nop();
 141  0009 9d            	nop	
 147  000a 9d            	nop	
 153  000b 9d            	nop	
 159  000c 9d            	nop	
 161                     ; 25 }
 165  000d 84            	pop	a
 166  000e 81            	ret	
 210                     ; 27 void WAIT_100Cycles( void )
 210                     ; 28 {
 211                     .text:	section	.text,new
 212  0000               _WAIT_100Cycles:
 214  0000 89            	pushw	x
 215       00000002      OFST:	set	2
 218                     ; 29 	volatile uint8_t x = 0;
 220  0001 0f01          	clr	(OFST-1,sp)
 221                     ; 32   for(i = 0; i < 133; i++) {
 223  0003 0f02          	clr	(OFST+0,sp)
 225  0005 2003          	jra	L76
 226  0007               L36:
 227                     ; 34     nop();
 230  0007 9d            	nop	
 232                     ; 32   for(i = 0; i < 133; i++) {
 235  0008 0c02          	inc	(OFST+0,sp)
 236  000a               L76:
 239  000a 7b02          	ld	a,(OFST+0,sp)
 240  000c a185          	cp	a,#133
 241  000e 25f7          	jrult	L36
 242                     ; 36 }
 245  0010 85            	popw	x
 246  0011 81            	ret	
 279                     .const:	section	.text
 280  0000               L41:
 281  0000 00000065      	dc.l	101
 282                     ; 38 void WAIT_Cycles( uint32_t cycles )
 282                     ; 39 {
 283                     .text:	section	.text,new
 284  0000               _WAIT_Cycles:
 286       00000000      OFST:	set	0
 289  0000 200c          	jra	L111
 290  0002               L701:
 291                     ; 41     WAIT_100Cycles( );
 293  0002 cd0000        	call	_WAIT_100Cycles
 295                     ; 42     cycles -= 100;
 297  0005 96            	ldw	x,sp
 298  0006 1c0003        	addw	x,#OFST+3
 299  0009 a664          	ld	a,#100
 300  000b cd0000        	call	c_lgsbc
 302  000e               L111:
 303                     ; 40   while( cycles > 100 ) {
 305  000e 96            	ldw	x,sp
 306  000f 1c0003        	addw	x,#OFST+3
 307  0012 cd0000        	call	c_ltor
 309  0015 ae0000        	ldw	x,#L41
 310  0018 cd0000        	call	c_lcmp
 312  001b 24e5          	jruge	L701
 313                     ; 44 }
 316  001d 81            	ret	
 349                     ; 46 void WAIT_ms( uint32_t ms )
 349                     ; 47 {
 350                     .text:	section	.text,new
 351  0000               _WAIT_ms:
 353       00000000      OFST:	set	0
 356  0000 200b          	jra	L331
 357  0002               L131:
 358                     ; 50     WAIT_Cycles( 1000 );
 360  0002 ae03e8        	ldw	x,#1000
 361  0005 89            	pushw	x
 362  0006 5f            	clrw	x
 363  0007 89            	pushw	x
 364  0008 cd0000        	call	_WAIT_Cycles
 366  000b 5b04          	addw	sp,#4
 367  000d               L331:
 368                     ; 49   while ( ms-- > 0 ) {
 370  000d 96            	ldw	x,sp
 371  000e 1c0003        	addw	x,#OFST+3
 372  0011 cd0000        	call	c_ltor
 374  0014 96            	ldw	x,sp
 375  0015 1c0003        	addw	x,#OFST+3
 376  0018 a601          	ld	a,#1
 377  001a cd0000        	call	c_lgsbc
 379  001d cd0000        	call	c_lrzmp
 381  0020 26e0          	jrne	L131
 382                     ; 52 }
 385  0022 81            	ret	
 398                     	xdef	_WAIT_ms
 399                     	xdef	_WAIT_Cycles
 400                     	xdef	_WAIT_100Cycles
 401                     	xdef	_WAIT_10Cycles
 420                     	xref	c_lrzmp
 421                     	xref	c_lcmp
 422                     	xref	c_ltor
 423                     	xref	c_lgsbc
 424                     	end
