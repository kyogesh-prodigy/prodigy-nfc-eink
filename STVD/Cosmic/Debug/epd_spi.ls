   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  79                     .const:	section	.text
  80  0000               L6:
  81  0000 00000100      	dc.l	256
  82                     ; 25 void SPI_BufferInit( void ) {
  83                     	scross	off
  84                     .text:	section	.text,new
  85  0000               _SPI_BufferInit:
  87  0000 5204          	subw	sp,#4
  88       00000004      OFST:	set	4
  91                     ; 27 	SPI_TxBuffer.in ^= SPI_TxBuffer.in;
  93  0002 5f            	clrw	x
  94  0003 cf0000        	ldw	L3_SPI_TxBuffer,x
  95                     ; 28   SPI_TxBuffer.out ^= SPI_TxBuffer.out;
  97  0006 cf0002        	ldw	L3_SPI_TxBuffer+2,x
  98                     ; 29 	for (i ^= i; i < SPI_BUFFER_SIZE; ++i) {
 100  0009 1f03          	ldw	(OFST-1,sp),x
 101  000b 1f01          	ldw	(OFST-3,sp),x
 102  000d               L73:
 103                     ; 30 		SPI_TxBuffer.buffer[i] ^= SPI_TxBuffer.buffer[i];
 105  000d 1e03          	ldw	x,(OFST-1,sp)
 106  000f 724f0004      	clr	(L3_SPI_TxBuffer+4,x)
 107                     ; 29 	for (i ^= i; i < SPI_BUFFER_SIZE; ++i) {
 109  0013 96            	ldw	x,sp
 110  0014 5c            	incw	x
 111  0015 a601          	ld	a,#1
 112  0017 cd0000        	call	c_lgadc
 116  001a 96            	ldw	x,sp
 117  001b 5c            	incw	x
 118  001c cd0000        	call	c_ltor
 120  001f ae0000        	ldw	x,#L6
 121  0022 cd0000        	call	c_lcmp
 123  0025 25e6          	jrult	L73
 124                     ; 32 }
 127  0027 5b04          	addw	sp,#4
 128  0029 81            	ret	
 157                     ; 40 void EPD_SPI_Initialize( void ) {
 158                     .text:	section	.text,new
 159  0000               _EPD_SPI_Initialize:
 163                     ; 41 	SPI_DeInit( SPI );
 165  0000 ae5200        	ldw	x,#20992
 166  0003 cd0000        	call	_SPI_DeInit
 168                     ; 43 	CLK_PeripheralClockConfig( SPI_CLOCK, ENABLE );
 170  0006 ae0001        	ldw	x,#1
 171  0009 a604          	ld	a,#4
 172  000b 95            	ld	xh,a
 173  000c cd0000        	call	_CLK_PeripheralClockConfig
 175                     ; 45 	GPIO_Init( SPI_PORT, SPI_MOSI_PIN | SPI_NSS_PIN | SPI_SCK_PIN, GPIO_Mode_Out_PP_Low_Slow ); 
 177  000f 4bc0          	push	#192
 178  0011 4b70          	push	#112
 179  0013 ae5005        	ldw	x,#20485
 180  0016 cd0000        	call	_GPIO_Init
 182  0019 85            	popw	x
 183                     ; 46 	GPIO_Init( SPI_PORT, SPI_MISO_PIN, GPIO_Mode_In_FL_No_IT );
 185  001a 4b00          	push	#0
 186  001c 4b80          	push	#128
 187  001e ae5005        	ldw	x,#20485
 188  0021 cd0000        	call	_GPIO_Init
 190  0024 85            	popw	x
 191                     ; 48 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_SCK_PIN, ENABLE );
 193  0025 4b01          	push	#1
 194  0027 4b20          	push	#32
 195  0029 ae5005        	ldw	x,#20485
 196  002c cd0000        	call	_GPIO_ExternalPullUpConfig
 198  002f 85            	popw	x
 199                     ; 49 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MOSI_PIN, ENABLE );
 201  0030 4b01          	push	#1
 202  0032 4b40          	push	#64
 203  0034 ae5005        	ldw	x,#20485
 204  0037 cd0000        	call	_GPIO_ExternalPullUpConfig
 206  003a 85            	popw	x
 207                     ; 50 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MISO_PIN, ENABLE );
 209  003b 4b01          	push	#1
 210  003d 4b80          	push	#128
 211  003f ae5005        	ldw	x,#20485
 212  0042 cd0000        	call	_GPIO_ExternalPullUpConfig
 214  0045 85            	popw	x
 215                     ; 52 	SPI_Init(
 215                     ; 53 		SPI, 
 215                     ; 54 		SPI_FirstBit_MSB,
 215                     ; 55 		SPI_BaudRatePrescaler_2,
 215                     ; 56 		SPI_Mode_Master, 
 215                     ; 57 		SPI_CPOL_Low,
 215                     ; 58 		SPI_CPHA_1Edge, 
 215                     ; 59 		SPI_Direction_2Lines_FullDuplex,
 215                     ; 60 		SPI_NSS_Soft, 
 215                     ; 61 		0x07
 215                     ; 62 	);
 217  0046 4b07          	push	#7
 218  0048 4b02          	push	#2
 219  004a 4b00          	push	#0
 220  004c 4b00          	push	#0
 221  004e 4b00          	push	#0
 222  0050 4b04          	push	#4
 223  0052 4b00          	push	#0
 224  0054 4b00          	push	#0
 225  0056 ae5200        	ldw	x,#20992
 226  0059 cd0000        	call	_SPI_Init
 228  005c 5b08          	addw	sp,#8
 229                     ; 64 	SPI_ITConfig( SPI, SPI_IT_TXE, DISABLE );
 231  005e 4b00          	push	#0
 232  0060 4b17          	push	#23
 233  0062 ae5200        	ldw	x,#20992
 234  0065 cd0000        	call	_SPI_ITConfig
 236  0068 85            	popw	x
 237                     ; 65 }
 240  0069 81            	ret	
 269                     ; 72 void EPD_SPI_DeInitialize( void ) {
 270                     .text:	section	.text,new
 271  0000               _EPD_SPI_DeInitialize:
 275                     ; 73 	SPI_DeInit( SPI );
 277  0000 ae5200        	ldw	x,#20992
 278  0003 cd0000        	call	_SPI_DeInit
 280                     ; 75 	CLK_PeripheralClockConfig( SPI_CLOCK, DISABLE );
 282  0006 5f            	clrw	x
 283  0007 a604          	ld	a,#4
 284  0009 95            	ld	xh,a
 285  000a cd0000        	call	_CLK_PeripheralClockConfig
 287                     ; 77 	GPIO_Init( SPI_PORT, SPI_MOSI_PIN | SPI_NSS_PIN | SPI_SCK_PIN | SPI_MISO_PIN, GPIO_Mode_In_FL_No_IT );
 289  000d 4b00          	push	#0
 290  000f 4bf0          	push	#240
 291  0011 ae5005        	ldw	x,#20485
 292  0014 cd0000        	call	_GPIO_Init
 294  0017 85            	popw	x
 295                     ; 79 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_SCK_PIN, DISABLE );
 297  0018 4b00          	push	#0
 298  001a 4b20          	push	#32
 299  001c ae5005        	ldw	x,#20485
 300  001f cd0000        	call	_GPIO_ExternalPullUpConfig
 302  0022 85            	popw	x
 303                     ; 80 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MOSI_PIN, DISABLE );
 305  0023 4b00          	push	#0
 306  0025 4b40          	push	#64
 307  0027 ae5005        	ldw	x,#20485
 308  002a cd0000        	call	_GPIO_ExternalPullUpConfig
 310  002d 85            	popw	x
 311                     ; 81 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MISO_PIN, DISABLE );
 313  002e 4b00          	push	#0
 314  0030 4b80          	push	#128
 315  0032 ae5005        	ldw	x,#20485
 316  0035 cd0000        	call	_GPIO_ExternalPullUpConfig
 318  0038 85            	popw	x
 319                     ; 83 	SPI_Cmd( SPI, DISABLE );
 321  0039 4b00          	push	#0
 322  003b ae5200        	ldw	x,#20992
 323  003e cd0000        	call	_SPI_Cmd
 325  0041 84            	pop	a
 326                     ; 84 }
 329  0042 81            	ret	
 353                     ; 86 void EPD_SPI_Attach(void) {
 354                     .text:	section	.text,new
 355  0000               _EPD_SPI_Attach:
 359                     ; 87 	SPI_Cmd( SPI, ENABLE ) ;
 361  0000 4b01          	push	#1
 362  0002 ae5200        	ldw	x,#20992
 363  0005 cd0000        	call	_SPI_Cmd
 365  0008 84            	pop	a
 366                     ; 88 }
 369  0009 81            	ret	
 393                     ; 90 void EPD_SPI_Detach(void) {
 394                     .text:	section	.text,new
 395  0000               _EPD_SPI_Detach:
 399                     ; 91 	SPI_Cmd( SPI, DISABLE ) ;
 401  0000 4b00          	push	#0
 402  0002 ae5200        	ldw	x,#20992
 403  0005 cd0000        	call	_SPI_Cmd
 405  0008 84            	pop	a
 406                     ; 92 }
 409  0009 81            	ret	
 439                     ; 99 void EPD_SPI_DMAInitialize( void ) {
 440                     .text:	section	.text,new
 441  0000               _EPD_SPI_DMAInitialize:
 445                     ; 101   DMA_GlobalDeInit();
 447  0000 cd0000        	call	_DMA_GlobalDeInit
 449                     ; 104 	DMA_DeInit( SPI_DMA_TX_CHANNEL );
 451  0003 ae5089        	ldw	x,#20617
 452  0006 cd0000        	call	_DMA_DeInit
 454                     ; 106 	CLK_PeripheralClockConfig(SPI_DMA_CLOCK, ENABLE);
 456  0009 ae0001        	ldw	x,#1
 457  000c a614          	ld	a,#20
 458  000e 95            	ld	xh,a
 459  000f cd0000        	call	_CLK_PeripheralClockConfig
 461                     ; 108 	DMA_Init(
 461                     ; 109 		SPI_DMA_TX_CHANNEL,
 461                     ; 110 		(uint16_t) SPI_TxBuffer.buffer,
 461                     ; 111 		SPI_DR_ADDRESS,
 461                     ; 112 		SPI_DMA_BUFFER_SIZE,
 461                     ; 113 		DMA_DIR_MemoryToPeripheral,
 461                     ; 114 		DMA_Mode_Normal,
 461                     ; 115 		DMA_MemoryIncMode_Inc,
 461                     ; 116 		DMA_Priority_VeryHigh,
 461                     ; 117 		DMA_MemoryDataSize_Byte
 461                     ; 118 	);
 463  0012 4b00          	push	#0
 464  0014 4b30          	push	#48
 465  0016 4b20          	push	#32
 466  0018 4b00          	push	#0
 467  001a 4b08          	push	#8
 468  001c 4b00          	push	#0
 469  001e ae5204        	ldw	x,#20996
 470  0021 89            	pushw	x
 471  0022 ae0004        	ldw	x,#L3_SPI_TxBuffer+4
 472  0025 cd0000        	call	c_uitolx
 474  0028 be02          	ldw	x,c_lreg+2
 475  002a 89            	pushw	x
 476  002b be00          	ldw	x,c_lreg
 477  002d 89            	pushw	x
 478  002e ae5089        	ldw	x,#20617
 479  0031 cd0000        	call	_DMA_Init
 481  0034 5b0c          	addw	sp,#12
 482                     ; 121   DMA_GlobalCmd(ENABLE);
 484  0036 a601          	ld	a,#1
 486                     ; 122 }
 489  0038 cc0000        	jp	_DMA_GlobalCmd
 515                     ; 129 void EPD_SPI_DMADeInitialize( void ) {
 516                     .text:	section	.text,new
 517  0000               _EPD_SPI_DMADeInitialize:
 521                     ; 130 	CLK_PeripheralClockConfig(SPI_DMA_CLOCK, DISABLE);
 523  0000 5f            	clrw	x
 524  0001 a614          	ld	a,#20
 525  0003 95            	ld	xh,a
 526  0004 cd0000        	call	_CLK_PeripheralClockConfig
 528                     ; 132 	DMA_DeInit(SPI_DMA_TX_CHANNEL);
 530  0007 ae5089        	ldw	x,#20617
 532                     ; 133 }
 535  000a cc0000        	jp	_DMA_DeInit
 590                     ; 135 void EPD_SPI_RecvData( uint8_t  address, uint8_t  *data, uint16_t  size ) {
 591                     .text:	section	.text,new
 592  0000               _EPD_SPI_RecvData:
 594  0000 88            	push	a
 595  0001 89            	pushw	x
 596       00000002      OFST:	set	2
 599                     ; 137 	EPD_NCS_SET() ;
 601  0002 cd00ab        	call	LC006
 602                     ; 138 	EPD_NCS_CLR() ;
 604  0005 4b10          	push	#16
 605  0007 ae5005        	ldw	x,#20485
 606  000a cd0000        	call	_GPIO_ResetBits
 608  000d 84            	pop	a
 609                     ; 140 	SPI_SendData( SPI, ((address << 1) | 0x01) ) ;
 611  000e 7b03          	ld	a,(OFST+1,sp)
 612  0010 48            	sll	a
 613  0011 aa01          	or	a,#1
 614  0013 88            	push	a
 615  0014 ae5200        	ldw	x,#20992
 616  0017 cd0000        	call	_SPI_SendData
 618  001a ae009f        	ldw	x,#159
 619  001d 84            	pop	a
 620                     ; 141 	cnt = ERR_TIMEOUT;
 622  001e 1f01          	ldw	(OFST-1,sp),x
 624  0020 2008          	jra	L351
 625  0022               L741:
 626                     ; 143 		if (cnt-- == 0) {
 628  0022 1e01          	ldw	x,(OFST-1,sp)
 629  0024 5a            	decw	x
 630  0025 1f01          	ldw	(OFST-1,sp),x
 631  0027 5c            	incw	x
 632                     ; 144 			SPI_ClearFlag( SPI, SPI_FLAG_BSY );
 634                     ; 145 			EPD_NCS_SET();
 636                     ; 146 			return;
 638  0028 2743          	jreq	LC003
 639  002a               L351:
 640                     ; 142 	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
 642  002a ad67          	call	LC004
 643  002c 27f4          	jreq	L741
 644                     ; 149 	cnt = ERR_TIMEOUT;
 646  002e ae009f        	ldw	x,#159
 647  0031 1f01          	ldw	(OFST-1,sp),x
 649  0033 201c          	jra	L561
 650  0035               L161:
 651                     ; 151 		SPI_ReceiveData( SPI );
 653  0035 ae5200        	ldw	x,#20992
 654  0038 cd0000        	call	_SPI_ReceiveData
 656                     ; 152 		if (cnt-- == 0) {
 658  003b 1e01          	ldw	x,(OFST-1,sp)
 659  003d 5a            	decw	x
 660  003e 1f01          	ldw	(OFST-1,sp),x
 661  0040 5c            	incw	x
 662  0041 260e          	jrne	L561
 663                     ; 153 			SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
 665  0043               LC002:
 667  0043 4b01          	push	#1
 669  0045               LC001:
 670  0045 ae5200        	ldw	x,#20992
 671  0048 cd0000        	call	_SPI_ClearFlag
 672  004b 84            	pop	a
 673                     ; 154 			EPD_NCS_SET();
 676                     ; 155 			return;
 677  004c               L651:
 682  004c ad5d          	call	LC006
 685  004e 5b03          	addw	sp,#3
 686  0050 81            	ret	
 687  0051               L561:
 688                     ; 150 	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == SET ) {
 690  0051 ad4c          	call	LC005
 691  0053 27e0          	jreq	L161
 692                     ; 159 	SPI_SendData( SPI, 0x00 ) ;
 694  0055 4b00          	push	#0
 695  0057 ae5200        	ldw	x,#20992
 696  005a cd0000        	call	_SPI_SendData
 698  005d ae009f        	ldw	x,#159
 699  0060 84            	pop	a
 700                     ; 160 	cnt = ERR_TIMEOUT;
 702  0061 1f01          	ldw	(OFST-1,sp),x
 704  0063 200c          	jra	L771
 705  0065               L371:
 706                     ; 162 		if (cnt-- == 0) {
 708  0065 1e01          	ldw	x,(OFST-1,sp)
 709  0067 5a            	decw	x
 710  0068 1f01          	ldw	(OFST-1,sp),x
 711  006a 5c            	incw	x
 712  006b 2604          	jrne	L771
 713                     ; 163 			SPI_ClearFlag( SPI, SPI_FLAG_BSY );
 715  006d               LC003:
 717  006d 4b80          	push	#128
 719                     ; 164 			EPD_NCS_SET();
 721                     ; 165 			return;
 723  006f 20d4          	jp	LC001
 724  0071               L771:
 725                     ; 161 	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
 727  0071 ad20          	call	LC004
 728  0073 27f0          	jreq	L371
 729                     ; 168 	cnt = ERR_TIMEOUT;
 731  0075 ae009f        	ldw	x,#159
 732  0078 1f01          	ldw	(OFST-1,sp),x
 734  007a 2011          	jra	L112
 735  007c               L502:
 736                     ; 170 		*data = SPI_ReceiveData( SPI ) ;
 738  007c ae5200        	ldw	x,#20992
 739  007f cd0000        	call	_SPI_ReceiveData
 741  0082 1e06          	ldw	x,(OFST+4,sp)
 742  0084 f7            	ld	(x),a
 743                     ; 171 		if (cnt-- == 0) {
 745  0085 1e01          	ldw	x,(OFST-1,sp)
 746  0087 5a            	decw	x
 747  0088 1f01          	ldw	(OFST-1,sp),x
 748  008a 5c            	incw	x
 749                     ; 172 			SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
 751                     ; 173 			EPD_NCS_SET();
 753                     ; 174 			return;
 755  008b 27b6          	jreq	LC002
 756  008d               L112:
 757                     ; 169 	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == SET ) {
 759  008d ad10          	call	LC005
 760  008f 27eb          	jreq	L502
 761                     ; 178 	EPD_NCS_SET();
 763                     ; 179  }
 765  0091 20b9          	jra	L651
 766  0093               LC004:
 767  0093 4b80          	push	#128
 768  0095 ae5200        	ldw	x,#20992
 769  0098 cd0000        	call	_SPI_GetFlagStatus
 771  009b 5b01          	addw	sp,#1
 772  009d 4a            	dec	a
 773  009e 81            	ret	
 774  009f               LC005:
 775  009f 4b01          	push	#1
 776  00a1 ae5200        	ldw	x,#20992
 777  00a4 cd0000        	call	_SPI_GetFlagStatus
 779  00a7 5b01          	addw	sp,#1
 780  00a9 4a            	dec	a
 781  00aa 81            	ret	
 782  00ab               LC006:
 783  00ab 4b10          	push	#16
 784  00ad ae5005        	ldw	x,#20485
 785  00b0 cd0000        	call	_GPIO_SetBits
 787  00b3 84            	pop	a
 788  00b4 81            	ret	
 813                     ; 182  void EPD_SPI_DMA_Enable( void ) {
 814                     .text:	section	.text,new
 815  0000               _EPD_SPI_DMA_Enable:
 819                     ; 185 	SPI_DMACmd( SPI, SPI_DMAReq_TX, ENABLE );
 821  0000 4b01          	push	#1
 822  0002 4b02          	push	#2
 823  0004 ae5200        	ldw	x,#20992
 824  0007 cd0000        	call	_SPI_DMACmd
 826  000a 85            	popw	x
 827                     ; 187 	DMA_Cmd( SPI_DMA_TX_CHANNEL, ENABLE );
 829  000b 4b01          	push	#1
 830  000d ae5089        	ldw	x,#20617
 831  0010 cd0000        	call	_DMA_Cmd
 833  0013 84            	pop	a
 834                     ; 188 }
 837  0014 81            	ret	
 864                     ; 190  void EPD_SPI_DMA_Disable( void ) {
 865                     .text:	section	.text,new
 866  0000               _EPD_SPI_DMA_Disable:
 870                     ; 193 	SPI_DMACmd( SPI, SPI_DMAReq_TX, DISABLE );
 872  0000 4b00          	push	#0
 873  0002 4b02          	push	#2
 874  0004 ae5200        	ldw	x,#20992
 875  0007 cd0000        	call	_SPI_DMACmd
 877  000a 85            	popw	x
 878                     ; 195 	DMA_Cmd( SPI_DMA_TX_CHANNEL, DISABLE );
 880  000b 4b00          	push	#0
 881  000d ae5089        	ldw	x,#20617
 882  0010 cd0000        	call	_DMA_Cmd
 884  0013 ae0402        	ldw	x,#1026
 885  0016 84            	pop	a
 886                     ; 197 	DMA_ClearFlag( SPI_DMA_TX_FLAG );
 889                     ; 198 }
 892  0017 cc0000        	jp	_DMA_ClearFlag
1030                     ; 210 void EPD_SPI_DMA_SendData ( uint8_t address, uint8_t *data, uint16_t size ) {
1031                     .text:	section	.text,new
1032  0000               _EPD_SPI_DMA_SendData:
1034  0000 88            	push	a
1035  0001 520a          	subw	sp,#10
1036       0000000a      OFST:	set	10
1039                     ; 211 	struct SPI_Buffer *ptr = &SPI_TxBuffer;
1041  0003 ae0000        	ldw	x,#L3_SPI_TxBuffer
1042  0006 1f03          	ldw	(OFST-7,sp),x
1043                     ; 215 	EPD_NCS_SET() ;
1045  0008 cd010c        	call	LC010
1046                     ; 216   offset ^= offset;
1048  000b 0f05          	clr	(OFST-5,sp)
1049                     ; 217 	first = 1;
1051  000d a601          	ld	a,#1
1052  000f 6b06          	ld	(OFST-4,sp),a
1053                     ; 218 	ptr->buffer[ offset ] = ( address << 1 ) ;
1055  0011 7b03          	ld	a,(OFST-7,sp)
1056  0013 97            	ld	xl,a
1057  0014 7b04          	ld	a,(OFST-6,sp)
1058  0016 1b05          	add	a,(OFST-5,sp)
1059  0018 2401          	jrnc	L202
1060  001a 5c            	incw	x
1061  001b               L202:
1062  001b 02            	rlwa	x,a
1063  001c 7b0b          	ld	a,(OFST+1,sp)
1064  001e 48            	sll	a
1065  001f e704          	ld	(4,x),a
1066                     ; 219   if ( size < SPI_DMA_BUFFER_SIZE ) {
1068  0021 1e10          	ldw	x,(OFST+6,sp)
1069  0023 a30100        	cpw	x,#256
1070  0026 2404          	jruge	L513
1071                     ; 220     length = size;
1073  0028 7b11          	ld	a,(OFST+7,sp)
1075  002a 2002          	jra	L713
1076  002c               L513:
1077                     ; 222     length = SPI_DMA_BUFFER_SIZE - first;
1079  002c a6ff          	ld	a,#255
1080  002e               L713:
1081  002e 6b07          	ld	(OFST-3,sp),a
1082                     ; 224   EPD_NCS_CLR() ;
1084  0030 4b10          	push	#16
1085  0032 ae5005        	ldw	x,#20485
1086  0035 cd0000        	call	_GPIO_ResetBits
1088  0038 84            	pop	a
1090  0039 cc00f7        	jra	L323
1091  003c               L123:
1092                     ; 228     for ( i = 0 ; i < length ; i++ ) {
1094  003c 0f08          	clr	(OFST-2,sp)
1096  003e 2021          	jra	L333
1097  0040               L723:
1098                     ; 229       ptr->buffer[ i + first ] = data[ i + offset ] ;
1100  0040 7b03          	ld	a,(OFST-7,sp)
1101  0042 97            	ld	xl,a
1102  0043 7b04          	ld	a,(OFST-6,sp)
1103  0045 1b06          	add	a,(OFST-4,sp)
1104  0047 2401          	jrnc	L602
1105  0049 5c            	incw	x
1106  004a               L602:
1107  004a 1b08          	add	a,(OFST-2,sp)
1108  004c 2401          	jrnc	L012
1109  004e 5c            	incw	x
1110  004f               L012:
1111  004f 02            	rlwa	x,a
1112  0050 89            	pushw	x
1113  0051 7b0a          	ld	a,(OFST+0,sp)
1114  0053 5f            	clrw	x
1115  0054 1b07          	add	a,(OFST-3,sp)
1116  0056 59            	rlcw	x
1117  0057 02            	rlwa	x,a
1118  0058 72fb10        	addw	x,(OFST+6,sp)
1119  005b f6            	ld	a,(x)
1120  005c 85            	popw	x
1121  005d e704          	ld	(4,x),a
1122                     ; 228     for ( i = 0 ; i < length ; i++ ) {
1124  005f 0c08          	inc	(OFST-2,sp)
1125  0061               L333:
1128  0061 7b08          	ld	a,(OFST-2,sp)
1129  0063 1107          	cp	a,(OFST-3,sp)
1130  0065 25d9          	jrult	L723
1131                     ; 231     DMA_SetCurrDataCounter( SPI_DMA_TX_CHANNEL, length + first );
1133  0067 7b07          	ld	a,(OFST-3,sp)
1134  0069 1b06          	add	a,(OFST-4,sp)
1135  006b 88            	push	a
1136  006c ae5089        	ldw	x,#20617
1137  006f cd0000        	call	_DMA_SetCurrDataCounter
1139  0072 ae009f        	ldw	x,#159
1140  0075 84            	pop	a
1141                     ; 233 		cnt = ERR_TIMEOUT;
1143  0076 1f09          	ldw	(OFST-1,sp),x
1145  0078 2008          	jra	L343
1146  007a               L733:
1147                     ; 235 			if (cnt-- == 0) {
1149  007a 1e09          	ldw	x,(OFST-1,sp)
1150  007c 5a            	decw	x
1151  007d 1f09          	ldw	(OFST-1,sp),x
1152  007f 5c            	incw	x
1153                     ; 236 				SPI_ClearFlag( SPI, SPI_FLAG_BSY );
1155                     ; 237 				EPD_SPI_DMA_Disable( );
1157                     ; 238 				EPD_NCS_SET();
1159                     ; 239 				return;
1161  0080 273c          	jreq	LC008
1162  0082               L343:
1163                     ; 234 		while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
1165  0082 ad7c          	call	LC009
1166  0084 27f4          	jreq	L733
1167                     ; 243 		EPD_SPI_DMA_Enable( );
1169  0086 cd0000        	call	_EPD_SPI_DMA_Enable
1171                     ; 245 		cnt = ERR_TIMEOUT;
1173  0089 ae009f        	ldw	x,#159
1174  008c 1f09          	ldw	(OFST-1,sp),x
1176  008e 2016          	jra	L553
1177  0090               L153:
1178                     ; 247 			if (cnt-- == 0) {
1180  0090 1e09          	ldw	x,(OFST-1,sp)
1181  0092 5a            	decw	x
1182  0093 1f09          	ldw	(OFST-1,sp),x
1183  0095 5c            	incw	x
1184  0096 260e          	jrne	L553
1185                     ; 248 				DMA_ClearFlag( SPI_DMA_TX_FLAG );
1187  0098 ae0402        	ldw	x,#1026
1188  009b cd0000        	call	_DMA_ClearFlag
1190                     ; 249 				EPD_SPI_DMA_Disable( );
1192  009e               LC007:
1195  009e cd0000        	call	_EPD_SPI_DMA_Disable
1197                     ; 250 				EPD_NCS_SET();
1200                     ; 251 				return;
1201  00a1               L652:
1205  00a1 ad69          	call	LC010
1208  00a3 5b0b          	addw	sp,#11
1209  00a5 81            	ret	
1210  00a6               L553:
1211                     ; 246 		while ( DMA_GetFlagStatus( SPI_DMA_TX_FLAG ) == RESET ) {
1213  00a6 ae0402        	ldw	x,#1026
1214  00a9 cd0000        	call	_DMA_GetFlagStatus
1216  00ac 4d            	tnz	a
1217  00ad 27e1          	jreq	L153
1218                     ; 256 		cnt = ERR_TIMEOUT;
1220  00af ae009f        	ldw	x,#159
1221  00b2 1f09          	ldw	(OFST-1,sp),x
1223  00b4 2013          	jra	L763
1224  00b6               L363:
1225                     ; 258 			if (cnt-- == 0) {
1227  00b6 1e09          	ldw	x,(OFST-1,sp)
1228  00b8 5a            	decw	x
1229  00b9 1f09          	ldw	(OFST-1,sp),x
1230  00bb 5c            	incw	x
1231  00bc 260b          	jrne	L763
1232                     ; 259 				SPI_ClearFlag( SPI, SPI_FLAG_BSY );
1235  00be               LC008:
1237  00be 4b80          	push	#128
1238  00c0 ae5200        	ldw	x,#20992
1239  00c3 cd0000        	call	_SPI_ClearFlag
1240  00c6 84            	pop	a
1241                     ; 260 				EPD_SPI_DMA_Disable( );
1243                     ; 261 				EPD_NCS_SET();
1245                     ; 262 				return;
1247  00c7 20d5          	jp	LC007
1248  00c9               L763:
1249                     ; 257 		while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
1251  00c9 ad35          	call	LC009
1252  00cb 27e9          	jreq	L363
1253                     ; 266 		DMA_ClearFlag( SPI_DMA_TX_FLAG );
1255  00cd ae0402        	ldw	x,#1026
1256  00d0 cd0000        	call	_DMA_ClearFlag
1258                     ; 268 		size -= length ;
1260  00d3 7b07          	ld	a,(OFST-3,sp)
1261  00d5 5f            	clrw	x
1262  00d6 97            	ld	xl,a
1263  00d7 1f01          	ldw	(OFST-9,sp),x
1264  00d9 1e10          	ldw	x,(OFST+6,sp)
1265  00db 72f001        	subw	x,(OFST-9,sp)
1266  00de 1f10          	ldw	(OFST+6,sp),x
1267                     ; 269     offset += length ;
1269  00e0 7b05          	ld	a,(OFST-5,sp)
1270  00e2 1b07          	add	a,(OFST-3,sp)
1271  00e4 6b05          	ld	(OFST-5,sp),a
1272                     ; 270 		first ^= first;
1274  00e6 0f06          	clr	(OFST-4,sp)
1275                     ; 271     if ( size < SPI_DMA_BUFFER_SIZE ) {
1277  00e8 a30100        	cpw	x,#256
1278  00eb 2404          	jruge	L573
1279                     ; 272       length = size ;			
1281  00ed 7b11          	ld	a,(OFST+7,sp)
1283  00ef 2001          	jra	L773
1284  00f1               L573:
1285                     ; 274 			 length = SPI_DMA_BUFFER_SIZE ;
1287  00f1 4f            	clr	a
1288  00f2               L773:
1289  00f2 6b07          	ld	(OFST-3,sp),a
1290                     ; 277 		EPD_SPI_DMA_Disable( );
1292  00f4 cd0000        	call	_EPD_SPI_DMA_Disable
1294  00f7               L323:
1295                     ; 226   while( size != 0 ) {
1297  00f7 1e10          	ldw	x,(OFST+6,sp)
1298  00f9 2703cc003c    	jrne	L123
1299                     ; 280 	EPD_NCS_SET();
1301                     ; 281 }
1303  00fe 20a1          	jra	L652
1304  0100               LC009:
1305  0100 4b80          	push	#128
1306  0102 ae5200        	ldw	x,#20992
1307  0105 cd0000        	call	_SPI_GetFlagStatus
1309  0108 5b01          	addw	sp,#1
1310  010a 4a            	dec	a
1311  010b 81            	ret	
1312  010c               LC010:
1313  010c 4b10          	push	#16
1314  010e ae5005        	ldw	x,#20485
1315  0111 cd0000        	call	_GPIO_SetBits
1317  0114 84            	pop	a
1318  0115 81            	ret	
1331                     	xdef	_EPD_SPI_DMA_Disable
1332                     	xdef	_EPD_SPI_DMA_Enable
1333                     	xdef	_SPI_BufferInit
1334                     	xdef	_EPD_SPI_RecvData
1335                     	xdef	_EPD_SPI_DMA_SendData
1336                     	xdef	_EPD_SPI_Detach
1337                     	xdef	_EPD_SPI_Attach
1338                     	xdef	_EPD_SPI_DMADeInitialize
1339                     	xdef	_EPD_SPI_DeInitialize
1340                     	xdef	_EPD_SPI_DMAInitialize
1341                     	xdef	_EPD_SPI_Initialize
1342                     	switch	.bss
1343  0000               L3_SPI_TxBuffer:
1344  0000 000000000000  	ds.b	260
1345                     	xref	_SPI_ClearFlag
1346                     	xref	_SPI_GetFlagStatus
1347                     	xref	_SPI_ITConfig
1348                     	xref	_SPI_DMACmd
1349                     	xref	_SPI_ReceiveData
1350                     	xref	_SPI_SendData
1351                     	xref	_SPI_Cmd
1352                     	xref	_SPI_Init
1353                     	xref	_SPI_DeInit
1354                     	xref	_GPIO_ResetBits
1355                     	xref	_GPIO_SetBits
1356                     	xref	_GPIO_ExternalPullUpConfig
1357                     	xref	_GPIO_Init
1358                     	xref	_DMA_ClearFlag
1359                     	xref	_DMA_GetFlagStatus
1360                     	xref	_DMA_SetCurrDataCounter
1361                     	xref	_DMA_Cmd
1362                     	xref	_DMA_GlobalCmd
1363                     	xref	_DMA_Init
1364                     	xref	_DMA_DeInit
1365                     	xref	_DMA_GlobalDeInit
1366                     	xref	_CLK_PeripheralClockConfig
1367                     	xref.b	c_lreg
1387                     	xref	c_uitolx
1388                     	xref	c_lcmp
1389                     	xref	c_ltor
1390                     	xref	c_lgadc
1391                     	end
