   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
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
 109  0014               L73:
 110                     ; 21 		FLASH_EraseByte(AddressCounter);
 112  0014 1e03          	ldw	x,(OFST-1,sp)
 113  0016 89            	pushw	x
 114  0017 1e03          	ldw	x,(OFST-1,sp)
 115  0019 89            	pushw	x
 116  001a cd0000        	call	_FLASH_EraseByte
 118  001d 5b04          	addw	sp,#4
 119                     ; 18 	for (AddressCounter = FLASH_USER_START_ADDR; AddressCounter < FLASH_USER_END_ADDR; AddressCounter++) {
 121  001f 96            	ldw	x,sp
 122  0020 5c            	incw	x
 123  0021 a601          	ld	a,#1
 124  0023 cd0000        	call	c_lgadc
 128  0026 96            	ldw	x,sp
 129  0027 5c            	incw	x
 130  0028 cd0000        	call	c_ltor
 132  002b ae0000        	ldw	x,#L41
 133  002e cd0000        	call	c_lcmp
 135  0031 25e1          	jrult	L73
 136                     ; 25 	FLASH_Lock(FLASH_MemType_Program);
 138  0033 a6fd          	ld	a,#253
 139  0035 cd0000        	call	_FLASH_Lock
 141                     ; 26 	FLASH_Lock(FLASH_MemType_Data);
 143  0038 a6f7          	ld	a,#247
 144  003a cd0000        	call	_FLASH_Lock
 146                     ; 28 	return ERR_OK;	
 148  003d 4f            	clr	a
 151  003e 5b04          	addw	sp,#4
 152  0040 81            	ret	
 201                     	switch	.const
 202  0004               L42:
 203  0004 00001000      	dc.l	4096
 204                     ; 31 uint8_t FLASH_EraseSector(uint32_t StartAddress, uint32_t EndAddress) {
 205                     .text:	section	.text,new
 206  0000               _FLASH_EraseSector:
 208  0000 5204          	subw	sp,#4
 209       00000004      OFST:	set	4
 212                     ; 35 	if (StartAddress < FLASH_USER_START_ADDR || EndAddress >= FLASH_USER_END_ADDR) {
 214  0002 96            	ldw	x,sp
 215  0003 1c0007        	addw	x,#OFST+3
 216  0006 cd0000        	call	c_ltor
 218  0009 ae0004        	ldw	x,#L42
 219  000c cd0000        	call	c_lcmp
 221  000f 250f          	jrult	L76
 223  0011 96            	ldw	x,sp
 224  0012 1c000b        	addw	x,#OFST+7
 225  0015 cd0000        	call	c_ltor
 227  0018 ae0000        	ldw	x,#L41
 228  001b cd0000        	call	c_lcmp
 230  001e 2504          	jrult	L56
 231  0020               L76:
 232                     ; 36 		return ERR_PARAM_ADDRESS;
 234  0020 a689          	ld	a,#137
 236  0022 203f          	jra	L04
 237  0024               L56:
 238                     ; 40 	FLASH_Unlock(FLASH_MemType_Data);
 240  0024 a6f7          	ld	a,#247
 241  0026 cd0000        	call	_FLASH_Unlock
 243                     ; 41 	FLASH_Unlock(FLASH_MemType_Program);
 245  0029 a6fd          	ld	a,#253
 246  002b cd0000        	call	_FLASH_Unlock
 248                     ; 44 	for (AddressCounter = StartAddress; AddressCounter < EndAddress; AddressCounter++) {
 250  002e 1e09          	ldw	x,(OFST+5,sp)
 251  0030 1f03          	ldw	(OFST-1,sp),x
 252  0032 1e07          	ldw	x,(OFST+3,sp)
 253  0034 1f01          	ldw	(OFST-3,sp),x
 255  0036 2012          	jra	L57
 256  0038               L17:
 257                     ; 47 		FLASH_EraseByte(AddressCounter);
 259  0038 1e03          	ldw	x,(OFST-1,sp)
 260  003a 89            	pushw	x
 261  003b 1e03          	ldw	x,(OFST-1,sp)
 262  003d 89            	pushw	x
 263  003e cd0000        	call	_FLASH_EraseByte
 265  0041 5b04          	addw	sp,#4
 266                     ; 44 	for (AddressCounter = StartAddress; AddressCounter < EndAddress; AddressCounter++) {
 268  0043 96            	ldw	x,sp
 269  0044 5c            	incw	x
 270  0045 a601          	ld	a,#1
 271  0047 cd0000        	call	c_lgadc
 273  004a               L57:
 276  004a 96            	ldw	x,sp
 277  004b 5c            	incw	x
 278  004c cd0000        	call	c_ltor
 280  004f 96            	ldw	x,sp
 281  0050 1c000b        	addw	x,#OFST+7
 282  0053 cd0000        	call	c_lcmp
 284  0056 25e0          	jrult	L17
 285                     ; 51 	FLASH_Lock(FLASH_MemType_Program);
 287  0058 a6fd          	ld	a,#253
 288  005a cd0000        	call	_FLASH_Lock
 290                     ; 52 	FLASH_Lock(FLASH_MemType_Data);
 292  005d a6f7          	ld	a,#247
 293  005f cd0000        	call	_FLASH_Lock
 295                     ; 54 	return ERR_OK;
 297  0062 4f            	clr	a
 299  0063               L04:
 301  0063 5b04          	addw	sp,#4
 302  0065 81            	ret	
 344                     ; 63 uint8_t FLASH_WriteByte(uint32_t Address, uint8_t Data) {
 345                     .text:	section	.text,new
 346  0000               _FLASH_WriteByte:
 348       00000000      OFST:	set	0
 351                     ; 65 	if (Address < FLASH_USER_START_ADDR || Address >= FLASH_USER_END_ADDR) {
 353  0000 96            	ldw	x,sp
 354  0001 1c0003        	addw	x,#OFST+3
 355  0004 cd0000        	call	c_ltor
 357  0007 ae0004        	ldw	x,#L42
 358  000a cd0000        	call	c_lcmp
 360  000d 250f          	jrult	L121
 362  000f 96            	ldw	x,sp
 363  0010 1c0003        	addw	x,#OFST+3
 364  0013 cd0000        	call	c_ltor
 366  0016 ae0000        	ldw	x,#L41
 367  0019 cd0000        	call	c_lcmp
 369  001c 2503          	jrult	L711
 370  001e               L121:
 371                     ; 66 		return ERR_PARAM_ADDRESS;
 373  001e a689          	ld	a,#137
 376  0020 81            	ret	
 377  0021               L711:
 378                     ; 70 	FLASH_Unlock(FLASH_MemType_Data);
 380  0021 a6f7          	ld	a,#247
 381  0023 cd0000        	call	_FLASH_Unlock
 383                     ; 71 	FLASH_Unlock(FLASH_MemType_Program);
 385  0026 a6fd          	ld	a,#253
 386  0028 cd0000        	call	_FLASH_Unlock
 388                     ; 74 	FLASH_ProgramByte(Address, Data);
 390  002b 7b07          	ld	a,(OFST+7,sp)
 391  002d 88            	push	a
 392  002e 1e06          	ldw	x,(OFST+6,sp)
 393  0030 89            	pushw	x
 394  0031 1e06          	ldw	x,(OFST+6,sp)
 395  0033 89            	pushw	x
 396  0034 cd0000        	call	_FLASH_ProgramByte
 398  0037 5b05          	addw	sp,#5
 399                     ; 77 	FLASH_Lock(FLASH_MemType_Program);
 401  0039 a6fd          	ld	a,#253
 402  003b cd0000        	call	_FLASH_Lock
 404                     ; 78 	FLASH_Lock(FLASH_MemType_Data);
 406  003e a6f7          	ld	a,#247
 407  0040 cd0000        	call	_FLASH_Lock
 409                     ; 80 	return ERR_OK;
 411  0043 4f            	clr	a
 414  0044 81            	ret	
 456                     ; 89 uint8_t FLASH_WriteWord(uint32_t Address, uint32_t Data) {
 457                     .text:	section	.text,new
 458  0000               _FLASH_WriteWord:
 460       00000000      OFST:	set	0
 463                     ; 91 	if (Address < FLASH_USER_START_ADDR || Address >= FLASH_USER_END_ADDR) {
 465  0000 96            	ldw	x,sp
 466  0001 1c0003        	addw	x,#OFST+3
 467  0004 cd0000        	call	c_ltor
 469  0007 ae0004        	ldw	x,#L42
 470  000a cd0000        	call	c_lcmp
 472  000d 250f          	jrult	L341
 474  000f 96            	ldw	x,sp
 475  0010 1c0003        	addw	x,#OFST+3
 476  0013 cd0000        	call	c_ltor
 478  0016 ae0000        	ldw	x,#L41
 479  0019 cd0000        	call	c_lcmp
 481  001c 2503          	jrult	L141
 482  001e               L341:
 483                     ; 92 		return ERR_PARAM_ADDRESS;
 485  001e a689          	ld	a,#137
 488  0020 81            	ret	
 489  0021               L141:
 490                     ; 96 	FLASH_Unlock(FLASH_MemType_Data);
 492  0021 a6f7          	ld	a,#247
 493  0023 cd0000        	call	_FLASH_Unlock
 495                     ; 97 	FLASH_Unlock(FLASH_MemType_Program);
 497  0026 a6fd          	ld	a,#253
 498  0028 cd0000        	call	_FLASH_Unlock
 500                     ; 100 	FLASH_ProgramWord(Address, Data);
 502  002b 1e09          	ldw	x,(OFST+9,sp)
 503  002d 89            	pushw	x
 504  002e 1e09          	ldw	x,(OFST+9,sp)
 505  0030 89            	pushw	x
 506  0031 1e09          	ldw	x,(OFST+9,sp)
 507  0033 89            	pushw	x
 508  0034 1e09          	ldw	x,(OFST+9,sp)
 509  0036 89            	pushw	x
 510  0037 cd0000        	call	_FLASH_ProgramWord
 512  003a 5b08          	addw	sp,#8
 513                     ; 103 	FLASH_Lock(FLASH_MemType_Program);
 515  003c a6fd          	ld	a,#253
 516  003e cd0000        	call	_FLASH_Lock
 518                     ; 104 	FLASH_Lock(FLASH_MemType_Data);
 520  0041 a6f7          	ld	a,#247
 521  0043 cd0000        	call	_FLASH_Lock
 523                     ; 106 	return ERR_OK;
 525  0046 4f            	clr	a
 528  0047 81            	ret	
 574                     ; 114 uint32_t FLASH_ReadWord( uint32_t Address ) {
 575                     .text:	section	.text,new
 576  0000               _FLASH_ReadWord:
 578  0000 5205          	subw	sp,#5
 579       00000005      OFST:	set	5
 582                     ; 116 	uint32_t Data = 0x00000000;
 584  0002 5f            	clrw	x
 585  0003 1f03          	ldw	(OFST-2,sp),x
 586  0005 1f01          	ldw	(OFST-4,sp),x
 587                     ; 118 	for ( i = 0; i < 4; ++i ) {
 589  0007 0f05          	clr	(OFST+0,sp)
 590  0009               L561:
 591                     ; 119 		Data += (*(PointerAttr uint8_t *) (uint16_t)(Address + i)) << ( 8 * (3 - i));
 593  0009 96            	ldw	x,sp
 594  000a 1c0008        	addw	x,#OFST+3
 595  000d cd0000        	call	c_ltor
 597  0010 7b05          	ld	a,(OFST+0,sp)
 598  0012 cd0000        	call	c_ladc
 600  0015 be02          	ldw	x,c_lreg+2
 601  0017 f6            	ld	a,(x)
 602  0018 5f            	clrw	x
 603  0019 97            	ld	xl,a
 604  001a a603          	ld	a,#3
 605  001c 1005          	sub	a,(OFST+0,sp)
 606  001e 48            	sll	a
 607  001f 48            	sll	a
 608  0020 48            	sll	a
 609  0021 2704          	jreq	L47
 610  0023               L67:
 611  0023 58            	sllw	x
 612  0024 4a            	dec	a
 613  0025 26fc          	jrne	L67
 614  0027               L47:
 615  0027 cd0000        	call	c_itolx
 617  002a 96            	ldw	x,sp
 618  002b 5c            	incw	x
 619  002c cd0000        	call	c_lgadd
 621                     ; 118 	for ( i = 0; i < 4; ++i ) {
 623  002f 0c05          	inc	(OFST+0,sp)
 626  0031 7b05          	ld	a,(OFST+0,sp)
 627  0033 a104          	cp	a,#4
 628  0035 25d2          	jrult	L561
 629                     ; 122 	return Data;
 631  0037 96            	ldw	x,sp
 632  0038 5c            	incw	x
 633  0039 cd0000        	call	c_ltor
 637  003c 5b05          	addw	sp,#5
 638  003e 81            	ret	
 651                     	xdef	_FLASH_ReadWord
 652                     	xdef	_FLASH_WriteWord
 653                     	xdef	_FLASH_WriteByte
 654                     	xdef	_FLASH_EraseSector
 655                     	xdef	_FLASH_EraseAll
 656                     	xref	_FLASH_ProgramWord
 657                     	xref	_FLASH_EraseByte
 658                     	xref	_FLASH_ProgramByte
 659                     	xref	_FLASH_Lock
 660                     	xref	_FLASH_Unlock
 661                     	xref.b	c_lreg
 680                     	xref	c_lgadd
 681                     	xref	c_itolx
 682                     	xref	c_ladc
 683                     	xref	c_lcmp
 684                     	xref	c_ltor
 685                     	xref	c_lgadc
 686                     	end
