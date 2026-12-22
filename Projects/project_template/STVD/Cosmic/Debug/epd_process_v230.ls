   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  42                     .const:	section	.text
  43  0000               _COG_parameters:
  44  0000 00            	dc.b	0
  45  0001 00            	dc.b	0
  46  0002 00            	dc.b	0
  47  0003 00            	dc.b	0
  48  0004 00            	dc.b	0
  49  0005 0f            	dc.b	15
  50  0006 ff            	dc.b	255
  51  0007 00            	dc.b	0
  52  0008 03            	dc.b	3
  53  0009 0010          	dc.w	16
  54  000b 0060          	dc.w	96
  55  000d 39            	dc.b	57
  56  000e 0000          	dc.w	0
  57  0010 01e0          	dc.w	480
  58  0012 00            	dc.b	0
  59  0013 00            	dc.b	0
  60  0014 00            	dc.b	0
  61  0015 00            	dc.b	0
  62  0016 01            	dc.b	1
  63  0017 ff            	dc.b	255
  64  0018 e0            	dc.b	224
  65  0019 00            	dc.b	0
  66  001a 03            	dc.b	3
  67  001b 0019          	dc.w	25
  68  001d 0060          	dc.w	96
  69  001f 4b            	dc.b	75
  70  0020 0000          	dc.w	0
  71  0022 01e0          	dc.w	480
  72  0024 00            	dc.b	0
  73  0025 00            	dc.b	0
  74  0026 00            	dc.b	0
  75  0027 7f            	dc.b	127
  76  0028 ff            	dc.b	255
  77  0029 fe            	dc.b	254
  78  002a 00            	dc.b	0
  79  002b 00            	dc.b	0
  80  002c 00            	dc.b	0
  81  002d 0021          	dc.w	33
  82  002f 00b0          	dc.w	176
  83  0031 6f            	dc.b	111
  84  0032 0000          	dc.w	0
  85  0034 0276          	dc.w	630
  86  0036               _SCAN_TABLE:
  87  0036 c0            	dc.b	192
  88  0037 30            	dc.b	48
  89  0038 0c            	dc.b	12
  90  0039 03            	dc.b	3
  91                     	switch	.data
  92  0000               L71__On_EPD_read_flash:
  93  0000 0000          	dc.w	0
 124                     ; 87 void EPD_Init( void ) {
 126                     .text:	section	.text,new
 127  0000               _EPD_Init:
 131                     ; 88 	EPD_InitDisplayHardware( );
 133  0000 cd0000        	call	_EPD_InitDisplayHardware
 135                     ; 89 	EPD_NCS_CLR( );
 137  0003 4b10          	push	#16
 138  0005 ae5005        	ldw	x,#20485
 139  0008 cd0000        	call	_GPIO_ResetBits
 141  000b 84            	pop	a
 142                     ; 90 	EPD_RST_CLR();
 144  000c 4b08          	push	#8
 145  000e ae5005        	ldw	x,#20485
 146  0011 cd0000        	call	_GPIO_ResetBits
 148  0014 84            	pop	a
 149                     ; 91 	EPD_DISCHARGE_CLR();
 151  0015 4b10          	push	#16
 152  0017 ae500f        	ldw	x,#20495
 153  001a cd0000        	call	_GPIO_ResetBits
 155  001d 84            	pop	a
 156                     ; 93 }
 159  001e 81            	ret	
 196                     ; 100 void COG_driver_EPDtype_select(uint8_t EPD_type_index) {
 197                     .text:	section	.text,new
 198  0000               _COG_driver_EPDtype_select:
 202                     ; 101 	switch(EPD_type_index) {
 205                     ; 116 		break;
 206  0000 4d            	tnz	a
 207  0001 2707          	jreq	L74
 208  0003 4a            	dec	a
 209  0004 2715          	jreq	L15
 210  0006 4a            	dec	a
 211  0007 2723          	jreq	L35
 213  0009 81            	ret	
 214  000a               L74:
 215                     ; 102 		case EPD_144:
 215                     ; 103 		data_line_even = &COG_Line.line_data_by_size.line_data_for_144.even[0];
 217  000a ae0009        	ldw	x,#L51_COG_Line
 218  000d cf0007        	ldw	L12_data_line_even,x
 219                     ; 104 		data_line_odd  = &COG_Line.line_data_by_size.line_data_for_144.odd[0];
 221  0010 ae0031        	ldw	x,#L51_COG_Line+40
 222  0013 cf0005        	ldw	L32_data_line_odd,x
 223                     ; 105 		data_line_scan = &COG_Line.line_data_by_size.line_data_for_144.scan[0];
 225  0016 ae0019        	ldw	x,#L51_COG_Line+16
 226                     ; 106 		break;
 228  0019 2020          	jp	LC001
 229  001b               L15:
 230                     ; 107 		case EPD_200:
 230                     ; 108 		data_line_even = &COG_Line.line_data_by_size.line_data_for_200.even[0];
 232  001b ae000a        	ldw	x,#L51_COG_Line+1
 233  001e cf0007        	ldw	L12_data_line_even,x
 234                     ; 109 		data_line_odd  = &COG_Line.line_data_by_size.line_data_for_200.odd[0];
 236  0021 ae003b        	ldw	x,#L51_COG_Line+50
 237  0024 cf0005        	ldw	L32_data_line_odd,x
 238                     ; 110 		data_line_scan = &COG_Line.line_data_by_size.line_data_for_200.scan[0];
 240  0027 ae0023        	ldw	x,#L51_COG_Line+26
 241                     ; 111 		break;
 243  002a 200f          	jp	LC001
 244  002c               L35:
 245                     ; 112 		case EPD_270:
 245                     ; 113 		data_line_even = &COG_Line.line_data_by_size.line_data_for_270.even[0];
 247  002c ae000a        	ldw	x,#L51_COG_Line+1
 248  002f cf0007        	ldw	L12_data_line_even,x
 249                     ; 114 		data_line_odd  = &COG_Line.line_data_by_size.line_data_for_270.odd[0];
 251  0032 ae0057        	ldw	x,#L51_COG_Line+78
 252  0035 cf0005        	ldw	L32_data_line_odd,x
 253                     ; 115 		data_line_scan = &COG_Line.line_data_by_size.line_data_for_270.scan[0];
 255  0038 ae002b        	ldw	x,#L51_COG_Line+34
 256  003b               LC001:
 257  003b cf0003        	ldw	L52_data_line_scan,x
 258                     ; 116 		break;
 260                     ; 118 }
 263  003e 81            	ret	
 289                     ; 124 void EPD_PowerOn (void) {
 290                     .text:	section	.text,new
 291  0000               _EPD_PowerOn:
 295                     ; 126 	EPD_RST_CLR();
 297  0000 ad24          	call	LC002
 298                     ; 127 	EPD_NCS_CLR( );
 300  0002 4b10          	push	#16
 301  0004 ae5005        	ldw	x,#20485
 302  0007 cd0000        	call	_GPIO_ResetBits
 304  000a 84            	pop	a
 305                     ; 128 	EPD_SPI_Attach( );
 307  000b cd0000        	call	_EPD_SPI_Attach
 309                     ; 130 	EPD_BORDER_SET();
 311  000e 4b40          	push	#64
 312  0010 ae500f        	ldw	x,#20495
 313  0013 cd0000        	call	_GPIO_SetBits
 315  0016 84            	pop	a
 316                     ; 132 	EPD_NCS_SET(); // /CS=1
 318  0017 4b10          	push	#16
 319  0019 ae5005        	ldw	x,#20485
 320  001c cd0000        	call	_GPIO_SetBits
 322  001f 84            	pop	a
 323                     ; 133 	EPD_RST_SET(); // /RESET=1
 325  0020 ad0e          	call	LC003
 326                     ; 134 	EPD_RST_CLR(); // /RESET=0
 328  0022 ad02          	call	LC002
 329                     ; 135 	EPD_RST_SET(); // /RESET=1
 331                     ; 136 }
 334  0024 200a          	jp	LC003
 335  0026               LC002:
 336  0026 4b08          	push	#8
 337  0028 ae5005        	ldw	x,#20485
 338  002b cd0000        	call	_GPIO_ResetBits
 340  002e 84            	pop	a
 341  002f 81            	ret	
 342  0030               LC003:
 343  0030 4b08          	push	#8
 344  0032 ae5005        	ldw	x,#20485
 345  0035 cd0000        	call	_GPIO_SetBits
 347  0038 84            	pop	a
 348  0039 81            	ret	
 402                     ; 145 uint8_t EPD_InitDriver (uint8_t EPD_type_index) {
 403                     .text:	section	.text,new
 404  0000               _EPD_InitDriver:
 406  0000 88            	push	a
 407  0001 5203          	subw	sp,#3
 408       00000003      OFST:	set	3
 411                     ; 150 	for ( i = 0; i <= LINE_BUFFER_DATA_SIZE; ++i ) {
 413  0003 5f            	clrw	x
 415  0004               L521:
 416                     ; 151 		COG_Line.uint8[i] = 0x00;
 419  0004 724f0009      	clr	(L51_COG_Line,x)
 420                     ; 150 	for ( i = 0; i <= LINE_BUFFER_DATA_SIZE; ++i ) {
 422  0008 5c            	incw	x
 425  0009 a30070        	cpw	x,#112
 426  000c 25f6          	jrult	L521
 427  000e 1f02          	ldw	(OFST-1,sp),x
 429                     ; 154 	COG_driver_EPDtype_select(EPD_type_index);
 431  0010 7b04          	ld	a,(OFST+1,sp)
 432  0012 cd0000        	call	_COG_driver_EPDtype_select
 434                     ; 156 	data = EPD_SPIReadCOGID();
 436  0015 cd0000        	call	_EPD_SPIReadCOGID
 438  0018 6b01          	ld	(OFST-2,sp),a
 440                     ; 157 	if ( (data & 0x0F) != 0x02 ) {
 442  001a a40f          	and	a,#15
 443  001c a102          	cp	a,#2
 444  001e 2704          	jreq	L331
 445                     ; 158 		return ERROR_COG_ID;
 447  0020 a6f1          	ld	a,#241
 449  0022 200b          	jra	L411
 450  0024               L331:
 451                     ; 162 	data = EPD_SPIReadCommand( 0x0F );
 453  0024 a60f          	ld	a,#15
 454  0026 cd0000        	call	_EPD_SPIReadCommand
 456  0029 6b01          	ld	(OFST-2,sp),a
 458                     ; 163 	if ( (data & 0x80) != 0x00 ) {
 460  002b 2a05          	jrpl	L531
 461                     ; 164 		return ERROR_BUSY;
 463  002d a6f0          	ld	a,#240
 465  002f               L411:
 467  002f 5b04          	addw	sp,#4
 468  0031 81            	ret	
 469  0032               L531:
 470                     ; 168 	EPD_SPIWriteCommand (0x0B, 0x02);
 472  0032 ae0b02        	ldw	x,#2818
 473  0035 cd0000        	call	_EPD_SPIWriteCommand
 475                     ; 171 	EPD_SPIWriteData (0x01, (uint8_t *)&COG_parameters[EPD_type_index].channel_select, 8);
 477  0038 ae0008        	ldw	x,#8
 478  003b 89            	pushw	x
 479  003c 7b06          	ld	a,(OFST+3,sp)
 480  003e 97            	ld	xl,a
 481  003f a612          	ld	a,#18
 482  0041 42            	mul	x,a
 483  0042 1c0000        	addw	x,#_COG_parameters
 484  0045 89            	pushw	x
 485  0046 a601          	ld	a,#1
 486  0048 cd0000        	call	_EPD_SPIWriteData
 488  004b 5b04          	addw	sp,#4
 489                     ; 177 	EPD_SPIWriteCommand (0x07, 0xD1);
 491  004d ae07d1        	ldw	x,#2001
 492  0050 cd0000        	call	_EPD_SPIWriteCommand
 494                     ; 180 	EPD_SPIWriteCommand (0x08, 0x02);
 496  0053 ae0802        	ldw	x,#2050
 497  0056 cd0000        	call	_EPD_SPIWriteCommand
 499                     ; 183 	EPD_SPIWriteCommand (0x09, 0xC2);
 501  0059 ae09c2        	ldw	x,#2498
 502  005c cd0000        	call	_EPD_SPIWriteCommand
 504                     ; 186 	EPD_SPIWriteCommand (0x04, 0x03);//COG_parameters[EPD_type_index].voltage_level);
 506  005f ae0403        	ldw	x,#1027
 507  0062 cd0000        	call	_EPD_SPIWriteCommand
 509                     ; 192 	EPD_SPIWriteCommand(0x03, 0x01);
 511  0065 ae0301        	ldw	x,#769
 512  0068 cd0000        	call	_EPD_SPIWriteCommand
 514                     ; 195 	EPD_SPIWriteCommand(0x03, 0x00);
 516  006b ae0300        	ldw	x,#768
 517  006e cd0000        	call	_EPD_SPIWriteCommand
 519                     ; 197 	EPD_Waitms(5);
 521  0071 ae0005        	ldw	x,#5
 522  0074 ad47          	call	LC004
 523                     ; 199 	for ( i ^= i; i < 4; ++i ) {
 525  0076 5f            	clrw	x
 526  0077 1f02          	ldw	(OFST-1,sp),x
 528  0079               L731:
 529                     ; 201 		EPD_SPIWriteCommand (0x05, 0x01);
 531  0079 ae0501        	ldw	x,#1281
 532  007c cd0000        	call	_EPD_SPIWriteCommand
 534                     ; 202 		EPD_Waitms(240);
 536  007f ae00f0        	ldw	x,#240
 537  0082 ad39          	call	LC004
 538                     ; 205 		EPD_SPIWriteCommand (0x05, 0x03);
 540  0084 ae0503        	ldw	x,#1283
 541  0087 cd0000        	call	_EPD_SPIWriteCommand
 543                     ; 206 		EPD_Waitms (40);
 545  008a ae0028        	ldw	x,#40
 546  008d ad2e          	call	LC004
 547                     ; 209 		EPD_SPIWriteCommand(0x05, 0x0F);
 549  008f ae050f        	ldw	x,#1295
 550  0092 cd0000        	call	_EPD_SPIWriteCommand
 552                     ; 210 		EPD_Waitms(40);
 554  0095 ae0028        	ldw	x,#40
 555  0098 ad23          	call	LC004
 556                     ; 212 		data = EPD_SPIReadCommand( 0x0F );
 558  009a a60f          	ld	a,#15
 559  009c cd0000        	call	_EPD_SPIReadCommand
 561  009f 6b01          	ld	(OFST-2,sp),a
 563                     ; 213 		if ( (data & 0x40) == 0x40 ) {
 565  00a1 a440          	and	a,#64
 566  00a3 2709          	jreq	L541
 567                     ; 215 			EPD_SPIWriteCommand(0x02, 0x40);
 569  00a5 ae0240        	ldw	x,#576
 570  00a8 cd0000        	call	_EPD_SPIWriteCommand
 572                     ; 217 			return RES_OK;
 574  00ab 4f            	clr	a
 576  00ac 2081          	jra	L411
 577  00ae               L541:
 578                     ; 199 	for ( i ^= i; i < 4; ++i ) {
 580  00ae 1e02          	ldw	x,(OFST-1,sp)
 581  00b0 5c            	incw	x
 582  00b1 1f02          	ldw	(OFST-1,sp),x
 586  00b3 a30004        	cpw	x,#4
 587  00b6 25c1          	jrult	L731
 588                     ; 221 	return ERROR_CHARGEPUMP;
 590  00b8 a6f4          	ld	a,#244
 592  00ba cc002f        	jra	L411
 593  00bd               LC004:
 594  00bd 89            	pushw	x
 595  00be 5f            	clrw	x
 596  00bf 89            	pushw	x
 597  00c0 cd0000        	call	_EPD_Waitms
 599  00c3 5b04          	addw	sp,#4
 600  00c5 81            	ret	
 603                     	switch	.bss
 604  0000               L151_temp_byte:
 605  0000 00            	ds.b	1
 715                     ; 224 static void stage_handle_invert(uint8_t EPD_type_index,uint8_t *image_prt,uint8_t stage_no) {
 716                     .text:	section	.text,new
 717  0000               L741_stage_handle_invert:
 719  0000 88            	push	a
 720  0001 520c          	subw	sp,#12
 721       0000000c      OFST:	set	12
 724                     ; 229 	backup_image_prt = image_prt;
 726  0003 1e10          	ldw	x,(OFST+4,sp)
 727  0005 1f01          	ldw	(OFST-11,sp),x
 729                     ; 232 		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
 731  0007 5f            	clrw	x
 733  0008 cc01f5        	jra	L722
 734  000b               L322:
 735                     ; 233 			z = (y < STEP_LINE) ? 0 : y - STEP_LINE;
 737  000b 1e05          	ldw	x,(OFST-7,sp)
 738  000d a30005        	cpw	x,#5
 739  0010 2403          	jruge	L021
 740  0012 5f            	clrw	x
 741  0013 2003          	jra	L221
 742  0015               L021:
 743  0015 1d0005        	subw	x,#5
 744  0018               L221:
 745  0018 1f07          	ldw	(OFST-5,sp),x
 747                     ; 234 			block = (y < COG_parameters[EPD_type_index].vertical_size ) ? y + 1 : COG_parameters[EPD_type_index].vertical_size;
 749  001a 7b0d          	ld	a,(OFST+1,sp)
 750  001c cd0208        	call	LC008
 751  001f de000b        	ldw	x,(_COG_parameters+11,x)
 752  0022 1305          	cpw	x,(OFST-7,sp)
 753  0024 2305          	jrule	L421
 754  0026 1e05          	ldw	x,(OFST-7,sp)
 755  0028 5c            	incw	x
 756  0029 2008          	jra	L621
 757  002b               L421:
 758  002b 7b0d          	ld	a,(OFST+1,sp)
 759  002d cd0208        	call	LC008
 760  0030 de000b        	ldw	x,(_COG_parameters+11,x)
 761  0033               L621:
 762  0033 1f03          	ldw	(OFST-9,sp),x
 765  0035 1e07          	ldw	x,(OFST-5,sp)
 766  0037 cc01eb        	jra	L532
 767  003a               L332:
 768                     ; 236 				k = COG_parameters[EPD_type_index].horizontal_size;
 770  003a 7b0d          	ld	a,(OFST+1,sp)
 771  003c cd0208        	call	LC008
 772  003f de0009        	ldw	x,(_COG_parameters+9,x)
 773  0042 1f09          	ldw	(OFST-3,sp),x
 775                     ; 237 				image_prt = backup_image_prt + (k * z);
 777  0044 1607          	ldw	y,(OFST-5,sp)
 778  0046 cd0000        	call	c_imul
 780  0049 72fb01        	addw	x,(OFST-11,sp)
 781  004c 1f10          	ldw	(OFST+4,sp),x
 782                     ; 238 				for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
 784  004e 5f            	clrw	x
 786  004f cc019b        	jra	L542
 787  0052               L142:
 788                     ; 239 					temp_byte =*image_prt++;
 790  0052 1e10          	ldw	x,(OFST+4,sp)
 791  0054 f6            	ld	a,(x)
 792  0055 5c            	incw	x
 793  0056 1f10          	ldw	(OFST+4,sp),x
 794  0058 c70000        	ld	L151_temp_byte,a
 795                     ; 240 					switch(stage_no) {
 797  005b 7b12          	ld	a,(OFST+6,sp)
 799                     ; 263 						break;
 800  005d 270a          	jreq	L351
 801  005f a003          	sub	a,#3
 802  0061 2603cc00fe    	jreq	L551
 803  0066 cc0198        	jra	L352
 804  0069               L351:
 805                     ; 241 						case Stage1: // Compensate, Inverse previous image
 805                     ; 242 							data_line_odd[x]   	 = ((temp_byte & 0x80) ? BLACK0  : WHITE0);
 807  0069 720f000004    	btjf	L151_temp_byte,#7,L031
 808  006e a603          	ld	a,#3
 809  0070 2002          	jra	L231
 810  0072               L031:
 811  0072 a602          	ld	a,#2
 812  0074               L231:
 813  0074 1e0b          	ldw	x,(OFST-1,sp)
 814  0076 72d70005      	ld	([L32_data_line_odd.w],x),a
 815                     ; 243 							data_line_odd[x]    |= ((temp_byte & 0x20) ? BLACK1  : WHITE1);
 817  007a 720b000004    	btjf	L151_temp_byte,#5,L431
 818  007f a60c          	ld	a,#12
 819  0081 2002          	jra	L631
 820  0083               L431:
 821  0083 a608          	ld	a,#8
 822  0085               L631:
 823  0085 72da0005      	or	a,([L32_data_line_odd.w],x)
 824  0089 72d70005      	ld	([L32_data_line_odd.w],x),a
 825                     ; 244 							data_line_odd[x]    |= ((temp_byte & 0x08) ? BLACK2  : WHITE2);
 827  008d 7207000004    	btjf	L151_temp_byte,#3,L041
 828  0092 a630          	ld	a,#48
 829  0094 2002          	jra	L241
 830  0096               L041:
 831  0096 a620          	ld	a,#32
 832  0098               L241:
 833  0098 1e0b          	ldw	x,(OFST-1,sp)
 834  009a 72da0005      	or	a,([L32_data_line_odd.w],x)
 835  009e 72d70005      	ld	([L32_data_line_odd.w],x),a
 836                     ; 245 							data_line_odd[x]    |= ((temp_byte & 0x02) ? BLACK3  : WHITE3);
 838  00a2 7203000004    	btjf	L151_temp_byte,#1,L441
 839  00a7 a6c0          	ld	a,#192
 840  00a9 2002          	jra	L641
 841  00ab               L441:
 842  00ab a680          	ld	a,#128
 843  00ad               L641:
 844  00ad 72da0005      	or	a,([L32_data_line_odd.w],x)
 845  00b1 72d70005      	ld	([L32_data_line_odd.w],x),a
 846                     ; 247 							data_line_even[--k]  = ((temp_byte & 0x01) ? BLACK0  : WHITE0);
 848  00b5 7201000004    	btjf	L151_temp_byte,#0,L051
 849  00ba a603          	ld	a,#3
 850  00bc 2002          	jra	L251
 851  00be               L051:
 852  00be a602          	ld	a,#2
 853  00c0               L251:
 854  00c0 1e09          	ldw	x,(OFST-3,sp)
 855  00c2 5a            	decw	x
 856  00c3 1f09          	ldw	(OFST-3,sp),x
 858  00c5 72d70007      	ld	([L12_data_line_even.w],x),a
 859                     ; 248 							data_line_even[k]   |= ((temp_byte & 0x04) ? BLACK1  : WHITE1);
 861  00c9 7205000004    	btjf	L151_temp_byte,#2,L451
 862  00ce a60c          	ld	a,#12
 863  00d0 2002          	jra	L651
 864  00d2               L451:
 865  00d2 a608          	ld	a,#8
 866  00d4               L651:
 867  00d4 72da0007      	or	a,([L12_data_line_even.w],x)
 868  00d8 72d70007      	ld	([L12_data_line_even.w],x),a
 869                     ; 249 							data_line_even[k]   |= ((temp_byte & 0x10) ? BLACK2  : WHITE2);
 871  00dc 7209000004    	btjf	L151_temp_byte,#4,L061
 872  00e1 a630          	ld	a,#48
 873  00e3 2002          	jra	L261
 874  00e5               L061:
 875  00e5 a620          	ld	a,#32
 876  00e7               L261:
 877  00e7 1e09          	ldw	x,(OFST-3,sp)
 878  00e9 72da0007      	or	a,([L12_data_line_even.w],x)
 879  00ed 72d70007      	ld	([L12_data_line_even.w],x),a
 880                     ; 250 							data_line_even[k] 	|= ((temp_byte & 0x40) ? BLACK3  : WHITE3);
 882  00f1 720d000003    	btjf	L151_temp_byte,#6,L461
 883  00f6 cc018e        	jp	L422
 884  00f9               L461:
 885  00f9 a680          	ld	a,#128
 886                     ; 251 						break;
 888  00fb cc0190        	jp	L622
 889  00fe               L551:
 890                     ; 253 						case Stage4:	
 890                     ; 254 							data_line_odd[x]   	 = ((temp_byte & 0x80) ? WHITE0  : BLACK0); // BLACK3 = 0xC0 = 1100 0000
 892  00fe 720f000004    	btjf	L151_temp_byte,#7,L071
 893  0103 a602          	ld	a,#2
 894  0105 2002          	jra	L271
 895  0107               L071:
 896  0107 a603          	ld	a,#3
 897  0109               L271:
 898  0109 1e0b          	ldw	x,(OFST-1,sp)
 899  010b 72d70005      	ld	([L32_data_line_odd.w],x),a
 900                     ; 255 							data_line_odd[x]    |= ((temp_byte & 0x20) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
 902  010f 720b000004    	btjf	L151_temp_byte,#5,L471
 903  0114 a608          	ld	a,#8
 904  0116 2002          	jra	L671
 905  0118               L471:
 906  0118 a60c          	ld	a,#12
 907  011a               L671:
 908  011a 72da0005      	or	a,([L32_data_line_odd.w],x)
 909  011e 72d70005      	ld	([L32_data_line_odd.w],x),a
 910                     ; 256 							data_line_odd[x]    |= ((temp_byte & 0x08) ? WHITE2  : BLACK2); // WHITE1 = 0x08 = 0000 1000
 912  0122 7207000004    	btjf	L151_temp_byte,#3,L002
 913  0127 a620          	ld	a,#32
 914  0129 2002          	jra	L202
 915  012b               L002:
 916  012b a630          	ld	a,#48
 917  012d               L202:
 918  012d 1e0b          	ldw	x,(OFST-1,sp)
 919  012f 72da0005      	or	a,([L32_data_line_odd.w],x)
 920  0133 72d70005      	ld	([L32_data_line_odd.w],x),a
 921                     ; 257 							data_line_odd[x]    |= ((temp_byte & 0x02) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
 923  0137 7203000004    	btjf	L151_temp_byte,#1,L402
 924  013c a680          	ld	a,#128
 925  013e 2002          	jra	L602
 926  0140               L402:
 927  0140 a6c0          	ld	a,#192
 928  0142               L602:
 929  0142 72da0005      	or	a,([L32_data_line_odd.w],x)
 930  0146 72d70005      	ld	([L32_data_line_odd.w],x),a
 931                     ; 259 							data_line_even[--k]  = ((temp_byte & 0x01) ? WHITE0  : BLACK0); // WHITE3 = 0x80 = 1000 0000
 933  014a 7201000004    	btjf	L151_temp_byte,#0,L012
 934  014f a602          	ld	a,#2
 935  0151 2002          	jra	L212
 936  0153               L012:
 937  0153 a603          	ld	a,#3
 938  0155               L212:
 939  0155 1e09          	ldw	x,(OFST-3,sp)
 940  0157 5a            	decw	x
 941  0158 1f09          	ldw	(OFST-3,sp),x
 943  015a 72d70007      	ld	([L12_data_line_even.w],x),a
 944                     ; 260 							data_line_even[k]   |= ((temp_byte & 0x04) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
 946  015e 7205000004    	btjf	L151_temp_byte,#2,L412
 947  0163 a608          	ld	a,#8
 948  0165 2002          	jra	L612
 949  0167               L412:
 950  0167 a60c          	ld	a,#12
 951  0169               L612:
 952  0169 72da0007      	or	a,([L12_data_line_even.w],x)
 953  016d 72d70007      	ld	([L12_data_line_even.w],x),a
 954                     ; 261 							data_line_even[k]   |= ((temp_byte & 0x10) ? WHITE2  : BLACK2); // BLACK1 = 0x0C = 0000 1100
 956  0171 7209000004    	btjf	L151_temp_byte,#4,L022
 957  0176 a620          	ld	a,#32
 958  0178 2002          	jra	L222
 959  017a               L022:
 960  017a a630          	ld	a,#48
 961  017c               L222:
 962  017c 1e09          	ldw	x,(OFST-3,sp)
 963  017e 72da0007      	or	a,([L12_data_line_even.w],x)
 964  0182 72d70007      	ld	([L12_data_line_even.w],x),a
 965                     ; 262 							data_line_even[k] 	|= ((temp_byte & 0x40) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
 967  0186 720d000003    	btjf	L151_temp_byte,#6,L422
 968  018b cc00f9        	jp	L461
 969  018e               L422:
 970  018e a6c0          	ld	a,#192
 971  0190               L622:
 972  0190 72da0007      	or	a,([L12_data_line_even.w],x)
 973  0194 72d70007      	ld	([L12_data_line_even.w],x),a
 974                     ; 263 						break;
 976  0198               L352:
 977                     ; 238 				for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
 979  0198 1e0b          	ldw	x,(OFST-1,sp)
 980  019a 5c            	incw	x
 981  019b               L542:
 982  019b 1f0b          	ldw	(OFST-1,sp),x
 986  019d 7b0d          	ld	a,(OFST+1,sp)
 987  019f ad67          	call	LC008
 988  01a1 de0009        	ldw	x,(_COG_parameters+9,x)
 989  01a4 130b          	cpw	x,(OFST-1,sp)
 990  01a6 2303cc0052    	jrugt	L142
 991                     ; 270 			if(EPD_type_index == EPD_144) {
 993  01ab 7b0d          	ld	a,(OFST+1,sp)
 994  01ad 2603          	jrne	L552
 995                     ; 271 				COG_Line.line_data_by_size.line_data_for_144.border_byte = 0x00;
 997  01af c70041        	ld	L51_COG_Line+56,a
 998  01b2               L552:
 999                     ; 275 				data_line_scan[(z >> 2)] = SCAN_TABLE[(z % 4)];
1001  01b2 7b08          	ld	a,(OFST-4,sp)
1002  01b4 a403          	and	a,#3
1003  01b6 5f            	clrw	x
1004  01b7 97            	ld	xl,a
1005  01b8 d60036        	ld	a,(_SCAN_TABLE,x)
1006  01bb 1e07          	ldw	x,(OFST-5,sp)
1007  01bd 54            	srlw	x
1008  01be 54            	srlw	x
1009  01bf 72d70003      	ld	([L52_data_line_scan.w],x),a
1010                     ; 278 				EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
1012  01c3 7b0d          	ld	a,(OFST+1,sp)
1013  01c5 ad41          	call	LC008
1014  01c7 d6000d        	ld	a,(_COG_parameters+13,x)
1015  01ca 5f            	clrw	x
1016  01cb 97            	ld	xl,a
1017  01cc 89            	pushw	x
1018  01cd ae0009        	ldw	x,#L51_COG_Line
1019  01d0 89            	pushw	x
1020  01d1 a60a          	ld	a,#10
1021  01d3 cd0000        	call	_EPD_SPIWriteData
1023  01d6 5b04          	addw	sp,#4
1024                     ; 281 				EPD_SPIWriteCommand (0x02, 0x07);
1026  01d8 ae0207        	ldw	x,#519
1027  01db cd0000        	call	_EPD_SPIWriteCommand
1029                     ; 283 				data_line_scan[(z >> 2)] = 0;
1031  01de 1e07          	ldw	x,(OFST-5,sp)
1032  01e0 54            	srlw	x
1033  01e1 54            	srlw	x
1034  01e2 726f0003      	clr	([L52_data_line_scan.w],x)
1035                     ; 284 				z++;
1037  01e6 1e07          	ldw	x,(OFST-5,sp)
1038  01e8 5c            	incw	x
1039  01e9 1f07          	ldw	(OFST-5,sp),x
1041  01eb               L532:
1042                     ; 235 			while (z < block) {
1044  01eb 1303          	cpw	x,(OFST-9,sp)
1045  01ed 2403cc003a    	jrult	L332
1046                     ; 232 		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
1048  01f2 1e05          	ldw	x,(OFST-7,sp)
1049  01f4 5c            	incw	x
1050  01f5               L722:
1051  01f5 1f05          	ldw	(OFST-7,sp),x
1055  01f7 7b0d          	ld	a,(OFST+1,sp)
1056  01f9 ad0d          	call	LC008
1057  01fb de000b        	ldw	x,(_COG_parameters+11,x)
1058  01fe 1305          	cpw	x,(OFST-7,sp)
1059  0200 2303cc000b    	jrugt	L322
1060                     ; 288 }
1063  0205 5b0d          	addw	sp,#13
1064  0207 81            	ret	
1065  0208               LC008:
1066  0208 97            	ld	xl,a
1067  0209 a612          	ld	a,#18
1068  020b 42            	mul	x,a
1069  020c 81            	ret	
1072                     	switch	.bss
1073  0001               L162_temp_byte:
1074  0001 00            	ds.b	1
1184                     ; 290 static void stage_handle_block_type(uint8_t EPD_type_index,uint8_t *image_prt,uint8_t stage_no) {
1185                     .text:	section	.text,new
1186  0000               L752_stage_handle_block_type:
1188  0000 88            	push	a
1189  0001 520c          	subw	sp,#12
1190       0000000c      OFST:	set	12
1193                     ; 295 	backup_image_prt = image_prt;
1195  0003 1e10          	ldw	x,(OFST+4,sp)
1196  0005 1f01          	ldw	(OFST-11,sp),x
1198                     ; 298 		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
1200  0007 5f            	clrw	x
1202  0008 cc026c        	jra	L343
1203  000b               L733:
1204                     ; 299 			z = (y < STEP_LINE) ? 0 : y - STEP_LINE;
1206  000b 1e05          	ldw	x,(OFST-7,sp)
1207  000d a30005        	cpw	x,#5
1208  0010 2403          	jruge	L632
1209  0012 5f            	clrw	x
1210  0013 2003          	jra	L042
1211  0015               L632:
1212  0015 1d0005        	subw	x,#5
1213  0018               L042:
1214  0018 1f07          	ldw	(OFST-5,sp),x
1216                     ; 300 			block = (y < COG_parameters[EPD_type_index].vertical_size ) ? y + 1 : COG_parameters[EPD_type_index].vertical_size;
1218  001a 7b0d          	ld	a,(OFST+1,sp)
1219  001c cd027f        	call	LC013
1220  001f de000b        	ldw	x,(_COG_parameters+11,x)
1221  0022 1305          	cpw	x,(OFST-7,sp)
1222  0024 2305          	jrule	L242
1223  0026 1e05          	ldw	x,(OFST-7,sp)
1224  0028 5c            	incw	x
1225  0029 2008          	jra	L442
1226  002b               L242:
1227  002b 7b0d          	ld	a,(OFST+1,sp)
1228  002d cd027f        	call	LC013
1229  0030 de000b        	ldw	x,(_COG_parameters+11,x)
1230  0033               L442:
1231  0033 1f03          	ldw	(OFST-9,sp),x
1234  0035 1e07          	ldw	x,(OFST-5,sp)
1235  0037 cc0262        	jra	L153
1236  003a               L743:
1237                     ; 302 				k = COG_parameters[EPD_type_index].horizontal_size;
1239  003a 7b0d          	ld	a,(OFST+1,sp)
1240  003c cd027f        	call	LC013
1241  003f de0009        	ldw	x,(_COG_parameters+9,x)
1242  0042 1f09          	ldw	(OFST-3,sp),x
1244                     ; 303 				image_prt = backup_image_prt + (k * z);
1246  0044 1607          	ldw	y,(OFST-5,sp)
1247  0046 cd0000        	call	c_imul
1249  0049 72fb01        	addw	x,(OFST-11,sp)
1250  004c 1f10          	ldw	(OFST+4,sp),x
1251                     ; 304 				for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
1253  004e 5f            	clrw	x
1255  004f cc0212        	jra	L163
1256  0052               L553:
1257                     ; 305 					temp_byte =*image_prt++;
1259  0052 1e10          	ldw	x,(OFST+4,sp)
1260  0054 f6            	ld	a,(x)
1261  0055 5c            	incw	x
1262  0056 1f10          	ldw	(OFST+4,sp),x
1263  0058 c70001        	ld	L162_temp_byte,a
1264                     ; 306 					switch(stage_no) {
1266  005b 7b12          	ld	a,(OFST+6,sp)
1268                     ; 355 						break;
1269  005d 2715          	jreq	L362
1270  005f 4a            	dec	a
1271  0060 2603cc0109    	jreq	L562
1272  0065 4a            	dec	a
1273  0066 2603cc013f    	jreq	L762
1274  006b 4a            	dec	a
1275  006c 2603cc0175    	jreq	L172
1276  0071 cc020f        	jra	L763
1277  0074               L362:
1278                     ; 307 						case Stage1: // Compensate, Inverse previous image
1278                     ; 308 					data_line_odd[--k]   = ((temp_byte & 0x80) ? BLACK0  : WHITE0);
1280  0074 720f000104    	btjf	L162_temp_byte,#7,L642
1281  0079 a603          	ld	a,#3
1282  007b 2002          	jra	L052
1283  007d               L642:
1284  007d a602          	ld	a,#2
1285  007f               L052:
1286  007f 1e09          	ldw	x,(OFST-3,sp)
1287  0081 5a            	decw	x
1288  0082 1f09          	ldw	(OFST-3,sp),x
1290  0084 72d70005      	ld	([L32_data_line_odd.w],x),a
1291                     ; 309 					data_line_odd[k]    |= ((temp_byte & 0x20) ? BLACK1  : WHITE1);
1293  0088 720b000104    	btjf	L162_temp_byte,#5,L252
1294  008d a60c          	ld	a,#12
1295  008f 2002          	jra	L452
1296  0091               L252:
1297  0091 a608          	ld	a,#8
1298  0093               L452:
1299  0093 72da0005      	or	a,([L32_data_line_odd.w],x)
1300  0097 72d70005      	ld	([L32_data_line_odd.w],x),a
1301                     ; 310 					data_line_odd[k]    |= ((temp_byte & 0x08) ? BLACK2  : WHITE2);
1303  009b 7207000104    	btjf	L162_temp_byte,#3,L652
1304  00a0 a630          	ld	a,#48
1305  00a2 2002          	jra	L062
1306  00a4               L652:
1307  00a4 a620          	ld	a,#32
1308  00a6               L062:
1309  00a6 1e09          	ldw	x,(OFST-3,sp)
1310  00a8 72da0005      	or	a,([L32_data_line_odd.w],x)
1311  00ac 72d70005      	ld	([L32_data_line_odd.w],x),a
1312                     ; 311 					data_line_odd[k]    |= ((temp_byte & 0x02) ? BLACK3  : WHITE3);
1314  00b0 7203000104    	btjf	L162_temp_byte,#1,L262
1315  00b5 a6c0          	ld	a,#192
1316  00b7 2002          	jra	L462
1317  00b9               L262:
1318  00b9 a680          	ld	a,#128
1319  00bb               L462:
1320  00bb 72da0005      	or	a,([L32_data_line_odd.w],x)
1321  00bf 72d70005      	ld	([L32_data_line_odd.w],x),a
1322                     ; 313 					data_line_even[x]    = ((temp_byte & 0x01) ? BLACK0  : WHITE0);
1324  00c3 7201000104    	btjf	L162_temp_byte,#0,L662
1325  00c8 a603          	ld	a,#3
1326  00ca 2002          	jra	L072
1327  00cc               L662:
1328  00cc a602          	ld	a,#2
1329  00ce               L072:
1330  00ce 1e0b          	ldw	x,(OFST-1,sp)
1331  00d0 72d70007      	ld	([L12_data_line_even.w],x),a
1332                     ; 314 					data_line_even[x]   |= ((temp_byte & 0x04) ? BLACK1  : WHITE1);
1334  00d4 7205000104    	btjf	L162_temp_byte,#2,L272
1335  00d9 a60c          	ld	a,#12
1336  00db 2002          	jra	L472
1337  00dd               L272:
1338  00dd a608          	ld	a,#8
1339  00df               L472:
1340  00df 72da0007      	or	a,([L12_data_line_even.w],x)
1341  00e3 72d70007      	ld	([L12_data_line_even.w],x),a
1342                     ; 315 					data_line_even[x]   |= ((temp_byte & 0x10) ? BLACK2  : WHITE2);
1344  00e7 7209000104    	btjf	L162_temp_byte,#4,L672
1345  00ec a630          	ld	a,#48
1346  00ee 2002          	jra	L003
1347  00f0               L672:
1348  00f0 a620          	ld	a,#32
1349  00f2               L003:
1350  00f2 1e0b          	ldw	x,(OFST-1,sp)
1351  00f4 72da0007      	or	a,([L12_data_line_even.w],x)
1352  00f8 72d70007      	ld	([L12_data_line_even.w],x),a
1353                     ; 316 					data_line_even[x] 	|= ((temp_byte & 0x40) ? BLACK3  : WHITE3);
1355  00fc 720d000103    	btjf	L162_temp_byte,#6,L203
1356  0101 cc0205        	jp	L243
1357  0104               L203:
1358  0104 a680          	ld	a,#128
1359                     ; 317 						break;
1361  0106 cc0207        	jp	L443
1362  0109               L562:
1363                     ; 318 										case Stage2: // White & Black
1363                     ; 319 					data_line_odd[--k]   = WHITE3;
1365  0109 1e09          	ldw	x,(OFST-3,sp)
1366  010b 5a            	decw	x
1367  010c 1f09          	ldw	(OFST-3,sp),x
1369  010e a680          	ld	a,#128
1370  0110 72d70005      	ld	([L32_data_line_odd.w],x),a
1371                     ; 320 					data_line_odd[k]    |= WHITE2;
1373  0114 aa20          	or	a,#32
1374  0116 72d70005      	ld	([L32_data_line_odd.w],x),a
1375                     ; 321 					data_line_odd[k]    |= WHITE1;
1377  011a aa08          	or	a,#8
1378  011c 72d70005      	ld	([L32_data_line_odd.w],x),a
1379                     ; 322 					data_line_odd[k]    |= WHITE0;
1381  0120 aa02          	or	a,#2
1382  0122 72d70005      	ld	([L32_data_line_odd.w],x),a
1383                     ; 324 					data_line_even[x]    = WHITE3;
1385  0126 a680          	ld	a,#128
1386  0128 1e0b          	ldw	x,(OFST-1,sp)
1387  012a 72d70007      	ld	([L12_data_line_even.w],x),a
1388                     ; 325 					data_line_even[x]   |= WHITE2;
1390  012e aa20          	or	a,#32
1391  0130 72d70007      	ld	([L12_data_line_even.w],x),a
1392                     ; 326 					data_line_even[x]   |= WHITE1;
1394  0134 aa08          	or	a,#8
1395  0136 72d70007      	ld	([L12_data_line_even.w],x),a
1396                     ; 327 					data_line_even[x] 	|= WHITE0;
1398  013a aa02          	or	a,#2
1399                     ; 328 						break;
1401  013c cc020b        	jp	LC009
1402  013f               L762:
1403                     ; 329 					case Stage3: // New image
1403                     ; 330 					data_line_odd[--k]   = BLACK3;
1405  013f 1e09          	ldw	x,(OFST-3,sp)
1406  0141 5a            	decw	x
1407  0142 1f09          	ldw	(OFST-3,sp),x
1409  0144 a6c0          	ld	a,#192
1410  0146 72d70005      	ld	([L32_data_line_odd.w],x),a
1411                     ; 331 					data_line_odd[k]    |= BLACK2;
1413  014a aa30          	or	a,#48
1414  014c 72d70005      	ld	([L32_data_line_odd.w],x),a
1415                     ; 332 					data_line_odd[k]    |= BLACK1;
1417  0150 aa0c          	or	a,#12
1418  0152 72d70005      	ld	([L32_data_line_odd.w],x),a
1419                     ; 333 					data_line_odd[k]    |= BLACK0;
1421  0156 aa03          	or	a,#3
1422  0158 72d70005      	ld	([L32_data_line_odd.w],x),a
1423                     ; 335 					data_line_even[x]    = BLACK3;
1425  015c a6c0          	ld	a,#192
1426  015e 1e0b          	ldw	x,(OFST-1,sp)
1427  0160 72d70007      	ld	([L12_data_line_even.w],x),a
1428                     ; 336 					data_line_even[x]   |= BLACK2;
1430  0164 aa30          	or	a,#48
1431  0166 72d70007      	ld	([L12_data_line_even.w],x),a
1432                     ; 337 					data_line_even[x]   |= BLACK1;
1434  016a aa0c          	or	a,#12
1435  016c 72d70007      	ld	([L12_data_line_even.w],x),a
1436                     ; 338 					data_line_even[x] 	|= BLACK0;
1438  0170 aa03          	or	a,#3
1439                     ; 340 						break;	
1441  0172 cc020b        	jp	LC009
1442  0175               L172:
1443                     ; 342 					case Stage4: 
1443                     ; 343 						data_line_odd[--k]   = ((temp_byte & 0x80) ? WHITE0  : BLACK0); // BLACK3 = 0xC0 = 1100 0000
1445  0175 720f000104    	btjf	L162_temp_byte,#7,L603
1446  017a a602          	ld	a,#2
1447  017c 2002          	jra	L013
1448  017e               L603:
1449  017e a603          	ld	a,#3
1450  0180               L013:
1451  0180 1e09          	ldw	x,(OFST-3,sp)
1452  0182 5a            	decw	x
1453  0183 1f09          	ldw	(OFST-3,sp),x
1455  0185 72d70005      	ld	([L32_data_line_odd.w],x),a
1456                     ; 344 						data_line_odd[k]    |= ((temp_byte & 0x20) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
1458  0189 720b000104    	btjf	L162_temp_byte,#5,L213
1459  018e a608          	ld	a,#8
1460  0190 2002          	jra	L413
1461  0192               L213:
1462  0192 a60c          	ld	a,#12
1463  0194               L413:
1464  0194 72da0005      	or	a,([L32_data_line_odd.w],x)
1465  0198 72d70005      	ld	([L32_data_line_odd.w],x),a
1466                     ; 345 						data_line_odd[k]    |= ((temp_byte & 0x08) ? WHITE2  : BLACK2); // WHITE1 = 0x08 = 0000 1000
1468  019c 7207000104    	btjf	L162_temp_byte,#3,L613
1469  01a1 a620          	ld	a,#32
1470  01a3 2002          	jra	L023
1471  01a5               L613:
1472  01a5 a630          	ld	a,#48
1473  01a7               L023:
1474  01a7 1e09          	ldw	x,(OFST-3,sp)
1475  01a9 72da0005      	or	a,([L32_data_line_odd.w],x)
1476  01ad 72d70005      	ld	([L32_data_line_odd.w],x),a
1477                     ; 346 						data_line_odd[k]    |= ((temp_byte & 0x02) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
1479  01b1 7203000104    	btjf	L162_temp_byte,#1,L223
1480  01b6 a680          	ld	a,#128
1481  01b8 2002          	jra	L423
1482  01ba               L223:
1483  01ba a6c0          	ld	a,#192
1484  01bc               L423:
1485  01bc 72da0005      	or	a,([L32_data_line_odd.w],x)
1486  01c0 72d70005      	ld	([L32_data_line_odd.w],x),a
1487                     ; 350 						data_line_even[x]    = ((temp_byte & 0x01) ? WHITE0  : BLACK0); // WHITE3 = 0x80 = 1000 0000
1489  01c4 7201000104    	btjf	L162_temp_byte,#0,L623
1490  01c9 a602          	ld	a,#2
1491  01cb 2002          	jra	L033
1492  01cd               L623:
1493  01cd a603          	ld	a,#3
1494  01cf               L033:
1495  01cf 1e0b          	ldw	x,(OFST-1,sp)
1496  01d1 72d70007      	ld	([L12_data_line_even.w],x),a
1497                     ; 351 						data_line_even[x]   |= ((temp_byte & 0x04) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
1499  01d5 7205000104    	btjf	L162_temp_byte,#2,L233
1500  01da a608          	ld	a,#8
1501  01dc 2002          	jra	L433
1502  01de               L233:
1503  01de a60c          	ld	a,#12
1504  01e0               L433:
1505  01e0 72da0007      	or	a,([L12_data_line_even.w],x)
1506  01e4 72d70007      	ld	([L12_data_line_even.w],x),a
1507                     ; 352 						data_line_even[x]   |= ((temp_byte & 0x10) ? WHITE2  : BLACK2); // BLACK1 = 0x0C = 0000 1100
1509  01e8 7209000104    	btjf	L162_temp_byte,#4,L633
1510  01ed a620          	ld	a,#32
1511  01ef 2002          	jra	L043
1512  01f1               L633:
1513  01f1 a630          	ld	a,#48
1514  01f3               L043:
1515  01f3 1e0b          	ldw	x,(OFST-1,sp)
1516  01f5 72da0007      	or	a,([L12_data_line_even.w],x)
1517  01f9 72d70007      	ld	([L12_data_line_even.w],x),a
1518                     ; 353 						data_line_even[x] 	|= ((temp_byte & 0x40) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
1520  01fd 720d000103    	btjf	L162_temp_byte,#6,L243
1521  0202 cc0104        	jp	L203
1522  0205               L243:
1523  0205 a6c0          	ld	a,#192
1524  0207               L443:
1525  0207 72da0007      	or	a,([L12_data_line_even.w],x)
1526  020b               LC009:
1527  020b 72d70007      	ld	([L12_data_line_even.w],x),a
1528                     ; 355 						break;
1530  020f               L763:
1531                     ; 304 				for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
1533  020f 1e0b          	ldw	x,(OFST-1,sp)
1534  0211 5c            	incw	x
1535  0212               L163:
1536  0212 1f0b          	ldw	(OFST-1,sp),x
1540  0214 7b0d          	ld	a,(OFST+1,sp)
1541  0216 ad67          	call	LC013
1542  0218 de0009        	ldw	x,(_COG_parameters+9,x)
1543  021b 130b          	cpw	x,(OFST-1,sp)
1544  021d 2303cc0052    	jrugt	L553
1545                     ; 362 			if(EPD_type_index == EPD_144) {
1547  0222 7b0d          	ld	a,(OFST+1,sp)
1548  0224 2603          	jrne	L173
1549                     ; 363 				COG_Line.line_data_by_size.line_data_for_144.border_byte = 0x00;
1551  0226 c70041        	ld	L51_COG_Line+56,a
1552  0229               L173:
1553                     ; 367 				data_line_scan[(z >> 2)] = SCAN_TABLE[(z % 4)];
1555  0229 7b08          	ld	a,(OFST-4,sp)
1556  022b a403          	and	a,#3
1557  022d 5f            	clrw	x
1558  022e 97            	ld	xl,a
1559  022f d60036        	ld	a,(_SCAN_TABLE,x)
1560  0232 1e07          	ldw	x,(OFST-5,sp)
1561  0234 54            	srlw	x
1562  0235 54            	srlw	x
1563  0236 72d70003      	ld	([L52_data_line_scan.w],x),a
1564                     ; 370 				EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
1566  023a 7b0d          	ld	a,(OFST+1,sp)
1567  023c ad41          	call	LC013
1568  023e d6000d        	ld	a,(_COG_parameters+13,x)
1569  0241 5f            	clrw	x
1570  0242 97            	ld	xl,a
1571  0243 89            	pushw	x
1572  0244 ae0009        	ldw	x,#L51_COG_Line
1573  0247 89            	pushw	x
1574  0248 a60a          	ld	a,#10
1575  024a cd0000        	call	_EPD_SPIWriteData
1577  024d 5b04          	addw	sp,#4
1578                     ; 373 				EPD_SPIWriteCommand (0x02, 0x07);
1580  024f ae0207        	ldw	x,#519
1581  0252 cd0000        	call	_EPD_SPIWriteCommand
1583                     ; 375 				data_line_scan[(z >> 2)] = 0;
1585  0255 1e07          	ldw	x,(OFST-5,sp)
1586  0257 54            	srlw	x
1587  0258 54            	srlw	x
1588  0259 726f0003      	clr	([L52_data_line_scan.w],x)
1589                     ; 376 				z++;
1591  025d 1e07          	ldw	x,(OFST-5,sp)
1592  025f 5c            	incw	x
1593  0260 1f07          	ldw	(OFST-5,sp),x
1595  0262               L153:
1596                     ; 301 			while (z < block) {
1598  0262 1303          	cpw	x,(OFST-9,sp)
1599  0264 2403cc003a    	jrult	L743
1600                     ; 298 		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
1602  0269 1e05          	ldw	x,(OFST-7,sp)
1603  026b 5c            	incw	x
1604  026c               L343:
1605  026c 1f05          	ldw	(OFST-7,sp),x
1609  026e 7b0d          	ld	a,(OFST+1,sp)
1610  0270 ad0d          	call	LC013
1611  0272 de000b        	ldw	x,(_COG_parameters+11,x)
1612  0275 1305          	cpw	x,(OFST-7,sp)
1613  0277 2303cc000b    	jrugt	L733
1614                     ; 380 }
1617  027c 5b0d          	addw	sp,#13
1618  027e 81            	ret	
1619  027f               LC013:
1620  027f 97            	ld	xl,a
1621  0280 a612          	ld	a,#18
1622  0282 42            	mul	x,a
1623  0283 81            	ret	
1626                     	switch	.bss
1627  0002               L373_temp_byte:
1628  0002 00            	ds.b	1
1706                     ; 382 void EPD_ScanLine(uint8_t EPD_type_index, uint8_t *image_prt, uint8_t y) {
1707                     .text:	section	.text,new
1708  0000               _EPD_ScanLine:
1710  0000 88            	push	a
1711  0001 5204          	subw	sp,#4
1712       00000004      OFST:	set	4
1715                     ; 387 	k = COG_parameters[EPD_type_index].horizontal_size;
1717  0003 97            	ld	xl,a
1718  0004 a612          	ld	a,#18
1719  0006 42            	mul	x,a
1720  0007 de0009        	ldw	x,(_COG_parameters+9,x)
1721  000a 1f01          	ldw	(OFST-3,sp),x
1723                     ; 388 	for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
1725  000c 5f            	clrw	x
1727  000d cc00b5        	jra	L334
1728  0010               L724:
1729                     ; 389 		temp_byte =*image_prt++;
1731  0010 1e08          	ldw	x,(OFST+4,sp)
1732  0012 f6            	ld	a,(x)
1733  0013 5c            	incw	x
1734  0014 1f08          	ldw	(OFST+4,sp),x
1735  0016 c70002        	ld	L373_temp_byte,a
1736                     ; 403 		data_line_odd[--k]   = ((temp_byte & 0x80) ? WHITE0  : BLACK0); // BLACK3 = 0xC0 = 1100 0000
1738  0019 720f000204    	btjf	L373_temp_byte,#7,L453
1739  001e a602          	ld	a,#2
1740  0020 2002          	jra	L653
1741  0022               L453:
1742  0022 a603          	ld	a,#3
1743  0024               L653:
1744  0024 1e01          	ldw	x,(OFST-3,sp)
1745  0026 5a            	decw	x
1746  0027 1f01          	ldw	(OFST-3,sp),x
1748  0029 72d70005      	ld	([L32_data_line_odd.w],x),a
1749                     ; 404 		data_line_odd[k]    |= ((temp_byte & 0x20) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
1751  002d 720b000204    	btjf	L373_temp_byte,#5,L063
1752  0032 a608          	ld	a,#8
1753  0034 2002          	jra	L263
1754  0036               L063:
1755  0036 a60c          	ld	a,#12
1756  0038               L263:
1757  0038 72da0005      	or	a,([L32_data_line_odd.w],x)
1758  003c 72d70005      	ld	([L32_data_line_odd.w],x),a
1759                     ; 405 		data_line_odd[k]    |= ((temp_byte & 0x08) ? WHITE2  : BLACK2); // WHITE1 = 0x08 = 0000 1000
1761  0040 7207000204    	btjf	L373_temp_byte,#3,L463
1762  0045 a620          	ld	a,#32
1763  0047 2002          	jra	L663
1764  0049               L463:
1765  0049 a630          	ld	a,#48
1766  004b               L663:
1767  004b 1e01          	ldw	x,(OFST-3,sp)
1768  004d 72da0005      	or	a,([L32_data_line_odd.w],x)
1769  0051 72d70005      	ld	([L32_data_line_odd.w],x),a
1770                     ; 406 		data_line_odd[k]    |= ((temp_byte & 0x02) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
1772  0055 7203000204    	btjf	L373_temp_byte,#1,L073
1773  005a a680          	ld	a,#128
1774  005c 2002          	jra	L273
1775  005e               L073:
1776  005e a6c0          	ld	a,#192
1777  0060               L273:
1778  0060 72da0005      	or	a,([L32_data_line_odd.w],x)
1779  0064 72d70005      	ld	([L32_data_line_odd.w],x),a
1780                     ; 410 		data_line_even[x]    = ((temp_byte & 0x01) ? WHITE0  : BLACK0); // WHITE3 = 0x80 = 1000 0000
1782  0068 7201000204    	btjf	L373_temp_byte,#0,L473
1783  006d a602          	ld	a,#2
1784  006f 2002          	jra	L673
1785  0071               L473:
1786  0071 a603          	ld	a,#3
1787  0073               L673:
1788  0073 1e03          	ldw	x,(OFST-1,sp)
1789  0075 72d70007      	ld	([L12_data_line_even.w],x),a
1790                     ; 411 		data_line_even[x]   |= ((temp_byte & 0x04) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
1792  0079 7205000204    	btjf	L373_temp_byte,#2,L004
1793  007e a608          	ld	a,#8
1794  0080 2002          	jra	L204
1795  0082               L004:
1796  0082 a60c          	ld	a,#12
1797  0084               L204:
1798  0084 72da0007      	or	a,([L12_data_line_even.w],x)
1799  0088 72d70007      	ld	([L12_data_line_even.w],x),a
1800                     ; 412 		data_line_even[x]   |= ((temp_byte & 0x10) ? WHITE2  : BLACK2); // BLACK1 = 0x0C = 0000 1100
1802  008c 7209000204    	btjf	L373_temp_byte,#4,L404
1803  0091 a620          	ld	a,#32
1804  0093 2002          	jra	L604
1805  0095               L404:
1806  0095 a630          	ld	a,#48
1807  0097               L604:
1808  0097 1e03          	ldw	x,(OFST-1,sp)
1809  0099 72da0007      	or	a,([L12_data_line_even.w],x)
1810  009d 72d70007      	ld	([L12_data_line_even.w],x),a
1811                     ; 413 		data_line_even[x] 	|= ((temp_byte & 0x40) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
1813  00a1 720d000204    	btjf	L373_temp_byte,#6,L014
1814  00a6 a680          	ld	a,#128
1815  00a8 2002          	jra	L214
1816  00aa               L014:
1817  00aa a6c0          	ld	a,#192
1818  00ac               L214:
1819  00ac 72da0007      	or	a,([L12_data_line_even.w],x)
1820  00b0 72d70007      	ld	([L12_data_line_even.w],x),a
1821                     ; 388 	for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
1823  00b4 5c            	incw	x
1824  00b5               L334:
1825  00b5 1f03          	ldw	(OFST-1,sp),x
1829  00b7 7b05          	ld	a,(OFST+1,sp)
1830  00b9 97            	ld	xl,a
1831  00ba a612          	ld	a,#18
1832  00bc 42            	mul	x,a
1833  00bd de0009        	ldw	x,(_COG_parameters+9,x)
1834  00c0 1303          	cpw	x,(OFST-1,sp)
1835  00c2 2303cc0010    	jrugt	L724
1836                     ; 420 	data_line_scan[(y >> 2)] = SCAN_TABLE[(y % 4)];
1838  00c7 7b0a          	ld	a,(OFST+6,sp)
1839  00c9 44            	srl	a
1840  00ca 44            	srl	a
1841  00cb 5f            	clrw	x
1842  00cc 97            	ld	xl,a
1843  00cd 7b0a          	ld	a,(OFST+6,sp)
1844  00cf a403          	and	a,#3
1845  00d1 905f          	clrw	y
1846  00d3 9097          	ld	yl,a
1847  00d5 90d60036      	ld	a,(_SCAN_TABLE,y)
1848  00d9 72d70003      	ld	([L52_data_line_scan.w],x),a
1849                     ; 423 	EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
1851  00dd 7b05          	ld	a,(OFST+1,sp)
1852  00df 97            	ld	xl,a
1853  00e0 a612          	ld	a,#18
1854  00e2 42            	mul	x,a
1855  00e3 d6000d        	ld	a,(_COG_parameters+13,x)
1856  00e6 5f            	clrw	x
1857  00e7 97            	ld	xl,a
1858  00e8 89            	pushw	x
1859  00e9 ae0009        	ldw	x,#L51_COG_Line
1860  00ec 89            	pushw	x
1861  00ed a60a          	ld	a,#10
1862  00ef cd0000        	call	_EPD_SPIWriteData
1864  00f2 5b04          	addw	sp,#4
1865                     ; 426 	EPD_SPIWriteCommand (0x02, 0x07);
1867  00f4 ae0207        	ldw	x,#519
1868  00f7 cd0000        	call	_EPD_SPIWriteCommand
1870                     ; 428 	data_line_scan[(y >> 2)] = 0;
1872  00fa 7b0a          	ld	a,(OFST+6,sp)
1873  00fc 44            	srl	a
1874  00fd 44            	srl	a
1875  00fe 5f            	clrw	x
1876  00ff 97            	ld	xl,a
1877  0100 726f0003      	clr	([L52_data_line_scan.w],x)
1878                     ; 429 }
1881  0104 5b05          	addw	sp,#5
1882  0106 81            	ret	
1928                     ; 439 void EPD_display_from_array_prt (uint8_t EPD_type_index, uint8_t *previous_image_ptr,
1928                     ; 440 uint8_t *new_image_ptr) {
1929                     .text:	section	.text,new
1930  0000               _EPD_display_from_array_prt:
1932  0000 88            	push	a
1933       00000000      OFST:	set	0
1936                     ; 442 	black_frame(EPD_type_index);
1938  0001 cd0000        	call	_black_frame
1940                     ; 443 	white_frame(EPD_type_index);
1942  0004 7b01          	ld	a,(OFST+1,sp)
1943  0006 cd0000        	call	_white_frame
1945                     ; 444 	white_frame(EPD_type_index);
1947  0009 7b01          	ld	a,(OFST+1,sp)
1948  000b cd0000        	call	_white_frame
1950                     ; 445 	stage_handle_invert(EPD_type_index,new_image_ptr,Stage4);
1952  000e 4b03          	push	#3
1953  0010 1e07          	ldw	x,(OFST+7,sp)
1954  0012 89            	pushw	x
1955  0013 7b04          	ld	a,(OFST+4,sp)
1956  0015 cd0000        	call	L741_stage_handle_invert
1958                     ; 446 }
1961  0018 5b04          	addw	sp,#4
1962  001a 81            	ret	
2004                     ; 456 void EPD_CleanScreen(uint8_t EPD_type_index) {
2005                     .text:	section	.text,new
2006  0000               _EPD_CleanScreen:
2008  0000 88            	push	a
2009  0001 88            	push	a
2010       00000001      OFST:	set	1
2013                     ; 468 	for (i = 0; i < 4; ++i) {
2015  0002 0f01          	clr	(OFST+0,sp)
2017  0004               L574:
2018                     ; 469 		white_frame(EPD_type_index);
2020  0004 7b02          	ld	a,(OFST+1,sp)
2021  0006 cd0000        	call	_white_frame
2023                     ; 470 		black_frame(EPD_type_index);
2025  0009 7b02          	ld	a,(OFST+1,sp)
2026  000b cd0000        	call	_black_frame
2028                     ; 471 		black_frame(EPD_type_index);
2030  000e 7b02          	ld	a,(OFST+1,sp)
2031  0010 cd0000        	call	_black_frame
2033                     ; 468 	for (i = 0; i < 4; ++i) {
2035  0013 0c01          	inc	(OFST+0,sp)
2039  0015 7b01          	ld	a,(OFST+0,sp)
2040  0017 a104          	cp	a,#4
2041  0019 25e9          	jrult	L574
2042                     ; 473 	black_frame(EPD_type_index);
2044  001b 7b02          	ld	a,(OFST+1,sp)
2045  001d cd0000        	call	_black_frame
2047                     ; 474 	white_frame(EPD_type_index);
2049  0020 7b02          	ld	a,(OFST+1,sp)
2050  0022 cd0000        	call	_white_frame
2052                     ; 475 	nothing_frame(EPD_type_index);
2054  0025 7b02          	ld	a,(OFST+1,sp)
2055  0027 cd0000        	call	L72_nothing_frame
2057                     ; 476 }
2060  002a 85            	popw	x
2061  002b 81            	ret	
2108                     ; 484 void white_frame (uint8_t EPD_type_index) {
2109                     .text:	section	.text,new
2110  0000               _white_frame:
2112  0000 88            	push	a
2113  0001 89            	pushw	x
2114       00000002      OFST:	set	2
2117                     ; 486 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2119  0002 5f            	clrw	x
2121  0003 200d          	jra	L525
2122  0005               L125:
2123                     ; 487 		data_line_even[i]=ALL_WHITE;
2125  0005 1e01          	ldw	x,(OFST-1,sp)
2126  0007 a6aa          	ld	a,#170
2127  0009 72d70007      	ld	([L12_data_line_even.w],x),a
2128                     ; 488 		data_line_odd[i]=ALL_WHITE;
2130  000d 72d70005      	ld	([L32_data_line_odd.w],x),a
2131                     ; 486 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2133  0011 5c            	incw	x
2134  0012               L525:
2135  0012 1f01          	ldw	(OFST-1,sp),x
2139  0014 7b03          	ld	a,(OFST+1,sp)
2140  0016 97            	ld	xl,a
2141  0017 a612          	ld	a,#18
2142  0019 42            	mul	x,a
2143  001a de0009        	ldw	x,(_COG_parameters+9,x)
2144  001d 1301          	cpw	x,(OFST-1,sp)
2145  001f 22e4          	jrugt	L125
2146                     ; 490 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2148  0021 5f            	clrw	x
2150  0022 2039          	jra	L535
2151  0024               L135:
2152                     ; 495 		data_line_scan[(i>>2)]=SCAN_TABLE[(i%4)];
2154  0024 7b02          	ld	a,(OFST+0,sp)
2155  0026 a403          	and	a,#3
2156  0028 5f            	clrw	x
2157  0029 97            	ld	xl,a
2158  002a d60036        	ld	a,(_SCAN_TABLE,x)
2159  002d 1e01          	ldw	x,(OFST-1,sp)
2160  002f 54            	srlw	x
2161  0030 54            	srlw	x
2162  0031 72d70003      	ld	([L52_data_line_scan.w],x),a
2163                     ; 498 		EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
2165  0035 7b03          	ld	a,(OFST+1,sp)
2166  0037 97            	ld	xl,a
2167  0038 a612          	ld	a,#18
2168  003a 42            	mul	x,a
2169  003b d6000d        	ld	a,(_COG_parameters+13,x)
2170  003e 5f            	clrw	x
2171  003f 97            	ld	xl,a
2172  0040 89            	pushw	x
2173  0041 ae0009        	ldw	x,#L51_COG_Line
2174  0044 89            	pushw	x
2175  0045 a60a          	ld	a,#10
2176  0047 cd0000        	call	_EPD_SPIWriteData
2178  004a 5b04          	addw	sp,#4
2179                     ; 501 		EPD_SPIWriteCommand (0x02, 0x07);
2181  004c ae0207        	ldw	x,#519
2182  004f cd0000        	call	_EPD_SPIWriteCommand
2184                     ; 503 		data_line_scan[(i>>2)]=0;
2186  0052 1e01          	ldw	x,(OFST-1,sp)
2187  0054 54            	srlw	x
2188  0055 54            	srlw	x
2189  0056 726f0003      	clr	([L52_data_line_scan.w],x)
2190                     ; 490 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2192  005a 1e01          	ldw	x,(OFST-1,sp)
2193  005c 5c            	incw	x
2194  005d               L535:
2195  005d 1f01          	ldw	(OFST-1,sp),x
2199  005f 7b03          	ld	a,(OFST+1,sp)
2200  0061 97            	ld	xl,a
2201  0062 a612          	ld	a,#18
2202  0064 42            	mul	x,a
2203  0065 de000b        	ldw	x,(_COG_parameters+11,x)
2204  0068 1301          	cpw	x,(OFST-1,sp)
2205  006a 22b8          	jrugt	L135
2206                     ; 505 }
2209  006c 5b03          	addw	sp,#3
2210  006e 81            	ret	
2257                     ; 507 void black_frame (uint8_t EPD_type_index) {
2258                     .text:	section	.text,new
2259  0000               _black_frame:
2261  0000 88            	push	a
2262  0001 89            	pushw	x
2263       00000002      OFST:	set	2
2266                     ; 509 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2268  0002 5f            	clrw	x
2270  0003 200d          	jra	L365
2271  0005               L755:
2272                     ; 510 		data_line_even[i]=ALL_BLACK;
2274  0005 1e01          	ldw	x,(OFST-1,sp)
2275  0007 a6ff          	ld	a,#255
2276  0009 72d70007      	ld	([L12_data_line_even.w],x),a
2277                     ; 511 		data_line_odd[i]=ALL_BLACK;
2279  000d 72d70005      	ld	([L32_data_line_odd.w],x),a
2280                     ; 509 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2282  0011 5c            	incw	x
2283  0012               L365:
2284  0012 1f01          	ldw	(OFST-1,sp),x
2288  0014 7b03          	ld	a,(OFST+1,sp)
2289  0016 97            	ld	xl,a
2290  0017 a612          	ld	a,#18
2291  0019 42            	mul	x,a
2292  001a de0009        	ldw	x,(_COG_parameters+9,x)
2293  001d 1301          	cpw	x,(OFST-1,sp)
2294  001f 22e4          	jrugt	L755
2295                     ; 513 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2297  0021 5f            	clrw	x
2299  0022 2039          	jra	L375
2300  0024               L765:
2301                     ; 518 		data_line_scan[(i>>2)]=SCAN_TABLE[(i%4)];
2303  0024 7b02          	ld	a,(OFST+0,sp)
2304  0026 a403          	and	a,#3
2305  0028 5f            	clrw	x
2306  0029 97            	ld	xl,a
2307  002a d60036        	ld	a,(_SCAN_TABLE,x)
2308  002d 1e01          	ldw	x,(OFST-1,sp)
2309  002f 54            	srlw	x
2310  0030 54            	srlw	x
2311  0031 72d70003      	ld	([L52_data_line_scan.w],x),a
2312                     ; 521 		EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
2314  0035 7b03          	ld	a,(OFST+1,sp)
2315  0037 97            	ld	xl,a
2316  0038 a612          	ld	a,#18
2317  003a 42            	mul	x,a
2318  003b d6000d        	ld	a,(_COG_parameters+13,x)
2319  003e 5f            	clrw	x
2320  003f 97            	ld	xl,a
2321  0040 89            	pushw	x
2322  0041 ae0009        	ldw	x,#L51_COG_Line
2323  0044 89            	pushw	x
2324  0045 a60a          	ld	a,#10
2325  0047 cd0000        	call	_EPD_SPIWriteData
2327  004a 5b04          	addw	sp,#4
2328                     ; 524 		EPD_SPIWriteCommand (0x02, 0x07);
2330  004c ae0207        	ldw	x,#519
2331  004f cd0000        	call	_EPD_SPIWriteCommand
2333                     ; 526 		data_line_scan[(i>>2)]=0;
2335  0052 1e01          	ldw	x,(OFST-1,sp)
2336  0054 54            	srlw	x
2337  0055 54            	srlw	x
2338  0056 726f0003      	clr	([L52_data_line_scan.w],x)
2339                     ; 513 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2341  005a 1e01          	ldw	x,(OFST-1,sp)
2342  005c 5c            	incw	x
2343  005d               L375:
2344  005d 1f01          	ldw	(OFST-1,sp),x
2348  005f 7b03          	ld	a,(OFST+1,sp)
2349  0061 97            	ld	xl,a
2350  0062 a612          	ld	a,#18
2351  0064 42            	mul	x,a
2352  0065 de000b        	ldw	x,(_COG_parameters+11,x)
2353  0068 1301          	cpw	x,(OFST-1,sp)
2354  006a 22b8          	jrugt	L765
2355                     ; 528 }
2358  006c 5b03          	addw	sp,#3
2359  006e 81            	ret	
2406                     ; 537 static void nothing_frame (uint8_t EPD_type_index) {
2407                     .text:	section	.text,new
2408  0000               L72_nothing_frame:
2410  0000 88            	push	a
2411  0001 89            	pushw	x
2412       00000002      OFST:	set	2
2415                     ; 539 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2417  0002 5f            	clrw	x
2419  0003 200d          	jra	L126
2420  0005               L516:
2421                     ; 540 		data_line_even[i]=NOTHING;
2423  0005 1e01          	ldw	x,(OFST-1,sp)
2424  0007 a655          	ld	a,#85
2425  0009 72d70007      	ld	([L12_data_line_even.w],x),a
2426                     ; 541 		data_line_odd[i]=NOTHING;
2428  000d 72d70005      	ld	([L32_data_line_odd.w],x),a
2429                     ; 539 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2431  0011 5c            	incw	x
2432  0012               L126:
2433  0012 1f01          	ldw	(OFST-1,sp),x
2437  0014 7b03          	ld	a,(OFST+1,sp)
2438  0016 97            	ld	xl,a
2439  0017 a612          	ld	a,#18
2440  0019 42            	mul	x,a
2441  001a de0009        	ldw	x,(_COG_parameters+9,x)
2442  001d 1301          	cpw	x,(OFST-1,sp)
2443  001f 22e4          	jrugt	L516
2444                     ; 543 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2446  0021 5f            	clrw	x
2448  0022 2039          	jra	L136
2449  0024               L526:
2450                     ; 549 		data_line_scan[(i>>2)]=SCAN_TABLE[(i%4)];
2452  0024 7b02          	ld	a,(OFST+0,sp)
2453  0026 a403          	and	a,#3
2454  0028 5f            	clrw	x
2455  0029 97            	ld	xl,a
2456  002a d60036        	ld	a,(_SCAN_TABLE,x)
2457  002d 1e01          	ldw	x,(OFST-1,sp)
2458  002f 54            	srlw	x
2459  0030 54            	srlw	x
2460  0031 72d70003      	ld	([L52_data_line_scan.w],x),a
2461                     ; 552 		EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
2463  0035 7b03          	ld	a,(OFST+1,sp)
2464  0037 97            	ld	xl,a
2465  0038 a612          	ld	a,#18
2466  003a 42            	mul	x,a
2467  003b d6000d        	ld	a,(_COG_parameters+13,x)
2468  003e 5f            	clrw	x
2469  003f 97            	ld	xl,a
2470  0040 89            	pushw	x
2471  0041 ae0009        	ldw	x,#L51_COG_Line
2472  0044 89            	pushw	x
2473  0045 a60a          	ld	a,#10
2474  0047 cd0000        	call	_EPD_SPIWriteData
2476  004a 5b04          	addw	sp,#4
2477                     ; 555 		EPD_SPIWriteCommand (0x02, 0x07);
2479  004c ae0207        	ldw	x,#519
2480  004f cd0000        	call	_EPD_SPIWriteCommand
2482                     ; 557 		data_line_scan[(i>>2)]=0;
2484  0052 1e01          	ldw	x,(OFST-1,sp)
2485  0054 54            	srlw	x
2486  0055 54            	srlw	x
2487  0056 726f0003      	clr	([L52_data_line_scan.w],x)
2488                     ; 543 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2490  005a 1e01          	ldw	x,(OFST-1,sp)
2491  005c 5c            	incw	x
2492  005d               L136:
2493  005d 1f01          	ldw	(OFST-1,sp),x
2497  005f 7b03          	ld	a,(OFST+1,sp)
2498  0061 97            	ld	xl,a
2499  0062 a612          	ld	a,#18
2500  0064 42            	mul	x,a
2501  0065 de000b        	ldw	x,(_COG_parameters+11,x)
2502  0068 1301          	cpw	x,(OFST-1,sp)
2503  006a 22b8          	jrugt	L526
2504                     ; 559 }
2507  006c 5b03          	addw	sp,#3
2508  006e 81            	ret	
2563                     ; 561 void nothing_frame_line_by_line (uint8_t EPD_type_index, uint16_t y) {
2564                     .text:	section	.text,new
2565  0000               _nothing_frame_line_by_line:
2567  0000 88            	push	a
2568  0001 89            	pushw	x
2569       00000002      OFST:	set	2
2572                     ; 564 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2574  0002 5f            	clrw	x
2576  0003 200d          	jra	L166
2577  0005               L556:
2578                     ; 565 		data_line_even[i] = NOTHING;
2580  0005 1e01          	ldw	x,(OFST-1,sp)
2581  0007 a655          	ld	a,#85
2582  0009 72d70007      	ld	([L12_data_line_even.w],x),a
2583                     ; 566 		data_line_odd[i] = NOTHING;
2585  000d 72d70005      	ld	([L32_data_line_odd.w],x),a
2586                     ; 564 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2588  0011 5c            	incw	x
2589  0012               L166:
2590  0012 1f01          	ldw	(OFST-1,sp),x
2594  0014 7b03          	ld	a,(OFST+1,sp)
2595  0016 97            	ld	xl,a
2596  0017 a612          	ld	a,#18
2597  0019 42            	mul	x,a
2598  001a de0009        	ldw	x,(_COG_parameters+9,x)
2599  001d 1301          	cpw	x,(OFST-1,sp)
2600  001f 22e4          	jrugt	L556
2601                     ; 570 	data_line_scan[(y >> 2)] = SCAN_TABLE[(y % 4)];
2603  0021 7b07          	ld	a,(OFST+5,sp)
2604  0023 a403          	and	a,#3
2605  0025 5f            	clrw	x
2606  0026 97            	ld	xl,a
2607  0027 d60036        	ld	a,(_SCAN_TABLE,x)
2608  002a 1e06          	ldw	x,(OFST+4,sp)
2609  002c 54            	srlw	x
2610  002d 54            	srlw	x
2611  002e 72d70003      	ld	([L52_data_line_scan.w],x),a
2612                     ; 573 	EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
2614  0032 7b03          	ld	a,(OFST+1,sp)
2615  0034 97            	ld	xl,a
2616  0035 a612          	ld	a,#18
2617  0037 42            	mul	x,a
2618  0038 d6000d        	ld	a,(_COG_parameters+13,x)
2619  003b 5f            	clrw	x
2620  003c 97            	ld	xl,a
2621  003d 89            	pushw	x
2622  003e ae0009        	ldw	x,#L51_COG_Line
2623  0041 89            	pushw	x
2624  0042 a60a          	ld	a,#10
2625  0044 cd0000        	call	_EPD_SPIWriteData
2627  0047 5b04          	addw	sp,#4
2628                     ; 576 	EPD_SPIWriteCommand (0x02, 0x07);
2630  0049 ae0207        	ldw	x,#519
2631  004c cd0000        	call	_EPD_SPIWriteCommand
2633                     ; 578 	data_line_scan[(y >> 2)] = 0;
2635  004f 1e06          	ldw	x,(OFST+4,sp)
2636  0051 54            	srlw	x
2637  0052 54            	srlw	x
2638  0053 726f0003      	clr	([L52_data_line_scan.w],x)
2639                     ; 579 }
2642  0057 5b03          	addw	sp,#3
2643  0059 81            	ret	
2686                     ; 588 static void dummy_line(uint8_t EPD_type_index) {
2687                     .text:	section	.text,new
2688  0000               L566_dummy_line:
2690  0000 88            	push	a
2691  0001 88            	push	a
2692       00000001      OFST:	set	1
2695                     ; 590 	for (i = 0; i < (COG_parameters[EPD_type_index].vertical_size/8); i++) {
2697  0002 0f01          	clr	(OFST+0,sp)
2700  0004 202a          	jra	L717
2701  0006               L317:
2702                     ; 591 		switch(EPD_type_index) {
2704  0006 7b02          	ld	a,(OFST+1,sp)
2706                     ; 600 				break;
2707  0008 2708          	jreq	L766
2708  000a 4a            	dec	a
2709  000b 270f          	jreq	L176
2710  000d 4a            	dec	a
2711  000e 2716          	jreq	L376
2712  0010 201c          	jra	L527
2713  0012               L766:
2714                     ; 592 			case EPD_144:
2714                     ; 593 				COG_Line.line_data_by_size.line_data_for_144.scan[i]=0x00;
2716  0012 7b01          	ld	a,(OFST+0,sp)
2717  0014 5f            	clrw	x
2718  0015 97            	ld	xl,a
2719  0016 724f0019      	clr	(L51_COG_Line+16,x)
2720                     ; 594 				break;
2722  001a 2012          	jra	L527
2723  001c               L176:
2724                     ; 595 			case EPD_200:
2724                     ; 596 				COG_Line.line_data_by_size.line_data_for_200.scan[i]=0x00;
2726  001c 7b01          	ld	a,(OFST+0,sp)
2727  001e 5f            	clrw	x
2728  001f 97            	ld	xl,a
2729  0020 724f0023      	clr	(L51_COG_Line+26,x)
2730                     ; 597 				break;
2732  0024 2008          	jra	L527
2733  0026               L376:
2734                     ; 598 			case EPD_270:
2734                     ; 599 				COG_Line.line_data_by_size.line_data_for_270.scan[i]=0x00;
2736  0026 7b01          	ld	a,(OFST+0,sp)
2737  0028 5f            	clrw	x
2738  0029 97            	ld	xl,a
2739  002a 724f002b      	clr	(L51_COG_Line+34,x)
2740                     ; 600 				break;
2742  002e               L527:
2743                     ; 590 	for (i = 0; i < (COG_parameters[EPD_type_index].vertical_size/8); i++) {
2745  002e 0c01          	inc	(OFST+0,sp)
2747  0030               L717:
2750  0030 7b02          	ld	a,(OFST+1,sp)
2751  0032 97            	ld	xl,a
2752  0033 a612          	ld	a,#18
2753  0035 42            	mul	x,a
2754  0036 de000b        	ldw	x,(_COG_parameters+11,x)
2755  0039 54            	srlw	x
2756  003a 54            	srlw	x
2757  003b 54            	srlw	x
2758  003c 7b01          	ld	a,(OFST+0,sp)
2759  003e 905f          	clrw	y
2760  0040 9097          	ld	yl,a
2761  0042 90bf00        	ldw	c_y,y
2762  0045 b300          	cpw	x,c_y
2763  0047 22bd          	jrugt	L317
2764                     ; 608 	EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
2766  0049 7b02          	ld	a,(OFST+1,sp)
2767  004b 97            	ld	xl,a
2768  004c a612          	ld	a,#18
2769  004e 42            	mul	x,a
2770  004f d6000d        	ld	a,(_COG_parameters+13,x)
2771  0052 5f            	clrw	x
2772  0053 97            	ld	xl,a
2773  0054 89            	pushw	x
2774  0055 ae0009        	ldw	x,#L51_COG_Line
2775  0058 89            	pushw	x
2776  0059 a60a          	ld	a,#10
2777  005b cd0000        	call	_EPD_SPIWriteData
2779  005e 5b04          	addw	sp,#4
2780                     ; 611 	EPD_SPIWriteCommand (0x02, 0x07);
2782  0060 ae0207        	ldw	x,#519
2783  0063 cd0000        	call	_EPD_SPIWriteCommand
2785                     ; 612 }
2788  0066 85            	popw	x
2789  0067 81            	ret	
2843                     ; 620 uint8_t EPD_PowerOff ( uint8_t EPD_type_index ) {
2844                     .text:	section	.text,new
2845  0000               _EPD_PowerOff:
2847  0000 88            	push	a
2848       00000001      OFST:	set	1
2851                     ; 622 	nothing_frame (EPD_type_index);
2853  0001 cd0000        	call	L72_nothing_frame
2855                     ; 624 	EPD_Waitms (25);
2857  0004 ae0019        	ldw	x,#25
2858  0007 cd00e0        	call	LC014
2859                     ; 625 	EPD_BORDER_CLR();
2861  000a cd00e9        	call	LC015
2862                     ; 626 	EPD_PANEL_OFF();
2864  000d 4b20          	push	#32
2865  000f ae500f        	ldw	x,#20495
2866  0012 cd0000        	call	_GPIO_ResetBits
2868  0015 ae00c8        	ldw	x,#200
2869  0018 84            	pop	a
2870                     ; 628 	EPD_Waitms (200);
2872  0019 cd00e0        	call	LC014
2873                     ; 629 	EPD_BORDER_SET();
2875  001c 4b40          	push	#64
2876  001e ae500f        	ldw	x,#20495
2877  0021 cd0000        	call	_GPIO_SetBits
2879  0024 84            	pop	a
2880                     ; 630 	EPD_PANEL_ON();
2882  0025 4b20          	push	#32
2883  0027 ae500f        	ldw	x,#20495
2884  002a cd0000        	call	_GPIO_SetBits
2886  002d 84            	pop	a
2887                     ; 633 	data = EPD_SPIReadCommand( 0x0F );
2889  002e a60f          	ld	a,#15
2890  0030 cd0000        	call	_EPD_SPIReadCommand
2892  0033 6b01          	ld	(OFST+0,sp),a
2894                     ; 634 	if ( (data & 0x40) == 0x00 ) {
2896  0035 a540          	bcp	a,#64
2897  0037 2605          	jrne	L747
2898                     ; 635 		return ERROR_BUSY;
2900  0039 a6f0          	ld	a,#240
2903  003b 5b01          	addw	sp,#1
2904  003d 81            	ret	
2905  003e               L747:
2906                     ; 639 	EPD_SPIWriteCommand (0x03, 0x01);
2908  003e ae0301        	ldw	x,#769
2909  0041 cd0000        	call	_EPD_SPIWriteCommand
2911                     ; 642 	EPD_SPIWriteCommand (0x02, 0x05);
2913  0044 ae0205        	ldw	x,#517
2914  0047 cd0000        	call	_EPD_SPIWriteCommand
2916                     ; 645 	EPD_SPIWriteCommand (0x05, 0x0E);
2918  004a ae050e        	ldw	x,#1294
2919  004d cd0000        	call	_EPD_SPIWriteCommand
2921                     ; 648 	EPD_SPIWriteCommand (0x05, 0x02);
2923  0050 ae0502        	ldw	x,#1282
2924  0053 cd0000        	call	_EPD_SPIWriteCommand
2926                     ; 651 	EPD_SPIWriteCommand (0x05, 0x00);
2928  0056 ae0500        	ldw	x,#1280
2929  0059 cd0000        	call	_EPD_SPIWriteCommand
2931                     ; 654 	EPD_SPIWriteCommand (0x07, 0x0D);
2933  005c ae070d        	ldw	x,#1805
2934  005f cd0000        	call	_EPD_SPIWriteCommand
2936                     ; 657 	EPD_SPIWriteCommand (0x04, 0x83);
2938  0062 ae0483        	ldw	x,#1155
2939  0065 cd0000        	call	_EPD_SPIWriteCommand
2941                     ; 659 	EPD_Waitms (120);
2943  0068 ae0078        	ldw	x,#120
2944  006b ad73          	call	LC014
2945                     ; 662 	EPD_SPIWriteCommand (0x04, 0x00);
2947  006d ae0400        	ldw	x,#1024
2948  0070 cd0000        	call	_EPD_SPIWriteCommand
2950                     ; 666 	EPD_PWR_OFF();
2952  0073 4b01          	push	#1
2953  0075 ae500a        	ldw	x,#20490
2954  0078 cd0000        	call	_GPIO_ResetBits
2956  007b 84            	pop	a
2957                     ; 667 	EPD_RST_CLR();
2959  007c 4b08          	push	#8
2960  007e ae5005        	ldw	x,#20485
2961  0081 cd0000        	call	_GPIO_ResetBits
2963  0084 84            	pop	a
2964                     ; 669 	EPD_BORDER_CLR();
2966  0085 ad62          	call	LC015
2967                     ; 670 	EPD_PANEL_OFF();
2969  0087 4b20          	push	#32
2970  0089 ae500f        	ldw	x,#20495
2971  008c cd0000        	call	_GPIO_ResetBits
2973  008f 84            	pop	a
2974                     ; 671 	EPD_SPI_DMADeInitialize();
2976  0090 cd0000        	call	_EPD_SPI_DMADeInitialize
2978                     ; 672 	EPD_SPI_Detach();
2980  0093 cd0000        	call	_EPD_SPI_Detach
2982                     ; 673 	EPD_NCS_CLR();	
2984  0096 4b10          	push	#16
2985  0098 ae5005        	ldw	x,#20485
2986  009b cd0000        	call	_GPIO_ResetBits
2988  009e 84            	pop	a
2989                     ; 674 	EPD_SI_CLR();
2991  009f 4b40          	push	#64
2992  00a1 ae5005        	ldw	x,#20485
2993  00a4 cd0000        	call	_GPIO_ResetBits
2995  00a7 84            	pop	a
2996                     ; 675 	EPD_SCK_CLR();
2998  00a8 4b20          	push	#32
2999  00aa ae5005        	ldw	x,#20485
3000  00ad cd0000        	call	_GPIO_ResetBits
3002  00b0 ae000a        	ldw	x,#10
3003  00b3 84            	pop	a
3004                     ; 679 	EPD_Waitms (10);
3006  00b4 ad2a          	call	LC014
3007                     ; 681 	for ( y ^= y; y < 10; ++y ) {
3009  00b6 0f01          	clr	(OFST+0,sp)
3011  00b8               L157:
3012                     ; 682 		EPD_DISCHARGE_SET();
3014  00b8 4b10          	push	#16
3015  00ba ae500f        	ldw	x,#20495
3016  00bd cd0000        	call	_GPIO_SetBits
3018  00c0 ae000a        	ldw	x,#10
3019  00c3 84            	pop	a
3020                     ; 683 		EPD_Waitms (10);
3022  00c4 ad1a          	call	LC014
3023                     ; 684 		EPD_DISCHARGE_CLR();
3025  00c6 4b10          	push	#16
3026  00c8 ae500f        	ldw	x,#20495
3027  00cb cd0000        	call	_GPIO_ResetBits
3029  00ce ae000a        	ldw	x,#10
3030  00d1 84            	pop	a
3031                     ; 685 		EPD_Waitms (10);
3033  00d2 ad0c          	call	LC014
3034                     ; 681 	for ( y ^= y; y < 10; ++y ) {
3036  00d4 0c01          	inc	(OFST+0,sp)
3040  00d6 7b01          	ld	a,(OFST+0,sp)
3041  00d8 a10a          	cp	a,#10
3042  00da 25dc          	jrult	L157
3043                     ; 688 	return RES_OK;
3045  00dc 4f            	clr	a
3048  00dd 5b01          	addw	sp,#1
3049  00df 81            	ret	
3050  00e0               LC014:
3051  00e0 89            	pushw	x
3052  00e1 5f            	clrw	x
3053  00e2 89            	pushw	x
3054  00e3 cd0000        	call	_EPD_Waitms
3056  00e6 5b04          	addw	sp,#4
3057  00e8 81            	ret	
3058  00e9               LC015:
3059  00e9 4b40          	push	#64
3060  00eb ae500f        	ldw	x,#20495
3061  00ee cd0000        	call	_GPIO_ResetBits
3063  00f1 84            	pop	a
3064  00f2 81            	ret	
3410                     	switch	.bss
3411  0003               L52_data_line_scan:
3412  0003 0000          	ds.b	2
3413  0005               L32_data_line_odd:
3414  0005 0000          	ds.b	2
3415  0007               L12_data_line_even:
3416  0007 0000          	ds.b	2
3417  0009               L51_COG_Line:
3418  0009 000000000000  	ds.b	111
3419                     	xdef	_nothing_frame_line_by_line
3420                     	xdef	_black_frame
3421                     	xdef	_white_frame
3422                     	xdef	_EPD_ScanLine
3423                     	xdef	_EPD_CleanScreen
3424                     	xdef	_COG_driver_EPDtype_select
3425                     	xdef	_EPD_PowerOff
3426                     	xdef	_EPD_display_from_array_prt
3427                     	xdef	_EPD_InitDriver
3428                     	xdef	_EPD_PowerOn
3429                     	xdef	_EPD_Init
3430                     	xdef	_SCAN_TABLE
3431                     	xdef	_COG_parameters
3432                     	xref	_EPD_SPI_Detach
3433                     	xref	_EPD_SPI_Attach
3434                     	xref	_EPD_SPI_DMADeInitialize
3435                     	xref	_EPD_SPIReadCOGID
3436                     	xref	_EPD_SPIReadCommand
3437                     	xref	_EPD_Waitms
3438                     	xref	_EPD_SPIWriteCommand
3439                     	xref	_EPD_SPIWriteData
3440                     	xref	_EPD_InitDisplayHardware
3441                     	xref	_GPIO_ResetBits
3442                     	xref	_GPIO_SetBits
3443                     	xref.b	c_x
3444                     	xref.b	c_y
3464                     	xref	c_imul
3465                     	end
