   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  81                     .const:	section	.text
  82  0000               L41:
  83  0000 00001400      	dc.l	5120
  84                     ; 10 uint8_t FLASH_EraseAll( void ) {
  85                     	scross	off
  86                     .text:	section	.text,new
  87  0000               _FLASH_EraseAll:
  89  0000 5204          	subw	sp,#4
  90       00000004      OFST:	set	4
  93                     ; 14 	FLASH_Unlock(FLASH_MemType_Data);
  95  0002 a6f7          	ld	a,#247
  96  0004 cd0000        	call	_FLASH_Unlock
  98                     ; 15 	FLASH_Unlock(FLASH_MemType_Program);
 100  0007 a6fd          	ld	a,#253
 101  0009 cd0000        	call	_FLASH_Unlock
 103                     ; 18 	for (AddressCounter = FLASH_USER_START_ADDR; AddressCounter < FLASH_USER_END_ADDR; AddressCounter++) {
 105  000c ae1000        	ldw	x,#4096
 106  000f 1f03          	ldw	(OFST-1,sp),x
 107  0011 5f            	clrw	x
 108  0012 1f01          	ldw	(OFST-3,sp),x
 110  0014               L73:
 111                     ; 21 		FLASH_EraseByte(AddressCounter);
 113  0014 1e03          	ldw	x,(OFST-1,sp)
 114  0016 89            	pushw	x
 115  0017 1e03          	ldw	x,(OFST-1,sp)
 116  0019 89            	pushw	x
 117  001a cd0000        	call	_FLASH_EraseByte
 119  001d 5b04          	addw	sp,#4
 120                     ; 18 	for (AddressCounter = FLASH_USER_START_ADDR; AddressCounter < FLASH_USER_END_ADDR; AddressCounter++) {
 122  001f 96            	ldw	x,sp
 123  0020 5c            	incw	x
 124  0021 a601          	ld	a,#1
 125  0023 cd0000        	call	c_lgadc
 130  0026 96            	ldw	x,sp
 131  0027 5c            	incw	x
 132  0028 cd0000        	call	c_ltor
 134  002b ae0000        	ldw	x,#L41
 135  002e cd0000        	call	c_lcmp
 137  0031 25e1          	jrult	L73
 138                     ; 25 	FLASH_Lock(FLASH_MemType_Program);
 140  0033 a6fd          	ld	a,#253
 141  0035 cd0000        	call	_FLASH_Lock
 143                     ; 26 	FLASH_Lock(FLASH_MemType_Data);
 145  0038 a6f7          	ld	a,#247
 146  003a cd0000        	call	_FLASH_Lock
 148                     ; 28 	return ERR_OK;	
 150  003d 4f            	clr	a
 153  003e 5b04          	addw	sp,#4
 154  0040 81            	ret	
 203                     	switch	.const
 204  0004               L42:
 205  0004 00001000      	dc.l	4096
 206                     ; 31 uint8_t FLASH_EraseSector(uint32_t StartAddress, uint32_t EndAddress) {
 207                     .text:	section	.text,new
 208  0000               _FLASH_EraseSector:
 210  0000 5204          	subw	sp,#4
 211       00000004      OFST:	set	4
 214                     ; 35 	if (StartAddress < FLASH_USER_START_ADDR || EndAddress >= FLASH_USER_END_ADDR) {
 216  0002 96            	ldw	x,sp
 217  0003 1c0007        	addw	x,#OFST+3
 218  0006 cd0000        	call	c_ltor
 220  0009 ae0004        	ldw	x,#L42
 221  000c cd0000        	call	c_lcmp
 223  000f 250f          	jrult	L76
 225  0011 96            	ldw	x,sp
 226  0012 1c000b        	addw	x,#OFST+7
 227  0015 cd0000        	call	c_ltor
 229  0018 ae0000        	ldw	x,#L41
 230  001b cd0000        	call	c_lcmp
 232  001e 2504          	jrult	L56
 233  0020               L76:
 234                     ; 36 		return ERR_PARAM_ADDRESS;
 236  0020 a689          	ld	a,#137
 238  0022 203f          	jra	L04
 239  0024               L56:
 240                     ; 40 	FLASH_Unlock(FLASH_MemType_Data);
 242  0024 a6f7          	ld	a,#247
 243  0026 cd0000        	call	_FLASH_Unlock
 245                     ; 41 	FLASH_Unlock(FLASH_MemType_Program);
 247  0029 a6fd          	ld	a,#253
 248  002b cd0000        	call	_FLASH_Unlock
 250                     ; 44 	for (AddressCounter = StartAddress; AddressCounter < EndAddress; AddressCounter++) {
 252  002e 1e09          	ldw	x,(OFST+5,sp)
 253  0030 1f03          	ldw	(OFST-1,sp),x
 254  0032 1e07          	ldw	x,(OFST+3,sp)
 255  0034 1f01          	ldw	(OFST-3,sp),x
 258  0036 2012          	jra	L57
 259  0038               L17:
 260                     ; 47 		FLASH_EraseByte(AddressCounter);
 262  0038 1e03          	ldw	x,(OFST-1,sp)
 263  003a 89            	pushw	x
 264  003b 1e03          	ldw	x,(OFST-1,sp)
 265  003d 89            	pushw	x
 266  003e cd0000        	call	_FLASH_EraseByte
 268  0041 5b04          	addw	sp,#4
 269                     ; 44 	for (AddressCounter = StartAddress; AddressCounter < EndAddress; AddressCounter++) {
 271  0043 96            	ldw	x,sp
 272  0044 5c            	incw	x
 273  0045 a601          	ld	a,#1
 274  0047 cd0000        	call	c_lgadc
 277  004a               L57:
 280  004a 96            	ldw	x,sp
 281  004b 5c            	incw	x
 282  004c cd0000        	call	c_ltor
 284  004f 96            	ldw	x,sp
 285  0050 1c000b        	addw	x,#OFST+7
 286  0053 cd0000        	call	c_lcmp
 288  0056 25e0          	jrult	L17
 289                     ; 51 	FLASH_Lock(FLASH_MemType_Program);
 291  0058 a6fd          	ld	a,#253
 292  005a cd0000        	call	_FLASH_Lock
 294                     ; 52 	FLASH_Lock(FLASH_MemType_Data);
 296  005d a6f7          	ld	a,#247
 297  005f cd0000        	call	_FLASH_Lock
 299                     ; 54 	return ERR_OK;
 301  0062 4f            	clr	a
 303  0063               L04:
 305  0063 5b04          	addw	sp,#4
 306  0065 81            	ret	
 348                     ; 63 uint8_t FLASH_WriteByte(uint32_t Address, uint8_t Data) {
 349                     .text:	section	.text,new
 350  0000               _FLASH_WriteByte:
 352       00000000      OFST:	set	0
 355                     ; 65 	if (Address < FLASH_USER_START_ADDR || Address >= FLASH_USER_END_ADDR) {
 357  0000 96            	ldw	x,sp
 358  0001 1c0003        	addw	x,#OFST+3
 359  0004 cd0000        	call	c_ltor
 361  0007 ae0004        	ldw	x,#L42
 362  000a cd0000        	call	c_lcmp
 364  000d 250f          	jrult	L121
 366  000f 96            	ldw	x,sp
 367  0010 1c0003        	addw	x,#OFST+3
 368  0013 cd0000        	call	c_ltor
 370  0016 ae0000        	ldw	x,#L41
 371  0019 cd0000        	call	c_lcmp
 373  001c 2503          	jrult	L711
 374  001e               L121:
 375                     ; 66 		return ERR_PARAM_ADDRESS;
 377  001e a689          	ld	a,#137
 380  0020 81            	ret	
 381  0021               L711:
 382                     ; 70 	FLASH_Unlock(FLASH_MemType_Data);
 384  0021 a6f7          	ld	a,#247
 385  0023 cd0000        	call	_FLASH_Unlock
 387                     ; 71 	FLASH_Unlock(FLASH_MemType_Program);
 389  0026 a6fd          	ld	a,#253
 390  0028 cd0000        	call	_FLASH_Unlock
 392                     ; 74 	FLASH_ProgramByte(Address, Data);
 394  002b 7b07          	ld	a,(OFST+7,sp)
 395  002d 88            	push	a
 396  002e 1e06          	ldw	x,(OFST+6,sp)
 397  0030 89            	pushw	x
 398  0031 1e06          	ldw	x,(OFST+6,sp)
 399  0033 89            	pushw	x
 400  0034 cd0000        	call	_FLASH_ProgramByte
 402  0037 5b05          	addw	sp,#5
 403                     ; 77 	FLASH_Lock(FLASH_MemType_Program);
 405  0039 a6fd          	ld	a,#253
 406  003b cd0000        	call	_FLASH_Lock
 408                     ; 78 	FLASH_Lock(FLASH_MemType_Data);
 410  003e a6f7          	ld	a,#247
 411  0040 cd0000        	call	_FLASH_Lock
 413                     ; 80 	return ERR_OK;
 415  0043 4f            	clr	a
 418  0044 81            	ret	
 460                     ; 89 uint8_t FLASH_WriteWord(uint32_t Address, uint32_t Data) {
 461                     .text:	section	.text,new
 462  0000               _FLASH_WriteWord:
 464       00000000      OFST:	set	0
 467                     ; 91 	if (Address < FLASH_USER_START_ADDR || Address >= FLASH_USER_END_ADDR) {
 469  0000 96            	ldw	x,sp
 470  0001 1c0003        	addw	x,#OFST+3
 471  0004 cd0000        	call	c_ltor
 473  0007 ae0004        	ldw	x,#L42
 474  000a cd0000        	call	c_lcmp
 476  000d 250f          	jrult	L341
 478  000f 96            	ldw	x,sp
 479  0010 1c0003        	addw	x,#OFST+3
 480  0013 cd0000        	call	c_ltor
 482  0016 ae0000        	ldw	x,#L41
 483  0019 cd0000        	call	c_lcmp
 485  001c 2503          	jrult	L141
 486  001e               L341:
 487                     ; 92 		return ERR_PARAM_ADDRESS;
 489  001e a689          	ld	a,#137
 492  0020 81            	ret	
 493  0021               L141:
 494                     ; 96 	FLASH_Unlock(FLASH_MemType_Data);
 496  0021 a6f7          	ld	a,#247
 497  0023 cd0000        	call	_FLASH_Unlock
 499                     ; 97 	FLASH_Unlock(FLASH_MemType_Program);
 501  0026 a6fd          	ld	a,#253
 502  0028 cd0000        	call	_FLASH_Unlock
 504                     ; 100 	FLASH_ProgramWord(Address, Data);
 506  002b 1e09          	ldw	x,(OFST+9,sp)
 507  002d 89            	pushw	x
 508  002e 1e09          	ldw	x,(OFST+9,sp)
 509  0030 89            	pushw	x
 510  0031 1e09          	ldw	x,(OFST+9,sp)
 511  0033 89            	pushw	x
 512  0034 1e09          	ldw	x,(OFST+9,sp)
 513  0036 89            	pushw	x
 514  0037 cd0000        	call	_FLASH_ProgramWord
 516  003a 5b08          	addw	sp,#8
 517                     ; 103 	FLASH_Lock(FLASH_MemType_Program);
 519  003c a6fd          	ld	a,#253
 520  003e cd0000        	call	_FLASH_Lock
 522                     ; 104 	FLASH_Lock(FLASH_MemType_Data);
 524  0041 a6f7          	ld	a,#247
 525  0043 cd0000        	call	_FLASH_Lock
 527                     ; 106 	return ERR_OK;
 529  0046 4f            	clr	a
 532  0047 81            	ret	
 578                     ; 114 uint32_t FLASH_ReadWord( uint32_t Address ) {
 579                     .text:	section	.text,new
 580  0000               _FLASH_ReadWord:
 582  0000 5205          	subw	sp,#5
 583       00000005      OFST:	set	5
 586                     ; 116 	uint32_t Data = 0x00000000;
 588  0002 5f            	clrw	x
 589  0003 1f03          	ldw	(OFST-2,sp),x
 590  0005 1f01          	ldw	(OFST-4,sp),x
 592                     ; 118 	for ( i = 0; i < 4; ++i ) {
 594  0007 0f05          	clr	(OFST+0,sp)
 596  0009               L561:
 597                     ; 119 		Data += (*(PointerAttr uint8_t *) (uint16_t)(Address + i)) << ( 8 * (3 - i));
 599  0009 96            	ldw	x,sp
 600  000a 1c0008        	addw	x,#OFST+3
 601  000d cd0000        	call	c_ltor
 603  0010 7b05          	ld	a,(OFST+0,sp)
 604  0012 cd0000        	call	c_ladc
 606  0015 be02          	ldw	x,c_lreg+2
 607  0017 f6            	ld	a,(x)
 608  0018 5f            	clrw	x
 609  0019 97            	ld	xl,a
 610  001a a603          	ld	a,#3
 611  001c 1005          	sub	a,(OFST+0,sp)
 612  001e 48            	sll	a
 613  001f 48            	sll	a
 614  0020 48            	sll	a
 615  0021 2704          	jreq	L47
 616  0023               L67:
 617  0023 58            	sllw	x
 618  0024 4a            	dec	a
 619  0025 26fc          	jrne	L67
 620  0027               L47:
 621  0027 cd0000        	call	c_itolx
 623  002a 96            	ldw	x,sp
 624  002b 5c            	incw	x
 625  002c cd0000        	call	c_lgadd
 628                     ; 118 	for ( i = 0; i < 4; ++i ) {
 630  002f 0c05          	inc	(OFST+0,sp)
 634  0031 7b05          	ld	a,(OFST+0,sp)
 635  0033 a104          	cp	a,#4
 636  0035 25d2          	jrult	L561
 637                     ; 122 	return Data;
 639  0037 96            	ldw	x,sp
 640  0038 5c            	incw	x
 641  0039 cd0000        	call	c_ltor
 645  003c 5b05          	addw	sp,#5
 646  003e 81            	ret	
 659                     	xdef	_FLASH_ReadWord
 660                     	xdef	_FLASH_WriteWord
 661                     	xdef	_FLASH_WriteByte
 662                     	xdef	_FLASH_EraseSector
 663                     	xdef	_FLASH_EraseAll
 664                     	xref	_FLASH_ProgramWord
 665                     	xref	_FLASH_EraseByte
 666                     	xref	_FLASH_ProgramByte
 667                     	xref	_FLASH_Lock
 668                     	xref	_FLASH_Unlock
 669                     	xref.b	c_lreg
 688                     	xref	c_lgadd
 689                     	xref	c_itolx
 690                     	xref	c_ladc
 691                     	xref	c_lcmp
 692                     	xref	c_ltor
 693                     	xref	c_lgadc
 694                     	end
