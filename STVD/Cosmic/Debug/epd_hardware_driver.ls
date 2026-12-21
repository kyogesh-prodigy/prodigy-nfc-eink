   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  79                     ; 42 static void Wait_10us(void) {
  81                     .text:	section	.text,new
  82  0000               L71_Wait_10us:
  84       00000002      OFST:	set	2
  87                     ; 45 	for (i = 0; i < 4; i++);
  89  0000 5f            	clrw	x
  90  0001               L34:
  94  0001 5c            	incw	x
  97  0002 a30004        	cpw	x,#4
  98  0005 25fa          	jrult	L34
  99                     ; 48 }
 102  0007 81            	ret	
 135                     ; 57 uint8_t EPD_WaitForBusy( void ) {
 136                     .text:	section	.text,new
 137  0000               _EPD_WaitForBusy:
 139  0000 88            	push	a
 140       00000001      OFST:	set	1
 143                     ; 59 	i ^= i;
 145  0001 0f01          	clr	(OFST+0,sp)
 147  0003 200a          	jra	L17
 148  0005               L56:
 149                     ; 61 		if( i++ == 0xFF ) 
 151  0005 7b01          	ld	a,(OFST+0,sp)
 152  0007 0c01          	inc	(OFST+0,sp)
 153  0009 4c            	inc	a
 154  000a 2603          	jrne	L17
 155                     ; 62 			return FALSE;
 159  000c 5b01          	addw	sp,#1
 160  000e 81            	ret	
 161  000f               L17:
 162                     ; 60 	while ( EPD_BUSY_GET()) {
 164  000f 4b04          	push	#4
 165  0011 ae5005        	ldw	x,#20485
 166  0014 cd0000        	call	_GPIO_ReadInputDataBit
 168  0017 5b01          	addw	sp,#1
 169  0019 4d            	tnz	a
 170  001a 26e9          	jrne	L56
 171                     ; 65 	return TRUE;	
 173  001c 4c            	inc	a
 176  001d 5b01          	addw	sp,#1
 177  001f 81            	ret	
 216                     ; 68 void EPD_Waitms(uint32_t nMs) {
 217                     .text:	section	.text,new
 218  0000               _EPD_Waitms:
 220  0000 89            	pushw	x
 221       00000002      OFST:	set	2
 224  0001 2012          	jra	L711
 225  0003               L511:
 226                     ; 72 		for ( i ^= i; i < 3180; ++i) { //1590
 228  0003 5f            	clrw	x
 229  0004               L321:
 233  0004 5c            	incw	x
 236  0005 a30c6c        	cpw	x,#3180
 237  0008 25fa          	jrult	L321
 238  000a 1f01          	ldw	(OFST-1,sp),x
 239                     ; 75 		nMs--;
 241  000c 96            	ldw	x,sp
 242  000d 1c0005        	addw	x,#OFST+3
 243  0010 a601          	ld	a,#1
 244  0012 cd0000        	call	c_lgsbc
 246  0015               L711:
 247                     ; 71 	while ( nMs ) {
 249  0015 96            	ldw	x,sp
 250  0016 1c0005        	addw	x,#OFST+3
 251  0019 cd0000        	call	c_lzmp
 253  001c 26e5          	jrne	L511
 254                     ; 77 }
 257  001e 85            	popw	x
 258  001f 81            	ret	
 287                     ; 82 void EPD_InitDisplayHardware(void) {
 288                     .text:	section	.text,new
 289  0000               _EPD_InitDisplayHardware:
 293                     ; 83   EPD_GPIO_Initialize();
 295  0000 cd0000        	call	_EPD_GPIO_Initialize
 297                     ; 84 	EPD_SPI_Initialize( );
 299  0003 cd0000        	call	_EPD_SPI_Initialize
 301                     ; 85 	EPD_SPI_DMAInitialize( );
 303  0006 cd0000        	call	_EPD_SPI_DMAInitialize
 305                     ; 86 	EPD_SPI_Attach( );
 307  0009 cd0000        	call	_EPD_SPI_Attach
 309                     ; 89   EPD_NCS_CLR();
 311  000c 4b10          	push	#16
 312  000e ae5005        	ldw	x,#20485
 313  0011 cd0000        	call	_GPIO_ResetBits
 315  0014 84            	pop	a
 316                     ; 90   EPD_RST_CLR();
 318  0015 4b08          	push	#8
 319  0017 ae5005        	ldw	x,#20485
 320  001a cd0000        	call	_GPIO_ResetBits
 322  001d 84            	pop	a
 323                     ; 91   EPD_DISCHARGE_CLR();
 325  001e 4b10          	push	#16
 326  0020 ae500f        	ldw	x,#20495
 327  0023 cd0000        	call	_GPIO_ResetBits
 329  0026 84            	pop	a
 330                     ; 92 }
 333  0027 81            	ret	
 394                     ; 103 void EPD_SPIWriteData (uint8_t register_index, uint8_t *register_data, uint16_t length) {
 395                     .text:	section	.text,new
 396  0000               _EPD_SPIWriteData:
 398  0000 88            	push	a
 399  0001 89            	pushw	x
 400       00000002      OFST:	set	2
 403                     ; 104 	uint8_t *index = &register_index;
 405  0002 96            	ldw	x,sp
 406  0003 1c0003        	addw	x,#OFST+1
 407  0006 1f01          	ldw	(OFST-1,sp),x
 408                     ; 108 	if ( EPD_WaitForBusy() ) {
 410  0008 cd0000        	call	_EPD_WaitForBusy
 412  000b 4d            	tnz	a
 413  000c 2721          	jreq	L761
 414                     ; 109 		EPD_SPI_DMA_SendData ( 0x70 >> 1, index, 1 );
 416  000e ae0001        	ldw	x,#1
 417  0011 89            	pushw	x
 418  0012 1e03          	ldw	x,(OFST+1,sp)
 419  0014 89            	pushw	x
 420  0015 a638          	ld	a,#56
 421  0017 cd0000        	call	_EPD_SPI_DMA_SendData
 423  001a 5b04          	addw	sp,#4
 425                     ; 119 	if ( EPD_WaitForBusy() ) {
 427  001c cd0000        	call	_EPD_WaitForBusy
 429  001f 4d            	tnz	a
 430  0020 270d          	jreq	L761
 431                     ; 120 		EPD_SPI_DMA_SendData ( 0x72 >> 1, register_data, length );
 433  0022 1e08          	ldw	x,(OFST+6,sp)
 434  0024 89            	pushw	x
 435  0025 1e08          	ldw	x,(OFST+6,sp)
 436  0027 89            	pushw	x
 437  0028 a639          	ld	a,#57
 438  002a cd0000        	call	_EPD_SPI_DMA_SendData
 440  002d 5b04          	addw	sp,#4
 442                     ; 133 }
 444  002f               L761:
 445                     ; 114 		return;
 448  002f 5b03          	addw	sp,#3
 449  0031 81            	ret	
 450                     ; 124 		return;
 513                     ; 141 void EPD_SPIWriteCommand ( uint8_t register_index, uint8_t register_command ) {
 514                     .text:	section	.text,new
 515  0000               _EPD_SPIWriteCommand:
 517  0000 89            	pushw	x
 518  0001 5204          	subw	sp,#4
 519       00000004      OFST:	set	4
 522                     ; 142 	uint8_t *index = &register_index;
 524  0003 96            	ldw	x,sp
 525  0004 1c0005        	addw	x,#OFST+1
 526  0007 1f01          	ldw	(OFST-3,sp),x
 527                     ; 143 	uint8_t *data = &register_command;
 529  0009 5c            	incw	x
 530  000a 1f03          	ldw	(OFST-1,sp),x
 531                     ; 148 	if ( EPD_WaitForBusy() ) {
 533  000c cd0000        	call	_EPD_WaitForBusy
 535  000f 4d            	tnz	a
 536  0010 2722          	jreq	L522
 537                     ; 150 		EPD_SPI_DMA_SendData ( 0x70 >> 1, index, 1 );
 539  0012 ae0001        	ldw	x,#1
 540  0015 89            	pushw	x
 541  0016 1e03          	ldw	x,(OFST-1,sp)
 542  0018 89            	pushw	x
 543  0019 a638          	ld	a,#56
 544  001b cd0000        	call	_EPD_SPI_DMA_SendData
 546  001e 5b04          	addw	sp,#4
 548                     ; 160 	if ( EPD_WaitForBusy() ) {
 550  0020 cd0000        	call	_EPD_WaitForBusy
 552  0023 4d            	tnz	a
 553  0024 270e          	jreq	L522
 554                     ; 161 		EPD_SPI_DMA_SendData ( 0x72 >> 1, data, 1 );
 556  0026 ae0001        	ldw	x,#1
 557  0029 89            	pushw	x
 558  002a 1e05          	ldw	x,(OFST+1,sp)
 559  002c 89            	pushw	x
 560  002d a639          	ld	a,#57
 561  002f cd0000        	call	_EPD_SPI_DMA_SendData
 563  0032 5b04          	addw	sp,#4
 565                     ; 169 }
 567  0034               L522:
 568                     ; 155 		return;
 571  0034 5b06          	addw	sp,#6
 572  0036 81            	ret	
 573                     ; 166 		return;
 629                     ; 176 uint8_t EPD_SPIReadCommand ( uint8_t register_index ) {
 630                     .text:	section	.text,new
 631  0000               _EPD_SPIReadCommand:
 633  0000 88            	push	a
 634  0001 5207          	subw	sp,#7
 635       00000007      OFST:	set	7
 638                     ; 177 	uint8_t *index = &register_index;
 640  0003 96            	ldw	x,sp
 641  0004 1c0008        	addw	x,#OFST+1
 642  0007 1f01          	ldw	(OFST-6,sp),x
 643                     ; 180 	if ( EPD_WaitForBusy() ) {
 645  0009 cd0000        	call	_EPD_WaitForBusy
 647  000c 4d            	tnz	a
 648  000d 2726          	jreq	L162
 649                     ; 181 	  	EPD_SPI_DMA_SendData ( 0x70 >> 1, index, 1 );
 651  000f ae0001        	ldw	x,#1
 652  0012 89            	pushw	x
 653  0013 1e03          	ldw	x,(OFST-4,sp)
 654  0015 89            	pushw	x
 655  0016 a638          	ld	a,#56
 656  0018 cd0000        	call	_EPD_SPI_DMA_SendData
 658  001b 5b04          	addw	sp,#4
 660                     ; 187 	if ( EPD_WaitForBusy()) {
 662  001d cd0000        	call	_EPD_WaitForBusy
 664  0020 4d            	tnz	a
 665  0021 2712          	jreq	L162
 666                     ; 189   		EPD_SPI_RecvData ( 0x73 >> 1, data, 1 );
 668  0023 ae0001        	ldw	x,#1
 669  0026 89            	pushw	x
 670  0027 96            	ldw	x,sp
 671  0028 1c0005        	addw	x,#OFST-2
 672  002b 89            	pushw	x
 673  002c a639          	ld	a,#57
 674  002e cd0000        	call	_EPD_SPI_RecvData
 676  0031 5b04          	addw	sp,#4
 678                     ; 194 	return data[0];
 680  0033 7b03          	ld	a,(OFST-4,sp)
 682  0035               L162:
 683                     ; 184 		return 0x00;
 687  0035 5b08          	addw	sp,#8
 688  0037 81            	ret	
 689                     ; 191 		return 0x00;
 694                     .const:	section	.text
 695  0000               L172_data:
 696  0000 00            	dc.b	0
 697  0001 00000000      	ds.b	4
 732                     ; 202 uint8_t EPD_SPIReadCOGID ( void ) {
 733                     .text:	section	.text,new
 734  0000               _EPD_SPIReadCOGID:
 736  0000 5205          	subw	sp,#5
 737       00000005      OFST:	set	5
 740                     ; 203 uint8_t data[5] = {0x00};
 742  0002 96            	ldw	x,sp
 743  0003 5c            	incw	x
 744  0004 90ae0000      	ldw	y,#L172_data
 745  0008 a605          	ld	a,#5
 746  000a cd0000        	call	c_xymvx
 748                     ; 205 	if ( EPD_WaitForBusy()) {
 750  000d cd0000        	call	_EPD_WaitForBusy
 752  0010 4d            	tnz	a
 753  0011 2712          	jreq	L113
 754                     ; 207   		EPD_SPI_RecvData ( 0x71 >> 1, data, 1 );
 756  0013 ae0001        	ldw	x,#1
 757  0016 89            	pushw	x
 758  0017 96            	ldw	x,sp
 759  0018 1c0003        	addw	x,#OFST-2
 760  001b 89            	pushw	x
 761  001c a638          	ld	a,#56
 762  001e cd0000        	call	_EPD_SPI_RecvData
 764  0021 5b04          	addw	sp,#4
 766                     ; 212 	return data[0];
 768  0023 7b01          	ld	a,(OFST-4,sp)
 770  0025               L113:
 771                     ; 209 		return 0x00;
 775  0025 5b05          	addw	sp,#5
 776  0027 81            	ret	
 791                     	xdef	_EPD_SPIReadCOGID
 792                     	xdef	_EPD_SPIReadCommand
 793                     	xdef	_EPD_Waitms
 794                     	xdef	_EPD_WaitForBusy
 795                     	xdef	_EPD_SPIWriteCommand
 796                     	xdef	_EPD_SPIWriteData
 797                     	xdef	_EPD_InitDisplayHardware
 798                     	xref	_EPD_SPI_RecvData
 799                     	xref	_EPD_SPI_DMA_SendData
 800                     	xref	_EPD_SPI_Attach
 801                     	xref	_EPD_SPI_DMAInitialize
 802                     	xref	_EPD_SPI_Initialize
 803                     	xref	_EPD_GPIO_Initialize
 804                     	xref	_GPIO_ReadInputDataBit
 805                     	xref	_GPIO_ResetBits
 806                     	xref.b	c_x
 825                     	xref	c_xymvx
 826                     	xref	c_lzmp
 827                     	xref	c_lgsbc
 828                     	end
