   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  42                     	switch	.data
  43  0000               L71_USART_TxEmpty:
  44  0000 01            	dc.b	1
 120                     ; 25 void SIC4310_GetRegister( void ) {
 122                     .text:	section	.text,new
 123  0000               _SIC4310_GetRegister:
 127                     ; 26   USART_SendByte( CMD_GET_REGISTER );
 129  0000 a620          	ld	a,#32
 131                     ; 27 }
 134  0002 cc0000        	jp	_USART_SendByte
 159                     ; 29 void SIC4310_SetRegister( void ) {
 160                     .text:	section	.text,new
 161  0000               _SIC4310_SetRegister:
 165                     ; 30   USART_SendByte( CMD_SET_REGISTER );
 167  0000 a621          	ld	a,#33
 169                     ; 31 }
 172  0002 cc0000        	jp	_USART_SendByte
 196                     ; 33 void SIC4310_SetPin( void ) {
 197                     .text:	section	.text,new
 198  0000               _SIC4310_SetPin:
 202                     ; 34   USART_SendByte( CMD_SET_PIN );
 204  0000 a622          	ld	a,#34
 206                     ; 35 }
 209  0002 cc0000        	jp	_USART_SendByte
 233                     ; 37 void SIC4310_GPIO( void ) {
 234                     .text:	section	.text,new
 235  0000               _SIC4310_GPIO:
 239                     ; 38   USART_SendByte( CMD_GPIO );
 241  0000 a624          	ld	a,#36
 243                     ; 39 }
 246  0002 cc0000        	jp	_USART_SendByte
 270                     ; 41 void SIC4310_UART( void ) {
 271                     .text:	section	.text,new
 272  0000               _SIC4310_UART:
 276                     ; 42   USART_SendByte( CMD_UART );
 278  0000 a625          	ld	a,#37
 280                     ; 43 }
 283  0002 cc0000        	jp	_USART_SendByte
 307                     ; 45 void SIC4310_SPI( void ) {
 308                     .text:	section	.text,new
 309  0000               _SIC4310_SPI:
 313                     ; 46   USART_SendByte( CMD_SPI );
 315  0000 a626          	ld	a,#38
 317                     ; 47 }
 320  0002 cc0000        	jp	_USART_SendByte
 344                     ; 49 void SIC4310_I2C( void ) {
 345                     .text:	section	.text,new
 346  0000               _SIC4310_I2C:
 350                     ; 50   USART_SendByte( CMD_I2C );
 352  0000 a627          	ld	a,#39
 354                     ; 51 }
 357  0002 cc0000        	jp	_USART_SendByte
 382                     ; 53 void SIC4310_GetAttribute( void ) {
 383                     .text:	section	.text,new
 384  0000               _SIC4310_GetAttribute:
 388                     ; 54   USART_SendByte( CMD_GET_ATTRIBUTE );
 390  0000 a628          	ld	a,#40
 392                     ; 55 }
 395  0002 cc0000        	jp	_USART_SendByte
 420                     ; 57 void SIC4310_SetAttribute( void ) {
 421                     .text:	section	.text,new
 422  0000               _SIC4310_SetAttribute:
 426                     ; 58   USART_SendByte( CMD_SET_ATTRIBUTE );
 428  0000 a629          	ld	a,#41
 430                     ; 59 }
 433  0002 cc0000        	jp	_USART_SendByte
 457                     ; 61 void SIC4310_Timer( void ) {
 458                     .text:	section	.text,new
 459  0000               _SIC4310_Timer:
 463                     ; 62   USART_SendByte( CMD_TIMER );
 465  0000 a623          	ld	a,#35
 467                     ; 63 }
 470  0002 cc0000        	jp	_USART_SendByte
 494                     ; 65 void SIC4310_ADC( void ) {
 495                     .text:	section	.text,new
 496  0000               _SIC4310_ADC:
 500                     ; 66  USART_SendByte( CMD_ADC );
 502  0000 a62d          	ld	a,#45
 504                     ; 67 }
 507  0002 cc0000        	jp	_USART_SendByte
 532                     ; 71 void SIC_Initialize( void ) {
 533                     .text:	section	.text,new
 534  0000               _SIC_Initialize:
 538                     ; 73 	GPIO_Init(
 538                     ; 74 		SIC_GPIO_CH1,
 538                     ; 75 		SIC_CH1_IO0 | SIC_CH1_IO1 | SIC_CH1_IO2 | SIC_CH1_IO3,
 538                     ; 76 		GPIO_Mode_In_FL_No_IT
 538                     ; 77 	);
 540  0000 4b00          	push	#0
 541  0002 4b1e          	push	#30
 542  0004 ae500a        	ldw	x,#20490
 543  0007 cd0000        	call	_GPIO_Init
 545  000a 85            	popw	x
 546                     ; 79 	GPIO_Init(
 546                     ; 80 		SIC_GPIO_CH2,
 546                     ; 81 		SIC_CH2_IO6 | SIC_CH2_IO7,
 546                     ; 82 		GPIO_Mode_In_FL_No_IT
 546                     ; 83 	);
 548  000b 4b00          	push	#0
 549  000d 4b0c          	push	#12
 550  000f ae5000        	ldw	x,#20480
 551  0012 cd0000        	call	_GPIO_Init
 553  0015 85            	popw	x
 554                     ; 85 	GPIO_Init(
 554                     ; 86 		SIC_GPIO_CH2,
 554                     ; 87 		SIC_CH2_UMAS,
 554                     ; 88 		GPIO_Mode_Out_PP_Low_Slow
 554                     ; 89 	);
 556  0016 4bc0          	push	#192
 557  0018 4b10          	push	#16
 558  001a ae5000        	ldw	x,#20480
 559  001d cd0000        	call	_GPIO_Init
 561  0020 85            	popw	x
 562                     ; 91 	UMAS_CLR();
 564  0021 4b10          	push	#16
 565  0023 ae5000        	ldw	x,#20480
 566  0026 cd0000        	call	_GPIO_ResetBits
 568  0029 84            	pop	a
 569                     ; 92 }
 572  002a 81            	ret	
 606                     ; 94 void SIC_GetInfoBoard ( uint8_t cmd ) {
 607                     .text:	section	.text,new
 608  0000               _SIC_GetInfoBoard:
 612                     ; 95 	 switch ( cmd ) {
 615                     ; 120 			break;
 616  0000 a010          	sub	a,#16
 617  0002 2711          	jreq	L312
 618  0004 4a            	dec	a
 619  0005 2712          	jreq	L512
 620  0007 4a            	dec	a
 621  0008 2713          	jreq	L712
 622  000a 4a            	dec	a
 623  000b 2714          	jreq	L122
 624  000d a005          	sub	a,#5
 625  000f 2715          	jreq	L322
 626  0011 4a            	dec	a
 627  0012 271a          	jreq	L522
 629  0014 81            	ret	
 630  0015               L312:
 631                     ; 96     case CMD_GET_VERSION :
 631                     ; 97 			USART_SendByte( BYTE_VERSION );
 633  0015 a69f          	ld	a,#159
 635                     ; 98       break;
 637  0017 200a          	jp	LC002
 638  0019               L512:
 639                     ; 100     case CMD_GET_UID :
 639                     ; 101 			USART_SendByte( BYTE_UID );
 641  0019 a6ba          	ld	a,#186
 643                     ; 102       break;
 645  001b 2006          	jp	LC002
 646  001d               L712:
 647                     ; 104     case CMD_GET_BOARD_ID :
 647                     ; 105 			USART_SendByte( BYTE_BOARD_ID );
 649  001d a614          	ld	a,#20
 651                     ; 106       break;
 653  001f 2002          	jp	LC002
 654  0021               L122:
 655                     ; 108 		case CMD_GET_APPLICATION_ID :
 655                     ; 109 			USART_SendByte( BYTE_APPLICATION_ID );
 657  0021 a631          	ld	a,#49
 658  0023               LC002:
 660                     ; 110 			break;
 663  0023 cc0000        	jp	_USART_SendByte
 664  0026               L322:
 665                     ; 112 		case CMD_SET_BOOTLOADER_OFF :
 665                     ; 113 			USART_SendByte( CMD_SET_BOOTLOADER_OFF );
 667  0026 a618          	ld	a,#24
 668  0028 cd0000        	call	_USART_SendByte
 670                     ; 114 			SIC_SetBootloader( DISABLE ) ;
 672  002b 4f            	clr	a
 674                     ; 115       break;
 676  002c 2007          	jp	LC001
 677  002e               L522:
 678                     ; 117 		case CMD_SET_BOOTLOADER_ON :
 678                     ; 118 			USART_SendByte( CMD_SET_BOOTLOADER_ON );
 680  002e a619          	ld	a,#25
 681  0030 cd0000        	call	_USART_SendByte
 683                     ; 119 			SIC_SetBootloader( ENABLE ) ;
 685  0033 a601          	ld	a,#1
 686  0035               LC001:
 688                     ; 120 			break;
 690                     ; 122 }
 693  0035 cc0000        	jp	_SIC_SetBootloader
 717                     ; 124 void SIC_GetVersion( void ) {
 718                     .text:	section	.text,new
 719  0000               _SIC_GetVersion:
 723                     ; 125 	USART_SendByte( BYTE_VERSION );
 725  0000 a69f          	ld	a,#159
 727                     ; 126 }
 730  0002 cc0000        	jp	_USART_SendByte
 754                     ; 128 void SIC_GetUID( void ) {
 755                     .text:	section	.text,new
 756  0000               _SIC_GetUID:
 760                     ; 129 	USART_SendByte( BYTE_UID );
 762  0000 a6ba          	ld	a,#186
 764                     ; 130 }
 767  0002 cc0000        	jp	_USART_SendByte
 791                     ; 132 void SIC_GetBoardID( void ) {
 792                     .text:	section	.text,new
 793  0000               _SIC_GetBoardID:
 797                     ; 133 	USART_SendByte( BYTE_BOARD_ID );
 799  0000 a614          	ld	a,#20
 801                     ; 134 }
 804  0002 cc0000        	jp	_USART_SendByte
 828                     ; 136 void SIC_GetAppID( void ) {
 829                     .text:	section	.text,new
 830  0000               _SIC_GetAppID:
 834                     ; 137 	USART_SendByte( BYTE_APPLICATION_ID );
 836  0000 a631          	ld	a,#49
 838                     ; 138 }
 841  0002 cc0000        	jp	_USART_SendByte
 900                     ; 140 void SIC_SetBootloader( FunctionalState newState ) {
 901                     .text:	section	.text,new
 902  0000               _SIC_SetBootloader:
 904  0000 88            	push	a
 905       00000000      OFST:	set	0
 908                     ; 141 	FLASH_Unlock( FLASH_MemType_Data );
 910  0001 a6f7          	ld	a,#247
 911  0003 cd0000        	call	_FLASH_Unlock
 913                     ; 142 	FLASH_Unlock( FLASH_MemType_Program );
 915  0006 a6fd          	ld	a,#253
 916  0008 cd0000        	call	_FLASH_Unlock
 918                     ; 143 	if ( newState == ENABLE ) {
 920  000b 7b01          	ld	a,(OFST+1,sp)
 921  000d 4a            	dec	a
 922  000e 261d          	jrne	L533
 923                     ; 144 		FLASH_ProgramOptionByte((uint16_t)0x4800, 0xAA);
 925  0010 4baa          	push	#170
 926  0012 ae4800        	ldw	x,#18432
 927  0015 cd0000        	call	_FLASH_ProgramOptionByte
 929  0018 84            	pop	a
 930                     ; 145 		FLASH_ProgramOptionByte((uint16_t)0x480B, 0x55);
 932  0019 4b55          	push	#85
 933  001b ae480b        	ldw	x,#18443
 934  001e cd0000        	call	_FLASH_ProgramOptionByte
 936  0021 84            	pop	a
 937                     ; 146 		FLASH_ProgramOptionByte((uint16_t)0x480C, 0xAA);
 939  0022 4baa          	push	#170
 940  0024 ae480c        	ldw	x,#18444
 941  0027 cd0000        	call	_FLASH_ProgramOptionByte
 943  002a 84            	pop	a
 945  002b 200c          	jra	L733
 946  002d               L533:
 947                     ; 148 		FLASH_EraseOptionByte((uint16_t)0x480B);
 949  002d ae480b        	ldw	x,#18443
 950  0030 cd0000        	call	_FLASH_EraseOptionByte
 952                     ; 149 		FLASH_EraseOptionByte((uint16_t)0x480C);
 954  0033 ae480c        	ldw	x,#18444
 955  0036 cd0000        	call	_FLASH_EraseOptionByte
 957  0039               L733:
 958                     ; 151 	FLASH_Lock( FLASH_MemType_Data );
 960  0039 a6f7          	ld	a,#247
 961  003b cd0000        	call	_FLASH_Lock
 963                     ; 152 	FLASH_Lock( FLASH_MemType_Program );
 965  003e a6fd          	ld	a,#253
 966  0040 cd0000        	call	_FLASH_Lock
 968                     ; 153 }
 971  0043 84            	pop	a
 972  0044 81            	ret	
 985                     	xdef	_SIC4310_ADC
 986                     	xdef	_SIC4310_Timer
 987                     	xdef	_SIC4310_SetAttribute
 988                     	xdef	_SIC4310_GetAttribute
 989                     	xdef	_SIC4310_I2C
 990                     	xdef	_SIC4310_SPI
 991                     	xdef	_SIC4310_UART
 992                     	xdef	_SIC4310_GPIO
 993                     	xdef	_SIC4310_SetPin
 994                     	xdef	_SIC4310_SetRegister
 995                     	xdef	_SIC4310_GetRegister
 996                     	xdef	_SIC_SetBootloader
 997                     	xdef	_SIC_GetBoardID
 998                     	xdef	_SIC_GetAppID
 999                     	xdef	_SIC_GetUID
1000                     	xdef	_SIC_GetVersion
1001                     	xdef	_SIC_GetInfoBoard
1002                     	xdef	_SIC_Initialize
1003                     	xref	_USART_SendByte
1004                     	xref	_GPIO_ResetBits
1005                     	xref	_GPIO_Init
1006                     	xref	_FLASH_EraseOptionByte
1007                     	xref	_FLASH_ProgramOptionByte
1008                     	xref	_FLASH_Lock
1009                     	xref	_FLASH_Unlock
1028                     	end
