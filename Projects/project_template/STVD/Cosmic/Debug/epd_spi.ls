   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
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
 103  000d               L73:
 104                     ; 30 		SPI_TxBuffer.buffer[i] ^= SPI_TxBuffer.buffer[i];
 106  000d 1e03          	ldw	x,(OFST-1,sp)
 107  000f 724f0004      	clr	(L3_SPI_TxBuffer+4,x)
 108                     ; 29 	for (i ^= i; i < SPI_BUFFER_SIZE; ++i) {
 110  0013 96            	ldw	x,sp
 111  0014 5c            	incw	x
 112  0015 a601          	ld	a,#1
 113  0017 cd0000        	call	c_lgadc
 118  001a 96            	ldw	x,sp
 119  001b 5c            	incw	x
 120  001c cd0000        	call	c_ltor
 122  001f ae0000        	ldw	x,#L6
 123  0022 cd0000        	call	c_lcmp
 125  0025 25e6          	jrult	L73
 126                     ; 32 }
 129  0027 5b04          	addw	sp,#4
 130  0029 81            	ret	
 159                     ; 40 void EPD_SPI_Initialize( void ) {
 160                     .text:	section	.text,new
 161  0000               _EPD_SPI_Initialize:
 165                     ; 41 	SPI_DeInit( SPI );
 167  0000 ae5200        	ldw	x,#20992
 168  0003 cd0000        	call	_SPI_DeInit
 170                     ; 43 	CLK_PeripheralClockConfig( SPI_CLOCK, ENABLE );
 172  0006 ae0401        	ldw	x,#1025
 173  0009 cd0000        	call	_CLK_PeripheralClockConfig
 175                     ; 45 	GPIO_Init( SPI_PORT, SPI_MOSI_PIN | SPI_NSS_PIN | SPI_SCK_PIN, GPIO_Mode_Out_PP_Low_Slow ); 
 177  000c 4bc0          	push	#192
 178  000e 4b70          	push	#112
 179  0010 ae5005        	ldw	x,#20485
 180  0013 cd0000        	call	_GPIO_Init
 182  0016 85            	popw	x
 183                     ; 46 	GPIO_Init( SPI_PORT, SPI_MISO_PIN, GPIO_Mode_In_FL_No_IT );
 185  0017 4b00          	push	#0
 186  0019 4b80          	push	#128
 187  001b ae5005        	ldw	x,#20485
 188  001e cd0000        	call	_GPIO_Init
 190  0021 85            	popw	x
 191                     ; 48 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_SCK_PIN, ENABLE );
 193  0022 4b01          	push	#1
 194  0024 4b20          	push	#32
 195  0026 ae5005        	ldw	x,#20485
 196  0029 cd0000        	call	_GPIO_ExternalPullUpConfig
 198  002c 85            	popw	x
 199                     ; 49 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MOSI_PIN, ENABLE );
 201  002d 4b01          	push	#1
 202  002f 4b40          	push	#64
 203  0031 ae5005        	ldw	x,#20485
 204  0034 cd0000        	call	_GPIO_ExternalPullUpConfig
 206  0037 85            	popw	x
 207                     ; 50 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MISO_PIN, ENABLE );
 209  0038 4b01          	push	#1
 210  003a 4b80          	push	#128
 211  003c ae5005        	ldw	x,#20485
 212  003f cd0000        	call	_GPIO_ExternalPullUpConfig
 214  0042 85            	popw	x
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
 217  0043 4b07          	push	#7
 218  0045 4b02          	push	#2
 219  0047 4b00          	push	#0
 220  0049 4b00          	push	#0
 221  004b 4b00          	push	#0
 222  004d 4b04          	push	#4
 223  004f 4b00          	push	#0
 224  0051 4b00          	push	#0
 225  0053 ae5200        	ldw	x,#20992
 226  0056 cd0000        	call	_SPI_Init
 228  0059 5b08          	addw	sp,#8
 229                     ; 64 	SPI_ITConfig( SPI, SPI_IT_TXE, DISABLE );
 231  005b 4b00          	push	#0
 232  005d 4b17          	push	#23
 233  005f ae5200        	ldw	x,#20992
 234  0062 cd0000        	call	_SPI_ITConfig
 236  0065 85            	popw	x
 237                     ; 65 }
 240  0066 81            	ret	
 269                     ; 72 void EPD_SPI_DeInitialize( void ) {
 270                     .text:	section	.text,new
 271  0000               _EPD_SPI_DeInitialize:
 275                     ; 73 	SPI_DeInit( SPI );
 277  0000 ae5200        	ldw	x,#20992
 278  0003 cd0000        	call	_SPI_DeInit
 280                     ; 75 	CLK_PeripheralClockConfig( SPI_CLOCK, DISABLE );
 282  0006 ae0400        	ldw	x,#1024
 283  0009 cd0000        	call	_CLK_PeripheralClockConfig
 285                     ; 77 	GPIO_Init( SPI_PORT, SPI_MOSI_PIN | SPI_NSS_PIN | SPI_SCK_PIN | SPI_MISO_PIN, GPIO_Mode_In_FL_No_IT );
 287  000c 4b00          	push	#0
 288  000e 4bf0          	push	#240
 289  0010 ae5005        	ldw	x,#20485
 290  0013 cd0000        	call	_GPIO_Init
 292  0016 85            	popw	x
 293                     ; 79 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_SCK_PIN, DISABLE );
 295  0017 4b00          	push	#0
 296  0019 4b20          	push	#32
 297  001b ae5005        	ldw	x,#20485
 298  001e cd0000        	call	_GPIO_ExternalPullUpConfig
 300  0021 85            	popw	x
 301                     ; 80 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MOSI_PIN, DISABLE );
 303  0022 4b00          	push	#0
 304  0024 4b40          	push	#64
 305  0026 ae5005        	ldw	x,#20485
 306  0029 cd0000        	call	_GPIO_ExternalPullUpConfig
 308  002c 85            	popw	x
 309                     ; 81 	GPIO_ExternalPullUpConfig( SPI_PORT, SPI_MISO_PIN, DISABLE );
 311  002d 4b00          	push	#0
 312  002f 4b80          	push	#128
 313  0031 ae5005        	ldw	x,#20485
 314  0034 cd0000        	call	_GPIO_ExternalPullUpConfig
 316  0037 85            	popw	x
 317                     ; 83 	SPI_Cmd( SPI, DISABLE );
 319  0038 4b00          	push	#0
 320  003a ae5200        	ldw	x,#20992
 321  003d cd0000        	call	_SPI_Cmd
 323  0040 84            	pop	a
 324                     ; 84 }
 327  0041 81            	ret	
 351                     ; 86 void EPD_SPI_Attach(void) {
 352                     .text:	section	.text,new
 353  0000               _EPD_SPI_Attach:
 357                     ; 87 	SPI_Cmd( SPI, ENABLE ) ;
 359  0000 4b01          	push	#1
 360  0002 ae5200        	ldw	x,#20992
 361  0005 cd0000        	call	_SPI_Cmd
 363  0008 84            	pop	a
 364                     ; 88 }
 367  0009 81            	ret	
 391                     ; 90 void EPD_SPI_Detach(void) {
 392                     .text:	section	.text,new
 393  0000               _EPD_SPI_Detach:
 397                     ; 91 	SPI_Cmd( SPI, DISABLE ) ;
 399  0000 4b00          	push	#0
 400  0002 ae5200        	ldw	x,#20992
 401  0005 cd0000        	call	_SPI_Cmd
 403  0008 84            	pop	a
 404                     ; 92 }
 407  0009 81            	ret	
 437                     ; 99 void EPD_SPI_DMAInitialize( void ) {
 438                     .text:	section	.text,new
 439  0000               _EPD_SPI_DMAInitialize:
 443                     ; 101   DMA_GlobalDeInit();
 445  0000 cd0000        	call	_DMA_GlobalDeInit
 447                     ; 104 	DMA_DeInit( SPI_DMA_TX_CHANNEL );
 449  0003 ae5089        	ldw	x,#20617
 450  0006 cd0000        	call	_DMA_DeInit
 452                     ; 106 	CLK_PeripheralClockConfig(SPI_DMA_CLOCK, ENABLE);
 454  0009 ae1401        	ldw	x,#5121
 455  000c cd0000        	call	_CLK_PeripheralClockConfig
 457                     ; 108 	DMA_Init(
 457                     ; 109 		SPI_DMA_TX_CHANNEL,
 457                     ; 110 		(uint16_t) SPI_TxBuffer.buffer,
 457                     ; 111 		SPI_DR_ADDRESS,
 457                     ; 112 		SPI_DMA_BUFFER_SIZE,
 457                     ; 113 		DMA_DIR_MemoryToPeripheral,
 457                     ; 114 		DMA_Mode_Normal,
 457                     ; 115 		DMA_MemoryIncMode_Inc,
 457                     ; 116 		DMA_Priority_VeryHigh,
 457                     ; 117 		DMA_MemoryDataSize_Byte
 457                     ; 118 	);
 459  000f 4b00          	push	#0
 460  0011 4b30          	push	#48
 461  0013 4b20          	push	#32
 462  0015 4b00          	push	#0
 463  0017 4b08          	push	#8
 464  0019 4b00          	push	#0
 465  001b ae5204        	ldw	x,#20996
 466  001e 89            	pushw	x
 467  001f ae0004        	ldw	x,#L3_SPI_TxBuffer+4
 468  0022 cd0000        	call	c_uitolx
 470  0025 be02          	ldw	x,c_lreg+2
 471  0027 89            	pushw	x
 472  0028 be00          	ldw	x,c_lreg
 473  002a 89            	pushw	x
 474  002b ae5089        	ldw	x,#20617
 475  002e cd0000        	call	_DMA_Init
 477  0031 5b0c          	addw	sp,#12
 478                     ; 121   DMA_GlobalCmd(ENABLE);
 480  0033 a601          	ld	a,#1
 482                     ; 122 }
 485  0035 cc0000        	jp	_DMA_GlobalCmd
 511                     ; 129 void EPD_SPI_DMADeInitialize( void ) {
 512                     .text:	section	.text,new
 513  0000               _EPD_SPI_DMADeInitialize:
 517                     ; 130 	CLK_PeripheralClockConfig(SPI_DMA_CLOCK, DISABLE);
 519  0000 ae1400        	ldw	x,#5120
 520  0003 cd0000        	call	_CLK_PeripheralClockConfig
 522                     ; 132 	DMA_DeInit(SPI_DMA_TX_CHANNEL);
 524  0006 ae5089        	ldw	x,#20617
 526                     ; 133 }
 529  0009 cc0000        	jp	_DMA_DeInit
 584                     ; 135 void EPD_SPI_RecvData( uint8_t  address, uint8_t  *data, uint16_t  size ) {
 585                     .text:	section	.text,new
 586  0000               _EPD_SPI_RecvData:
 588  0000 88            	push	a
 589  0001 89            	pushw	x
 590       00000002      OFST:	set	2
 593                     ; 137 	EPD_NCS_SET() ;
 595  0002 4b10          	push	#16
 596  0004 ae5005        	ldw	x,#20485
 597  0007 cd0000        	call	_GPIO_SetBits
 599  000a 84            	pop	a
 600                     ; 138 	EPD_NCS_CLR() ;
 602  000b 4b10          	push	#16
 603  000d ae5005        	ldw	x,#20485
 604  0010 cd0000        	call	_GPIO_ResetBits
 606  0013 84            	pop	a
 607                     ; 140 	SPI_SendData( SPI, ((address << 1) | 0x01) ) ;
 609  0014 7b03          	ld	a,(OFST+1,sp)
 610  0016 48            	sll	a
 611  0017 aa01          	or	a,#1
 612  0019 88            	push	a
 613  001a ae5200        	ldw	x,#20992
 614  001d cd0000        	call	_SPI_SendData
 616  0020 ae009f        	ldw	x,#159
 617  0023 84            	pop	a
 618                     ; 141 	cnt = ERR_TIMEOUT;
 620  0024 1f01          	ldw	(OFST-1,sp),x
 623  0026 2008          	jra	L351
 624  0028               L741:
 625                     ; 143 		if (cnt-- == 0) {
 627  0028 1e01          	ldw	x,(OFST-1,sp)
 628  002a 5a            	decw	x
 629  002b 1f01          	ldw	(OFST-1,sp),x
 630  002d 5c            	incw	x
 632                     ; 144 			SPI_ClearFlag( SPI, SPI_FLAG_BSY );
 634                     ; 145 			EPD_NCS_SET();
 636                     ; 146 			return;
 638  002e 2749          	jreq	LC003
 639  0030               L351:
 640                     ; 142 	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
 642  0030 ad6d          	call	LC004
 643  0032 27f4          	jreq	L741
 644                     ; 149 	cnt = ERR_TIMEOUT;
 646  0034 ae009f        	ldw	x,#159
 647  0037 1f01          	ldw	(OFST-1,sp),x
 650  0039 2022          	jra	L561
 651  003b               L161:
 652                     ; 151 		SPI_ReceiveData( SPI );
 654  003b ae5200        	ldw	x,#20992
 655  003e cd0000        	call	_SPI_ReceiveData
 657                     ; 152 		if (cnt-- == 0) {
 659  0041 1e01          	ldw	x,(OFST-1,sp)
 660  0043 5a            	decw	x
 661  0044 1f01          	ldw	(OFST-1,sp),x
 662  0046 5c            	incw	x
 664  0047 2614          	jrne	L561
 665                     ; 153 			SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
 667  0049               LC002:
 669  0049 4b01          	push	#1
 671  004b               LC001:
 672  004b ae5200        	ldw	x,#20992
 673  004e cd0000        	call	_SPI_ClearFlag
 674  0051 84            	pop	a
 675                     ; 154 			EPD_NCS_SET();
 678                     ; 155 			return;
 679  0052               L651:
 684  0052 4b10          	push	#16
 685  0054 ae5005        	ldw	x,#20485
 686  0057 cd0000        	call	_GPIO_SetBits
 687  005a 5b04          	addw	sp,#4
 690  005c 81            	ret	
 691  005d               L561:
 692                     ; 150 	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == SET ) {
 694  005d ad4c          	call	LC005
 695  005f 27da          	jreq	L161
 696                     ; 159 	SPI_SendData( SPI, 0x00 ) ;
 698  0061 4b00          	push	#0
 699  0063 ae5200        	ldw	x,#20992
 700  0066 cd0000        	call	_SPI_SendData
 702  0069 ae009f        	ldw	x,#159
 703  006c 84            	pop	a
 704                     ; 160 	cnt = ERR_TIMEOUT;
 706  006d 1f01          	ldw	(OFST-1,sp),x
 709  006f 200c          	jra	L771
 710  0071               L371:
 711                     ; 162 		if (cnt-- == 0) {
 713  0071 1e01          	ldw	x,(OFST-1,sp)
 714  0073 5a            	decw	x
 715  0074 1f01          	ldw	(OFST-1,sp),x
 716  0076 5c            	incw	x
 718  0077 2604          	jrne	L771
 719                     ; 163 			SPI_ClearFlag( SPI, SPI_FLAG_BSY );
 721  0079               LC003:
 723  0079 4b80          	push	#128
 725                     ; 164 			EPD_NCS_SET();
 727                     ; 165 			return;
 729  007b 20ce          	jp	LC001
 730  007d               L771:
 731                     ; 161 	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
 733  007d ad20          	call	LC004
 734  007f 27f0          	jreq	L371
 735                     ; 168 	cnt = ERR_TIMEOUT;
 737  0081 ae009f        	ldw	x,#159
 738  0084 1f01          	ldw	(OFST-1,sp),x
 741  0086 2011          	jra	L112
 742  0088               L502:
 743                     ; 170 		*data = SPI_ReceiveData( SPI ) ;
 745  0088 ae5200        	ldw	x,#20992
 746  008b cd0000        	call	_SPI_ReceiveData
 748  008e 1e06          	ldw	x,(OFST+4,sp)
 749  0090 f7            	ld	(x),a
 750                     ; 171 		if (cnt-- == 0) {
 752  0091 1e01          	ldw	x,(OFST-1,sp)
 753  0093 5a            	decw	x
 754  0094 1f01          	ldw	(OFST-1,sp),x
 755  0096 5c            	incw	x
 757                     ; 172 			SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
 759                     ; 173 			EPD_NCS_SET();
 761                     ; 174 			return;
 763  0097 27b0          	jreq	LC002
 764  0099               L112:
 765                     ; 169 	while ( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == SET ) {
 767  0099 ad10          	call	LC005
 768  009b 27eb          	jreq	L502
 769                     ; 178 	EPD_NCS_SET();
 771                     ; 179  }
 773  009d 20b3          	jra	L651
 774  009f               LC004:
 775  009f 4b80          	push	#128
 776  00a1 ae5200        	ldw	x,#20992
 777  00a4 cd0000        	call	_SPI_GetFlagStatus
 779  00a7 5b01          	addw	sp,#1
 780  00a9 4a            	dec	a
 781  00aa 81            	ret	
 782  00ab               LC005:
 783  00ab 4b01          	push	#1
 784  00ad ae5200        	ldw	x,#20992
 785  00b0 cd0000        	call	_SPI_GetFlagStatus
 787  00b3 5b01          	addw	sp,#1
 788  00b5 4a            	dec	a
 789  00b6 81            	ret	
 814                     ; 182  void EPD_SPI_DMA_Enable( void ) {
 815                     .text:	section	.text,new
 816  0000               _EPD_SPI_DMA_Enable:
 820                     ; 185 	SPI_DMACmd( SPI, SPI_DMAReq_TX, ENABLE );
 822  0000 4b01          	push	#1
 823  0002 4b02          	push	#2
 824  0004 ae5200        	ldw	x,#20992
 825  0007 cd0000        	call	_SPI_DMACmd
 827  000a 85            	popw	x
 828                     ; 187 	DMA_Cmd( SPI_DMA_TX_CHANNEL, ENABLE );
 830  000b 4b01          	push	#1
 831  000d ae5089        	ldw	x,#20617
 832  0010 cd0000        	call	_DMA_Cmd
 834  0013 84            	pop	a
 835                     ; 188 }
 838  0014 81            	ret	
 865                     ; 190  void EPD_SPI_DMA_Disable( void ) {
 866                     .text:	section	.text,new
 867  0000               _EPD_SPI_DMA_Disable:
 871                     ; 193 	SPI_DMACmd( SPI, SPI_DMAReq_TX, DISABLE );
 873  0000 4b00          	push	#0
 874  0002 4b02          	push	#2
 875  0004 ae5200        	ldw	x,#20992
 876  0007 cd0000        	call	_SPI_DMACmd
 878  000a 85            	popw	x
 879                     ; 195 	DMA_Cmd( SPI_DMA_TX_CHANNEL, DISABLE );
 881  000b 4b00          	push	#0
 882  000d ae5089        	ldw	x,#20617
 883  0010 cd0000        	call	_DMA_Cmd
 885  0013 ae0402        	ldw	x,#1026
 886  0016 84            	pop	a
 887                     ; 197 	DMA_ClearFlag( SPI_DMA_TX_FLAG );
 890                     ; 198 }
 893  0017 cc0000        	jp	_DMA_ClearFlag
1031                     ; 210 void EPD_SPI_DMA_SendData ( uint8_t address, uint8_t *data, uint16_t size ) {
1032                     .text:	section	.text,new
1033  0000               _EPD_SPI_DMA_SendData:
1035  0000 88            	push	a
1036  0001 520a          	subw	sp,#10
1037       0000000a      OFST:	set	10
1040                     ; 211 	struct SPI_Buffer *ptr = &SPI_TxBuffer;
1042  0003 ae0000        	ldw	x,#L3_SPI_TxBuffer
1043  0006 1f03          	ldw	(OFST-7,sp),x
1045                     ; 215 	EPD_NCS_SET() ;
1047  0008 4b10          	push	#16
1048  000a ae5005        	ldw	x,#20485
1049  000d cd0000        	call	_GPIO_SetBits
1051  0010 84            	pop	a
1052                     ; 216   offset ^= offset;
1054  0011 0f05          	clr	(OFST-5,sp)
1056                     ; 217 	first = 1;
1058  0013 a601          	ld	a,#1
1059  0015 6b06          	ld	(OFST-4,sp),a
1061                     ; 218 	ptr->buffer[ offset ] = ( address << 1 ) ;
1063  0017 5f            	clrw	x
1064  0018 7b05          	ld	a,(OFST-5,sp)
1065  001a 97            	ld	xl,a
1066  001b 72fb03        	addw	x,(OFST-7,sp)
1067  001e 7b0b          	ld	a,(OFST+1,sp)
1068  0020 48            	sll	a
1069  0021 e704          	ld	(4,x),a
1070                     ; 219   if ( size < SPI_DMA_BUFFER_SIZE ) {
1072  0023 1e10          	ldw	x,(OFST+6,sp)
1073  0025 a30100        	cpw	x,#256
1074  0028 2404          	jruge	L513
1075                     ; 220     length = size;
1077  002a 7b11          	ld	a,(OFST+7,sp)
1079  002c 2002          	jra	L713
1080  002e               L513:
1081                     ; 222     length = SPI_DMA_BUFFER_SIZE - first;
1083  002e a6ff          	ld	a,#255
1084  0030               L713:
1085  0030 6b07          	ld	(OFST-3,sp),a
1087                     ; 224   EPD_NCS_CLR() ;
1089  0032 4b10          	push	#16
1090  0034 ae5005        	ldw	x,#20485
1091  0037 cd0000        	call	_GPIO_ResetBits
1093  003a 84            	pop	a
1095  003b cc0100        	jra	L323
1096  003e               L123:
1097                     ; 228     for ( i = 0 ; i < length ; i++ ) {
1099  003e 0f08          	clr	(OFST-2,sp)
1102  0040 2021          	jra	L333
1103  0042               L723:
1104                     ; 229       ptr->buffer[ i + first ] = data[ i + offset ] ;
1106  0042 7b03          	ld	a,(OFST-7,sp)
1107  0044 97            	ld	xl,a
1108  0045 7b04          	ld	a,(OFST-6,sp)
1109  0047 1b06          	add	a,(OFST-4,sp)
1110  0049 2401          	jrnc	L402
1111  004b 5c            	incw	x
1112  004c               L402:
1113  004c 1b08          	add	a,(OFST-2,sp)
1114  004e 2401          	jrnc	L602
1115  0050 5c            	incw	x
1116  0051               L602:
1117  0051 02            	rlwa	x,a
1118  0052 89            	pushw	x
1119  0053 7b0a          	ld	a,(OFST+0,sp)
1120  0055 5f            	clrw	x
1121  0056 1b07          	add	a,(OFST-3,sp)
1122  0058 59            	rlcw	x
1123  0059 02            	rlwa	x,a
1124  005a 72fb10        	addw	x,(OFST+6,sp)
1125  005d f6            	ld	a,(x)
1126  005e 85            	popw	x
1127  005f e704          	ld	(4,x),a
1128                     ; 228     for ( i = 0 ; i < length ; i++ ) {
1130  0061 0c08          	inc	(OFST-2,sp)
1132  0063               L333:
1135  0063 7b08          	ld	a,(OFST-2,sp)
1136  0065 1107          	cp	a,(OFST-3,sp)
1137  0067 25d9          	jrult	L723
1138                     ; 231     DMA_SetCurrDataCounter( SPI_DMA_TX_CHANNEL, length + first );
1140  0069 7b07          	ld	a,(OFST-3,sp)
1141  006b 1b06          	add	a,(OFST-4,sp)
1142  006d 88            	push	a
1143  006e ae5089        	ldw	x,#20617
1144  0071 cd0000        	call	_DMA_SetCurrDataCounter
1146  0074 ae009f        	ldw	x,#159
1147  0077 84            	pop	a
1148                     ; 233 		cnt = ERR_TIMEOUT;
1150  0078 1f09          	ldw	(OFST-1,sp),x
1153  007a 2008          	jra	L343
1154  007c               L733:
1155                     ; 235 			if (cnt-- == 0) {
1157  007c 1e09          	ldw	x,(OFST-1,sp)
1158  007e 5a            	decw	x
1159  007f 1f09          	ldw	(OFST-1,sp),x
1160  0081 5c            	incw	x
1162                     ; 236 				SPI_ClearFlag( SPI, SPI_FLAG_BSY );
1164                     ; 237 				EPD_SPI_DMA_Disable( );
1166                     ; 238 				EPD_NCS_SET();
1168                     ; 239 				return;
1170  0082 2743          	jreq	LC007
1171  0084               L343:
1172                     ; 234 		while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
1174  0084 cd0109        	call	LC008
1175  0087 27f3          	jreq	L733
1176                     ; 243 		EPD_SPI_DMA_Enable( );
1178  0089 cd0000        	call	_EPD_SPI_DMA_Enable
1180                     ; 245 		cnt = ERR_TIMEOUT;
1182  008c ae009f        	ldw	x,#159
1183  008f 1f09          	ldw	(OFST-1,sp),x
1186  0091 201c          	jra	L553
1187  0093               L153:
1188                     ; 247 			if (cnt-- == 0) {
1190  0093 1e09          	ldw	x,(OFST-1,sp)
1191  0095 5a            	decw	x
1192  0096 1f09          	ldw	(OFST-1,sp),x
1193  0098 5c            	incw	x
1195  0099 2614          	jrne	L553
1196                     ; 248 				DMA_ClearFlag( SPI_DMA_TX_FLAG );
1198  009b ae0402        	ldw	x,#1026
1199  009e cd0000        	call	_DMA_ClearFlag
1201                     ; 249 				EPD_SPI_DMA_Disable( );
1203  00a1               LC006:
1206  00a1 cd0000        	call	_EPD_SPI_DMA_Disable
1208                     ; 250 				EPD_NCS_SET();
1211                     ; 251 				return;
1212  00a4               L452:
1216  00a4 4b10          	push	#16
1217  00a6 ae5005        	ldw	x,#20485
1218  00a9 cd0000        	call	_GPIO_SetBits
1219  00ac 5b0c          	addw	sp,#12
1222  00ae 81            	ret	
1223  00af               L553:
1224                     ; 246 		while ( DMA_GetFlagStatus( SPI_DMA_TX_FLAG ) == RESET ) {
1226  00af ae0402        	ldw	x,#1026
1227  00b2 cd0000        	call	_DMA_GetFlagStatus
1229  00b5 4d            	tnz	a
1230  00b6 27db          	jreq	L153
1231                     ; 256 		cnt = ERR_TIMEOUT;
1233  00b8 ae009f        	ldw	x,#159
1234  00bb 1f09          	ldw	(OFST-1,sp),x
1237  00bd 2013          	jra	L763
1238  00bf               L363:
1239                     ; 258 			if (cnt-- == 0) {
1241  00bf 1e09          	ldw	x,(OFST-1,sp)
1242  00c1 5a            	decw	x
1243  00c2 1f09          	ldw	(OFST-1,sp),x
1244  00c4 5c            	incw	x
1246  00c5 260b          	jrne	L763
1247                     ; 259 				SPI_ClearFlag( SPI, SPI_FLAG_BSY );
1250  00c7               LC007:
1252  00c7 4b80          	push	#128
1253  00c9 ae5200        	ldw	x,#20992
1254  00cc cd0000        	call	_SPI_ClearFlag
1255  00cf 84            	pop	a
1256                     ; 260 				EPD_SPI_DMA_Disable( );
1258                     ; 261 				EPD_NCS_SET();
1260                     ; 262 				return;
1262  00d0 20cf          	jp	LC006
1263  00d2               L763:
1264                     ; 257 		while ( SPI_GetFlagStatus( SPI, SPI_FLAG_BSY ) == SET ) {
1266  00d2 ad35          	call	LC008
1267  00d4 27e9          	jreq	L363
1268                     ; 266 		DMA_ClearFlag( SPI_DMA_TX_FLAG );
1270  00d6 ae0402        	ldw	x,#1026
1271  00d9 cd0000        	call	_DMA_ClearFlag
1273                     ; 268 		size -= length ;
1275  00dc 7b07          	ld	a,(OFST-3,sp)
1276  00de 5f            	clrw	x
1277  00df 97            	ld	xl,a
1278  00e0 1f01          	ldw	(OFST-9,sp),x
1280  00e2 1e10          	ldw	x,(OFST+6,sp)
1281  00e4 72f001        	subw	x,(OFST-9,sp)
1282  00e7 1f10          	ldw	(OFST+6,sp),x
1283                     ; 269     offset += length ;
1285  00e9 7b05          	ld	a,(OFST-5,sp)
1286  00eb 1b07          	add	a,(OFST-3,sp)
1287  00ed 6b05          	ld	(OFST-5,sp),a
1289                     ; 270 		first ^= first;
1291  00ef 0f06          	clr	(OFST-4,sp)
1293                     ; 271     if ( size < SPI_DMA_BUFFER_SIZE ) {
1295  00f1 a30100        	cpw	x,#256
1296  00f4 2404          	jruge	L573
1297                     ; 272       length = size ;			
1299  00f6 7b11          	ld	a,(OFST+7,sp)
1301  00f8 2001          	jra	L773
1302  00fa               L573:
1303                     ; 274 			 length = SPI_DMA_BUFFER_SIZE ;
1305  00fa 4f            	clr	a
1306  00fb               L773:
1307  00fb 6b07          	ld	(OFST-3,sp),a
1309                     ; 277 		EPD_SPI_DMA_Disable( );
1311  00fd cd0000        	call	_EPD_SPI_DMA_Disable
1313  0100               L323:
1314                     ; 226   while( size != 0 ) {
1316  0100 1e10          	ldw	x,(OFST+6,sp)
1317  0102 2703cc003e    	jrne	L123
1318                     ; 280 	EPD_NCS_SET();
1320                     ; 281 }
1322  0107 209b          	jra	L452
1323  0109               LC008:
1324  0109 4b80          	push	#128
1325  010b ae5200        	ldw	x,#20992
1326  010e cd0000        	call	_SPI_GetFlagStatus
1328  0111 5b01          	addw	sp,#1
1329  0113 4a            	dec	a
1330  0114 81            	ret	
1343                     	xdef	_EPD_SPI_DMA_Disable
1344                     	xdef	_EPD_SPI_DMA_Enable
1345                     	xdef	_SPI_BufferInit
1346                     	xdef	_EPD_SPI_RecvData
1347                     	xdef	_EPD_SPI_DMA_SendData
1348                     	xdef	_EPD_SPI_Detach
1349                     	xdef	_EPD_SPI_Attach
1350                     	xdef	_EPD_SPI_DMADeInitialize
1351                     	xdef	_EPD_SPI_DeInitialize
1352                     	xdef	_EPD_SPI_DMAInitialize
1353                     	xdef	_EPD_SPI_Initialize
1354                     	switch	.bss
1355  0000               L3_SPI_TxBuffer:
1356  0000 000000000000  	ds.b	260
1357                     	xref	_SPI_ClearFlag
1358                     	xref	_SPI_GetFlagStatus
1359                     	xref	_SPI_ITConfig
1360                     	xref	_SPI_DMACmd
1361                     	xref	_SPI_ReceiveData
1362                     	xref	_SPI_SendData
1363                     	xref	_SPI_Cmd
1364                     	xref	_SPI_Init
1365                     	xref	_SPI_DeInit
1366                     	xref	_GPIO_ResetBits
1367                     	xref	_GPIO_SetBits
1368                     	xref	_GPIO_ExternalPullUpConfig
1369                     	xref	_GPIO_Init
1370                     	xref	_DMA_ClearFlag
1371                     	xref	_DMA_GetFlagStatus
1372                     	xref	_DMA_SetCurrDataCounter
1373                     	xref	_DMA_Cmd
1374                     	xref	_DMA_GlobalCmd
1375                     	xref	_DMA_Init
1376                     	xref	_DMA_DeInit
1377                     	xref	_DMA_GlobalDeInit
1378                     	xref	_CLK_PeripheralClockConfig
1379                     	xref.b	c_lreg
1399                     	xref	c_uitolx
1400                     	xref	c_lcmp
1401                     	xref	c_ltor
1402                     	xref	c_lgadc
1403                     	end
