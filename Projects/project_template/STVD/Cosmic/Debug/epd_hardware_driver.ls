   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  79                     ; 42 static void Wait_10us(void) {
  81                     .text:	section	.text,new
  82  0000               L71_Wait_10us:
  84       00000002      OFST:	set	2
  87                     ; 45 	for (i = 0; i < 4; i++);
  89  0000 5f            	clrw	x
  91  0001               L34:
  96  0001 5c            	incw	x
  99  0002 a30004        	cpw	x,#4
 100  0005 25fa          	jrult	L34
 102                     ; 48 }
 105  0007 81            	ret	
 138                     ; 57 uint8_t EPD_WaitForBusy( void ) {
 139                     .text:	section	.text,new
 140  0000               _EPD_WaitForBusy:
 142  0000 88            	push	a
 143       00000001      OFST:	set	1
 146                     ; 59 	i ^= i;
 148  0001 0f01          	clr	(OFST+0,sp)
 151  0003 200a          	jra	L17
 152  0005               L56:
 153                     ; 61 		if( i++ == 0xFF ) 
 155  0005 7b01          	ld	a,(OFST+0,sp)
 156  0007 0c01          	inc	(OFST+0,sp)
 158  0009 4c            	inc	a
 159  000a 2603          	jrne	L17
 160                     ; 62 			return FALSE;
 164  000c 5b01          	addw	sp,#1
 165  000e 81            	ret	
 166  000f               L17:
 167                     ; 60 	while ( EPD_BUSY_GET()) {
 169  000f 4b04          	push	#4
 170  0011 ae5005        	ldw	x,#20485
 171  0014 cd0000        	call	_GPIO_ReadInputDataBit
 173  0017 5b01          	addw	sp,#1
 174  0019 4d            	tnz	a
 175  001a 26e9          	jrne	L56
 176                     ; 65 	return TRUE;	
 178  001c 4c            	inc	a
 181  001d 5b01          	addw	sp,#1
 182  001f 81            	ret	
 221                     ; 68 void EPD_Waitms(uint32_t nMs) {
 222                     .text:	section	.text,new
 223  0000               _EPD_Waitms:
 225  0000 89            	pushw	x
 226       00000002      OFST:	set	2
 229  0001 2012          	jra	L711
 230  0003               L511:
 231                     ; 72 		for ( i ^= i; i < 3180; ++i) { //1590
 233  0003 5f            	clrw	x
 235  0004               L321:
 239  0004 5c            	incw	x
 242  0005 a30c6c        	cpw	x,#3180
 243  0008 25fa          	jrult	L321
 244  000a 1f01          	ldw	(OFST-1,sp),x
 246                     ; 75 		nMs--;
 248  000c 96            	ldw	x,sp
 249  000d 1c0005        	addw	x,#OFST+3
 250  0010 a601          	ld	a,#1
 251  0012 cd0000        	call	c_lgsbc
 253  0015               L711:
 254                     ; 71 	while ( nMs ) {
 256  0015 96            	ldw	x,sp
 257  0016 1c0005        	addw	x,#OFST+3
 258  0019 cd0000        	call	c_lzmp
 260  001c 26e5          	jrne	L511
 261                     ; 77 }
 264  001e 85            	popw	x
 265  001f 81            	ret	
 294                     ; 82 void EPD_InitDisplayHardware(void) {
 295                     .text:	section	.text,new
 296  0000               _EPD_InitDisplayHardware:
 300                     ; 83   EPD_GPIO_Initialize();
 302  0000 cd0000        	call	_EPD_GPIO_Initialize
 304                     ; 84 	EPD_SPI_Initialize( );
 306  0003 cd0000        	call	_EPD_SPI_Initialize
 308                     ; 85 	EPD_SPI_DMAInitialize( );
 310  0006 cd0000        	call	_EPD_SPI_DMAInitialize
 312                     ; 86 	EPD_SPI_Attach( );
 314  0009 cd0000        	call	_EPD_SPI_Attach
 316                     ; 89   EPD_NCS_CLR();
 318  000c 4b10          	push	#16
 319  000e ae5005        	ldw	x,#20485
 320  0011 cd0000        	call	_GPIO_ResetBits
 322  0014 84            	pop	a
 323                     ; 90   EPD_RST_CLR();
 325  0015 4b08          	push	#8
 326  0017 ae5005        	ldw	x,#20485
 327  001a cd0000        	call	_GPIO_ResetBits
 329  001d 84            	pop	a
 330                     ; 91   EPD_DISCHARGE_CLR();
 332  001e 4b10          	push	#16
 333  0020 ae500f        	ldw	x,#20495
 334  0023 cd0000        	call	_GPIO_ResetBits
 336  0026 84            	pop	a
 337                     ; 92 }
 340  0027 81            	ret	
 401                     ; 103 void EPD_SPIWriteData (uint8_t register_index, uint8_t *register_data, uint16_t length) {
 402                     .text:	section	.text,new
 403  0000               _EPD_SPIWriteData:
 405  0000 88            	push	a
 406  0001 89            	pushw	x
 407       00000002      OFST:	set	2
 410                     ; 104 	uint8_t *index = &register_index;
 412  0002 96            	ldw	x,sp
 413  0003 1c0003        	addw	x,#OFST+1
 414  0006 1f01          	ldw	(OFST-1,sp),x
 416                     ; 108 	if ( EPD_WaitForBusy() ) {
 418  0008 cd0000        	call	_EPD_WaitForBusy
 420  000b 4d            	tnz	a
 421  000c 2721          	jreq	L761
 422                     ; 109 		EPD_SPI_DMA_SendData ( 0x70 >> 1, index, 1 );
 424  000e ae0001        	ldw	x,#1
 425  0011 89            	pushw	x
 426  0012 1e03          	ldw	x,(OFST+1,sp)
 427  0014 89            	pushw	x
 428  0015 a638          	ld	a,#56
 429  0017 cd0000        	call	_EPD_SPI_DMA_SendData
 431  001a 5b04          	addw	sp,#4
 433                     ; 119 	if ( EPD_WaitForBusy() ) {
 435  001c cd0000        	call	_EPD_WaitForBusy
 437  001f 4d            	tnz	a
 438  0020 270d          	jreq	L761
 439                     ; 120 		EPD_SPI_DMA_SendData ( 0x72 >> 1, register_data, length );
 441  0022 1e08          	ldw	x,(OFST+6,sp)
 442  0024 89            	pushw	x
 443  0025 1e08          	ldw	x,(OFST+6,sp)
 444  0027 89            	pushw	x
 445  0028 a639          	ld	a,#57
 446  002a cd0000        	call	_EPD_SPI_DMA_SendData
 448  002d 5b04          	addw	sp,#4
 450                     ; 133 }
 452  002f               L761:
 453                     ; 114 		return;
 456  002f 5b03          	addw	sp,#3
 457  0031 81            	ret	
 458                     ; 124 		return;
 521                     ; 141 void EPD_SPIWriteCommand ( uint8_t register_index, uint8_t register_command ) {
 522                     .text:	section	.text,new
 523  0000               _EPD_SPIWriteCommand:
 525  0000 89            	pushw	x
 526  0001 5204          	subw	sp,#4
 527       00000004      OFST:	set	4
 530                     ; 142 	uint8_t *index = &register_index;
 532  0003 96            	ldw	x,sp
 533  0004 1c0005        	addw	x,#OFST+1
 534  0007 1f01          	ldw	(OFST-3,sp),x
 536                     ; 143 	uint8_t *data = &register_command;
 538  0009 5c            	incw	x
 539  000a 1f03          	ldw	(OFST-1,sp),x
 541                     ; 148 	if ( EPD_WaitForBusy() ) {
 543  000c cd0000        	call	_EPD_WaitForBusy
 545  000f 4d            	tnz	a
 546  0010 2722          	jreq	L522
 547                     ; 150 		EPD_SPI_DMA_SendData ( 0x70 >> 1, index, 1 );
 549  0012 ae0001        	ldw	x,#1
 550  0015 89            	pushw	x
 551  0016 1e03          	ldw	x,(OFST-1,sp)
 552  0018 89            	pushw	x
 553  0019 a638          	ld	a,#56
 554  001b cd0000        	call	_EPD_SPI_DMA_SendData
 556  001e 5b04          	addw	sp,#4
 558                     ; 160 	if ( EPD_WaitForBusy() ) {
 560  0020 cd0000        	call	_EPD_WaitForBusy
 562  0023 4d            	tnz	a
 563  0024 270e          	jreq	L522
 564                     ; 161 		EPD_SPI_DMA_SendData ( 0x72 >> 1, data, 1 );
 566  0026 ae0001        	ldw	x,#1
 567  0029 89            	pushw	x
 568  002a 1e05          	ldw	x,(OFST+1,sp)
 569  002c 89            	pushw	x
 570  002d a639          	ld	a,#57
 571  002f cd0000        	call	_EPD_SPI_DMA_SendData
 573  0032 5b04          	addw	sp,#4
 575                     ; 169 }
 577  0034               L522:
 578                     ; 155 		return;
 581  0034 5b06          	addw	sp,#6
 582  0036 81            	ret	
 583                     ; 166 		return;
 639                     ; 176 uint8_t EPD_SPIReadCommand ( uint8_t register_index ) {
 640                     .text:	section	.text,new
 641  0000               _EPD_SPIReadCommand:
 643  0000 88            	push	a
 644  0001 5207          	subw	sp,#7
 645       00000007      OFST:	set	7
 648                     ; 177 	uint8_t *index = &register_index;
 650  0003 96            	ldw	x,sp
 651  0004 1c0008        	addw	x,#OFST+1
 652  0007 1f01          	ldw	(OFST-6,sp),x
 654                     ; 180 	if ( EPD_WaitForBusy() ) {
 656  0009 cd0000        	call	_EPD_WaitForBusy
 658  000c 4d            	tnz	a
 659  000d 2726          	jreq	L162
 660                     ; 181 	  	EPD_SPI_DMA_SendData ( 0x70 >> 1, index, 1 );
 662  000f ae0001        	ldw	x,#1
 663  0012 89            	pushw	x
 664  0013 1e03          	ldw	x,(OFST-4,sp)
 665  0015 89            	pushw	x
 666  0016 a638          	ld	a,#56
 667  0018 cd0000        	call	_EPD_SPI_DMA_SendData
 669  001b 5b04          	addw	sp,#4
 671                     ; 187 	if ( EPD_WaitForBusy()) {
 673  001d cd0000        	call	_EPD_WaitForBusy
 675  0020 4d            	tnz	a
 676  0021 2712          	jreq	L162
 677                     ; 189   		EPD_SPI_RecvData ( 0x73 >> 1, data, 1 );
 679  0023 ae0001        	ldw	x,#1
 680  0026 89            	pushw	x
 681  0027 96            	ldw	x,sp
 682  0028 1c0005        	addw	x,#OFST-2
 683  002b 89            	pushw	x
 684  002c a639          	ld	a,#57
 685  002e cd0000        	call	_EPD_SPI_RecvData
 687  0031 5b04          	addw	sp,#4
 689                     ; 194 	return data[0];
 691  0033 7b03          	ld	a,(OFST-4,sp)
 693  0035               L162:
 694                     ; 184 		return 0x00;
 698  0035 5b08          	addw	sp,#8
 699  0037 81            	ret	
 700                     ; 191 		return 0x00;
 705                     .const:	section	.text
 706  0000               L172_data:
 707  0000 00            	dc.b	0
 708  0001 00000000      	ds.b	4
 743                     ; 202 uint8_t EPD_SPIReadCOGID ( void ) {
 744                     .text:	section	.text,new
 745  0000               _EPD_SPIReadCOGID:
 747  0000 5205          	subw	sp,#5
 748       00000005      OFST:	set	5
 751                     ; 203 uint8_t data[5] = {0x00};
 753  0002 96            	ldw	x,sp
 754  0003 5c            	incw	x
 755  0004 90ae0000      	ldw	y,#L172_data
 756  0008 a605          	ld	a,#5
 757  000a cd0000        	call	c_xymov
 759                     ; 205 	if ( EPD_WaitForBusy()) {
 761  000d cd0000        	call	_EPD_WaitForBusy
 763  0010 4d            	tnz	a
 764  0011 2712          	jreq	L113
 765                     ; 207   		EPD_SPI_RecvData ( 0x71 >> 1, data, 1 );
 767  0013 ae0001        	ldw	x,#1
 768  0016 89            	pushw	x
 769  0017 96            	ldw	x,sp
 770  0018 1c0003        	addw	x,#OFST-2
 771  001b 89            	pushw	x
 772  001c a638          	ld	a,#56
 773  001e cd0000        	call	_EPD_SPI_RecvData
 775  0021 5b04          	addw	sp,#4
 777                     ; 212 	return data[0];
 779  0023 7b01          	ld	a,(OFST-4,sp)
 781  0025               L113:
 782                     ; 209 		return 0x00;
 786  0025 5b05          	addw	sp,#5
 787  0027 81            	ret	
 802                     	xdef	_EPD_SPIReadCOGID
 803                     	xdef	_EPD_SPIReadCommand
 804                     	xdef	_EPD_Waitms
 805                     	xdef	_EPD_WaitForBusy
 806                     	xdef	_EPD_SPIWriteCommand
 807                     	xdef	_EPD_SPIWriteData
 808                     	xdef	_EPD_InitDisplayHardware
 809                     	xref	_EPD_SPI_RecvData
 810                     	xref	_EPD_SPI_DMA_SendData
 811                     	xref	_EPD_SPI_Attach
 812                     	xref	_EPD_SPI_DMAInitialize
 813                     	xref	_EPD_SPI_Initialize
 814                     	xref	_EPD_GPIO_Initialize
 815                     	xref	_GPIO_ReadInputDataBit
 816                     	xref	_GPIO_ResetBits
 817                     	xref.b	c_x
 836                     	xref	c_xymov
 837                     	xref	c_lzmp
 838                     	xref	c_lgsbc
 839                     	end
