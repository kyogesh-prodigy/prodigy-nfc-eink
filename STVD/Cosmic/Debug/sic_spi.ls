   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  42                     	switch	.data
  43  0000               L12_SPI_TxEmpty:
  44  0000 01            	dc.b	1
 158                     ; 12 void SPI_BufferInit( void ) {
 160                     .text:	section	.text,new
 161  0000               _SPI_BufferInit:
 163  0000 5204          	subw	sp,#4
 164       00000004      OFST:	set	4
 167                     ; 14 	struct SPI_Buffer *ptrTx = &SPI_TxBuffer;
 169                     ; 18 	struct SPI_Buffer *ptrRx = &SPI_RxBuffer;
 171                     ; 22 	ptrTx->in ^= ptrTx->in;
 173  0002 5f            	clrw	x
 174  0003 cf0024        	ldw	L51_SPI_TxBuffer,x
 175                     ; 23   ptrTx->out ^= ptrTx->out;
 177  0006 cf0026        	ldw	L51_SPI_TxBuffer+2,x
 178                     ; 27 	ptrRx->in ^= ptrRx->in;
 180  0009 cf0000        	ldw	L71_SPI_RxBuffer,x
 181                     ; 28   ptrRx->out ^= ptrRx->out;
 183  000c cf0002        	ldw	L71_SPI_RxBuffer+2,x
 184                     ; 30 }
 187  000f 5b04          	addw	sp,#4
 188  0011 81            	ret	
 219                     ; 34 void SPI_Initialize( void )
 219                     ; 35 {
 220                     .text:	section	.text,new
 221  0000               _SPI_Initialize:
 225                     ; 36 	SPI_DeInit( SPI );
 227  0000 ae5200        	ldw	x,#20992
 228  0003 cd0000        	call	_SPI_DeInit
 230                     ; 38 	CLK_PeripheralClockConfig( SPI_CLK_PPL, ENABLE );
 232  0006 ae0001        	ldw	x,#1
 233  0009 a604          	ld	a,#4
 234  000b 95            	ld	xh,a
 235  000c cd0000        	call	_CLK_PeripheralClockConfig
 237                     ; 40 	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_NCS, GPIO_Mode_Out_PP_High_Slow );
 239  000f 4bd0          	push	#208
 240  0011 4b10          	push	#16
 241  0013 ae5005        	ldw	x,#20485
 242  0016 cd0000        	call	_GPIO_Init
 244  0019 85            	popw	x
 245                     ; 41 	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_MOSI, GPIO_Mode_Out_PP_High_Slow ); 
 247  001a 4bd0          	push	#208
 248  001c 4b40          	push	#64
 249  001e ae5005        	ldw	x,#20485
 250  0021 cd0000        	call	_GPIO_Init
 252  0024 85            	popw	x
 253                     ; 42 	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_MISO, GPIO_Mode_In_FL_No_IT ); 
 255  0025 4b00          	push	#0
 256  0027 4b80          	push	#128
 257  0029 ae5005        	ldw	x,#20485
 258  002c cd0000        	call	_GPIO_Init
 260  002f 85            	popw	x
 261                     ; 43 	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_SCK, GPIO_Mode_Out_PP_High_Slow );  
 263  0030 4bd0          	push	#208
 264  0032 4b20          	push	#32
 265  0034 ae5005        	ldw	x,#20485
 266  0037 cd0000        	call	_GPIO_Init
 268  003a 85            	popw	x
 269                     ; 45 	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_NCS, ENABLE );
 271  003b 4b01          	push	#1
 272  003d 4b10          	push	#16
 273  003f ae5005        	ldw	x,#20485
 274  0042 cd0000        	call	_GPIO_ExternalPullUpConfig
 276  0045 85            	popw	x
 277                     ; 46 	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_SCK, ENABLE );
 279  0046 4b01          	push	#1
 280  0048 4b20          	push	#32
 281  004a ae5005        	ldw	x,#20485
 282  004d cd0000        	call	_GPIO_ExternalPullUpConfig
 284  0050 85            	popw	x
 285                     ; 47 	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_MOSI, ENABLE );
 287  0051 4b01          	push	#1
 288  0053 4b40          	push	#64
 289  0055 ae5005        	ldw	x,#20485
 290  0058 cd0000        	call	_GPIO_ExternalPullUpConfig
 292  005b 85            	popw	x
 293                     ; 48 	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_MISO, ENABLE );
 295  005c 4b01          	push	#1
 296  005e 4b80          	push	#128
 297  0060 ae5005        	ldw	x,#20485
 298  0063 cd0000        	call	_GPIO_ExternalPullUpConfig
 300  0066 85            	popw	x
 301                     ; 50 	SPI_NCS_SET( );
 303  0067 4b10          	push	#16
 304  0069 ae5005        	ldw	x,#20485
 305  006c cd0000        	call	_GPIO_SetBits
 307  006f 84            	pop	a
 308                     ; 52 	SPI_Init(
 308                     ; 53 		SPI, 
 308                     ; 54 		SPI_FIRST_BIT,
 308                     ; 55 		SPI_BAUDRATE_PRESCALER,
 308                     ; 56 		SPI_MODE, 
 308                     ; 57 		SPI_CLOCK_POLARITY,
 308                     ; 58 		SPI_CLOCK_PHASE, 
 308                     ; 59 		SPI_DATA_DIRECTION,
 308                     ; 60 		SPI_NSS, 
 308                     ; 61 		SPI_CRC
 308                     ; 62 	);
 311  0070 4b07          	push	#7
 312  0072 4b02          	push	#2
 313  0074 4b00          	push	#0
 314  0076 4b00          	push	#0
 315  0078 4b00          	push	#0
 316  007a 4b04          	push	#4
 317  007c 4b10          	push	#16
 318  007e 4b00          	push	#0
 319  0080 ae5200        	ldw	x,#20992
 320  0083 cd0000        	call	_SPI_Init
 322  0086 5b08          	addw	sp,#8
 323                     ; 65 	SPI_ITConfig( SPI, SPI_IT_TXE, DISABLE ) ;
 325  0088 4b00          	push	#0
 326  008a 4b17          	push	#23
 327  008c ae5200        	ldw	x,#20992
 328  008f cd0000        	call	_SPI_ITConfig
 330  0092 85            	popw	x
 331                     ; 67 	SPI_Cmd( SPI, ENABLE ) ;
 333  0093 4b01          	push	#1
 334  0095 ae5200        	ldw	x,#20992
 335  0098 cd0000        	call	_SPI_Cmd
 337  009b 84            	pop	a
 338                     ; 68 }
 341  009c 81            	ret	
 369                     ; 70 void SPI_DeInitialize( void )
 369                     ; 71 {
 370                     .text:	section	.text,new
 371  0000               _SPI_DeInitialize:
 375                     ; 72 	CLK_PeripheralClockConfig( SPI_CLK_PPL, DISABLE );
 377  0000 5f            	clrw	x
 378  0001 a604          	ld	a,#4
 379  0003 95            	ld	xh,a
 380  0004 cd0000        	call	_CLK_PeripheralClockConfig
 382                     ; 74 	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_NCS, GPIO_Mode_In_FL_No_IT );
 384  0007 4b00          	push	#0
 385  0009 4b10          	push	#16
 386  000b ae5005        	ldw	x,#20485
 387  000e cd0000        	call	_GPIO_Init
 389  0011 85            	popw	x
 390                     ; 75 	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_MOSI, GPIO_Mode_In_FL_No_IT ); 
 392  0012 4b00          	push	#0
 393  0014 4b40          	push	#64
 394  0016 ae5005        	ldw	x,#20485
 395  0019 cd0000        	call	_GPIO_Init
 397  001c 85            	popw	x
 398                     ; 76 	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_MISO, GPIO_Mode_In_FL_No_IT ); 
 400  001d 4b00          	push	#0
 401  001f 4b80          	push	#128
 402  0021 ae5005        	ldw	x,#20485
 403  0024 cd0000        	call	_GPIO_Init
 405  0027 85            	popw	x
 406                     ; 77 	GPIO_Init( SPI_GPIO_CH1, SPI_CH1_SCK, GPIO_Mode_In_FL_No_IT );  
 408  0028 4b00          	push	#0
 409  002a 4b20          	push	#32
 410  002c ae5005        	ldw	x,#20485
 411  002f cd0000        	call	_GPIO_Init
 413  0032 85            	popw	x
 414                     ; 79 	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_NCS, DISABLE );
 416  0033 4b00          	push	#0
 417  0035 4b10          	push	#16
 418  0037 ae5005        	ldw	x,#20485
 419  003a cd0000        	call	_GPIO_ExternalPullUpConfig
 421  003d 85            	popw	x
 422                     ; 80 	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_SCK, DISABLE );
 424  003e 4b00          	push	#0
 425  0040 4b20          	push	#32
 426  0042 ae5005        	ldw	x,#20485
 427  0045 cd0000        	call	_GPIO_ExternalPullUpConfig
 429  0048 85            	popw	x
 430                     ; 81 	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_MOSI, DISABLE );
 432  0049 4b00          	push	#0
 433  004b 4b40          	push	#64
 434  004d ae5005        	ldw	x,#20485
 435  0050 cd0000        	call	_GPIO_ExternalPullUpConfig
 437  0053 85            	popw	x
 438                     ; 82 	GPIO_ExternalPullUpConfig( SPI_GPIO_CH1, SPI_CH1_MISO, DISABLE );
 440  0054 4b00          	push	#0
 441  0056 4b80          	push	#128
 442  0058 ae5005        	ldw	x,#20485
 443  005b cd0000        	call	_GPIO_ExternalPullUpConfig
 445  005e 85            	popw	x
 446                     ; 84 	SPI_DeInit( SPI );
 448  005f ae5200        	ldw	x,#20992
 449  0062 cd0000        	call	_SPI_DeInit
 451                     ; 86 	SPI_Cmd( SPI, DISABLE ) ;
 453  0065 4b00          	push	#0
 454  0067 ae5200        	ldw	x,#20992
 455  006a cd0000        	call	_SPI_Cmd
 457  006d 84            	pop	a
 458                     ; 87 }
 461  006e 81            	ret	
 892                     .const:	section	.text
 893  0000               L67:
 894  0000 00000fff      	dc.l	4095
 895                     ; 98 ERR_TypeDef SPI_SendByte( uint8_t data ) {
 896                     .text:	section	.text,new
 897  0000               _SPI_SendByte:
 899  0000 88            	push	a
 900       00000000      OFST:	set	0
 903  0001 5f            	clrw	x
 904  0002 cf004a        	ldw	L3_errTimeout+2,x
 905  0005 cf0048        	ldw	L3_errTimeout,x
 906  0008 201b          	jra	L523
 907  000a               L123:
 908                     ; 99 	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_TXE ) == RESET ) {
 910  000a ae0048        	ldw	x,#L3_errTimeout
 911  000d cd0000        	call	c_ltor
 913  0010 ae0000        	ldw	x,#L67
 914  0013 cd0000        	call	c_lcmp
 916  0016 2505          	jrult	L133
 917                     ; 100 		return ERR_BUSY;
 919  0018 a608          	ld	a,#8
 922  001a 5b01          	addw	sp,#1
 923  001c 81            	ret	
 924  001d               L133:
 925                     ; 99 	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_TXE ) == RESET ) {
 927  001d ae0048        	ldw	x,#L3_errTimeout
 928  0020 a601          	ld	a,#1
 929  0022 cd0000        	call	c_lgadc
 931  0025               L523:
 934  0025 4b02          	push	#2
 935  0027 ae5200        	ldw	x,#20992
 936  002a cd0000        	call	_SPI_GetFlagStatus
 938  002d 5b01          	addw	sp,#1
 939  002f 4d            	tnz	a
 940  0030 27d8          	jreq	L123
 941                     ; 102 	SPI_ClearFlag( SPI, SPI_FLAG_TXE );
 943  0032 4b02          	push	#2
 944  0034 ae5200        	ldw	x,#20992
 945  0037 cd0000        	call	_SPI_ClearFlag
 947  003a 84            	pop	a
 948                     ; 104 	SPI_SendData( SPI, data );
 950  003b 7b01          	ld	a,(OFST+1,sp)
 951  003d 88            	push	a
 952  003e ae5200        	ldw	x,#20992
 953  0041 cd0000        	call	_SPI_SendData
 955  0044 84            	pop	a
 956                     ; 106 	return ERR_OK; 
 958  0045 4f            	clr	a
 961  0046 5b01          	addw	sp,#1
 962  0048 81            	ret	
 999                     ; 114 ERR_TypeDef SPI_SendBytes( uint8_t *data ) {
1000                     .text:	section	.text,new
1001  0000               _SPI_SendBytes:
1003  0000 89            	pushw	x
1004       00000000      OFST:	set	0
1007  0001 2010          	jra	L353
1008  0003               L153:
1009                     ; 116 		if ( SPI_SendByte( *data++ ) == ERR_BUSY ) {
1011  0003 5c            	incw	x
1012  0004 1f01          	ldw	(OFST+1,sp),x
1013  0006 5a            	decw	x
1014  0007 f6            	ld	a,(x)
1015  0008 cd0000        	call	_SPI_SendByte
1017  000b a108          	cp	a,#8
1018  000d 2604          	jrne	L353
1019                     ; 117 			return ERR_BUSY;
1021  000f a608          	ld	a,#8
1023  0011 2005          	jra	L211
1024  0013               L353:
1025                     ; 115 	while ( *data ) {
1027  0013 1e01          	ldw	x,(OFST+1,sp)
1028  0015 f6            	ld	a,(x)
1029  0016 26eb          	jrne	L153
1030                     ; 121 	return ERR_OK;
1033  0018               L211:
1035  0018 85            	popw	x
1036  0019 81            	ret	
1080                     ; 130 ERR_TypeDef SPI_SendLimitBytes( uint8_t *data, uint8_t length ) {
1081                     .text:	section	.text,new
1082  0000               _SPI_SendLimitBytes:
1084  0000 89            	pushw	x
1085       00000000      OFST:	set	0
1088  0001 2012          	jra	L304
1089  0003               L104:
1090                     ; 132 		if ( SPI_SendByte( *data++ ) == ERR_BUSY ) {
1092  0003 1e01          	ldw	x,(OFST+1,sp)
1093  0005 5c            	incw	x
1094  0006 1f01          	ldw	(OFST+1,sp),x
1095  0008 5a            	decw	x
1096  0009 f6            	ld	a,(x)
1097  000a cd0000        	call	_SPI_SendByte
1099  000d a108          	cp	a,#8
1100  000f 2604          	jrne	L304
1101                     ; 133 			return ERR_BUSY;
1103  0011 a608          	ld	a,#8
1105  0013 2007          	jra	L021
1106  0015               L304:
1107                     ; 131 	while ( length-- ) {
1109  0015 7b05          	ld	a,(OFST+5,sp)
1110  0017 0a05          	dec	(OFST+5,sp)
1111  0019 4d            	tnz	a
1112  001a 26e7          	jrne	L104
1113                     ; 137 	return ERR_OK;
1116  001c               L021:
1118  001c 85            	popw	x
1119  001d 81            	ret	
1159                     ; 145 ERR_TypeDef SPI_RecvByte( uint8_t *return_byte ) {
1160                     .text:	section	.text,new
1161  0000               _SPI_RecvByte:
1163  0000 89            	pushw	x
1164       00000000      OFST:	set	0
1167  0001 5f            	clrw	x
1168  0002 cf004a        	ldw	L3_errTimeout+2,x
1169  0005 cf0048        	ldw	L3_errTimeout,x
1170  0008 201a          	jra	L334
1171  000a               L724:
1172                     ; 146 	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == RESET ) {
1174  000a ae0048        	ldw	x,#L3_errTimeout
1175  000d cd0000        	call	c_ltor
1177  0010 ae0000        	ldw	x,#L67
1178  0013 cd0000        	call	c_lcmp
1180  0016 2504          	jrult	L734
1181                     ; 147 		return ERR_RXEMPTY;
1183  0018 a60a          	ld	a,#10
1185  001a 2028          	jra	L231
1186  001c               L734:
1187                     ; 146 	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == RESET ) {
1189  001c ae0048        	ldw	x,#L3_errTimeout
1190  001f a601          	ld	a,#1
1191  0021 cd0000        	call	c_lgadc
1193  0024               L334:
1196  0024 4b01          	push	#1
1197  0026 ae5200        	ldw	x,#20992
1198  0029 cd0000        	call	_SPI_GetFlagStatus
1200  002c 5b01          	addw	sp,#1
1201  002e 4d            	tnz	a
1202  002f 27d9          	jreq	L724
1203                     ; 148 	}SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
1205  0031 4b01          	push	#1
1206  0033 ae5200        	ldw	x,#20992
1207  0036 cd0000        	call	_SPI_ClearFlag
1209  0039 ae5200        	ldw	x,#20992
1210  003c 84            	pop	a
1211                     ; 150 	*return_byte = SPI_ReceiveData( SPI );
1213  003d cd0000        	call	_SPI_ReceiveData
1215  0040 1e01          	ldw	x,(OFST+1,sp)
1216  0042 f7            	ld	(x),a
1217                     ; 152 	return ERR_OK;
1219  0043 4f            	clr	a
1221  0044               L231:
1223  0044 85            	popw	x
1224  0045 81            	ret	
1263                     ; 160 ERR_TypeDef SPI_RecvBytes( uint8_t *return_array ) {
1264                     .text:	section	.text,new
1265  0000               _SPI_RecvBytes:
1267  0000 89            	pushw	x
1268       00000000      OFST:	set	0
1271  0001 5f            	clrw	x
1272  0002 cf004a        	ldw	L3_errTimeout+2,x
1273  0005 cf0048        	ldw	L3_errTimeout,x
1274  0008 2023          	jra	L364
1275  000a               L754:
1276                     ; 161 	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == RESET ) {
1278  000a ae0048        	ldw	x,#L3_errTimeout
1279  000d cd0000        	call	c_ltor
1281  0010 ae0000        	ldw	x,#L67
1282  0013 cd0000        	call	c_lcmp
1284  0016 250d          	jrult	L764
1285                     ; 162 		SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE );
1287  0018 4b01          	push	#1
1288  001a ae5200        	ldw	x,#20992
1289  001d cd0000        	call	_SPI_GetFlagStatus
1291  0020 84            	pop	a
1292                     ; 163 		return ERR_RXEMPTY;
1294  0021 a60a          	ld	a,#10
1296  0023 2025          	jra	L441
1297  0025               L764:
1298                     ; 161 	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == RESET ) {
1300  0025 ae0048        	ldw	x,#L3_errTimeout
1301  0028 a601          	ld	a,#1
1302  002a cd0000        	call	c_lgadc
1304  002d               L364:
1307  002d 4b01          	push	#1
1308  002f ae5200        	ldw	x,#20992
1309  0032 cd0000        	call	_SPI_GetFlagStatus
1311  0035 5b01          	addw	sp,#1
1312  0037 4d            	tnz	a
1313  0038 27d0          	jreq	L754
1315  003a 1e01          	ldw	x,(OFST+1,sp)
1316  003c 2005          	jra	L374
1317  003e               L174:
1318                     ; 167 		return_array++;
1320  003e 1e01          	ldw	x,(OFST+1,sp)
1321  0040 5c            	incw	x
1322  0041 1f01          	ldw	(OFST+1,sp),x
1323  0043               L374:
1324                     ; 166 	while ( SPI_RecvByte(return_array) == ERR_OK ) {
1326  0043 cd0000        	call	_SPI_RecvByte
1328  0046 4d            	tnz	a
1329  0047 27f5          	jreq	L174
1330                     ; 170 	return ERR_OK;
1332  0049 4f            	clr	a
1334  004a               L441:
1336  004a 85            	popw	x
1337  004b 81            	ret	
1388                     ; 179 ERR_TypeDef SPI_RecvBytesWithLength( uint8_t * return_array, uint8_t *length ) {
1389                     .text:	section	.text,new
1390  0000               _SPI_RecvBytesWithLength:
1392  0000 89            	pushw	x
1393       00000000      OFST:	set	0
1396                     ; 180 	*length = 0;
1398  0001 1e05          	ldw	x,(OFST+5,sp)
1399  0003 7f            	clr	(x)
1401  0004 5f            	clrw	x
1402  0005 cf004a        	ldw	L3_errTimeout+2,x
1403  0008 cf0048        	ldw	L3_errTimeout,x
1405  000b 201a          	jra	L525
1406  000d               L125:
1407                     ; 181 	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == RESET ) {
1409  000d ae0048        	ldw	x,#L3_errTimeout
1410  0010 cd0000        	call	c_ltor
1412  0013 ae0000        	ldw	x,#L67
1413  0016 cd0000        	call	c_lcmp
1415  0019 2504          	jrult	L135
1416                     ; 182 		return ERR_RXEMPTY;
1418  001b a60a          	ld	a,#10
1420  001d 2031          	jra	L651
1421  001f               L135:
1422                     ; 181 	ERR_TIMEOUT( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE ) == RESET ) {
1424  001f ae0048        	ldw	x,#L3_errTimeout
1425  0022 a601          	ld	a,#1
1426  0024 cd0000        	call	c_lgadc
1428  0027               L525:
1431  0027 4b01          	push	#1
1432  0029 ae5200        	ldw	x,#20992
1433  002c cd0000        	call	_SPI_GetFlagStatus
1435  002f 5b01          	addw	sp,#1
1436  0031 4d            	tnz	a
1437  0032 27d9          	jreq	L125
1438                     ; 184 	SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
1440  0034 4b01          	push	#1
1441  0036 ae5200        	ldw	x,#20992
1442  0039 cd0000        	call	_SPI_ClearFlag
1444  003c 84            	pop	a
1446  003d 2008          	jra	L535
1447  003f               L335:
1448                     ; 187 		return_array++;
1450  003f 1e01          	ldw	x,(OFST+1,sp)
1451  0041 5c            	incw	x
1452  0042 1f01          	ldw	(OFST+1,sp),x
1453                     ; 188 		(*length)++;
1455  0044 1e05          	ldw	x,(OFST+5,sp)
1456  0046 7c            	inc	(x)
1457  0047               L535:
1458                     ; 186 	while ( SPI_RecvByte(return_array) == ERR_OK ) {
1460  0047 1e01          	ldw	x,(OFST+1,sp)
1461  0049 cd0000        	call	_SPI_RecvByte
1463  004c 4d            	tnz	a
1464  004d 27f0          	jreq	L335
1465                     ; 191 	return ERR_OK;
1467  004f 4f            	clr	a
1469  0050               L651:
1471  0050 85            	popw	x
1472  0051 81            	ret	
1521                     ; 203 ERR_TypeDef SPI_IRQ_SendByte( uint8_t data ) {
1522                     .text:	section	.text,new
1523  0000               _SPI_IRQ_SendByte:
1525  0000 88            	push	a
1526  0001 89            	pushw	x
1527       00000002      OFST:	set	2
1530                     ; 204 	struct SPI_Buffer *ptr = &SPI_TxBuffer;
1532  0002 ae0024        	ldw	x,#L51_SPI_TxBuffer
1533  0005 1f01          	ldw	(OFST-1,sp),x
1535  0007 5f            	clrw	x
1536  0008 cf004a        	ldw	L3_errTimeout+2,x
1537  000b cf0048        	ldw	L3_errTimeout,x
1539  000e 201a          	jra	L765
1540  0010               L365:
1541                     ; 206   ERR_TIMEOUT( SPI_LENGTH(ptr) >= SPI_BUFFER_SIZE )
1543  0010 ae0048        	ldw	x,#L3_errTimeout
1544  0013 cd0000        	call	c_ltor
1546  0016 ae0000        	ldw	x,#L67
1547  0019 cd0000        	call	c_lcmp
1549  001c 2504          	jrult	L375
1550                     ; 207     return ERR_TXFULL;
1552  001e a60b          	ld	a,#11
1554  0020 206b          	jra	L271
1555  0022               L375:
1556                     ; 206   ERR_TIMEOUT( SPI_LENGTH(ptr) >= SPI_BUFFER_SIZE )
1558  0022 ae0048        	ldw	x,#L3_errTimeout
1559  0025 a601          	ld	a,#1
1560  0027 cd0000        	call	c_lgadc
1562  002a               L765:
1565  002a 1e01          	ldw	x,(OFST-1,sp)
1566  002c 9093          	ldw	y,x
1567  002e fe            	ldw	x,(x)
1568  002f 90e302        	cpw	x,(2,y)
1569  0032 241a          	jruge	L261
1570  0034 ae0020        	ldw	x,#32
1571  0037 90ee02        	ldw	y,(2,y)
1572  003a 90bf00        	ldw	c_x,y
1573  003d 1601          	ldw	y,(OFST-1,sp)
1574  003f 72b00000      	subw	x,c_x
1575  0043 90fe          	ldw	y,(y)
1576  0045 90bf00        	ldw	c_x,y
1577  0048 72bb0000      	addw	x,c_x
1578  004c 200d          	jra	L461
1579  004e               L261:
1580  004e 90ee02        	ldw	y,(2,y)
1581  0051 1e01          	ldw	x,(OFST-1,sp)
1582  0053 fe            	ldw	x,(x)
1583  0054 90bf00        	ldw	c_x,y
1584  0057 72b00000      	subw	x,c_x
1585  005b               L461:
1586  005b a30020        	cpw	x,#32
1587  005e 24b0          	jruge	L365
1588                     ; 209   ptr->buffer[SPI_IDX_PTR(ptr->in)] = data;
1590  0060 1e01          	ldw	x,(OFST-1,sp)
1591  0062 9093          	ldw	y,x
1592  0064 90fe          	ldw	y,(y)
1593  0066 6c01          	inc	(1,x)
1594  0068 2601          	jrne	L661
1595  006a 7c            	inc	(x)
1596  006b               L661:
1597  006b 93            	ldw	x,y
1598  006c 01            	rrwa	x,a
1599  006d a41f          	and	a,#31
1600  006f 5f            	clrw	x
1601  0070 02            	rlwa	x,a
1602  0071 72fb01        	addw	x,(OFST-1,sp)
1603  0074 7b03          	ld	a,(OFST+1,sp)
1604  0076 e704          	ld	(4,x),a
1605                     ; 212   if ( SPI_TxEmpty ) {										
1607  0078 c60000        	ld	a,L12_SPI_TxEmpty
1608  007b 270f          	jreq	L575
1609                     ; 213     SPI_TxEmpty ^= SPI_TxEmpty;
1611  007d 725f0000      	clr	L12_SPI_TxEmpty
1612                     ; 216 		SPI_ITConfig(SPI, SPI_IT_TXE, ENABLE);
1614  0081 4b01          	push	#1
1615  0083 4b17          	push	#23
1616  0085 ae5200        	ldw	x,#20992
1617  0088 cd0000        	call	_SPI_ITConfig
1619  008b 85            	popw	x
1620  008c               L575:
1621                     ; 219 	return ERR_OK;
1623  008c 4f            	clr	a
1625  008d               L271:
1627  008d 5b03          	addw	sp,#3
1628  008f 81            	ret	
1665                     ; 227 ERR_TypeDef SPI_IRQ_SendBytes( uint8_t * data ) {
1666                     .text:	section	.text,new
1667  0000               _SPI_IRQ_SendBytes:
1669  0000 89            	pushw	x
1670       00000000      OFST:	set	0
1673  0001 2010          	jra	L716
1674  0003               L516:
1675                     ; 229 		if ( SPI_IRQ_SendByte( *data++ ) == ERR_TXFULL ) {
1677  0003 5c            	incw	x
1678  0004 1f01          	ldw	(OFST+1,sp),x
1679  0006 5a            	decw	x
1680  0007 f6            	ld	a,(x)
1681  0008 cd0000        	call	_SPI_IRQ_SendByte
1683  000b a10b          	cp	a,#11
1684  000d 2604          	jrne	L716
1685                     ; 230 			return ERR_TXFULL;
1687  000f a60b          	ld	a,#11
1689  0011 2005          	jra	L002
1690  0013               L716:
1691                     ; 228 	while ( *data ) {
1693  0013 1e01          	ldw	x,(OFST+1,sp)
1694  0015 f6            	ld	a,(x)
1695  0016 26eb          	jrne	L516
1696                     ; 234 	return ERR_OK;
1699  0018               L002:
1701  0018 85            	popw	x
1702  0019 81            	ret	
1747                     ; 243 ERR_TypeDef SPI_IRQ_SendLimitBytes( uint8_t * data, uint8_t length ) {
1748                     .text:	section	.text,new
1749  0000               _SPI_IRQ_SendLimitBytes:
1751  0000 89            	pushw	x
1752       00000000      OFST:	set	0
1755  0001 2012          	jra	L746
1756  0003               L546:
1757                     ; 245 		if ( SPI_IRQ_SendByte( *data++ ) == ERR_TXFULL ) {
1759  0003 1e01          	ldw	x,(OFST+1,sp)
1760  0005 5c            	incw	x
1761  0006 1f01          	ldw	(OFST+1,sp),x
1762  0008 5a            	decw	x
1763  0009 f6            	ld	a,(x)
1764  000a cd0000        	call	_SPI_IRQ_SendByte
1766  000d a10b          	cp	a,#11
1767  000f 2604          	jrne	L746
1768                     ; 246 			return ERR_TXFULL;
1770  0011 a60b          	ld	a,#11
1772  0013 2007          	jra	L602
1773  0015               L746:
1774                     ; 244 	while ( length-- ) {
1776  0015 7b05          	ld	a,(OFST+5,sp)
1777  0017 0a05          	dec	(OFST+5,sp)
1778  0019 4d            	tnz	a
1779  001a 26e7          	jrne	L546
1780                     ; 249 	return ERR_OK;
1783  001c               L602:
1785  001c 85            	popw	x
1786  001d 81            	ret	
1836                     ; 259 ERR_TypeDef SPI_IRQ_RecvByte( uint8_t * return_byte ) {
1837                     .text:	section	.text,new
1838  0000               _SPI_IRQ_RecvByte:
1840  0000 89            	pushw	x
1841  0001 89            	pushw	x
1842       00000002      OFST:	set	2
1845                     ; 260 	struct SPI_Buffer *ptr = &SPI_RxBuffer;
1847  0002 ae0000        	ldw	x,#L71_SPI_RxBuffer
1848  0005 1f01          	ldw	(OFST-1,sp),x
1850  0007 5f            	clrw	x
1851  0008 cf004a        	ldw	L3_errTimeout+2,x
1852  000b cf0048        	ldw	L3_errTimeout,x
1854  000e 201a          	jra	L507
1855  0010               L107:
1856                     ; 262 	ERR_TIMEOUT( SPI_LENGTH(ptr) == 0 ) {
1858  0010 ae0048        	ldw	x,#L3_errTimeout
1859  0013 cd0000        	call	c_ltor
1861  0016 ae0000        	ldw	x,#L67
1862  0019 cd0000        	call	c_lcmp
1864  001c 2504          	jrult	L117
1865                     ; 263 		return ERR_RXEMPTY;
1867  001e a60a          	ld	a,#10
1869  0020 205a          	jra	L022
1870  0022               L117:
1871                     ; 262 	ERR_TIMEOUT( SPI_LENGTH(ptr) == 0 ) {
1873  0022 ae0048        	ldw	x,#L3_errTimeout
1874  0025 a601          	ld	a,#1
1875  0027 cd0000        	call	c_lgadc
1877  002a               L507:
1880  002a 1e01          	ldw	x,(OFST-1,sp)
1881  002c 9093          	ldw	y,x
1882  002e fe            	ldw	x,(x)
1883  002f 90e302        	cpw	x,(2,y)
1884  0032 241a          	jruge	L212
1885  0034 ae0020        	ldw	x,#32
1886  0037 90ee02        	ldw	y,(2,y)
1887  003a 90bf00        	ldw	c_x,y
1888  003d 1601          	ldw	y,(OFST-1,sp)
1889  003f 72b00000      	subw	x,c_x
1890  0043 90fe          	ldw	y,(y)
1891  0045 90bf00        	ldw	c_x,y
1892  0048 72bb0000      	addw	x,c_x
1893  004c 200d          	jra	L412
1894  004e               L212:
1895  004e 90ee02        	ldw	y,(2,y)
1896  0051 1e01          	ldw	x,(OFST-1,sp)
1897  0053 fe            	ldw	x,(x)
1898  0054 90bf00        	ldw	c_x,y
1899  0057 72b00000      	subw	x,c_x
1900  005b               L412:
1901  005b a30000        	cpw	x,#0
1902  005e 27b0          	jreq	L107
1903                     ; 266 	*return_byte = ptr->buffer[SPI_IDX_PTR(ptr->out)];
1905  0060 1e01          	ldw	x,(OFST-1,sp)
1906  0062 9093          	ldw	y,x
1907  0064 90ee02        	ldw	y,(2,y)
1908  0067 6c03          	inc	(3,x)
1909  0069 2602          	jrne	L612
1910  006b 6c02          	inc	(2,x)
1911  006d               L612:
1912  006d 93            	ldw	x,y
1913  006e 01            	rrwa	x,a
1914  006f a41f          	and	a,#31
1915  0071 5f            	clrw	x
1916  0072 02            	rlwa	x,a
1917  0073 72fb01        	addw	x,(OFST-1,sp)
1918  0076 e604          	ld	a,(4,x)
1919  0078 1e03          	ldw	x,(OFST+1,sp)
1920  007a f7            	ld	(x),a
1921                     ; 268 	return ERR_OK;
1923  007b 4f            	clr	a
1925  007c               L022:
1927  007c 5b04          	addw	sp,#4
1928  007e 81            	ret	
1980                     ; 276 ERR_TypeDef SPI_IRQ_RecvBytes( uint8_t * return_array ) {
1981                     .text:	section	.text,new
1982  0000               _SPI_IRQ_RecvBytes:
1984  0000 89            	pushw	x
1985  0001 89            	pushw	x
1986       00000002      OFST:	set	2
1989                     ; 277 	struct SPI_Buffer *ptr = &SPI_RxBuffer;
1991  0002 ae0000        	ldw	x,#L71_SPI_RxBuffer
1992  0005 1f01          	ldw	(OFST-1,sp),x
1994  0007 5f            	clrw	x
1995  0008 cf004a        	ldw	L3_errTimeout+2,x
1996  000b cf0048        	ldw	L3_errTimeout,x
1998  000e 201d          	jra	L347
1999  0010               L737:
2000                     ; 278 	ERR_TIMEOUT( SPI_LENGTH(ptr) == 0 ) {
2002  0010 ae0048        	ldw	x,#L3_errTimeout
2003  0013 cd0000        	call	c_ltor
2005  0016 ae0000        	ldw	x,#L67
2006  0019 cd0000        	call	c_lcmp
2008  001c 2507          	jrult	L747
2009                     ; 279 		SPI_BufferInit();
2011  001e cd0000        	call	_SPI_BufferInit
2013                     ; 280 		return ERR_RXEMPTY;
2015  0021 a60a          	ld	a,#10
2017  0023 204e          	jra	L432
2018  0025               L747:
2019                     ; 278 	ERR_TIMEOUT( SPI_LENGTH(ptr) == 0 ) {
2021  0025 ae0048        	ldw	x,#L3_errTimeout
2022  0028 a601          	ld	a,#1
2023  002a cd0000        	call	c_lgadc
2025  002d               L347:
2028  002d 1e01          	ldw	x,(OFST-1,sp)
2029  002f 9093          	ldw	y,x
2030  0031 fe            	ldw	x,(x)
2031  0032 90e302        	cpw	x,(2,y)
2032  0035 241a          	jruge	L622
2033  0037 ae0020        	ldw	x,#32
2034  003a 90ee02        	ldw	y,(2,y)
2035  003d 90bf00        	ldw	c_x,y
2036  0040 1601          	ldw	y,(OFST-1,sp)
2037  0042 72b00000      	subw	x,c_x
2038  0046 90fe          	ldw	y,(y)
2039  0048 90bf00        	ldw	c_x,y
2040  004b 72bb0000      	addw	x,c_x
2041  004f 200d          	jra	L032
2042  0051               L622:
2043  0051 90ee02        	ldw	y,(2,y)
2044  0054 1e01          	ldw	x,(OFST-1,sp)
2045  0056 fe            	ldw	x,(x)
2046  0057 90bf00        	ldw	c_x,y
2047  005a 72b00000      	subw	x,c_x
2048  005e               L032:
2049  005e a30000        	cpw	x,#0
2050  0061 27ad          	jreq	L737
2052  0063 1e03          	ldw	x,(OFST+1,sp)
2053  0065 2005          	jra	L357
2054  0067               L157:
2055                     ; 284 		return_array++;
2057  0067 1e03          	ldw	x,(OFST+1,sp)
2058  0069 5c            	incw	x
2059  006a 1f03          	ldw	(OFST+1,sp),x
2060  006c               L357:
2061                     ; 283 	while ( SPI_IRQ_RecvByte(return_array) == ERR_OK ) {
2063  006c cd0000        	call	_SPI_IRQ_RecvByte
2065  006f 4d            	tnz	a
2066  0070 27f5          	jreq	L157
2067                     ; 287 	return ERR_OK;
2069  0072 4f            	clr	a
2071  0073               L432:
2073  0073 5b04          	addw	sp,#4
2074  0075 81            	ret	
2136                     ; 296 ERR_TypeDef SPI_IRQ_RecvBytesWithLength( uint8_t * return_array, uint8_t * length ) {
2137                     .text:	section	.text,new
2138  0000               _SPI_IRQ_RecvBytesWithLength:
2140  0000 89            	pushw	x
2141  0001 89            	pushw	x
2142       00000002      OFST:	set	2
2145                     ; 297 	struct SPI_Buffer *ptr = &SPI_RxBuffer;
2147  0002 ae0000        	ldw	x,#L71_SPI_RxBuffer
2148  0005 1f01          	ldw	(OFST-1,sp),x
2149                     ; 298 	*length ^= *length;
2151  0007 1e07          	ldw	x,(OFST+5,sp)
2152  0009 7f            	clr	(x)
2154  000a 5f            	clrw	x
2155  000b cf004a        	ldw	L3_errTimeout+2,x
2156  000e cf0048        	ldw	L3_errTimeout,x
2158  0011 201a          	jra	L3101
2159  0013               L7001:
2160                     ; 300 	ERR_TIMEOUT( SPI_LENGTH(ptr) == 0 ) {
2162  0013 ae0048        	ldw	x,#L3_errTimeout
2163  0016 cd0000        	call	c_ltor
2165  0019 ae0000        	ldw	x,#L67
2166  001c cd0000        	call	c_lcmp
2168  001f 2504          	jrult	L7101
2169                     ; 301 		return ERR_RXEMPTY;
2171  0021 a60a          	ld	a,#10
2173  0023 2051          	jra	L642
2174  0025               L7101:
2175                     ; 300 	ERR_TIMEOUT( SPI_LENGTH(ptr) == 0 ) {
2177  0025 ae0048        	ldw	x,#L3_errTimeout
2178  0028 a601          	ld	a,#1
2179  002a cd0000        	call	c_lgadc
2181  002d               L3101:
2184  002d 1e01          	ldw	x,(OFST-1,sp)
2185  002f 9093          	ldw	y,x
2186  0031 fe            	ldw	x,(x)
2187  0032 90e302        	cpw	x,(2,y)
2188  0035 241a          	jruge	L042
2189  0037 ae0020        	ldw	x,#32
2190  003a 90ee02        	ldw	y,(2,y)
2191  003d 90bf00        	ldw	c_x,y
2192  0040 1601          	ldw	y,(OFST-1,sp)
2193  0042 72b00000      	subw	x,c_x
2194  0046 90fe          	ldw	y,(y)
2195  0048 90bf00        	ldw	c_x,y
2196  004b 72bb0000      	addw	x,c_x
2197  004f 200d          	jra	L242
2198  0051               L042:
2199  0051 90ee02        	ldw	y,(2,y)
2200  0054 1e01          	ldw	x,(OFST-1,sp)
2201  0056 fe            	ldw	x,(x)
2202  0057 90bf00        	ldw	c_x,y
2203  005a 72b00000      	subw	x,c_x
2204  005e               L242:
2205  005e a30000        	cpw	x,#0
2206  0061 27b0          	jreq	L7001
2208  0063 2008          	jra	L3201
2209  0065               L1201:
2210                     ; 305 		return_array++;
2212  0065 1e03          	ldw	x,(OFST+1,sp)
2213  0067 5c            	incw	x
2214  0068 1f03          	ldw	(OFST+1,sp),x
2215                     ; 306 		(*length)++;
2217  006a 1e07          	ldw	x,(OFST+5,sp)
2218  006c 7c            	inc	(x)
2219  006d               L3201:
2220                     ; 304 	while ( SPI_IRQ_RecvByte(return_array) == ERR_OK ) {
2222  006d 1e03          	ldw	x,(OFST+1,sp)
2223  006f cd0000        	call	_SPI_IRQ_RecvByte
2225  0072 4d            	tnz	a
2226  0073 27f0          	jreq	L1201
2227                     ; 309 	return ERR_OK;
2229  0075 4f            	clr	a
2231  0076               L642:
2233  0076 5b04          	addw	sp,#4
2234  0078 81            	ret	
2283                     ; 318 void SPI_InterruptHandler( void ) {
2284                     .text:	section	.text,new
2285  0000               _SPI_InterruptHandler:
2287  0000 89            	pushw	x
2288       00000002      OFST:	set	2
2291                     ; 322 	if ( SPI_GetITStatus( SPI, SPI_IT_TXE ) == SET ) {
2293  0001 4b17          	push	#23
2294  0003 ae5200        	ldw	x,#20992
2295  0006 cd0000        	call	_SPI_GetITStatus
2297  0009 5b01          	addw	sp,#1
2298  000b 4a            	dec	a
2299  000c 2660          	jrne	L7401
2300                     ; 323 		if ( SPI_GetFlagStatus( SPI, SPI_FLAG_TXE )) {
2302  000e 4b02          	push	#2
2303  0010 ae5200        	ldw	x,#20992
2304  0013 cd0000        	call	_SPI_GetFlagStatus
2306  0016 5b01          	addw	sp,#1
2307  0018 4d            	tnz	a
2308  0019 274a          	jreq	L1501
2309                     ; 324 			SPI_ClearFlag( SPI, SPI_FLAG_TXE );
2311  001b 4b02          	push	#2
2312  001d ae5200        	ldw	x,#20992
2313  0020 cd0000        	call	_SPI_ClearFlag
2315  0023 ce0024        	ldw	x,L51_SPI_TxBuffer
2316  0026 c30026        	cpw	x,L51_SPI_TxBuffer+2
2317  0029 84            	pop	a
2318                     ; 325 			ptr = &SPI_TxBuffer;
2320                     ; 326 			if ( ptr->in != ptr->out ) {
2322  002a 2723          	jreq	L3501
2323                     ; 327 				SPI_SendData( SPI, ptr->buffer[SPI_IDX_PTR(ptr->out)] );
2325  002c ce0026        	ldw	x,L51_SPI_TxBuffer+2
2326  002f 725c0027      	inc	L51_SPI_TxBuffer+3
2327  0033 2604          	jrne	L262
2328  0035 725c0026      	inc	L51_SPI_TxBuffer+2
2329  0039               L262:
2330  0039 01            	rrwa	x,a
2331  003a a41f          	and	a,#31
2332  003c 5f            	clrw	x
2333  003d 02            	rlwa	x,a
2334  003e d60028        	ld	a,(L51_SPI_TxBuffer+4,x)
2335  0041 88            	push	a
2336  0042 ae5200        	ldw	x,#20992
2337  0045 cd0000        	call	_SPI_SendData
2339  0048 725f0000      	clr	L12_SPI_TxEmpty
2340  004c 84            	pop	a
2341                     ; 328 				SPI_TxEmpty ^= SPI_TxEmpty;
2344  004d 2016          	jra	L1501
2345  004f               L3501:
2346                     ; 330 				ptr->in ^= ptr->in;
2348  004f 5f            	clrw	x
2349  0050 cf0024        	ldw	L51_SPI_TxBuffer,x
2350                     ; 331 				ptr->out ^= ptr->out;
2352  0053 cf0026        	ldw	L51_SPI_TxBuffer+2,x
2353                     ; 332         SPI_TxEmpty = 1;
2355  0056 35010000      	mov	L12_SPI_TxEmpty,#1
2356                     ; 335 				SPI_ITConfig(SPI, SPI_IT_TXE, DISABLE);
2358  005a 4b00          	push	#0
2359  005c 4b17          	push	#23
2360  005e ae5200        	ldw	x,#20992
2361  0061 cd0000        	call	_SPI_ITConfig
2363  0064 85            	popw	x
2364  0065               L1501:
2365                     ; 339 		SPI_ClearITPendingBit(SPI, SPI_IT_TXE);
2367  0065 4b17          	push	#23
2368  0067 ae5200        	ldw	x,#20992
2369  006a cd0000        	call	_SPI_ClearITPendingBit
2371  006d 84            	pop	a
2372  006e               L7401:
2373                     ; 344 	if ( SPI_GetITStatus( SPI, SPI_IT_RXNE ) == SET ) {
2375  006e 4b06          	push	#6
2376  0070 ae5200        	ldw	x,#20992
2377  0073 cd0000        	call	_SPI_GetITStatus
2379  0076 5b01          	addw	sp,#1
2380  0078 4a            	dec	a
2381  0079 264f          	jrne	L7501
2382                     ; 345 		if ( SPI_GetFlagStatus( SPI, SPI_FLAG_RXNE )) {
2384  007b 4b01          	push	#1
2385  007d ae5200        	ldw	x,#20992
2386  0080 cd0000        	call	_SPI_GetFlagStatus
2388  0083 5b01          	addw	sp,#1
2389  0085 4d            	tnz	a
2390  0086 2739          	jreq	L1601
2391                     ; 346 			SPI_ClearFlag( SPI, SPI_FLAG_RXNE );
2393  0088 4b01          	push	#1
2394  008a ae5200        	ldw	x,#20992
2395  008d cd0000        	call	_SPI_ClearFlag
2397  0090 ce0000        	ldw	x,L71_SPI_RxBuffer
2398  0093 72b00002      	subw	x,L71_SPI_RxBuffer+2
2399  0097 84            	pop	a
2400                     ; 347 			ptr = &SPI_RxBuffer;
2402                     ; 348 			if ((( ptr->in - ptr->out ) & ~(SPI_BUFFER_SIZE - 1)) == 0) {
2404  0098 01            	rrwa	x,a
2405  0099 a4e0          	and	a,#224
2406  009b 02            	rlwa	x,a
2407  009c 5d            	tnzw	x
2408  009d 261f          	jrne	L3601
2409                     ; 349         ptr->buffer[SPI_IDX_PTR(ptr->in)] = SPI_ReceiveData( SPI );
2411  009f ce0000        	ldw	x,L71_SPI_RxBuffer
2412  00a2 725c0001      	inc	L71_SPI_RxBuffer+1
2413  00a6 2604          	jrne	L672
2414  00a8 725c0000      	inc	L71_SPI_RxBuffer
2415  00ac               L672:
2416  00ac 01            	rrwa	x,a
2417  00ad a41f          	and	a,#31
2418  00af 5f            	clrw	x
2419  00b0 02            	rlwa	x,a
2420  00b1 89            	pushw	x
2421  00b2 ae5200        	ldw	x,#20992
2422  00b5 cd0000        	call	_SPI_ReceiveData
2424  00b8 85            	popw	x
2425  00b9 d70004        	ld	(L71_SPI_RxBuffer+4,x),a
2427  00bc 2003          	jra	L1601
2428  00be               L3601:
2429                     ; 351 				SPI_BufferInit();
2431  00be cd0000        	call	_SPI_BufferInit
2433  00c1               L1601:
2434                     ; 355 		SPI_ClearITPendingBit( SPI, SPI_IT_RXNE );
2436  00c1 4b06          	push	#6
2437  00c3 ae5200        	ldw	x,#20992
2438  00c6 cd0000        	call	_SPI_ClearITPendingBit
2440  00c9 84            	pop	a
2441  00ca               L7501:
2442                     ; 359 }
2445  00ca 85            	popw	x
2446  00cb 81            	ret	
2459                     	xdef	_SPI_BufferInit
2460                     	xdef	_SPI_InterruptHandler
2461                     	xdef	_SPI_IRQ_RecvBytesWithLength
2462                     	xdef	_SPI_IRQ_RecvBytes
2463                     	xdef	_SPI_IRQ_RecvByte
2464                     	xdef	_SPI_IRQ_SendLimitBytes
2465                     	xdef	_SPI_IRQ_SendBytes
2466                     	xdef	_SPI_IRQ_SendByte
2467                     	xdef	_SPI_RecvBytesWithLength
2468                     	xdef	_SPI_RecvBytes
2469                     	xdef	_SPI_RecvByte
2470                     	xdef	_SPI_SendLimitBytes
2471                     	xdef	_SPI_SendBytes
2472                     	xdef	_SPI_SendByte
2473                     	xdef	_SPI_DeInitialize
2474                     	xdef	_SPI_Initialize
2475                     	switch	.bss
2476  0000               L71_SPI_RxBuffer:
2477  0000 000000000000  	ds.b	36
2478  0024               L51_SPI_TxBuffer:
2479  0024 000000000000  	ds.b	36
2480  0048               L3_errTimeout:
2481  0048 00000000      	ds.b	4
2482                     	xref	_SPI_ClearITPendingBit
2483                     	xref	_SPI_GetITStatus
2484                     	xref	_SPI_ClearFlag
2485                     	xref	_SPI_GetFlagStatus
2486                     	xref	_SPI_ITConfig
2487                     	xref	_SPI_ReceiveData
2488                     	xref	_SPI_SendData
2489                     	xref	_SPI_Cmd
2490                     	xref	_SPI_Init
2491                     	xref	_SPI_DeInit
2492                     	xref	_GPIO_SetBits
2493                     	xref	_GPIO_ExternalPullUpConfig
2494                     	xref	_GPIO_Init
2495                     	xref	_CLK_PeripheralClockConfig
2496                     	xref.b	c_x
2516                     	xref	c_lgadc
2517                     	xref	c_lcmp
2518                     	xref	c_ltor
2519                     	end
