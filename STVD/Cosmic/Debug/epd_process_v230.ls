   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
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
 414  0004               L521:
 415                     ; 151 		COG_Line.uint8[i] = 0x00;
 417  0004 724f0009      	clr	(L51_COG_Line,x)
 418                     ; 150 	for ( i = 0; i <= LINE_BUFFER_DATA_SIZE; ++i ) {
 420  0008 5c            	incw	x
 423  0009 a30070        	cpw	x,#112
 424  000c 25f6          	jrult	L521
 425  000e 1f02          	ldw	(OFST-1,sp),x
 426                     ; 154 	COG_driver_EPDtype_select(EPD_type_index);
 428  0010 7b04          	ld	a,(OFST+1,sp)
 429  0012 cd0000        	call	_COG_driver_EPDtype_select
 431                     ; 156 	data = EPD_SPIReadCOGID();
 433  0015 cd0000        	call	_EPD_SPIReadCOGID
 435  0018 6b01          	ld	(OFST-2,sp),a
 436                     ; 157 	if ( (data & 0x0F) != 0x02 ) {
 438  001a a40f          	and	a,#15
 439  001c a102          	cp	a,#2
 440  001e 2704          	jreq	L331
 441                     ; 158 		return ERROR_COG_ID;
 443  0020 a6f1          	ld	a,#241
 445  0022 200b          	jra	L411
 446  0024               L331:
 447                     ; 162 	data = EPD_SPIReadCommand( 0x0F );
 449  0024 a60f          	ld	a,#15
 450  0026 cd0000        	call	_EPD_SPIReadCommand
 452  0029 6b01          	ld	(OFST-2,sp),a
 453                     ; 163 	if ( (data & 0x80) != 0x00 ) {
 455  002b 2a05          	jrpl	L531
 456                     ; 164 		return ERROR_BUSY;
 458  002d a6f0          	ld	a,#240
 460  002f               L411:
 462  002f 5b04          	addw	sp,#4
 463  0031 81            	ret	
 464  0032               L531:
 465                     ; 168 	EPD_SPIWriteCommand (0x0B, 0x02);
 467  0032 ae0002        	ldw	x,#2
 468  0035 a60b          	ld	a,#11
 469  0037 95            	ld	xh,a
 470  0038 cd0000        	call	_EPD_SPIWriteCommand
 472                     ; 171 	EPD_SPIWriteData (0x01, (uint8_t *)&COG_parameters[EPD_type_index].channel_select, 8);
 474  003b ae0008        	ldw	x,#8
 475  003e 89            	pushw	x
 476  003f 7b06          	ld	a,(OFST+3,sp)
 477  0041 97            	ld	xl,a
 478  0042 a612          	ld	a,#18
 479  0044 42            	mul	x,a
 480  0045 1c0000        	addw	x,#_COG_parameters
 481  0048 89            	pushw	x
 482  0049 a601          	ld	a,#1
 483  004b cd0000        	call	_EPD_SPIWriteData
 485  004e 5b04          	addw	sp,#4
 486                     ; 177 	EPD_SPIWriteCommand (0x07, 0xD1);
 488  0050 ae00d1        	ldw	x,#209
 489  0053 a607          	ld	a,#7
 490  0055 95            	ld	xh,a
 491  0056 cd0000        	call	_EPD_SPIWriteCommand
 493                     ; 180 	EPD_SPIWriteCommand (0x08, 0x02);
 495  0059 ae0002        	ldw	x,#2
 496  005c a608          	ld	a,#8
 497  005e 95            	ld	xh,a
 498  005f cd0000        	call	_EPD_SPIWriteCommand
 500                     ; 183 	EPD_SPIWriteCommand (0x09, 0xC2);
 502  0062 ae00c2        	ldw	x,#194
 503  0065 a609          	ld	a,#9
 504  0067 95            	ld	xh,a
 505  0068 cd0000        	call	_EPD_SPIWriteCommand
 507                     ; 186 	EPD_SPIWriteCommand (0x04, 0x03);//COG_parameters[EPD_type_index].voltage_level);
 509  006b ae0003        	ldw	x,#3
 510  006e a604          	ld	a,#4
 511  0070 95            	ld	xh,a
 512  0071 cd0000        	call	_EPD_SPIWriteCommand
 514                     ; 192 	EPD_SPIWriteCommand(0x03, 0x01);
 516  0074 ae0001        	ldw	x,#1
 517  0077 a603          	ld	a,#3
 518  0079 95            	ld	xh,a
 519  007a cd0000        	call	_EPD_SPIWriteCommand
 521                     ; 195 	EPD_SPIWriteCommand(0x03, 0x00);
 523  007d 5f            	clrw	x
 524  007e a603          	ld	a,#3
 525  0080 95            	ld	xh,a
 526  0081 cd0000        	call	_EPD_SPIWriteCommand
 528                     ; 197 	EPD_Waitms(5);
 530  0084 ae0005        	ldw	x,#5
 531  0087 ad48          	call	LC004
 532                     ; 199 	for ( i ^= i; i < 4; ++i ) {
 534  0089 5f            	clrw	x
 535  008a 1f02          	ldw	(OFST-1,sp),x
 536  008c               L731:
 537                     ; 201 		EPD_SPIWriteCommand (0x05, 0x01);
 539  008c ae0001        	ldw	x,#1
 540  008f ad49          	call	LC005
 542                     ; 202 		EPD_Waitms(240);
 544  0091 ae00f0        	ldw	x,#240
 545  0094 ad3b          	call	LC004
 546                     ; 205 		EPD_SPIWriteCommand (0x05, 0x03);
 548  0096 ae0003        	ldw	x,#3
 549  0099 ad3f          	call	LC005
 551                     ; 206 		EPD_Waitms (40);
 553  009b ae0028        	ldw	x,#40
 554  009e ad31          	call	LC004
 555                     ; 209 		EPD_SPIWriteCommand(0x05, 0x0F);
 557  00a0 ae000f        	ldw	x,#15
 558  00a3 ad35          	call	LC005
 560                     ; 210 		EPD_Waitms(40);
 562  00a5 ae0028        	ldw	x,#40
 563  00a8 ad27          	call	LC004
 564                     ; 212 		data = EPD_SPIReadCommand( 0x0F );
 566  00aa a60f          	ld	a,#15
 567  00ac cd0000        	call	_EPD_SPIReadCommand
 569  00af 6b01          	ld	(OFST-2,sp),a
 570                     ; 213 		if ( (data & 0x40) == 0x40 ) {
 572  00b1 a440          	and	a,#64
 573  00b3 270d          	jreq	L541
 574                     ; 215 			EPD_SPIWriteCommand(0x02, 0x40);
 576  00b5 ae0040        	ldw	x,#64
 577  00b8 a602          	ld	a,#2
 578  00ba 95            	ld	xh,a
 579  00bb cd0000        	call	_EPD_SPIWriteCommand
 581                     ; 217 			return RES_OK;
 583  00be 4f            	clr	a
 585  00bf cc002f        	jra	L411
 586  00c2               L541:
 587                     ; 199 	for ( i ^= i; i < 4; ++i ) {
 589  00c2 1e02          	ldw	x,(OFST-1,sp)
 590  00c4 5c            	incw	x
 591  00c5 1f02          	ldw	(OFST-1,sp),x
 594  00c7 a30004        	cpw	x,#4
 595  00ca 25c0          	jrult	L731
 596                     ; 221 	return ERROR_CHARGEPUMP;
 598  00cc a6f4          	ld	a,#244
 600  00ce cc002f        	jra	L411
 601  00d1               LC004:
 602  00d1 89            	pushw	x
 603  00d2 5f            	clrw	x
 604  00d3 89            	pushw	x
 605  00d4 cd0000        	call	_EPD_Waitms
 607  00d7 5b04          	addw	sp,#4
 608  00d9 81            	ret	
 609  00da               LC005:
 610  00da a605          	ld	a,#5
 611  00dc 95            	ld	xh,a
 612  00dd cc0000        	jp	_EPD_SPIWriteCommand
 615                     	switch	.bss
 616  0000               L151_temp_byte:
 617  0000 00            	ds.b	1
 727                     ; 224 static void stage_handle_invert(uint8_t EPD_type_index,uint8_t *image_prt,uint8_t stage_no) {
 728                     .text:	section	.text,new
 729  0000               L741_stage_handle_invert:
 731  0000 88            	push	a
 732  0001 520c          	subw	sp,#12
 733       0000000c      OFST:	set	12
 736                     ; 229 	backup_image_prt = image_prt;
 738  0003 1e10          	ldw	x,(OFST+4,sp)
 739  0005 1f01          	ldw	(OFST-11,sp),x
 740                     ; 232 		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
 742  0007 5f            	clrw	x
 744  0008 cc01f8        	jra	L722
 745  000b               L322:
 746                     ; 233 			z = (y < STEP_LINE) ? 0 : y - STEP_LINE;
 748  000b 1e05          	ldw	x,(OFST-7,sp)
 749  000d a30005        	cpw	x,#5
 750  0010 2403          	jruge	L021
 751  0012 5f            	clrw	x
 752  0013 2003          	jra	L221
 753  0015               L021:
 754  0015 1d0005        	subw	x,#5
 755  0018               L221:
 756  0018 1f07          	ldw	(OFST-5,sp),x
 757                     ; 234 			block = (y < COG_parameters[EPD_type_index].vertical_size ) ? y + 1 : COG_parameters[EPD_type_index].vertical_size;
 759  001a 7b0d          	ld	a,(OFST+1,sp)
 760  001c cd020b        	call	LC009
 761  001f de000b        	ldw	x,(_COG_parameters+11,x)
 762  0022 1305          	cpw	x,(OFST-7,sp)
 763  0024 2305          	jrule	L421
 764  0026 1e05          	ldw	x,(OFST-7,sp)
 765  0028 5c            	incw	x
 766  0029 2008          	jra	L621
 767  002b               L421:
 768  002b 7b0d          	ld	a,(OFST+1,sp)
 769  002d cd020b        	call	LC009
 770  0030 de000b        	ldw	x,(_COG_parameters+11,x)
 771  0033               L621:
 772  0033 1f03          	ldw	(OFST-9,sp),x
 774  0035 1e07          	ldw	x,(OFST-5,sp)
 775  0037 cc01ee        	jra	L532
 776  003a               L332:
 777                     ; 236 				k = COG_parameters[EPD_type_index].horizontal_size;
 779  003a 7b0d          	ld	a,(OFST+1,sp)
 780  003c cd020b        	call	LC009
 781  003f de0009        	ldw	x,(_COG_parameters+9,x)
 782  0042 1f09          	ldw	(OFST-3,sp),x
 783                     ; 237 				image_prt = backup_image_prt + (k * z);
 785  0044 1607          	ldw	y,(OFST-5,sp)
 786  0046 cd0000        	call	c_imul
 788  0049 72fb01        	addw	x,(OFST-11,sp)
 789  004c 1f10          	ldw	(OFST+4,sp),x
 790                     ; 238 				for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
 792  004e 5f            	clrw	x
 794  004f cc019b        	jra	L542
 795  0052               L142:
 796                     ; 239 					temp_byte =*image_prt++;
 798  0052 1e10          	ldw	x,(OFST+4,sp)
 799  0054 f6            	ld	a,(x)
 800  0055 5c            	incw	x
 801  0056 1f10          	ldw	(OFST+4,sp),x
 802  0058 c70000        	ld	L151_temp_byte,a
 803                     ; 240 					switch(stage_no) {
 805  005b 7b12          	ld	a,(OFST+6,sp)
 807                     ; 263 						break;
 808  005d 270a          	jreq	L351
 809  005f a003          	sub	a,#3
 810  0061 2603cc00fe    	jreq	L551
 811  0066 cc0198        	jra	L352
 812  0069               L351:
 813                     ; 241 						case Stage1: // Compensate, Inverse previous image
 813                     ; 242 							data_line_odd[x]   	 = ((temp_byte & 0x80) ? BLACK0  : WHITE0);
 815  0069 720f000004    	btjf	L151_temp_byte,#7,L031
 816  006e a603          	ld	a,#3
 817  0070 2002          	jra	L231
 818  0072               L031:
 819  0072 a602          	ld	a,#2
 820  0074               L231:
 821  0074 1e0b          	ldw	x,(OFST-1,sp)
 822  0076 72d70005      	ld	([L32_data_line_odd.w],x),a
 823                     ; 243 							data_line_odd[x]    |= ((temp_byte & 0x20) ? BLACK1  : WHITE1);
 825  007a 720b000004    	btjf	L151_temp_byte,#5,L431
 826  007f a60c          	ld	a,#12
 827  0081 2002          	jra	L631
 828  0083               L431:
 829  0083 a608          	ld	a,#8
 830  0085               L631:
 831  0085 72da0005      	or	a,([L32_data_line_odd.w],x)
 832  0089 72d70005      	ld	([L32_data_line_odd.w],x),a
 833                     ; 244 							data_line_odd[x]    |= ((temp_byte & 0x08) ? BLACK2  : WHITE2);
 835  008d 7207000004    	btjf	L151_temp_byte,#3,L041
 836  0092 a630          	ld	a,#48
 837  0094 2002          	jra	L241
 838  0096               L041:
 839  0096 a620          	ld	a,#32
 840  0098               L241:
 841  0098 1e0b          	ldw	x,(OFST-1,sp)
 842  009a 72da0005      	or	a,([L32_data_line_odd.w],x)
 843  009e 72d70005      	ld	([L32_data_line_odd.w],x),a
 844                     ; 245 							data_line_odd[x]    |= ((temp_byte & 0x02) ? BLACK3  : WHITE3);
 846  00a2 7203000004    	btjf	L151_temp_byte,#1,L441
 847  00a7 a6c0          	ld	a,#192
 848  00a9 2002          	jra	L641
 849  00ab               L441:
 850  00ab a680          	ld	a,#128
 851  00ad               L641:
 852  00ad 72da0005      	or	a,([L32_data_line_odd.w],x)
 853  00b1 72d70005      	ld	([L32_data_line_odd.w],x),a
 854                     ; 247 							data_line_even[--k]  = ((temp_byte & 0x01) ? BLACK0  : WHITE0);
 856  00b5 7201000004    	btjf	L151_temp_byte,#0,L051
 857  00ba a603          	ld	a,#3
 858  00bc 2002          	jra	L251
 859  00be               L051:
 860  00be a602          	ld	a,#2
 861  00c0               L251:
 862  00c0 1e09          	ldw	x,(OFST-3,sp)
 863  00c2 5a            	decw	x
 864  00c3 1f09          	ldw	(OFST-3,sp),x
 865  00c5 72d70007      	ld	([L12_data_line_even.w],x),a
 866                     ; 248 							data_line_even[k]   |= ((temp_byte & 0x04) ? BLACK1  : WHITE1);
 868  00c9 7205000004    	btjf	L151_temp_byte,#2,L451
 869  00ce a60c          	ld	a,#12
 870  00d0 2002          	jra	L651
 871  00d2               L451:
 872  00d2 a608          	ld	a,#8
 873  00d4               L651:
 874  00d4 72da0007      	or	a,([L12_data_line_even.w],x)
 875  00d8 72d70007      	ld	([L12_data_line_even.w],x),a
 876                     ; 249 							data_line_even[k]   |= ((temp_byte & 0x10) ? BLACK2  : WHITE2);
 878  00dc 7209000004    	btjf	L151_temp_byte,#4,L061
 879  00e1 a630          	ld	a,#48
 880  00e3 2002          	jra	L261
 881  00e5               L061:
 882  00e5 a620          	ld	a,#32
 883  00e7               L261:
 884  00e7 1e09          	ldw	x,(OFST-3,sp)
 885  00e9 72da0007      	or	a,([L12_data_line_even.w],x)
 886  00ed 72d70007      	ld	([L12_data_line_even.w],x),a
 887                     ; 250 							data_line_even[k] 	|= ((temp_byte & 0x40) ? BLACK3  : WHITE3);
 889  00f1 720d000003    	btjf	L151_temp_byte,#6,L461
 890  00f6 cc018e        	jp	L422
 891  00f9               L461:
 892  00f9 a680          	ld	a,#128
 893                     ; 251 						break;
 895  00fb cc0190        	jp	L622
 896  00fe               L551:
 897                     ; 253 						case Stage4:	
 897                     ; 254 							data_line_odd[x]   	 = ((temp_byte & 0x80) ? WHITE0  : BLACK0); // BLACK3 = 0xC0 = 1100 0000
 899  00fe 720f000004    	btjf	L151_temp_byte,#7,L071
 900  0103 a602          	ld	a,#2
 901  0105 2002          	jra	L271
 902  0107               L071:
 903  0107 a603          	ld	a,#3
 904  0109               L271:
 905  0109 1e0b          	ldw	x,(OFST-1,sp)
 906  010b 72d70005      	ld	([L32_data_line_odd.w],x),a
 907                     ; 255 							data_line_odd[x]    |= ((temp_byte & 0x20) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
 909  010f 720b000004    	btjf	L151_temp_byte,#5,L471
 910  0114 a608          	ld	a,#8
 911  0116 2002          	jra	L671
 912  0118               L471:
 913  0118 a60c          	ld	a,#12
 914  011a               L671:
 915  011a 72da0005      	or	a,([L32_data_line_odd.w],x)
 916  011e 72d70005      	ld	([L32_data_line_odd.w],x),a
 917                     ; 256 							data_line_odd[x]    |= ((temp_byte & 0x08) ? WHITE2  : BLACK2); // WHITE1 = 0x08 = 0000 1000
 919  0122 7207000004    	btjf	L151_temp_byte,#3,L002
 920  0127 a620          	ld	a,#32
 921  0129 2002          	jra	L202
 922  012b               L002:
 923  012b a630          	ld	a,#48
 924  012d               L202:
 925  012d 1e0b          	ldw	x,(OFST-1,sp)
 926  012f 72da0005      	or	a,([L32_data_line_odd.w],x)
 927  0133 72d70005      	ld	([L32_data_line_odd.w],x),a
 928                     ; 257 							data_line_odd[x]    |= ((temp_byte & 0x02) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
 930  0137 7203000004    	btjf	L151_temp_byte,#1,L402
 931  013c a680          	ld	a,#128
 932  013e 2002          	jra	L602
 933  0140               L402:
 934  0140 a6c0          	ld	a,#192
 935  0142               L602:
 936  0142 72da0005      	or	a,([L32_data_line_odd.w],x)
 937  0146 72d70005      	ld	([L32_data_line_odd.w],x),a
 938                     ; 259 							data_line_even[--k]  = ((temp_byte & 0x01) ? WHITE0  : BLACK0); // WHITE3 = 0x80 = 1000 0000
 940  014a 7201000004    	btjf	L151_temp_byte,#0,L012
 941  014f a602          	ld	a,#2
 942  0151 2002          	jra	L212
 943  0153               L012:
 944  0153 a603          	ld	a,#3
 945  0155               L212:
 946  0155 1e09          	ldw	x,(OFST-3,sp)
 947  0157 5a            	decw	x
 948  0158 1f09          	ldw	(OFST-3,sp),x
 949  015a 72d70007      	ld	([L12_data_line_even.w],x),a
 950                     ; 260 							data_line_even[k]   |= ((temp_byte & 0x04) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
 952  015e 7205000004    	btjf	L151_temp_byte,#2,L412
 953  0163 a608          	ld	a,#8
 954  0165 2002          	jra	L612
 955  0167               L412:
 956  0167 a60c          	ld	a,#12
 957  0169               L612:
 958  0169 72da0007      	or	a,([L12_data_line_even.w],x)
 959  016d 72d70007      	ld	([L12_data_line_even.w],x),a
 960                     ; 261 							data_line_even[k]   |= ((temp_byte & 0x10) ? WHITE2  : BLACK2); // BLACK1 = 0x0C = 0000 1100
 962  0171 7209000004    	btjf	L151_temp_byte,#4,L022
 963  0176 a620          	ld	a,#32
 964  0178 2002          	jra	L222
 965  017a               L022:
 966  017a a630          	ld	a,#48
 967  017c               L222:
 968  017c 1e09          	ldw	x,(OFST-3,sp)
 969  017e 72da0007      	or	a,([L12_data_line_even.w],x)
 970  0182 72d70007      	ld	([L12_data_line_even.w],x),a
 971                     ; 262 							data_line_even[k] 	|= ((temp_byte & 0x40) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
 973  0186 720d000003    	btjf	L151_temp_byte,#6,L422
 974  018b cc00f9        	jp	L461
 975  018e               L422:
 976  018e a6c0          	ld	a,#192
 977  0190               L622:
 978  0190 72da0007      	or	a,([L12_data_line_even.w],x)
 979  0194 72d70007      	ld	([L12_data_line_even.w],x),a
 980                     ; 263 						break;
 982  0198               L352:
 983                     ; 238 				for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
 985  0198 1e0b          	ldw	x,(OFST-1,sp)
 986  019a 5c            	incw	x
 987  019b               L542:
 988  019b 1f0b          	ldw	(OFST-1,sp),x
 991  019d 7b0d          	ld	a,(OFST+1,sp)
 992  019f ad6a          	call	LC009
 993  01a1 de0009        	ldw	x,(_COG_parameters+9,x)
 994  01a4 130b          	cpw	x,(OFST-1,sp)
 995  01a6 2303cc0052    	jrugt	L142
 996                     ; 270 			if(EPD_type_index == EPD_144) {
 998  01ab 7b0d          	ld	a,(OFST+1,sp)
 999  01ad 2603          	jrne	L552
1000                     ; 271 				COG_Line.line_data_by_size.line_data_for_144.border_byte = 0x00;
1002  01af c70041        	ld	L51_COG_Line+56,a
1003  01b2               L552:
1004                     ; 275 				data_line_scan[(z >> 2)] = SCAN_TABLE[(z % 4)];
1006  01b2 7b08          	ld	a,(OFST-4,sp)
1007  01b4 a403          	and	a,#3
1008  01b6 5f            	clrw	x
1009  01b7 97            	ld	xl,a
1010  01b8 d60036        	ld	a,(_SCAN_TABLE,x)
1011  01bb 1e07          	ldw	x,(OFST-5,sp)
1012  01bd 54            	srlw	x
1013  01be 54            	srlw	x
1014  01bf 72d70003      	ld	([L52_data_line_scan.w],x),a
1015                     ; 278 				EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
1017  01c3 7b0d          	ld	a,(OFST+1,sp)
1018  01c5 ad44          	call	LC009
1019  01c7 d6000d        	ld	a,(_COG_parameters+13,x)
1020  01ca 5f            	clrw	x
1021  01cb 97            	ld	xl,a
1022  01cc 89            	pushw	x
1023  01cd ae0009        	ldw	x,#L51_COG_Line
1024  01d0 89            	pushw	x
1025  01d1 a60a          	ld	a,#10
1026  01d3 cd0000        	call	_EPD_SPIWriteData
1028  01d6 5b04          	addw	sp,#4
1029                     ; 281 				EPD_SPIWriteCommand (0x02, 0x07);
1031  01d8 ae0007        	ldw	x,#7
1032  01db a602          	ld	a,#2
1033  01dd 95            	ld	xh,a
1034  01de cd0000        	call	_EPD_SPIWriteCommand
1036                     ; 283 				data_line_scan[(z >> 2)] = 0;
1038  01e1 1e07          	ldw	x,(OFST-5,sp)
1039  01e3 54            	srlw	x
1040  01e4 54            	srlw	x
1041  01e5 726f0003      	clr	([L52_data_line_scan.w],x)
1042                     ; 284 				z++;
1044  01e9 1e07          	ldw	x,(OFST-5,sp)
1045  01eb 5c            	incw	x
1046  01ec 1f07          	ldw	(OFST-5,sp),x
1047  01ee               L532:
1048                     ; 235 			while (z < block) {
1050  01ee 1303          	cpw	x,(OFST-9,sp)
1051  01f0 2403cc003a    	jrult	L332
1052                     ; 232 		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
1054  01f5 1e05          	ldw	x,(OFST-7,sp)
1055  01f7 5c            	incw	x
1056  01f8               L722:
1057  01f8 1f05          	ldw	(OFST-7,sp),x
1060  01fa 7b0d          	ld	a,(OFST+1,sp)
1061  01fc ad0d          	call	LC009
1062  01fe de000b        	ldw	x,(_COG_parameters+11,x)
1063  0201 1305          	cpw	x,(OFST-7,sp)
1064  0203 2303cc000b    	jrugt	L322
1065                     ; 288 }
1068  0208 5b0d          	addw	sp,#13
1069  020a 81            	ret	
1070  020b               LC009:
1071  020b 97            	ld	xl,a
1072  020c a612          	ld	a,#18
1073  020e 42            	mul	x,a
1074  020f 81            	ret	
1077                     	switch	.bss
1078  0001               L162_temp_byte:
1079  0001 00            	ds.b	1
1189                     ; 290 static void stage_handle_block_type(uint8_t EPD_type_index,uint8_t *image_prt,uint8_t stage_no) {
1190                     .text:	section	.text,new
1191  0000               L752_stage_handle_block_type:
1193  0000 88            	push	a
1194  0001 520c          	subw	sp,#12
1195       0000000c      OFST:	set	12
1198                     ; 295 	backup_image_prt = image_prt;
1200  0003 1e10          	ldw	x,(OFST+4,sp)
1201  0005 1f01          	ldw	(OFST-11,sp),x
1202                     ; 298 		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
1204  0007 5f            	clrw	x
1206  0008 cc026f        	jra	L343
1207  000b               L733:
1208                     ; 299 			z = (y < STEP_LINE) ? 0 : y - STEP_LINE;
1210  000b 1e05          	ldw	x,(OFST-7,sp)
1211  000d a30005        	cpw	x,#5
1212  0010 2403          	jruge	L632
1213  0012 5f            	clrw	x
1214  0013 2003          	jra	L042
1215  0015               L632:
1216  0015 1d0005        	subw	x,#5
1217  0018               L042:
1218  0018 1f07          	ldw	(OFST-5,sp),x
1219                     ; 300 			block = (y < COG_parameters[EPD_type_index].vertical_size ) ? y + 1 : COG_parameters[EPD_type_index].vertical_size;
1221  001a 7b0d          	ld	a,(OFST+1,sp)
1222  001c cd0282        	call	LC014
1223  001f de000b        	ldw	x,(_COG_parameters+11,x)
1224  0022 1305          	cpw	x,(OFST-7,sp)
1225  0024 2305          	jrule	L242
1226  0026 1e05          	ldw	x,(OFST-7,sp)
1227  0028 5c            	incw	x
1228  0029 2008          	jra	L442
1229  002b               L242:
1230  002b 7b0d          	ld	a,(OFST+1,sp)
1231  002d cd0282        	call	LC014
1232  0030 de000b        	ldw	x,(_COG_parameters+11,x)
1233  0033               L442:
1234  0033 1f03          	ldw	(OFST-9,sp),x
1236  0035 1e07          	ldw	x,(OFST-5,sp)
1237  0037 cc0265        	jra	L153
1238  003a               L743:
1239                     ; 302 				k = COG_parameters[EPD_type_index].horizontal_size;
1241  003a 7b0d          	ld	a,(OFST+1,sp)
1242  003c cd0282        	call	LC014
1243  003f de0009        	ldw	x,(_COG_parameters+9,x)
1244  0042 1f09          	ldw	(OFST-3,sp),x
1245                     ; 303 				image_prt = backup_image_prt + (k * z);
1247  0044 1607          	ldw	y,(OFST-5,sp)
1248  0046 cd0000        	call	c_imul
1250  0049 72fb01        	addw	x,(OFST-11,sp)
1251  004c 1f10          	ldw	(OFST+4,sp),x
1252                     ; 304 				for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
1254  004e 5f            	clrw	x
1256  004f cc0212        	jra	L163
1257  0052               L553:
1258                     ; 305 					temp_byte =*image_prt++;
1260  0052 1e10          	ldw	x,(OFST+4,sp)
1261  0054 f6            	ld	a,(x)
1262  0055 5c            	incw	x
1263  0056 1f10          	ldw	(OFST+4,sp),x
1264  0058 c70001        	ld	L162_temp_byte,a
1265                     ; 306 					switch(stage_no) {
1267  005b 7b12          	ld	a,(OFST+6,sp)
1269                     ; 355 						break;
1270  005d 2715          	jreq	L362
1271  005f 4a            	dec	a
1272  0060 2603cc0109    	jreq	L562
1273  0065 4a            	dec	a
1274  0066 2603cc013f    	jreq	L762
1275  006b 4a            	dec	a
1276  006c 2603cc0175    	jreq	L172
1277  0071 cc020f        	jra	L763
1278  0074               L362:
1279                     ; 307 						case Stage1: // Compensate, Inverse previous image
1279                     ; 308 					data_line_odd[--k]   = ((temp_byte & 0x80) ? BLACK0  : WHITE0);
1281  0074 720f000104    	btjf	L162_temp_byte,#7,L642
1282  0079 a603          	ld	a,#3
1283  007b 2002          	jra	L052
1284  007d               L642:
1285  007d a602          	ld	a,#2
1286  007f               L052:
1287  007f 1e09          	ldw	x,(OFST-3,sp)
1288  0081 5a            	decw	x
1289  0082 1f09          	ldw	(OFST-3,sp),x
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
1368  010e a680          	ld	a,#128
1369  0110 72d70005      	ld	([L32_data_line_odd.w],x),a
1370                     ; 320 					data_line_odd[k]    |= WHITE2;
1372  0114 aa20          	or	a,#32
1373  0116 72d70005      	ld	([L32_data_line_odd.w],x),a
1374                     ; 321 					data_line_odd[k]    |= WHITE1;
1376  011a aa08          	or	a,#8
1377  011c 72d70005      	ld	([L32_data_line_odd.w],x),a
1378                     ; 322 					data_line_odd[k]    |= WHITE0;
1380  0120 aa02          	or	a,#2
1381  0122 72d70005      	ld	([L32_data_line_odd.w],x),a
1382                     ; 324 					data_line_even[x]    = WHITE3;
1384  0126 a680          	ld	a,#128
1385  0128 1e0b          	ldw	x,(OFST-1,sp)
1386  012a 72d70007      	ld	([L12_data_line_even.w],x),a
1387                     ; 325 					data_line_even[x]   |= WHITE2;
1389  012e aa20          	or	a,#32
1390  0130 72d70007      	ld	([L12_data_line_even.w],x),a
1391                     ; 326 					data_line_even[x]   |= WHITE1;
1393  0134 aa08          	or	a,#8
1394  0136 72d70007      	ld	([L12_data_line_even.w],x),a
1395                     ; 327 					data_line_even[x] 	|= WHITE0;
1397  013a aa02          	or	a,#2
1398                     ; 328 						break;
1400  013c cc020b        	jp	LC010
1401  013f               L762:
1402                     ; 329 					case Stage3: // New image
1402                     ; 330 					data_line_odd[--k]   = BLACK3;
1404  013f 1e09          	ldw	x,(OFST-3,sp)
1405  0141 5a            	decw	x
1406  0142 1f09          	ldw	(OFST-3,sp),x
1407  0144 a6c0          	ld	a,#192
1408  0146 72d70005      	ld	([L32_data_line_odd.w],x),a
1409                     ; 331 					data_line_odd[k]    |= BLACK2;
1411  014a aa30          	or	a,#48
1412  014c 72d70005      	ld	([L32_data_line_odd.w],x),a
1413                     ; 332 					data_line_odd[k]    |= BLACK1;
1415  0150 aa0c          	or	a,#12
1416  0152 72d70005      	ld	([L32_data_line_odd.w],x),a
1417                     ; 333 					data_line_odd[k]    |= BLACK0;
1419  0156 aa03          	or	a,#3
1420  0158 72d70005      	ld	([L32_data_line_odd.w],x),a
1421                     ; 335 					data_line_even[x]    = BLACK3;
1423  015c a6c0          	ld	a,#192
1424  015e 1e0b          	ldw	x,(OFST-1,sp)
1425  0160 72d70007      	ld	([L12_data_line_even.w],x),a
1426                     ; 336 					data_line_even[x]   |= BLACK2;
1428  0164 aa30          	or	a,#48
1429  0166 72d70007      	ld	([L12_data_line_even.w],x),a
1430                     ; 337 					data_line_even[x]   |= BLACK1;
1432  016a aa0c          	or	a,#12
1433  016c 72d70007      	ld	([L12_data_line_even.w],x),a
1434                     ; 338 					data_line_even[x] 	|= BLACK0;
1436  0170 aa03          	or	a,#3
1437                     ; 340 						break;	
1439  0172 cc020b        	jp	LC010
1440  0175               L172:
1441                     ; 342 					case Stage4: 
1441                     ; 343 						data_line_odd[--k]   = ((temp_byte & 0x80) ? WHITE0  : BLACK0); // BLACK3 = 0xC0 = 1100 0000
1443  0175 720f000104    	btjf	L162_temp_byte,#7,L603
1444  017a a602          	ld	a,#2
1445  017c 2002          	jra	L013
1446  017e               L603:
1447  017e a603          	ld	a,#3
1448  0180               L013:
1449  0180 1e09          	ldw	x,(OFST-3,sp)
1450  0182 5a            	decw	x
1451  0183 1f09          	ldw	(OFST-3,sp),x
1452  0185 72d70005      	ld	([L32_data_line_odd.w],x),a
1453                     ; 344 						data_line_odd[k]    |= ((temp_byte & 0x20) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
1455  0189 720b000104    	btjf	L162_temp_byte,#5,L213
1456  018e a608          	ld	a,#8
1457  0190 2002          	jra	L413
1458  0192               L213:
1459  0192 a60c          	ld	a,#12
1460  0194               L413:
1461  0194 72da0005      	or	a,([L32_data_line_odd.w],x)
1462  0198 72d70005      	ld	([L32_data_line_odd.w],x),a
1463                     ; 345 						data_line_odd[k]    |= ((temp_byte & 0x08) ? WHITE2  : BLACK2); // WHITE1 = 0x08 = 0000 1000
1465  019c 7207000104    	btjf	L162_temp_byte,#3,L613
1466  01a1 a620          	ld	a,#32
1467  01a3 2002          	jra	L023
1468  01a5               L613:
1469  01a5 a630          	ld	a,#48
1470  01a7               L023:
1471  01a7 1e09          	ldw	x,(OFST-3,sp)
1472  01a9 72da0005      	or	a,([L32_data_line_odd.w],x)
1473  01ad 72d70005      	ld	([L32_data_line_odd.w],x),a
1474                     ; 346 						data_line_odd[k]    |= ((temp_byte & 0x02) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
1476  01b1 7203000104    	btjf	L162_temp_byte,#1,L223
1477  01b6 a680          	ld	a,#128
1478  01b8 2002          	jra	L423
1479  01ba               L223:
1480  01ba a6c0          	ld	a,#192
1481  01bc               L423:
1482  01bc 72da0005      	or	a,([L32_data_line_odd.w],x)
1483  01c0 72d70005      	ld	([L32_data_line_odd.w],x),a
1484                     ; 350 						data_line_even[x]    = ((temp_byte & 0x01) ? WHITE0  : BLACK0); // WHITE3 = 0x80 = 1000 0000
1486  01c4 7201000104    	btjf	L162_temp_byte,#0,L623
1487  01c9 a602          	ld	a,#2
1488  01cb 2002          	jra	L033
1489  01cd               L623:
1490  01cd a603          	ld	a,#3
1491  01cf               L033:
1492  01cf 1e0b          	ldw	x,(OFST-1,sp)
1493  01d1 72d70007      	ld	([L12_data_line_even.w],x),a
1494                     ; 351 						data_line_even[x]   |= ((temp_byte & 0x04) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
1496  01d5 7205000104    	btjf	L162_temp_byte,#2,L233
1497  01da a608          	ld	a,#8
1498  01dc 2002          	jra	L433
1499  01de               L233:
1500  01de a60c          	ld	a,#12
1501  01e0               L433:
1502  01e0 72da0007      	or	a,([L12_data_line_even.w],x)
1503  01e4 72d70007      	ld	([L12_data_line_even.w],x),a
1504                     ; 352 						data_line_even[x]   |= ((temp_byte & 0x10) ? WHITE2  : BLACK2); // BLACK1 = 0x0C = 0000 1100
1506  01e8 7209000104    	btjf	L162_temp_byte,#4,L633
1507  01ed a620          	ld	a,#32
1508  01ef 2002          	jra	L043
1509  01f1               L633:
1510  01f1 a630          	ld	a,#48
1511  01f3               L043:
1512  01f3 1e0b          	ldw	x,(OFST-1,sp)
1513  01f5 72da0007      	or	a,([L12_data_line_even.w],x)
1514  01f9 72d70007      	ld	([L12_data_line_even.w],x),a
1515                     ; 353 						data_line_even[x] 	|= ((temp_byte & 0x40) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
1517  01fd 720d000103    	btjf	L162_temp_byte,#6,L243
1518  0202 cc0104        	jp	L203
1519  0205               L243:
1520  0205 a6c0          	ld	a,#192
1521  0207               L443:
1522  0207 72da0007      	or	a,([L12_data_line_even.w],x)
1523  020b               LC010:
1524  020b 72d70007      	ld	([L12_data_line_even.w],x),a
1525                     ; 355 						break;
1527  020f               L763:
1528                     ; 304 				for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
1530  020f 1e0b          	ldw	x,(OFST-1,sp)
1531  0211 5c            	incw	x
1532  0212               L163:
1533  0212 1f0b          	ldw	(OFST-1,sp),x
1536  0214 7b0d          	ld	a,(OFST+1,sp)
1537  0216 ad6a          	call	LC014
1538  0218 de0009        	ldw	x,(_COG_parameters+9,x)
1539  021b 130b          	cpw	x,(OFST-1,sp)
1540  021d 2303cc0052    	jrugt	L553
1541                     ; 362 			if(EPD_type_index == EPD_144) {
1543  0222 7b0d          	ld	a,(OFST+1,sp)
1544  0224 2603          	jrne	L173
1545                     ; 363 				COG_Line.line_data_by_size.line_data_for_144.border_byte = 0x00;
1547  0226 c70041        	ld	L51_COG_Line+56,a
1548  0229               L173:
1549                     ; 367 				data_line_scan[(z >> 2)] = SCAN_TABLE[(z % 4)];
1551  0229 7b08          	ld	a,(OFST-4,sp)
1552  022b a403          	and	a,#3
1553  022d 5f            	clrw	x
1554  022e 97            	ld	xl,a
1555  022f d60036        	ld	a,(_SCAN_TABLE,x)
1556  0232 1e07          	ldw	x,(OFST-5,sp)
1557  0234 54            	srlw	x
1558  0235 54            	srlw	x
1559  0236 72d70003      	ld	([L52_data_line_scan.w],x),a
1560                     ; 370 				EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
1562  023a 7b0d          	ld	a,(OFST+1,sp)
1563  023c ad44          	call	LC014
1564  023e d6000d        	ld	a,(_COG_parameters+13,x)
1565  0241 5f            	clrw	x
1566  0242 97            	ld	xl,a
1567  0243 89            	pushw	x
1568  0244 ae0009        	ldw	x,#L51_COG_Line
1569  0247 89            	pushw	x
1570  0248 a60a          	ld	a,#10
1571  024a cd0000        	call	_EPD_SPIWriteData
1573  024d 5b04          	addw	sp,#4
1574                     ; 373 				EPD_SPIWriteCommand (0x02, 0x07);
1576  024f ae0007        	ldw	x,#7
1577  0252 a602          	ld	a,#2
1578  0254 95            	ld	xh,a
1579  0255 cd0000        	call	_EPD_SPIWriteCommand
1581                     ; 375 				data_line_scan[(z >> 2)] = 0;
1583  0258 1e07          	ldw	x,(OFST-5,sp)
1584  025a 54            	srlw	x
1585  025b 54            	srlw	x
1586  025c 726f0003      	clr	([L52_data_line_scan.w],x)
1587                     ; 376 				z++;
1589  0260 1e07          	ldw	x,(OFST-5,sp)
1590  0262 5c            	incw	x
1591  0263 1f07          	ldw	(OFST-5,sp),x
1592  0265               L153:
1593                     ; 301 			while (z < block) {
1595  0265 1303          	cpw	x,(OFST-9,sp)
1596  0267 2403cc003a    	jrult	L743
1597                     ; 298 		for (y = 0; y < COG_parameters[EPD_type_index].vertical_size; y++) {
1599  026c 1e05          	ldw	x,(OFST-7,sp)
1600  026e 5c            	incw	x
1601  026f               L343:
1602  026f 1f05          	ldw	(OFST-7,sp),x
1605  0271 7b0d          	ld	a,(OFST+1,sp)
1606  0273 ad0d          	call	LC014
1607  0275 de000b        	ldw	x,(_COG_parameters+11,x)
1608  0278 1305          	cpw	x,(OFST-7,sp)
1609  027a 2303cc000b    	jrugt	L733
1610                     ; 380 }
1613  027f 5b0d          	addw	sp,#13
1614  0281 81            	ret	
1615  0282               LC014:
1616  0282 97            	ld	xl,a
1617  0283 a612          	ld	a,#18
1618  0285 42            	mul	x,a
1619  0286 81            	ret	
1622                     	switch	.bss
1623  0002               L373_temp_byte:
1624  0002 00            	ds.b	1
1702                     ; 382 void EPD_ScanLine(uint8_t EPD_type_index, uint8_t *image_prt, uint8_t y) {
1703                     .text:	section	.text,new
1704  0000               _EPD_ScanLine:
1706  0000 88            	push	a
1707  0001 5204          	subw	sp,#4
1708       00000004      OFST:	set	4
1711                     ; 387 	k = COG_parameters[EPD_type_index].horizontal_size;
1713  0003 97            	ld	xl,a
1714  0004 a612          	ld	a,#18
1715  0006 42            	mul	x,a
1716  0007 de0009        	ldw	x,(_COG_parameters+9,x)
1717  000a 1f01          	ldw	(OFST-3,sp),x
1718                     ; 388 	for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
1720  000c 5f            	clrw	x
1722  000d cc00b5        	jra	L334
1723  0010               L724:
1724                     ; 389 		temp_byte =*image_prt++;
1726  0010 1e08          	ldw	x,(OFST+4,sp)
1727  0012 f6            	ld	a,(x)
1728  0013 5c            	incw	x
1729  0014 1f08          	ldw	(OFST+4,sp),x
1730  0016 c70002        	ld	L373_temp_byte,a
1731                     ; 403 		data_line_odd[--k]   = ((temp_byte & 0x80) ? WHITE0  : BLACK0); // BLACK3 = 0xC0 = 1100 0000
1733  0019 720f000204    	btjf	L373_temp_byte,#7,L453
1734  001e a602          	ld	a,#2
1735  0020 2002          	jra	L653
1736  0022               L453:
1737  0022 a603          	ld	a,#3
1738  0024               L653:
1739  0024 1e01          	ldw	x,(OFST-3,sp)
1740  0026 5a            	decw	x
1741  0027 1f01          	ldw	(OFST-3,sp),x
1742  0029 72d70005      	ld	([L32_data_line_odd.w],x),a
1743                     ; 404 		data_line_odd[k]    |= ((temp_byte & 0x20) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
1745  002d 720b000204    	btjf	L373_temp_byte,#5,L063
1746  0032 a608          	ld	a,#8
1747  0034 2002          	jra	L263
1748  0036               L063:
1749  0036 a60c          	ld	a,#12
1750  0038               L263:
1751  0038 72da0005      	or	a,([L32_data_line_odd.w],x)
1752  003c 72d70005      	ld	([L32_data_line_odd.w],x),a
1753                     ; 405 		data_line_odd[k]    |= ((temp_byte & 0x08) ? WHITE2  : BLACK2); // WHITE1 = 0x08 = 0000 1000
1755  0040 7207000204    	btjf	L373_temp_byte,#3,L463
1756  0045 a620          	ld	a,#32
1757  0047 2002          	jra	L663
1758  0049               L463:
1759  0049 a630          	ld	a,#48
1760  004b               L663:
1761  004b 1e01          	ldw	x,(OFST-3,sp)
1762  004d 72da0005      	or	a,([L32_data_line_odd.w],x)
1763  0051 72d70005      	ld	([L32_data_line_odd.w],x),a
1764                     ; 406 		data_line_odd[k]    |= ((temp_byte & 0x02) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
1766  0055 7203000204    	btjf	L373_temp_byte,#1,L073
1767  005a a680          	ld	a,#128
1768  005c 2002          	jra	L273
1769  005e               L073:
1770  005e a6c0          	ld	a,#192
1771  0060               L273:
1772  0060 72da0005      	or	a,([L32_data_line_odd.w],x)
1773  0064 72d70005      	ld	([L32_data_line_odd.w],x),a
1774                     ; 410 		data_line_even[x]    = ((temp_byte & 0x01) ? WHITE0  : BLACK0); // WHITE3 = 0x80 = 1000 0000
1776  0068 7201000204    	btjf	L373_temp_byte,#0,L473
1777  006d a602          	ld	a,#2
1778  006f 2002          	jra	L673
1779  0071               L473:
1780  0071 a603          	ld	a,#3
1781  0073               L673:
1782  0073 1e03          	ldw	x,(OFST-1,sp)
1783  0075 72d70007      	ld	([L12_data_line_even.w],x),a
1784                     ; 411 		data_line_even[x]   |= ((temp_byte & 0x04) ? WHITE1  : BLACK1); // BLACK2 = 0x30 = 0011 0000
1786  0079 7205000204    	btjf	L373_temp_byte,#2,L004
1787  007e a608          	ld	a,#8
1788  0080 2002          	jra	L204
1789  0082               L004:
1790  0082 a60c          	ld	a,#12
1791  0084               L204:
1792  0084 72da0007      	or	a,([L12_data_line_even.w],x)
1793  0088 72d70007      	ld	([L12_data_line_even.w],x),a
1794                     ; 412 		data_line_even[x]   |= ((temp_byte & 0x10) ? WHITE2  : BLACK2); // BLACK1 = 0x0C = 0000 1100
1796  008c 7209000204    	btjf	L373_temp_byte,#4,L404
1797  0091 a620          	ld	a,#32
1798  0093 2002          	jra	L604
1799  0095               L404:
1800  0095 a630          	ld	a,#48
1801  0097               L604:
1802  0097 1e03          	ldw	x,(OFST-1,sp)
1803  0099 72da0007      	or	a,([L12_data_line_even.w],x)
1804  009d 72d70007      	ld	([L12_data_line_even.w],x),a
1805                     ; 413 		data_line_even[x] 	|= ((temp_byte & 0x40) ? WHITE3  : BLACK3); // WHITE0 = 0x02 = 0000 0010
1807  00a1 720d000204    	btjf	L373_temp_byte,#6,L014
1808  00a6 a680          	ld	a,#128
1809  00a8 2002          	jra	L214
1810  00aa               L014:
1811  00aa a6c0          	ld	a,#192
1812  00ac               L214:
1813  00ac 72da0007      	or	a,([L12_data_line_even.w],x)
1814  00b0 72d70007      	ld	([L12_data_line_even.w],x),a
1815                     ; 388 	for (x = 0; x < COG_parameters[EPD_type_index].horizontal_size; x++) {
1817  00b4 5c            	incw	x
1818  00b5               L334:
1819  00b5 1f03          	ldw	(OFST-1,sp),x
1822  00b7 7b05          	ld	a,(OFST+1,sp)
1823  00b9 97            	ld	xl,a
1824  00ba a612          	ld	a,#18
1825  00bc 42            	mul	x,a
1826  00bd de0009        	ldw	x,(_COG_parameters+9,x)
1827  00c0 1303          	cpw	x,(OFST-1,sp)
1828  00c2 2303cc0010    	jrugt	L724
1829                     ; 420 	data_line_scan[(y >> 2)] = SCAN_TABLE[(y % 4)];
1831  00c7 7b0a          	ld	a,(OFST+6,sp)
1832  00c9 44            	srl	a
1833  00ca 44            	srl	a
1834  00cb 5f            	clrw	x
1835  00cc 97            	ld	xl,a
1836  00cd 7b0a          	ld	a,(OFST+6,sp)
1837  00cf a403          	and	a,#3
1838  00d1 905f          	clrw	y
1839  00d3 9097          	ld	yl,a
1840  00d5 90d60036      	ld	a,(_SCAN_TABLE,y)
1841  00d9 72d70003      	ld	([L52_data_line_scan.w],x),a
1842                     ; 423 	EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
1844  00dd 7b05          	ld	a,(OFST+1,sp)
1845  00df 97            	ld	xl,a
1846  00e0 a612          	ld	a,#18
1847  00e2 42            	mul	x,a
1848  00e3 d6000d        	ld	a,(_COG_parameters+13,x)
1849  00e6 5f            	clrw	x
1850  00e7 97            	ld	xl,a
1851  00e8 89            	pushw	x
1852  00e9 ae0009        	ldw	x,#L51_COG_Line
1853  00ec 89            	pushw	x
1854  00ed a60a          	ld	a,#10
1855  00ef cd0000        	call	_EPD_SPIWriteData
1857  00f2 5b04          	addw	sp,#4
1858                     ; 426 	EPD_SPIWriteCommand (0x02, 0x07);
1860  00f4 ae0007        	ldw	x,#7
1861  00f7 a602          	ld	a,#2
1862  00f9 95            	ld	xh,a
1863  00fa cd0000        	call	_EPD_SPIWriteCommand
1865                     ; 428 	data_line_scan[(y >> 2)] = 0;
1867  00fd 7b0a          	ld	a,(OFST+6,sp)
1868  00ff 44            	srl	a
1869  0100 44            	srl	a
1870  0101 5f            	clrw	x
1871  0102 97            	ld	xl,a
1872  0103 726f0003      	clr	([L52_data_line_scan.w],x)
1873                     ; 429 }
1876  0107 5b05          	addw	sp,#5
1877  0109 81            	ret	
1923                     ; 439 void EPD_display_from_array_prt (uint8_t EPD_type_index, uint8_t *previous_image_ptr,
1923                     ; 440 uint8_t *new_image_ptr) {
1924                     .text:	section	.text,new
1925  0000               _EPD_display_from_array_prt:
1927  0000 88            	push	a
1928       00000000      OFST:	set	0
1931                     ; 442 	black_frame(EPD_type_index);
1933  0001 cd0000        	call	_black_frame
1935                     ; 443 	white_frame(EPD_type_index);
1937  0004 7b01          	ld	a,(OFST+1,sp)
1938  0006 cd0000        	call	_white_frame
1940                     ; 444 	white_frame(EPD_type_index);
1942  0009 7b01          	ld	a,(OFST+1,sp)
1943  000b cd0000        	call	_white_frame
1945                     ; 445 	stage_handle_invert(EPD_type_index,new_image_ptr,Stage4);
1947  000e 4b03          	push	#3
1948  0010 1e07          	ldw	x,(OFST+7,sp)
1949  0012 89            	pushw	x
1950  0013 7b04          	ld	a,(OFST+4,sp)
1951  0015 cd0000        	call	L741_stage_handle_invert
1953  0018 5b03          	addw	sp,#3
1954                     ; 446 }
1957  001a 84            	pop	a
1958  001b 81            	ret	
2000                     ; 456 void EPD_CleanScreen(uint8_t EPD_type_index) {
2001                     .text:	section	.text,new
2002  0000               _EPD_CleanScreen:
2004  0000 88            	push	a
2005  0001 88            	push	a
2006       00000001      OFST:	set	1
2009                     ; 468 	for (i = 0; i < 4; ++i) {
2011  0002 0f01          	clr	(OFST+0,sp)
2012  0004               L574:
2013                     ; 469 		white_frame(EPD_type_index);
2015  0004 7b02          	ld	a,(OFST+1,sp)
2016  0006 cd0000        	call	_white_frame
2018                     ; 470 		black_frame(EPD_type_index);
2020  0009 7b02          	ld	a,(OFST+1,sp)
2021  000b cd0000        	call	_black_frame
2023                     ; 471 		black_frame(EPD_type_index);
2025  000e 7b02          	ld	a,(OFST+1,sp)
2026  0010 cd0000        	call	_black_frame
2028                     ; 468 	for (i = 0; i < 4; ++i) {
2030  0013 0c01          	inc	(OFST+0,sp)
2033  0015 7b01          	ld	a,(OFST+0,sp)
2034  0017 a104          	cp	a,#4
2035  0019 25e9          	jrult	L574
2036                     ; 473 	black_frame(EPD_type_index);
2038  001b 7b02          	ld	a,(OFST+1,sp)
2039  001d cd0000        	call	_black_frame
2041                     ; 474 	white_frame(EPD_type_index);
2043  0020 7b02          	ld	a,(OFST+1,sp)
2044  0022 cd0000        	call	_white_frame
2046                     ; 475 	nothing_frame(EPD_type_index);
2048  0025 7b02          	ld	a,(OFST+1,sp)
2049  0027 cd0000        	call	L72_nothing_frame
2051                     ; 476 }
2054  002a 85            	popw	x
2055  002b 81            	ret	
2102                     ; 484 void white_frame (uint8_t EPD_type_index) {
2103                     .text:	section	.text,new
2104  0000               _white_frame:
2106  0000 88            	push	a
2107  0001 89            	pushw	x
2108       00000002      OFST:	set	2
2111                     ; 486 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2113  0002 5f            	clrw	x
2115  0003 200d          	jra	L525
2116  0005               L125:
2117                     ; 487 		data_line_even[i]=ALL_WHITE;
2119  0005 1e01          	ldw	x,(OFST-1,sp)
2120  0007 a6aa          	ld	a,#170
2121  0009 72d70007      	ld	([L12_data_line_even.w],x),a
2122                     ; 488 		data_line_odd[i]=ALL_WHITE;
2124  000d 72d70005      	ld	([L32_data_line_odd.w],x),a
2125                     ; 486 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2127  0011 5c            	incw	x
2128  0012               L525:
2129  0012 1f01          	ldw	(OFST-1,sp),x
2132  0014 7b03          	ld	a,(OFST+1,sp)
2133  0016 97            	ld	xl,a
2134  0017 a612          	ld	a,#18
2135  0019 42            	mul	x,a
2136  001a de0009        	ldw	x,(_COG_parameters+9,x)
2137  001d 1301          	cpw	x,(OFST-1,sp)
2138  001f 22e4          	jrugt	L125
2139                     ; 490 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2141  0021 5f            	clrw	x
2143  0022 203c          	jra	L535
2144  0024               L135:
2145                     ; 495 		data_line_scan[(i>>2)]=SCAN_TABLE[(i%4)];
2147  0024 7b02          	ld	a,(OFST+0,sp)
2148  0026 a403          	and	a,#3
2149  0028 5f            	clrw	x
2150  0029 97            	ld	xl,a
2151  002a d60036        	ld	a,(_SCAN_TABLE,x)
2152  002d 1e01          	ldw	x,(OFST-1,sp)
2153  002f 54            	srlw	x
2154  0030 54            	srlw	x
2155  0031 72d70003      	ld	([L52_data_line_scan.w],x),a
2156                     ; 498 		EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
2158  0035 7b03          	ld	a,(OFST+1,sp)
2159  0037 97            	ld	xl,a
2160  0038 a612          	ld	a,#18
2161  003a 42            	mul	x,a
2162  003b d6000d        	ld	a,(_COG_parameters+13,x)
2163  003e 5f            	clrw	x
2164  003f 97            	ld	xl,a
2165  0040 89            	pushw	x
2166  0041 ae0009        	ldw	x,#L51_COG_Line
2167  0044 89            	pushw	x
2168  0045 a60a          	ld	a,#10
2169  0047 cd0000        	call	_EPD_SPIWriteData
2171  004a 5b04          	addw	sp,#4
2172                     ; 501 		EPD_SPIWriteCommand (0x02, 0x07);
2174  004c ae0007        	ldw	x,#7
2175  004f a602          	ld	a,#2
2176  0051 95            	ld	xh,a
2177  0052 cd0000        	call	_EPD_SPIWriteCommand
2179                     ; 503 		data_line_scan[(i>>2)]=0;
2181  0055 1e01          	ldw	x,(OFST-1,sp)
2182  0057 54            	srlw	x
2183  0058 54            	srlw	x
2184  0059 726f0003      	clr	([L52_data_line_scan.w],x)
2185                     ; 490 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2187  005d 1e01          	ldw	x,(OFST-1,sp)
2188  005f 5c            	incw	x
2189  0060               L535:
2190  0060 1f01          	ldw	(OFST-1,sp),x
2193  0062 7b03          	ld	a,(OFST+1,sp)
2194  0064 97            	ld	xl,a
2195  0065 a612          	ld	a,#18
2196  0067 42            	mul	x,a
2197  0068 de000b        	ldw	x,(_COG_parameters+11,x)
2198  006b 1301          	cpw	x,(OFST-1,sp)
2199  006d 22b5          	jrugt	L135
2200                     ; 505 }
2203  006f 5b03          	addw	sp,#3
2204  0071 81            	ret	
2251                     ; 507 void black_frame (uint8_t EPD_type_index) {
2252                     .text:	section	.text,new
2253  0000               _black_frame:
2255  0000 88            	push	a
2256  0001 89            	pushw	x
2257       00000002      OFST:	set	2
2260                     ; 509 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2262  0002 5f            	clrw	x
2264  0003 200d          	jra	L365
2265  0005               L755:
2266                     ; 510 		data_line_even[i]=ALL_BLACK;
2268  0005 1e01          	ldw	x,(OFST-1,sp)
2269  0007 a6ff          	ld	a,#255
2270  0009 72d70007      	ld	([L12_data_line_even.w],x),a
2271                     ; 511 		data_line_odd[i]=ALL_BLACK;
2273  000d 72d70005      	ld	([L32_data_line_odd.w],x),a
2274                     ; 509 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2276  0011 5c            	incw	x
2277  0012               L365:
2278  0012 1f01          	ldw	(OFST-1,sp),x
2281  0014 7b03          	ld	a,(OFST+1,sp)
2282  0016 97            	ld	xl,a
2283  0017 a612          	ld	a,#18
2284  0019 42            	mul	x,a
2285  001a de0009        	ldw	x,(_COG_parameters+9,x)
2286  001d 1301          	cpw	x,(OFST-1,sp)
2287  001f 22e4          	jrugt	L755
2288                     ; 513 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2290  0021 5f            	clrw	x
2292  0022 203c          	jra	L375
2293  0024               L765:
2294                     ; 518 		data_line_scan[(i>>2)]=SCAN_TABLE[(i%4)];
2296  0024 7b02          	ld	a,(OFST+0,sp)
2297  0026 a403          	and	a,#3
2298  0028 5f            	clrw	x
2299  0029 97            	ld	xl,a
2300  002a d60036        	ld	a,(_SCAN_TABLE,x)
2301  002d 1e01          	ldw	x,(OFST-1,sp)
2302  002f 54            	srlw	x
2303  0030 54            	srlw	x
2304  0031 72d70003      	ld	([L52_data_line_scan.w],x),a
2305                     ; 521 		EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
2307  0035 7b03          	ld	a,(OFST+1,sp)
2308  0037 97            	ld	xl,a
2309  0038 a612          	ld	a,#18
2310  003a 42            	mul	x,a
2311  003b d6000d        	ld	a,(_COG_parameters+13,x)
2312  003e 5f            	clrw	x
2313  003f 97            	ld	xl,a
2314  0040 89            	pushw	x
2315  0041 ae0009        	ldw	x,#L51_COG_Line
2316  0044 89            	pushw	x
2317  0045 a60a          	ld	a,#10
2318  0047 cd0000        	call	_EPD_SPIWriteData
2320  004a 5b04          	addw	sp,#4
2321                     ; 524 		EPD_SPIWriteCommand (0x02, 0x07);
2323  004c ae0007        	ldw	x,#7
2324  004f a602          	ld	a,#2
2325  0051 95            	ld	xh,a
2326  0052 cd0000        	call	_EPD_SPIWriteCommand
2328                     ; 526 		data_line_scan[(i>>2)]=0;
2330  0055 1e01          	ldw	x,(OFST-1,sp)
2331  0057 54            	srlw	x
2332  0058 54            	srlw	x
2333  0059 726f0003      	clr	([L52_data_line_scan.w],x)
2334                     ; 513 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2336  005d 1e01          	ldw	x,(OFST-1,sp)
2337  005f 5c            	incw	x
2338  0060               L375:
2339  0060 1f01          	ldw	(OFST-1,sp),x
2342  0062 7b03          	ld	a,(OFST+1,sp)
2343  0064 97            	ld	xl,a
2344  0065 a612          	ld	a,#18
2345  0067 42            	mul	x,a
2346  0068 de000b        	ldw	x,(_COG_parameters+11,x)
2347  006b 1301          	cpw	x,(OFST-1,sp)
2348  006d 22b5          	jrugt	L765
2349                     ; 528 }
2352  006f 5b03          	addw	sp,#3
2353  0071 81            	ret	
2400                     ; 537 static void nothing_frame (uint8_t EPD_type_index) {
2401                     .text:	section	.text,new
2402  0000               L72_nothing_frame:
2404  0000 88            	push	a
2405  0001 89            	pushw	x
2406       00000002      OFST:	set	2
2409                     ; 539 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2411  0002 5f            	clrw	x
2413  0003 200d          	jra	L126
2414  0005               L516:
2415                     ; 540 		data_line_even[i]=NOTHING;
2417  0005 1e01          	ldw	x,(OFST-1,sp)
2418  0007 a655          	ld	a,#85
2419  0009 72d70007      	ld	([L12_data_line_even.w],x),a
2420                     ; 541 		data_line_odd[i]=NOTHING;
2422  000d 72d70005      	ld	([L32_data_line_odd.w],x),a
2423                     ; 539 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2425  0011 5c            	incw	x
2426  0012               L126:
2427  0012 1f01          	ldw	(OFST-1,sp),x
2430  0014 7b03          	ld	a,(OFST+1,sp)
2431  0016 97            	ld	xl,a
2432  0017 a612          	ld	a,#18
2433  0019 42            	mul	x,a
2434  001a de0009        	ldw	x,(_COG_parameters+9,x)
2435  001d 1301          	cpw	x,(OFST-1,sp)
2436  001f 22e4          	jrugt	L516
2437                     ; 543 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2439  0021 5f            	clrw	x
2441  0022 203c          	jra	L136
2442  0024               L526:
2443                     ; 549 		data_line_scan[(i>>2)]=SCAN_TABLE[(i%4)];
2445  0024 7b02          	ld	a,(OFST+0,sp)
2446  0026 a403          	and	a,#3
2447  0028 5f            	clrw	x
2448  0029 97            	ld	xl,a
2449  002a d60036        	ld	a,(_SCAN_TABLE,x)
2450  002d 1e01          	ldw	x,(OFST-1,sp)
2451  002f 54            	srlw	x
2452  0030 54            	srlw	x
2453  0031 72d70003      	ld	([L52_data_line_scan.w],x),a
2454                     ; 552 		EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
2456  0035 7b03          	ld	a,(OFST+1,sp)
2457  0037 97            	ld	xl,a
2458  0038 a612          	ld	a,#18
2459  003a 42            	mul	x,a
2460  003b d6000d        	ld	a,(_COG_parameters+13,x)
2461  003e 5f            	clrw	x
2462  003f 97            	ld	xl,a
2463  0040 89            	pushw	x
2464  0041 ae0009        	ldw	x,#L51_COG_Line
2465  0044 89            	pushw	x
2466  0045 a60a          	ld	a,#10
2467  0047 cd0000        	call	_EPD_SPIWriteData
2469  004a 5b04          	addw	sp,#4
2470                     ; 555 		EPD_SPIWriteCommand (0x02, 0x07);
2472  004c ae0007        	ldw	x,#7
2473  004f a602          	ld	a,#2
2474  0051 95            	ld	xh,a
2475  0052 cd0000        	call	_EPD_SPIWriteCommand
2477                     ; 557 		data_line_scan[(i>>2)]=0;
2479  0055 1e01          	ldw	x,(OFST-1,sp)
2480  0057 54            	srlw	x
2481  0058 54            	srlw	x
2482  0059 726f0003      	clr	([L52_data_line_scan.w],x)
2483                     ; 543 	for (i = 0; i < COG_parameters[EPD_type_index].vertical_size; i++) {
2485  005d 1e01          	ldw	x,(OFST-1,sp)
2486  005f 5c            	incw	x
2487  0060               L136:
2488  0060 1f01          	ldw	(OFST-1,sp),x
2491  0062 7b03          	ld	a,(OFST+1,sp)
2492  0064 97            	ld	xl,a
2493  0065 a612          	ld	a,#18
2494  0067 42            	mul	x,a
2495  0068 de000b        	ldw	x,(_COG_parameters+11,x)
2496  006b 1301          	cpw	x,(OFST-1,sp)
2497  006d 22b5          	jrugt	L526
2498                     ; 559 }
2501  006f 5b03          	addw	sp,#3
2502  0071 81            	ret	
2557                     ; 561 void nothing_frame_line_by_line (uint8_t EPD_type_index, uint16_t y) {
2558                     .text:	section	.text,new
2559  0000               _nothing_frame_line_by_line:
2561  0000 88            	push	a
2562  0001 89            	pushw	x
2563       00000002      OFST:	set	2
2566                     ; 564 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2568  0002 5f            	clrw	x
2570  0003 200d          	jra	L166
2571  0005               L556:
2572                     ; 565 		data_line_even[i] = NOTHING;
2574  0005 1e01          	ldw	x,(OFST-1,sp)
2575  0007 a655          	ld	a,#85
2576  0009 72d70007      	ld	([L12_data_line_even.w],x),a
2577                     ; 566 		data_line_odd[i] = NOTHING;
2579  000d 72d70005      	ld	([L32_data_line_odd.w],x),a
2580                     ; 564 	for (i = 0; i <  COG_parameters[EPD_type_index].horizontal_size; i++) {
2582  0011 5c            	incw	x
2583  0012               L166:
2584  0012 1f01          	ldw	(OFST-1,sp),x
2587  0014 7b03          	ld	a,(OFST+1,sp)
2588  0016 97            	ld	xl,a
2589  0017 a612          	ld	a,#18
2590  0019 42            	mul	x,a
2591  001a de0009        	ldw	x,(_COG_parameters+9,x)
2592  001d 1301          	cpw	x,(OFST-1,sp)
2593  001f 22e4          	jrugt	L556
2594                     ; 570 	data_line_scan[(y >> 2)] = SCAN_TABLE[(y % 4)];
2596  0021 7b07          	ld	a,(OFST+5,sp)
2597  0023 a403          	and	a,#3
2598  0025 5f            	clrw	x
2599  0026 97            	ld	xl,a
2600  0027 d60036        	ld	a,(_SCAN_TABLE,x)
2601  002a 1e06          	ldw	x,(OFST+4,sp)
2602  002c 54            	srlw	x
2603  002d 54            	srlw	x
2604  002e 72d70003      	ld	([L52_data_line_scan.w],x),a
2605                     ; 573 	EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
2607  0032 7b03          	ld	a,(OFST+1,sp)
2608  0034 97            	ld	xl,a
2609  0035 a612          	ld	a,#18
2610  0037 42            	mul	x,a
2611  0038 d6000d        	ld	a,(_COG_parameters+13,x)
2612  003b 5f            	clrw	x
2613  003c 97            	ld	xl,a
2614  003d 89            	pushw	x
2615  003e ae0009        	ldw	x,#L51_COG_Line
2616  0041 89            	pushw	x
2617  0042 a60a          	ld	a,#10
2618  0044 cd0000        	call	_EPD_SPIWriteData
2620  0047 5b04          	addw	sp,#4
2621                     ; 576 	EPD_SPIWriteCommand (0x02, 0x07);
2623  0049 ae0007        	ldw	x,#7
2624  004c a602          	ld	a,#2
2625  004e 95            	ld	xh,a
2626  004f cd0000        	call	_EPD_SPIWriteCommand
2628                     ; 578 	data_line_scan[(y >> 2)] = 0;
2630  0052 1e06          	ldw	x,(OFST+4,sp)
2631  0054 54            	srlw	x
2632  0055 54            	srlw	x
2633  0056 726f0003      	clr	([L52_data_line_scan.w],x)
2634                     ; 579 }
2637  005a 5b03          	addw	sp,#3
2638  005c 81            	ret	
2681                     ; 588 static void dummy_line(uint8_t EPD_type_index) {
2682                     .text:	section	.text,new
2683  0000               L566_dummy_line:
2685  0000 88            	push	a
2686  0001 88            	push	a
2687       00000001      OFST:	set	1
2690                     ; 590 	for (i = 0; i < (COG_parameters[EPD_type_index].vertical_size/8); i++) {
2692  0002 0f01          	clr	(OFST+0,sp)
2694  0004 202a          	jra	L717
2695  0006               L317:
2696                     ; 591 		switch(EPD_type_index) {
2698  0006 7b02          	ld	a,(OFST+1,sp)
2700                     ; 600 				break;
2701  0008 2708          	jreq	L766
2702  000a 4a            	dec	a
2703  000b 270f          	jreq	L176
2704  000d 4a            	dec	a
2705  000e 2716          	jreq	L376
2706  0010 201c          	jra	L527
2707  0012               L766:
2708                     ; 592 			case EPD_144:
2708                     ; 593 				COG_Line.line_data_by_size.line_data_for_144.scan[i]=0x00;
2710  0012 7b01          	ld	a,(OFST+0,sp)
2711  0014 5f            	clrw	x
2712  0015 97            	ld	xl,a
2713  0016 724f0019      	clr	(L51_COG_Line+16,x)
2714                     ; 594 				break;
2716  001a 2012          	jra	L527
2717  001c               L176:
2718                     ; 595 			case EPD_200:
2718                     ; 596 				COG_Line.line_data_by_size.line_data_for_200.scan[i]=0x00;
2720  001c 7b01          	ld	a,(OFST+0,sp)
2721  001e 5f            	clrw	x
2722  001f 97            	ld	xl,a
2723  0020 724f0023      	clr	(L51_COG_Line+26,x)
2724                     ; 597 				break;
2726  0024 2008          	jra	L527
2727  0026               L376:
2728                     ; 598 			case EPD_270:
2728                     ; 599 				COG_Line.line_data_by_size.line_data_for_270.scan[i]=0x00;
2730  0026 7b01          	ld	a,(OFST+0,sp)
2731  0028 5f            	clrw	x
2732  0029 97            	ld	xl,a
2733  002a 724f002b      	clr	(L51_COG_Line+34,x)
2734                     ; 600 				break;
2736  002e               L527:
2737                     ; 590 	for (i = 0; i < (COG_parameters[EPD_type_index].vertical_size/8); i++) {
2739  002e 0c01          	inc	(OFST+0,sp)
2740  0030               L717:
2743  0030 7b02          	ld	a,(OFST+1,sp)
2744  0032 97            	ld	xl,a
2745  0033 a612          	ld	a,#18
2746  0035 42            	mul	x,a
2747  0036 de000b        	ldw	x,(_COG_parameters+11,x)
2748  0039 54            	srlw	x
2749  003a 54            	srlw	x
2750  003b 54            	srlw	x
2751  003c 7b01          	ld	a,(OFST+0,sp)
2752  003e 905f          	clrw	y
2753  0040 9097          	ld	yl,a
2754  0042 90bf00        	ldw	c_y,y
2755  0045 b300          	cpw	x,c_y
2756  0047 22bd          	jrugt	L317
2757                     ; 608 	EPD_SPIWriteData (0x0A, (uint8_t *)&COG_Line.uint8, COG_parameters[EPD_type_index].data_line_size);
2759  0049 7b02          	ld	a,(OFST+1,sp)
2760  004b 97            	ld	xl,a
2761  004c a612          	ld	a,#18
2762  004e 42            	mul	x,a
2763  004f d6000d        	ld	a,(_COG_parameters+13,x)
2764  0052 5f            	clrw	x
2765  0053 97            	ld	xl,a
2766  0054 89            	pushw	x
2767  0055 ae0009        	ldw	x,#L51_COG_Line
2768  0058 89            	pushw	x
2769  0059 a60a          	ld	a,#10
2770  005b cd0000        	call	_EPD_SPIWriteData
2772  005e 5b04          	addw	sp,#4
2773                     ; 611 	EPD_SPIWriteCommand (0x02, 0x07);
2775  0060 ae0007        	ldw	x,#7
2776  0063 a602          	ld	a,#2
2777  0065 95            	ld	xh,a
2778  0066 cd0000        	call	_EPD_SPIWriteCommand
2780                     ; 612 }
2783  0069 85            	popw	x
2784  006a 81            	ret	
2838                     ; 620 uint8_t EPD_PowerOff ( uint8_t EPD_type_index ) {
2839                     .text:	section	.text,new
2840  0000               _EPD_PowerOff:
2842  0000 88            	push	a
2843       00000001      OFST:	set	1
2846                     ; 622 	nothing_frame (EPD_type_index);
2848  0001 cd0000        	call	L72_nothing_frame
2850                     ; 624 	EPD_Waitms (25);
2852  0004 ae0019        	ldw	x,#25
2853  0007 cd00eb        	call	LC015
2854                     ; 625 	EPD_BORDER_CLR();
2856  000a cd00fa        	call	LC017
2857                     ; 626 	EPD_PANEL_OFF();
2859  000d 4b20          	push	#32
2860  000f ae500f        	ldw	x,#20495
2861  0012 cd0000        	call	_GPIO_ResetBits
2863  0015 ae00c8        	ldw	x,#200
2864  0018 84            	pop	a
2865                     ; 628 	EPD_Waitms (200);
2867  0019 cd00eb        	call	LC015
2868                     ; 629 	EPD_BORDER_SET();
2870  001c 4b40          	push	#64
2871  001e ae500f        	ldw	x,#20495
2872  0021 cd0000        	call	_GPIO_SetBits
2874  0024 84            	pop	a
2875                     ; 630 	EPD_PANEL_ON();
2877  0025 4b20          	push	#32
2878  0027 ae500f        	ldw	x,#20495
2879  002a cd0000        	call	_GPIO_SetBits
2881  002d 84            	pop	a
2882                     ; 633 	data = EPD_SPIReadCommand( 0x0F );
2884  002e a60f          	ld	a,#15
2885  0030 cd0000        	call	_EPD_SPIReadCommand
2887  0033 6b01          	ld	(OFST+0,sp),a
2888                     ; 634 	if ( (data & 0x40) == 0x00 ) {
2890  0035 a540          	bcp	a,#64
2891  0037 2605          	jrne	L747
2892                     ; 635 		return ERROR_BUSY;
2894  0039 a6f0          	ld	a,#240
2897  003b 5b01          	addw	sp,#1
2898  003d 81            	ret	
2899  003e               L747:
2900                     ; 639 	EPD_SPIWriteCommand (0x03, 0x01);
2902  003e ae0001        	ldw	x,#1
2903  0041 a603          	ld	a,#3
2904  0043 95            	ld	xh,a
2905  0044 cd0000        	call	_EPD_SPIWriteCommand
2907                     ; 642 	EPD_SPIWriteCommand (0x02, 0x05);
2909  0047 ae0005        	ldw	x,#5
2910  004a a602          	ld	a,#2
2911  004c 95            	ld	xh,a
2912  004d cd0000        	call	_EPD_SPIWriteCommand
2914                     ; 645 	EPD_SPIWriteCommand (0x05, 0x0E);
2916  0050 ae000e        	ldw	x,#14
2917  0053 cd00f4        	call	LC016
2919                     ; 648 	EPD_SPIWriteCommand (0x05, 0x02);
2921  0056 ae0002        	ldw	x,#2
2922  0059 cd00f4        	call	LC016
2924                     ; 651 	EPD_SPIWriteCommand (0x05, 0x00);
2926  005c 5f            	clrw	x
2927  005d cd00f4        	call	LC016
2929                     ; 654 	EPD_SPIWriteCommand (0x07, 0x0D);
2931  0060 ae000d        	ldw	x,#13
2932  0063 a607          	ld	a,#7
2933  0065 95            	ld	xh,a
2934  0066 cd0000        	call	_EPD_SPIWriteCommand
2936                     ; 657 	EPD_SPIWriteCommand (0x04, 0x83);
2938  0069 ae0083        	ldw	x,#131
2939  006c a604          	ld	a,#4
2940  006e 95            	ld	xh,a
2941  006f cd0000        	call	_EPD_SPIWriteCommand
2943                     ; 659 	EPD_Waitms (120);
2945  0072 ae0078        	ldw	x,#120
2946  0075 ad74          	call	LC015
2947                     ; 662 	EPD_SPIWriteCommand (0x04, 0x00);
2949  0077 5f            	clrw	x
2950  0078 a604          	ld	a,#4
2951  007a 95            	ld	xh,a
2952  007b cd0000        	call	_EPD_SPIWriteCommand
2954                     ; 666 	EPD_PWR_OFF();
2956  007e 4b01          	push	#1
2957  0080 ae500a        	ldw	x,#20490
2958  0083 cd0000        	call	_GPIO_ResetBits
2960  0086 84            	pop	a
2961                     ; 667 	EPD_RST_CLR();
2963  0087 4b08          	push	#8
2964  0089 ae5005        	ldw	x,#20485
2965  008c cd0000        	call	_GPIO_ResetBits
2967  008f 84            	pop	a
2968                     ; 669 	EPD_BORDER_CLR();
2970  0090 ad68          	call	LC017
2971                     ; 670 	EPD_PANEL_OFF();
2973  0092 4b20          	push	#32
2974  0094 ae500f        	ldw	x,#20495
2975  0097 cd0000        	call	_GPIO_ResetBits
2977  009a 84            	pop	a
2978                     ; 671 	EPD_SPI_DMADeInitialize();
2980  009b cd0000        	call	_EPD_SPI_DMADeInitialize
2982                     ; 672 	EPD_SPI_Detach();
2984  009e cd0000        	call	_EPD_SPI_Detach
2986                     ; 673 	EPD_NCS_CLR();	
2988  00a1 4b10          	push	#16
2989  00a3 ae5005        	ldw	x,#20485
2990  00a6 cd0000        	call	_GPIO_ResetBits
2992  00a9 84            	pop	a
2993                     ; 674 	EPD_SI_CLR();
2995  00aa 4b40          	push	#64
2996  00ac ae5005        	ldw	x,#20485
2997  00af cd0000        	call	_GPIO_ResetBits
2999  00b2 84            	pop	a
3000                     ; 675 	EPD_SCK_CLR();
3002  00b3 4b20          	push	#32
3003  00b5 ae5005        	ldw	x,#20485
3004  00b8 cd0000        	call	_GPIO_ResetBits
3006  00bb ae000a        	ldw	x,#10
3007  00be 84            	pop	a
3008                     ; 679 	EPD_Waitms (10);
3010  00bf ad2a          	call	LC015
3011                     ; 681 	for ( y ^= y; y < 10; ++y ) {
3013  00c1 0f01          	clr	(OFST+0,sp)
3014  00c3               L157:
3015                     ; 682 		EPD_DISCHARGE_SET();
3017  00c3 4b10          	push	#16
3018  00c5 ae500f        	ldw	x,#20495
3019  00c8 cd0000        	call	_GPIO_SetBits
3021  00cb ae000a        	ldw	x,#10
3022  00ce 84            	pop	a
3023                     ; 683 		EPD_Waitms (10);
3025  00cf ad1a          	call	LC015
3026                     ; 684 		EPD_DISCHARGE_CLR();
3028  00d1 4b10          	push	#16
3029  00d3 ae500f        	ldw	x,#20495
3030  00d6 cd0000        	call	_GPIO_ResetBits
3032  00d9 ae000a        	ldw	x,#10
3033  00dc 84            	pop	a
3034                     ; 685 		EPD_Waitms (10);
3036  00dd ad0c          	call	LC015
3037                     ; 681 	for ( y ^= y; y < 10; ++y ) {
3039  00df 0c01          	inc	(OFST+0,sp)
3042  00e1 7b01          	ld	a,(OFST+0,sp)
3043  00e3 a10a          	cp	a,#10
3044  00e5 25dc          	jrult	L157
3045                     ; 688 	return RES_OK;
3047  00e7 4f            	clr	a
3050  00e8 5b01          	addw	sp,#1
3051  00ea 81            	ret	
3052  00eb               LC015:
3053  00eb 89            	pushw	x
3054  00ec 5f            	clrw	x
3055  00ed 89            	pushw	x
3056  00ee cd0000        	call	_EPD_Waitms
3058  00f1 5b04          	addw	sp,#4
3059  00f3 81            	ret	
3060  00f4               LC016:
3061  00f4 a605          	ld	a,#5
3062  00f6 95            	ld	xh,a
3063  00f7 cc0000        	jp	_EPD_SPIWriteCommand
3064  00fa               LC017:
3065  00fa 4b40          	push	#64
3066  00fc ae500f        	ldw	x,#20495
3067  00ff cd0000        	call	_GPIO_ResetBits
3069  0102 84            	pop	a
3070  0103 81            	ret	
3416                     	switch	.bss
3417  0003               L52_data_line_scan:
3418  0003 0000          	ds.b	2
3419  0005               L32_data_line_odd:
3420  0005 0000          	ds.b	2
3421  0007               L12_data_line_even:
3422  0007 0000          	ds.b	2
3423  0009               L51_COG_Line:
3424  0009 000000000000  	ds.b	111
3425                     	xdef	_nothing_frame_line_by_line
3426                     	xdef	_black_frame
3427                     	xdef	_white_frame
3428                     	xdef	_EPD_ScanLine
3429                     	xdef	_EPD_CleanScreen
3430                     	xdef	_COG_driver_EPDtype_select
3431                     	xdef	_EPD_PowerOff
3432                     	xdef	_EPD_display_from_array_prt
3433                     	xdef	_EPD_InitDriver
3434                     	xdef	_EPD_PowerOn
3435                     	xdef	_EPD_Init
3436                     	xdef	_SCAN_TABLE
3437                     	xdef	_COG_parameters
3438                     	xref	_EPD_SPI_Detach
3439                     	xref	_EPD_SPI_Attach
3440                     	xref	_EPD_SPI_DMADeInitialize
3441                     	xref	_EPD_SPIReadCOGID
3442                     	xref	_EPD_SPIReadCommand
3443                     	xref	_EPD_Waitms
3444                     	xref	_EPD_SPIWriteCommand
3445                     	xref	_EPD_SPIWriteData
3446                     	xref	_EPD_InitDisplayHardware
3447                     	xref	_GPIO_ResetBits
3448                     	xref	_GPIO_SetBits
3449                     	xref.b	c_x
3450                     	xref.b	c_y
3470                     	xref	c_imul
3471                     	end
