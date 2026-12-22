   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  42                     	switch	.data
  43  0000               _autoPos:
  44  0000 00            	dc.b	0
  45  0001               _movement:
  46  0001 01            	dc.b	1
  47  0002               _xPos:
  48  0002 00            	dc.b	0
  49  0003               _yPos:
  50  0003 00            	dc.b	0
  83                     ; 21 void LCD_SetPosition( void ) {
  85                     .text:	section	.text,new
  86  0000               _LCD_SetPosition:
  90                     ; 22   if ( autoPos != 0 ) {
  92  0000 c60000        	ld	a,_autoPos
  93  0003 2732          	jreq	L33
  94                     ; 23     if ( xPos == LCD_ROW ) {
  96  0005 c60002        	ld	a,_xPos
  97  0008 a110          	cp	a,#16
  98  000a 2611          	jrne	L53
  99                     ; 24       if ( yPos == 0 ) {
 101  000c c60003        	ld	a,_yPos
 102  000f 2605          	jrne	L73
 103                     ; 25         LCD_SetCursor( 1, 0 );
 105  0011 5f            	clrw	x
 106  0012 89            	pushw	x
 107  0013 4c            	inc	a
 110  0014 2003          	jp	LC001
 111  0016               L73:
 112                     ; 27         LCD_SetCursor( 0, 0 ); 
 114  0016 5f            	clrw	x
 115  0017 89            	pushw	x
 116  0018 4f            	clr	a
 118  0019               LC001:
 119  0019 cd0000        	call	_LCD_SetCursor
 120  001c 85            	popw	x
 121  001d               L53:
 122                     ; 30     if ( xPos < 0 ) {
 124  001d c60002        	ld	a,_xPos
 125  0020 2a15          	jrpl	L33
 126                     ; 31       if ( yPos == 0 ) {
 128  0022 c60003        	ld	a,_yPos
 129  0025 2607          	jrne	L54
 130                     ; 32         LCD_SetCursor( 1, LCD_ROW - 1 );
 132  0027 ae000f        	ldw	x,#15
 133  002a 89            	pushw	x
 134  002b 4c            	inc	a
 137  002c 2005          	jp	LC002
 138  002e               L54:
 139                     ; 34         LCD_SetCursor( 0, LCD_ROW - 1 ); 
 141  002e ae000f        	ldw	x,#15
 142  0031 89            	pushw	x
 143  0032 4f            	clr	a
 145  0033               LC002:
 146  0033 cd0000        	call	_LCD_SetCursor
 147  0036 85            	popw	x
 148  0037               L33:
 149                     ; 38 }
 152  0037 81            	ret	
 180                     ; 41 void LCD_Initialize( void ) {
 181                     .text:	section	.text,new
 182  0000               _LCD_Initialize:
 186                     ; 42 	GPIO_Init(
 186                     ; 43 		LCD_GPIO_CH1,
 186                     ; 44 		LCD_CH1_RST | LCD_CH1_RS | LCD_CH1_CSB | LCD_CH1_SCL | LCD_CH1_SDA,
 186                     ; 45 		GPIO_Mode_Out_PP_Low_Slow
 186                     ; 46 	);
 188  0000 4bc0          	push	#192
 189  0002 4b7c          	push	#124
 190  0004 ae5005        	ldw	x,#20485
 191  0007 cd0000        	call	_GPIO_Init
 193  000a 85            	popw	x
 194                     ; 49   RST_CLR( );
 196  000b 4b04          	push	#4
 197  000d ae5005        	ldw	x,#20485
 198  0010 cd0000        	call	_GPIO_ResetBits
 200  0013 ae0032        	ldw	x,#50
 201  0016 84            	pop	a
 202                     ; 50   WAIT_ms( 50 );
 205  0017 ad76          	call	LC003
 206                     ; 51   RS_SET( );
 208  0019 4b40          	push	#64
 209  001b ae5005        	ldw	x,#20485
 210  001e cd0000        	call	_GPIO_SetBits
 212  0021 84            	pop	a
 213                     ; 52   CSB_SET( );
 216  0022 4b20          	push	#32
 217  0024 ae5005        	ldw	x,#20485
 218  0027 cd0000        	call	_GPIO_SetBits
 220  002a ae0032        	ldw	x,#50
 221  002d 84            	pop	a
 222                     ; 53   WAIT_ms( 50 );
 225  002e ad5f          	call	LC003
 226                     ; 54   SCL_SET( );
 228  0030 4b10          	push	#16
 229  0032 ae5005        	ldw	x,#20485
 230  0035 cd0000        	call	_GPIO_SetBits
 232  0038 84            	pop	a
 233                     ; 55   SDA_SET( );
 236  0039 4b08          	push	#8
 237  003b ae5005        	ldw	x,#20485
 238  003e cd0000        	call	_GPIO_SetBits
 240  0041 84            	pop	a
 241                     ; 56   RST_SET( );
 244  0042 4b04          	push	#4
 245  0044 ae5005        	ldw	x,#20485
 246  0047 cd0000        	call	_GPIO_SetBits
 248  004a 84            	pop	a
 249                     ; 57   LCD_WriteCom( 0x30 );
 252  004b a630          	ld	a,#48
 253  004d cd0000        	call	_LCD_WriteCom
 255                     ; 58   WAIT_ms( 50 );
 257  0050 ae0032        	ldw	x,#50
 258  0053 ad3a          	call	LC003
 259                     ; 59   LCD_WriteCom( 0x30 );
 261  0055 a630          	ld	a,#48
 262  0057 cd0000        	call	_LCD_WriteCom
 264                     ; 60   WAIT_ms( 50 );
 266  005a ae0032        	ldw	x,#50
 267  005d ad30          	call	LC003
 268                     ; 61   LCD_WriteCom( 0x30 );
 270  005f a630          	ld	a,#48
 271  0061 cd0000        	call	_LCD_WriteCom
 273                     ; 62   LCD_WriteCom( 0x39 );
 275  0064 a639          	ld	a,#57
 276  0066 cd0000        	call	_LCD_WriteCom
 278                     ; 63   LCD_WriteCom( 0x14 );
 280  0069 a614          	ld	a,#20
 281  006b cd0000        	call	_LCD_WriteCom
 283                     ; 64   LCD_WriteCom( 0x56 );
 285  006e a656          	ld	a,#86
 286  0070 cd0000        	call	_LCD_WriteCom
 288                     ; 65   LCD_WriteCom( 0x6D );
 290  0073 a66d          	ld	a,#109
 291  0075 cd0000        	call	_LCD_WriteCom
 293                     ; 66   LCD_WriteCom( 0x70 );
 295  0078 a670          	ld	a,#112
 296  007a cd0000        	call	_LCD_WriteCom
 298                     ; 67   LCD_WriteCom( 0x0F );
 300  007d a60f          	ld	a,#15
 301  007f cd0000        	call	_LCD_WriteCom
 303                     ; 68   LCD_WriteCom( 0x06 );
 305  0082 a606          	ld	a,#6
 306  0084 cd0000        	call	_LCD_WriteCom
 308                     ; 69   LCD_WriteCom( 0x01 );
 310  0087 a601          	ld	a,#1
 311  0089 cd0000        	call	_LCD_WriteCom
 313                     ; 70   WAIT_ms( 20 );
 315  008c ae0014        	ldw	x,#20
 316                     ; 72 }
 319  008f               LC003:
 320  008f 89            	pushw	x
 321  0090 5f            	clrw	x
 322  0091 89            	pushw	x
 323  0092 cd0000        	call	_WAIT_ms
 325  0095 5b04          	addw	sp,#4
 326  0097 81            	ret	
 351                     ; 74 void LCD_DeInitialize( void ) {
 352                     .text:	section	.text,new
 353  0000               _LCD_DeInitialize:
 357                     ; 75   RST_CLR( );
 359  0000 4b04          	push	#4
 360  0002 ae5005        	ldw	x,#20485
 361  0005 cd0000        	call	_GPIO_ResetBits
 363  0008 84            	pop	a
 364                     ; 77 	GPIO_Init(
 364                     ; 78 		LCD_GPIO_CH1,
 364                     ; 79 		LCD_CH1_RST | LCD_CH1_RS | LCD_CH1_CSB | LCD_CH1_SCL | LCD_CH1_SDA,
 364                     ; 80 		GPIO_Mode_In_FL_No_IT
 364                     ; 81 	);
 367  0009 4b00          	push	#0
 368  000b 4b7c          	push	#124
 369  000d ae5005        	ldw	x,#20485
 370  0010 cd0000        	call	_GPIO_Init
 372  0013 85            	popw	x
 373                     ; 82 }
 376  0014 81            	ret	
 400                     ; 84 void LCD_Clear( void ) {
 401                     .text:	section	.text,new
 402  0000               _LCD_Clear:
 406                     ; 85   LCD_WriteCom( 0x01 );
 408  0000 a601          	ld	a,#1
 410                     ; 86 }
 413  0002 cc0000        	jp	_LCD_WriteCom
 438                     ; 88 void LCD_ReturnHome( void ) {
 439                     .text:	section	.text,new
 440  0000               _LCD_ReturnHome:
 444                     ; 89    LCD_Clear( );
 446  0000 cd0000        	call	_LCD_Clear
 448                     ; 90    LCD_SetCursor( 0, 0 );
 450  0003 5f            	clrw	x
 451  0004 89            	pushw	x
 452  0005 4f            	clr	a
 453  0006 cd0000        	call	_LCD_SetCursor
 455  0009 85            	popw	x
 456                     ; 91 }
 459  000a 81            	ret	
 483                     ; 93 void LCD_SetCursorOn( void ) {
 484                     .text:	section	.text,new
 485  0000               _LCD_SetCursorOn:
 489                     ; 94   LCD_WriteCom( 0x0E );
 491  0000 a60e          	ld	a,#14
 493                     ; 95 }
 496  0002 cc0000        	jp	_LCD_WriteCom
 520                     ; 97 void LCD_SetCursorOff( void ) {
 521                     .text:	section	.text,new
 522  0000               _LCD_SetCursorOff:
 526                     ; 98   LCD_WriteCom( 0x0C );
 528  0000 a60c          	ld	a,#12
 530                     ; 99 }
 533  0002 cc0000        	jp	_LCD_WriteCom
 557                     ; 101 void LCD_SetCursorBlink( void ) {
 558                     .text:	section	.text,new
 559  0000               _LCD_SetCursorBlink:
 563                     ; 102   LCD_WriteCom( 0x0F );
 565  0000 a60f          	ld	a,#15
 567                     ; 103 }
 570  0002 cc0000        	jp	_LCD_WriteCom
 596                     ; 105 void LCD_SetCursorShiftIncrement( void ) {
 597                     .text:	section	.text,new
 598  0000               _LCD_SetCursorShiftIncrement:
 602                     ; 106   LCD_WriteCom( 0x06 );
 604  0000 a606          	ld	a,#6
 605  0002 cd0000        	call	_LCD_WriteCom
 607                     ; 107   movement = 1;
 609  0005 35010001      	mov	_movement,#1
 610                     ; 108 }
 613  0009 81            	ret	
 639                     ; 110 void LCD_SetCursorShiftDecrement( void ) {
 640                     .text:	section	.text,new
 641  0000               _LCD_SetCursorShiftDecrement:
 645                     ; 111   LCD_WriteCom( 0x04 );
 647  0000 a604          	ld	a,#4
 648  0002 cd0000        	call	_LCD_WriteCom
 650                     ; 112   movement = -1;
 652  0005 35ff0001      	mov	_movement,#255
 653                     ; 113 }
 656  0009 81            	ret	
 682                     ; 115 void LCD_SetCursorShiftOffIncrement( void ) {
 683                     .text:	section	.text,new
 684  0000               _LCD_SetCursorShiftOffIncrement:
 688                     ; 116   LCD_WriteCom( 0x05 );
 690  0000 a605          	ld	a,#5
 691  0002 cd0000        	call	_LCD_WriteCom
 693                     ; 117   movement = 0;
 695  0005 725f0001      	clr	_movement
 696                     ; 118 }
 699  0009 81            	ret	
 725                     ; 120 void LCD_SetCursorShiftOffDecrement( void ) {
 726                     .text:	section	.text,new
 727  0000               _LCD_SetCursorShiftOffDecrement:
 731                     ; 121   LCD_WriteCom( 0x07 );
 733  0000 a607          	ld	a,#7
 734  0002 cd0000        	call	_LCD_WriteCom
 736                     ; 122   movement = 0;
 738  0005 725f0001      	clr	_movement
 739                     ; 123 }
 742  0009 81            	ret	
 768                     ; 125 void LCD_SetAutoPosition( void ) {
 769                     .text:	section	.text,new
 770  0000               _LCD_SetAutoPosition:
 774                     ; 126   autoPos = 1;
 776  0000 35010000      	mov	_autoPos,#1
 777                     ; 127   LCD_SetPosition( );
 780                     ; 128 }
 783  0004 cc0000        	jp	_LCD_SetPosition
 832                     ; 130 void LCD_SetCursor( uint8_t Ypos, uint16_t Xpos ) {
 833                     .text:	section	.text,new
 834  0000               _LCD_SetCursor:
 836  0000 88            	push	a
 837  0001 88            	push	a
 838       00000001      OFST:	set	1
 841                     ; 132   address = ( Ypos * 0x40 ) + Xpos;
 843  0002 97            	ld	xl,a
 844  0003 a640          	ld	a,#64
 845  0005 42            	mul	x,a
 846  0006 9f            	ld	a,xl
 847  0007 1b06          	add	a,(OFST+5,sp)
 848                     ; 133   address = 0x80 + ( address & 0x7F );
 850  0009 a47f          	and	a,#127
 851  000b ab80          	add	a,#128
 852  000d 6b01          	ld	(OFST+0,sp),a
 853                     ; 134   LCD_WriteCom( address );
 855  000f cd0000        	call	_LCD_WriteCom
 857                     ; 135   yPos = Ypos;
 859  0012 7b02          	ld	a,(OFST+1,sp)
 860  0014 c70003        	ld	_yPos,a
 861                     ; 136   xPos = Xpos;
 863  0017 7b06          	ld	a,(OFST+5,sp)
 864  0019 c70002        	ld	_xPos,a
 865                     ; 137 }
 868  001c 85            	popw	x
 869  001d 81            	ret	
 902                     ; 139 void LCD_DisplayChar( char ascii ) {
 903                     .text:	section	.text,new
 904  0000               _LCD_DisplayChar:
 908                     ; 140   LCD_WriteData( ascii );  
 911                     ; 141 }
 914  0000 cc0000        	jp	_LCD_WriteData
 950                     ; 143 void LCD_DisplayString( char *ptr ) {
 951                     .text:	section	.text,new
 952  0000               _LCD_DisplayString:
 954  0000 89            	pushw	x
 955       00000000      OFST:	set	0
 958  0001 2008          	jra	L562
 959  0003               L362:
 960                     ; 145     LCD_WriteData( *ptr++ );
 962  0003 5c            	incw	x
 963  0004 1f01          	ldw	(OFST+1,sp),x
 964  0006 5a            	decw	x
 965  0007 f6            	ld	a,(x)
 966  0008 cd0000        	call	_LCD_WriteData
 968  000b               L562:
 969                     ; 144   while ( *ptr ) {
 971  000b 1e01          	ldw	x,(OFST+1,sp)
 972  000d f6            	ld	a,(x)
 973  000e 26f3          	jrne	L362
 974                     ; 147 }
 977  0010 85            	popw	x
 978  0011 81            	ret	
1025                     ; 149 void LCD_Display( char *top, char *bottom ) {
1026                     .text:	section	.text,new
1027  0000               _LCD_Display:
1029  0000 89            	pushw	x
1030       00000000      OFST:	set	0
1033                     ; 150   LCD_SetCursor( 0, 0 );
1035  0001 5f            	clrw	x
1036  0002 89            	pushw	x
1037  0003 4f            	clr	a
1038  0004 cd0000        	call	_LCD_SetCursor
1040  0007 85            	popw	x
1042  0008 2008          	jra	L513
1043  000a               L313:
1044                     ; 152     LCD_WriteData( *top++ );
1046  000a 5c            	incw	x
1047  000b 1f01          	ldw	(OFST+1,sp),x
1048  000d 5a            	decw	x
1049  000e f6            	ld	a,(x)
1050  000f cd0000        	call	_LCD_WriteData
1052  0012               L513:
1053                     ; 151   while ( *top ) {
1055  0012 1e01          	ldw	x,(OFST+1,sp)
1056  0014 f6            	ld	a,(x)
1057  0015 26f3          	jrne	L313
1058                     ; 154   LCD_SetCursor( 1, 0 );
1060  0017 5f            	clrw	x
1061  0018 89            	pushw	x
1062  0019 4c            	inc	a
1063  001a cd0000        	call	_LCD_SetCursor
1065  001d 85            	popw	x
1067  001e 2008          	jra	L323
1068  0020               L123:
1069                     ; 156     LCD_WriteData( *bottom++ );
1071  0020 5c            	incw	x
1072  0021 1f05          	ldw	(OFST+5,sp),x
1073  0023 5a            	decw	x
1074  0024 f6            	ld	a,(x)
1075  0025 cd0000        	call	_LCD_WriteData
1077  0028               L323:
1078                     ; 155     while ( *bottom ) {
1080  0028 1e05          	ldw	x,(OFST+5,sp)
1081  002a f6            	ld	a,(x)
1082  002b 26f3          	jrne	L123
1083                     ; 158 }
1086  002d 85            	popw	x
1087  002e 81            	ret	
1123                     ; 160 void LCD_WriteCom( uint8_t command ) {
1124                     .text:	section	.text,new
1125  0000               _LCD_WriteCom:
1127  0000 88            	push	a
1128       00000000      OFST:	set	0
1131                     ; 161   CSB_CLR( );
1133  0001 4b20          	push	#32
1134  0003 ae5005        	ldw	x,#20485
1135  0006 cd0000        	call	_GPIO_ResetBits
1137  0009 84            	pop	a
1138                     ; 162   RS_CLR( );
1141  000a 4b40          	push	#64
1142  000c ae5005        	ldw	x,#20485
1143  000f cd0000        	call	_GPIO_ResetBits
1145  0012 84            	pop	a
1146                     ; 163   LCD_Transfer( command );
1149  0013 7b01          	ld	a,(OFST+1,sp)
1150  0015 cd0000        	call	_LCD_Transfer
1152                     ; 164   CSB_SET( );
1154  0018 4b20          	push	#32
1155  001a ae5005        	ldw	x,#20485
1156  001d cd0000        	call	_GPIO_SetBits
1158  0020 ae0005        	ldw	x,#5
1159  0023 84            	pop	a
1160                     ; 165   WAIT_ms( 5 );
1163  0024 89            	pushw	x
1164  0025 5f            	clrw	x
1165  0026 89            	pushw	x
1166  0027 cd0000        	call	_WAIT_ms
1168  002a 5b04          	addw	sp,#4
1169                     ; 166 }
1172  002c 84            	pop	a
1173  002d 81            	ret	
1212                     ; 168 void LCD_WriteData( uint8_t ascii ) {
1213                     .text:	section	.text,new
1214  0000               _LCD_WriteData:
1216  0000 88            	push	a
1217       00000000      OFST:	set	0
1220                     ; 169   CSB_CLR( );
1222  0001 4b20          	push	#32
1223  0003 ae5005        	ldw	x,#20485
1224  0006 cd0000        	call	_GPIO_ResetBits
1226  0009 84            	pop	a
1227                     ; 170   RS_SET( );
1230  000a 4b40          	push	#64
1231  000c ae5005        	ldw	x,#20485
1232  000f cd0000        	call	_GPIO_SetBits
1234  0012 84            	pop	a
1235                     ; 171   LCD_Transfer( ascii );
1238  0013 7b01          	ld	a,(OFST+1,sp)
1239  0015 cd0000        	call	_LCD_Transfer
1241                     ; 172   CSB_SET( );
1243  0018 4b20          	push	#32
1244  001a ae5005        	ldw	x,#20485
1245  001d cd0000        	call	_GPIO_SetBits
1247  0020 ae0005        	ldw	x,#5
1248  0023 84            	pop	a
1249                     ; 173   WAIT_ms( 5 );
1252  0024 89            	pushw	x
1253  0025 5f            	clrw	x
1254  0026 89            	pushw	x
1255  0027 cd0000        	call	_WAIT_ms
1257  002a 5b04          	addw	sp,#4
1258                     ; 174   xPos += movement;
1260  002c c60002        	ld	a,_xPos
1261  002f cb0001        	add	a,_movement
1262  0032 c70002        	ld	_xPos,a
1263                     ; 175   LCD_SetPosition( );
1265  0035 cd0000        	call	_LCD_SetPosition
1267                     ; 176 }
1270  0038 84            	pop	a
1271  0039 81            	ret	
1312                     ; 178 void LCD_Transfer( uint8_t data ) {
1313                     .text:	section	.text,new
1314  0000               _LCD_Transfer:
1316  0000 88            	push	a
1317  0001 89            	pushw	x
1318       00000002      OFST:	set	2
1321                     ; 180   for( i = 0 ; i < 8 ; ++i ) {
1323  0002 5f            	clrw	x
1324  0003 1f01          	ldw	(OFST-1,sp),x
1325  0005               L573:
1326                     ; 181     if(( data & 0x80 ) == 0 ) {
1328  0005 7b03          	ld	a,(OFST+1,sp)
1329  0007 2b0a          	jrmi	L304
1330                     ; 182       SDA_CLR( );
1332  0009 4b08          	push	#8
1333  000b ae5005        	ldw	x,#20485
1334  000e cd0000        	call	_GPIO_ResetBits
1338  0011 2008          	jra	L504
1339  0013               L304:
1340                     ; 184       SDA_SET( );
1342  0013 4b08          	push	#8
1343  0015 ae5005        	ldw	x,#20485
1344  0018 cd0000        	call	_GPIO_SetBits
1346  001b               L504:
1347  001b 84            	pop	a
1348                     ; 187     SCL_SET( );
1350  001c 4b10          	push	#16
1351  001e ae5005        	ldw	x,#20485
1352  0021 cd0000        	call	_GPIO_SetBits
1354  0024 84            	pop	a
1355                     ; 188     SCL_CLR( );
1358  0025 4b10          	push	#16
1359  0027 ae5005        	ldw	x,#20485
1360  002a cd0000        	call	_GPIO_ResetBits
1362  002d 84            	pop	a
1363                     ; 189     data <<= 1;
1366  002e 0803          	sll	(OFST+1,sp)
1367                     ; 180   for( i = 0 ; i < 8 ; ++i ) {
1369  0030 1e01          	ldw	x,(OFST-1,sp)
1370  0032 5c            	incw	x
1371  0033 1f01          	ldw	(OFST-1,sp),x
1374  0035 a30008        	cpw	x,#8
1375  0038 2fcb          	jrslt	L573
1376                     ; 191 }
1379  003a 5b03          	addw	sp,#3
1380  003c 81            	ret	
1423                     	xdef	_LCD_SetPosition
1424                     	xdef	_yPos
1425                     	xdef	_xPos
1426                     	xdef	_movement
1427                     	xdef	_autoPos
1428                     	xref	_WAIT_ms
1429                     	xdef	_LCD_SetAutoPosition
1430                     	xdef	_LCD_Transfer
1431                     	xdef	_LCD_WriteData
1432                     	xdef	_LCD_WriteCom
1433                     	xdef	_LCD_Display
1434                     	xdef	_LCD_DisplayString
1435                     	xdef	_LCD_DisplayChar
1436                     	xdef	_LCD_SetCursor
1437                     	xdef	_LCD_SetCursorShiftOffDecrement
1438                     	xdef	_LCD_SetCursorShiftOffIncrement
1439                     	xdef	_LCD_SetCursorShiftDecrement
1440                     	xdef	_LCD_SetCursorShiftIncrement
1441                     	xdef	_LCD_SetCursorBlink
1442                     	xdef	_LCD_SetCursorOff
1443                     	xdef	_LCD_SetCursorOn
1444                     	xdef	_LCD_ReturnHome
1445                     	xdef	_LCD_Clear
1446                     	xdef	_LCD_DeInitialize
1447                     	xdef	_LCD_Initialize
1448                     	xref	_GPIO_ResetBits
1449                     	xref	_GPIO_SetBits
1450                     	xref	_GPIO_Init
1469                     	end
