   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  42                     	switch	.data
  43  0000               L71_USART_TxEmpty:
  44  0000 01            	dc.b	1
 145                     ; 12 void USART_BufferInit( void ) {
 147                     .text:	section	.text,new
 148  0000               _USART_BufferInit:
 150       00000002      OFST:	set	2
 153                     ; 18 	struct USART_Buffer *ptrRx = &USART_RxBuffer;
 155                     ; 27 	ptrRx->in ^= ptrRx->in;
 157  0000 5f            	clrw	x
 158  0001 cf0000        	ldw	L51_USART_RxBuffer,x
 159                     ; 28   ptrRx->out ^= ptrRx->out;
 161  0004 cf0002        	ldw	L51_USART_RxBuffer+2,x
 162                     ; 30 }
 165  0007 81            	ret	
 196                     ; 38 void USART_Initialize( void ) {
 197                     .text:	section	.text,new
 198  0000               _USART_Initialize:
 202                     ; 39 	USART_DeInit( USART );
 204  0000 ae5230        	ldw	x,#21040
 205  0003 cd0000        	call	_USART_DeInit
 207                     ; 41 	CLK_PeripheralClockConfig( USART_CLK_PPL, ENABLE );
 209  0006 ae0001        	ldw	x,#1
 210  0009 a605          	ld	a,#5
 211  000b 95            	ld	xh,a
 212  000c cd0000        	call	_CLK_PeripheralClockConfig
 214                     ; 43 	GPIO_Init( USART_GPIO_CH1, USART_CH1_TX, GPIO_Mode_Out_PP_High_Slow ); 
 216  000f 4bd0          	push	#208
 217  0011 4b08          	push	#8
 218  0013 ae500a        	ldw	x,#20490
 219  0016 cd0000        	call	_GPIO_Init
 221  0019 85            	popw	x
 222                     ; 44 	GPIO_Init( USART_GPIO_CH1, USART_CH1_RX, GPIO_Mode_In_FL_No_IT );  
 224  001a 4b00          	push	#0
 225  001c 4b04          	push	#4
 226  001e ae500a        	ldw	x,#20490
 227  0021 cd0000        	call	_GPIO_Init
 229  0024 85            	popw	x
 230                     ; 46 	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_TX, ENABLE );
 232  0025 4b01          	push	#1
 233  0027 4b08          	push	#8
 234  0029 ae500a        	ldw	x,#20490
 235  002c cd0000        	call	_GPIO_ExternalPullUpConfig
 237  002f 85            	popw	x
 238                     ; 47 	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_RX, ENABLE );
 240  0030 4b01          	push	#1
 241  0032 4b04          	push	#4
 242  0034 ae500a        	ldw	x,#20490
 243  0037 cd0000        	call	_GPIO_ExternalPullUpConfig
 245  003a 85            	popw	x
 246                     ; 49 	USART_Init(
 246                     ; 50 		USART, 
 246                     ; 51 		USART_BAUDRATE,
 246                     ; 52 		USART_WORDLENGTH,
 246                     ; 53 		USART_STOPBITS,
 246                     ; 54 		USART_PARITY,
 246                     ; 55 		USART_MODE
 246                     ; 56 	);
 248  003b 4b0c          	push	#12
 249  003d 4b00          	push	#0
 250  003f 4b00          	push	#0
 251  0041 4b00          	push	#0
 252  0043 aec200        	ldw	x,#49664
 253  0046 89            	pushw	x
 254  0047 ae0001        	ldw	x,#1
 255  004a 89            	pushw	x
 256  004b ae5230        	ldw	x,#21040
 257  004e cd0000        	call	_USART_Init
 259  0051 5b08          	addw	sp,#8
 260                     ; 58 	USART_ITConfig( USART, USART_IT_TXE, DISABLE );
 262  0053 4b00          	push	#0
 263  0055 ae0277        	ldw	x,#631
 264  0058 89            	pushw	x
 265  0059 ae5230        	ldw	x,#21040
 266  005c cd0000        	call	_USART_ITConfig
 268  005f 5b03          	addw	sp,#3
 269                     ; 59 	USART_Cmd( USART, ENABLE );
 271  0061 4b01          	push	#1
 272  0063 ae5230        	ldw	x,#21040
 273  0066 cd0000        	call	_USART_Cmd
 275  0069 84            	pop	a
 276                     ; 61 	USART_BufferInit();
 279                     ; 62 }
 282  006a cc0000        	jp	_USART_BufferInit
 310                     ; 69 void USART_DeInitialize( void ) {
 311                     .text:	section	.text,new
 312  0000               _USART_DeInitialize:
 316                     ; 70 	CLK_PeripheralClockConfig( USART_CLK_PPL, DISABLE );
 318  0000 5f            	clrw	x
 319  0001 a605          	ld	a,#5
 320  0003 95            	ld	xh,a
 321  0004 cd0000        	call	_CLK_PeripheralClockConfig
 323                     ; 72 	GPIO_Init( USART_GPIO_CH1, USART_CH1_TX, GPIO_Mode_In_FL_No_IT ); 
 325  0007 4b00          	push	#0
 326  0009 4b08          	push	#8
 327  000b ae500a        	ldw	x,#20490
 328  000e cd0000        	call	_GPIO_Init
 330  0011 85            	popw	x
 331                     ; 73 	GPIO_Init( USART_GPIO_CH1, USART_CH1_RX, GPIO_Mode_In_FL_No_IT );  
 333  0012 4b00          	push	#0
 334  0014 4b04          	push	#4
 335  0016 ae500a        	ldw	x,#20490
 336  0019 cd0000        	call	_GPIO_Init
 338  001c 85            	popw	x
 339                     ; 75 	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_TX, DISABLE );
 341  001d 4b00          	push	#0
 342  001f 4b08          	push	#8
 343  0021 ae500a        	ldw	x,#20490
 344  0024 cd0000        	call	_GPIO_ExternalPullUpConfig
 346  0027 85            	popw	x
 347                     ; 76 	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_RX, DISABLE );
 349  0028 4b00          	push	#0
 350  002a 4b04          	push	#4
 351  002c ae500a        	ldw	x,#20490
 352  002f cd0000        	call	_GPIO_ExternalPullUpConfig
 354  0032 85            	popw	x
 355                     ; 78 	USART_DeInit( USART );
 357  0033 ae5230        	ldw	x,#21040
 358  0036 cd0000        	call	_USART_DeInit
 360                     ; 80 	USART_Cmd( USART, DISABLE );
 362  0039 4b00          	push	#0
 363  003b ae5230        	ldw	x,#21040
 364  003e cd0000        	call	_USART_Cmd
 366  0041 84            	pop	a
 367                     ; 81 }
 370  0042 81            	ret	
 427                     ; 91 void USART_TransmitEmptyInterrupt( FunctionalState newState ) {
 428                     .text:	section	.text,new
 429  0000               _USART_TransmitEmptyInterrupt:
 433                     ; 92 	USART_ITConfig( USART, USART_IT_TXE, newState ) ;
 435  0000 88            	push	a
 436  0001 ae0277        	ldw	x,#631
 437  0004 89            	pushw	x
 438  0005 ae5230        	ldw	x,#21040
 439  0008 cd0000        	call	_USART_ITConfig
 441  000b 5b03          	addw	sp,#3
 442                     ; 93 }
 445  000d 81            	ret	
 482                     ; 100 void USART_TransmissionCompleteInterrupt( FunctionalState newState ) {
 483                     .text:	section	.text,new
 484  0000               _USART_TransmissionCompleteInterrupt:
 488                     ; 101 	USART_ITConfig( USART, USART_IT_TC, newState ) ;
 490  0000 88            	push	a
 491  0001 ae0266        	ldw	x,#614
 492  0004 89            	pushw	x
 493  0005 ae5230        	ldw	x,#21040
 494  0008 cd0000        	call	_USART_ITConfig
 496  000b 5b03          	addw	sp,#3
 497                     ; 102 }
 500  000d 81            	ret	
 537                     ; 109 void USART_ReceiveNotEmptyInterrupt( FunctionalState newState ) {
 538                     .text:	section	.text,new
 539  0000               _USART_ReceiveNotEmptyInterrupt:
 543                     ; 110 	USART_ITConfig( USART, USART_IT_RXNE, newState ) ;
 545  0000 88            	push	a
 546  0001 ae0255        	ldw	x,#597
 547  0004 89            	pushw	x
 548  0005 ae5230        	ldw	x,#21040
 549  0008 cd0000        	call	_USART_ITConfig
 551  000b 5b03          	addw	sp,#3
 552                     ; 111 }
 555  000d 81            	ret	
 986                     .const:	section	.text
 987  0000               L27:
 988  0000 00000fff      	dc.l	4095
 989                     ; 121 ERR_TypeDef USART_SendByte( uint8_t data ) {
 990                     .text:	section	.text,new
 991  0000               _USART_SendByte:
 993  0000 88            	push	a
 994       00000000      OFST:	set	0
 997  0001 5f            	clrw	x
 998  0002 cf0086        	ldw	L3_errTimeout+2,x
 999  0005 cf0084        	ldw	L3_errTimeout,x
1000  0008 201b          	jra	L773
1001  000a               L373:
1002                     ; 122 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_TXE ) == RESET ) {
1004  000a ae0084        	ldw	x,#L3_errTimeout
1005  000d cd0000        	call	c_ltor
1007  0010 ae0000        	ldw	x,#L27
1008  0013 cd0000        	call	c_lcmp
1010  0016 2505          	jrult	L304
1011                     ; 123 		return ERR_BUSY;
1013  0018 a608          	ld	a,#8
1016  001a 5b01          	addw	sp,#1
1017  001c 81            	ret	
1018  001d               L304:
1019                     ; 122 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_TXE ) == RESET ) {
1021  001d ae0084        	ldw	x,#L3_errTimeout
1022  0020 a601          	ld	a,#1
1023  0022 cd0000        	call	c_lgadc
1025  0025               L773:
1028  0025 ae0080        	ldw	x,#128
1029  0028 89            	pushw	x
1030  0029 ae5230        	ldw	x,#21040
1031  002c cd0000        	call	_USART_GetFlagStatus
1033  002f 4d            	tnz	a
1034  0030 85            	popw	x
1035  0031 27d7          	jreq	L373
1036                     ; 125 	USART_ClearFlag( USART, USART_FLAG_TXE );
1038  0033 ae0080        	ldw	x,#128
1039  0036 89            	pushw	x
1040  0037 ae5230        	ldw	x,#21040
1041  003a cd0000        	call	_USART_ClearFlag
1043  003d 85            	popw	x
1044                     ; 127 	USART_SendData8( USART, data );
1046  003e 7b01          	ld	a,(OFST+1,sp)
1047  0040 88            	push	a
1048  0041 ae5230        	ldw	x,#21040
1049  0044 cd0000        	call	_USART_SendData8
1051  0047 84            	pop	a
1052                     ; 129 	return ERR_OK; 
1054  0048 4f            	clr	a
1057  0049 5b01          	addw	sp,#1
1058  004b 81            	ret	
1095                     ; 137 ERR_TypeDef USART_SendBytes( uint8_t *data ) {
1096                     .text:	section	.text,new
1097  0000               _USART_SendBytes:
1099  0000 89            	pushw	x
1100       00000000      OFST:	set	0
1103  0001 2010          	jra	L524
1104  0003               L324:
1105                     ; 139 		if ( USART_SendByte( *data++ ) == ERR_BUSY ) {
1107  0003 5c            	incw	x
1108  0004 1f01          	ldw	(OFST+1,sp),x
1109  0006 5a            	decw	x
1110  0007 f6            	ld	a,(x)
1111  0008 cd0000        	call	_USART_SendByte
1113  000b a108          	cp	a,#8
1114  000d 2604          	jrne	L524
1115                     ; 140 			return ERR_BUSY;
1117  000f a608          	ld	a,#8
1119  0011 2005          	jra	L601
1120  0013               L524:
1121                     ; 138 	while ( *data ) {
1123  0013 1e01          	ldw	x,(OFST+1,sp)
1124  0015 f6            	ld	a,(x)
1125  0016 26eb          	jrne	L324
1126                     ; 144 	return ERR_OK;
1129  0018               L601:
1131  0018 85            	popw	x
1132  0019 81            	ret	
1177                     ; 153 ERR_TypeDef USART_SendLimitBytes( uint8_t *data, uint8_t length ) {
1178                     .text:	section	.text,new
1179  0000               _USART_SendLimitBytes:
1181  0000 89            	pushw	x
1182       00000000      OFST:	set	0
1185  0001 2012          	jra	L554
1186  0003               L354:
1187                     ; 155 		if ( USART_SendByte( *data++ ) == ERR_BUSY ) {
1189  0003 1e01          	ldw	x,(OFST+1,sp)
1190  0005 5c            	incw	x
1191  0006 1f01          	ldw	(OFST+1,sp),x
1192  0008 5a            	decw	x
1193  0009 f6            	ld	a,(x)
1194  000a cd0000        	call	_USART_SendByte
1196  000d a108          	cp	a,#8
1197  000f 2604          	jrne	L554
1198                     ; 156 			return ERR_BUSY;
1200  0011 a608          	ld	a,#8
1202  0013 2007          	jra	L411
1203  0015               L554:
1204                     ; 154 	while ( length-- ) {
1206  0015 7b05          	ld	a,(OFST+5,sp)
1207  0017 0a05          	dec	(OFST+5,sp)
1208  0019 4d            	tnz	a
1209  001a 26e7          	jrne	L354
1210                     ; 160 	return ERR_OK;
1213  001c               L411:
1215  001c 85            	popw	x
1216  001d 81            	ret	
1256                     ; 168 ERR_TypeDef USART_RecvByte( uint8_t *return_byte ) {
1257                     .text:	section	.text,new
1258  0000               _USART_RecvByte:
1260  0000 89            	pushw	x
1261       00000000      OFST:	set	0
1264  0001 5f            	clrw	x
1265  0002 cf0086        	ldw	L3_errTimeout+2,x
1266  0005 cf0084        	ldw	L3_errTimeout,x
1267  0008 201a          	jra	L505
1268  000a               L105:
1269                     ; 169 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1271  000a ae0084        	ldw	x,#L3_errTimeout
1272  000d cd0000        	call	c_ltor
1274  0010 ae0000        	ldw	x,#L27
1275  0013 cd0000        	call	c_lcmp
1277  0016 2504          	jrult	L115
1278                     ; 170 		return ERR_RXEMPTY;
1280  0018 a60a          	ld	a,#10
1282  001a 202b          	jra	L621
1283  001c               L115:
1284                     ; 169 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1286  001c ae0084        	ldw	x,#L3_errTimeout
1287  001f a601          	ld	a,#1
1288  0021 cd0000        	call	c_lgadc
1290  0024               L505:
1293  0024 ae0020        	ldw	x,#32
1294  0027 89            	pushw	x
1295  0028 ae5230        	ldw	x,#21040
1296  002b cd0000        	call	_USART_GetFlagStatus
1298  002e 4d            	tnz	a
1299  002f 85            	popw	x
1300  0030 27d8          	jreq	L105
1301                     ; 171 	}USART_ClearFlag( USART, USART_FLAG_RXNE );
1303  0032 ae0020        	ldw	x,#32
1304  0035 89            	pushw	x
1305  0036 ae5230        	ldw	x,#21040
1306  0039 cd0000        	call	_USART_ClearFlag
1308  003c 85            	popw	x
1309                     ; 173 	*return_byte = USART_ReceiveData8( USART );
1311  003d ae5230        	ldw	x,#21040
1312  0040 cd0000        	call	_USART_ReceiveData8
1314  0043 1e01          	ldw	x,(OFST+1,sp)
1315  0045 f7            	ld	(x),a
1316                     ; 175 	return ERR_OK;
1318  0046 4f            	clr	a
1320  0047               L621:
1322  0047 85            	popw	x
1323  0048 81            	ret	
1362                     ; 183 ERR_TypeDef USART_RecvBytes( uint8_t *return_array ) {
1363                     .text:	section	.text,new
1364  0000               _USART_RecvBytes:
1366  0000 89            	pushw	x
1367       00000000      OFST:	set	0
1370  0001 5f            	clrw	x
1371  0002 cf0086        	ldw	L3_errTimeout+2,x
1372  0005 cf0084        	ldw	L3_errTimeout,x
1373  0008 2025          	jra	L535
1374  000a               L135:
1375                     ; 184 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1377  000a ae0084        	ldw	x,#L3_errTimeout
1378  000d cd0000        	call	c_ltor
1380  0010 ae0000        	ldw	x,#L27
1381  0013 cd0000        	call	c_lcmp
1383  0016 250f          	jrult	L145
1384                     ; 185 		USART_GetFlagStatus( USART, USART_FLAG_RXNE );
1386  0018 ae0020        	ldw	x,#32
1387  001b 89            	pushw	x
1388  001c ae5230        	ldw	x,#21040
1389  001f cd0000        	call	_USART_GetFlagStatus
1391  0022 a60a          	ld	a,#10
1392  0024 85            	popw	x
1393                     ; 186 		return ERR_RXEMPTY;
1396  0025 2026          	jra	L041
1397  0027               L145:
1398                     ; 184 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1400  0027 ae0084        	ldw	x,#L3_errTimeout
1401  002a a601          	ld	a,#1
1402  002c cd0000        	call	c_lgadc
1404  002f               L535:
1407  002f ae0020        	ldw	x,#32
1408  0032 89            	pushw	x
1409  0033 ae5230        	ldw	x,#21040
1410  0036 cd0000        	call	_USART_GetFlagStatus
1412  0039 4d            	tnz	a
1413  003a 85            	popw	x
1414  003b 27cd          	jreq	L135
1416  003d 1e01          	ldw	x,(OFST+1,sp)
1417  003f 2005          	jra	L545
1418  0041               L345:
1419                     ; 190 		return_array++;
1421  0041 1e01          	ldw	x,(OFST+1,sp)
1422  0043 5c            	incw	x
1423  0044 1f01          	ldw	(OFST+1,sp),x
1424  0046               L545:
1425                     ; 189 	while ( USART_RecvByte(return_array) == ERR_OK ) {
1427  0046 cd0000        	call	_USART_RecvByte
1429  0049 4d            	tnz	a
1430  004a 27f5          	jreq	L345
1431                     ; 193 	return ERR_OK;
1433  004c 4f            	clr	a
1435  004d               L041:
1437  004d 85            	popw	x
1438  004e 81            	ret	
1489                     ; 202 ERR_TypeDef USART_RecvBytesWithLength( uint8_t * return_array, uint8_t *length ) {
1490                     .text:	section	.text,new
1491  0000               _USART_RecvBytesWithLength:
1493  0000 89            	pushw	x
1494       00000000      OFST:	set	0
1497                     ; 203 	*length = 0;
1499  0001 1e05          	ldw	x,(OFST+5,sp)
1500  0003 7f            	clr	(x)
1502  0004 5f            	clrw	x
1503  0005 cf0086        	ldw	L3_errTimeout+2,x
1504  0008 cf0084        	ldw	L3_errTimeout,x
1506  000b 201a          	jra	L775
1507  000d               L375:
1508                     ; 204 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1510  000d ae0084        	ldw	x,#L3_errTimeout
1511  0010 cd0000        	call	c_ltor
1513  0013 ae0000        	ldw	x,#L27
1514  0016 cd0000        	call	c_lcmp
1516  0019 2504          	jrult	L306
1517                     ; 205 		return ERR_RXEMPTY;
1519  001b a60a          	ld	a,#10
1521  001d 2034          	jra	L251
1522  001f               L306:
1523                     ; 204 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1525  001f ae0084        	ldw	x,#L3_errTimeout
1526  0022 a601          	ld	a,#1
1527  0024 cd0000        	call	c_lgadc
1529  0027               L775:
1532  0027 ae0020        	ldw	x,#32
1533  002a 89            	pushw	x
1534  002b ae5230        	ldw	x,#21040
1535  002e cd0000        	call	_USART_GetFlagStatus
1537  0031 4d            	tnz	a
1538  0032 85            	popw	x
1539  0033 27d8          	jreq	L375
1540                     ; 207 	USART_ClearFlag( USART, USART_FLAG_RXNE );
1542  0035 ae0020        	ldw	x,#32
1543  0038 89            	pushw	x
1544  0039 ae5230        	ldw	x,#21040
1545  003c cd0000        	call	_USART_ClearFlag
1547  003f 85            	popw	x
1549  0040 2008          	jra	L706
1550  0042               L506:
1551                     ; 210 		return_array++;
1553  0042 1e01          	ldw	x,(OFST+1,sp)
1554  0044 5c            	incw	x
1555  0045 1f01          	ldw	(OFST+1,sp),x
1556                     ; 211 		(*length)++;
1558  0047 1e05          	ldw	x,(OFST+5,sp)
1559  0049 7c            	inc	(x)
1560  004a               L706:
1561                     ; 209 	while ( USART_RecvByte(return_array) == ERR_OK ) {
1563  004a 1e01          	ldw	x,(OFST+1,sp)
1564  004c cd0000        	call	_USART_RecvByte
1566  004f 4d            	tnz	a
1567  0050 27f0          	jreq	L506
1568                     ; 214 	return ERR_OK;
1570  0052 4f            	clr	a
1572  0053               L251:
1574  0053 85            	popw	x
1575  0054 81            	ret	
1625                     ; 282 ERR_TypeDef USART_IRQ_RecvByte( uint8_t * return_byte ) {
1626                     .text:	section	.text,new
1627  0000               _USART_IRQ_RecvByte:
1629  0000 89            	pushw	x
1630  0001 89            	pushw	x
1631       00000002      OFST:	set	2
1634                     ; 283 	struct USART_Buffer *ptr = &USART_RxBuffer;
1636  0002 ae0000        	ldw	x,#L51_USART_RxBuffer
1637  0005 1f01          	ldw	(OFST-1,sp),x
1639  0007 5f            	clrw	x
1640  0008 cf0086        	ldw	L3_errTimeout+2,x
1641  000b cf0084        	ldw	L3_errTimeout,x
1643  000e 201a          	jra	L346
1644  0010               L736:
1645                     ; 285 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1647  0010 ae0084        	ldw	x,#L3_errTimeout
1648  0013 cd0000        	call	c_ltor
1650  0016 ae0000        	ldw	x,#L27
1651  0019 cd0000        	call	c_lcmp
1653  001c 2504          	jrult	L746
1654                     ; 286 		return ERR_RXEMPTY;
1656  001e a60a          	ld	a,#10
1658  0020 205a          	jra	L461
1659  0022               L746:
1660                     ; 285 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1662  0022 ae0084        	ldw	x,#L3_errTimeout
1663  0025 a601          	ld	a,#1
1664  0027 cd0000        	call	c_lgadc
1666  002a               L346:
1669  002a 1e01          	ldw	x,(OFST-1,sp)
1670  002c 9093          	ldw	y,x
1671  002e fe            	ldw	x,(x)
1672  002f 90e302        	cpw	x,(2,y)
1673  0032 241a          	jruge	L651
1674  0034 ae0080        	ldw	x,#128
1675  0037 90ee02        	ldw	y,(2,y)
1676  003a 90bf00        	ldw	c_x,y
1677  003d 1601          	ldw	y,(OFST-1,sp)
1678  003f 72b00000      	subw	x,c_x
1679  0043 90fe          	ldw	y,(y)
1680  0045 90bf00        	ldw	c_x,y
1681  0048 72bb0000      	addw	x,c_x
1682  004c 200d          	jra	L061
1683  004e               L651:
1684  004e 90ee02        	ldw	y,(2,y)
1685  0051 1e01          	ldw	x,(OFST-1,sp)
1686  0053 fe            	ldw	x,(x)
1687  0054 90bf00        	ldw	c_x,y
1688  0057 72b00000      	subw	x,c_x
1689  005b               L061:
1690  005b a30000        	cpw	x,#0
1691  005e 27b0          	jreq	L736
1692                     ; 289 	*return_byte = ptr->buffer[USART_IDX_PTR(ptr->out)];
1694  0060 1e01          	ldw	x,(OFST-1,sp)
1695  0062 9093          	ldw	y,x
1696  0064 90ee02        	ldw	y,(2,y)
1697  0067 6c03          	inc	(3,x)
1698  0069 2602          	jrne	L261
1699  006b 6c02          	inc	(2,x)
1700  006d               L261:
1701  006d 93            	ldw	x,y
1702  006e 01            	rrwa	x,a
1703  006f a47f          	and	a,#127
1704  0071 5f            	clrw	x
1705  0072 02            	rlwa	x,a
1706  0073 72fb01        	addw	x,(OFST-1,sp)
1707  0076 e604          	ld	a,(4,x)
1708  0078 1e03          	ldw	x,(OFST+1,sp)
1709  007a f7            	ld	(x),a
1710                     ; 291 	return ERR_OK;
1712  007b 4f            	clr	a
1714  007c               L461:
1716  007c 5b04          	addw	sp,#4
1717  007e 81            	ret	
1770                     ; 299 ERR_TypeDef USART_IRQ_RecvBytes( uint8_t * return_array ) {
1771                     .text:	section	.text,new
1772  0000               _USART_IRQ_RecvBytes:
1774  0000 89            	pushw	x
1775  0001 89            	pushw	x
1776       00000002      OFST:	set	2
1779                     ; 300 	struct USART_Buffer *ptr = &USART_RxBuffer;
1781  0002 ae0000        	ldw	x,#L51_USART_RxBuffer
1782  0005 1f01          	ldw	(OFST-1,sp),x
1784  0007 5f            	clrw	x
1785  0008 cf0086        	ldw	L3_errTimeout+2,x
1786  000b cf0084        	ldw	L3_errTimeout,x
1788  000e 201d          	jra	L107
1789  0010               L576:
1790                     ; 301 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1792  0010 ae0084        	ldw	x,#L3_errTimeout
1793  0013 cd0000        	call	c_ltor
1795  0016 ae0000        	ldw	x,#L27
1796  0019 cd0000        	call	c_lcmp
1798  001c 2507          	jrult	L507
1799                     ; 302 		USART_BufferInit();
1801  001e cd0000        	call	_USART_BufferInit
1803                     ; 303 		return ERR_RXEMPTY;
1805  0021 a60a          	ld	a,#10
1807  0023 204e          	jra	L002
1808  0025               L507:
1809                     ; 301 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1811  0025 ae0084        	ldw	x,#L3_errTimeout
1812  0028 a601          	ld	a,#1
1813  002a cd0000        	call	c_lgadc
1815  002d               L107:
1818  002d 1e01          	ldw	x,(OFST-1,sp)
1819  002f 9093          	ldw	y,x
1820  0031 fe            	ldw	x,(x)
1821  0032 90e302        	cpw	x,(2,y)
1822  0035 241a          	jruge	L271
1823  0037 ae0080        	ldw	x,#128
1824  003a 90ee02        	ldw	y,(2,y)
1825  003d 90bf00        	ldw	c_x,y
1826  0040 1601          	ldw	y,(OFST-1,sp)
1827  0042 72b00000      	subw	x,c_x
1828  0046 90fe          	ldw	y,(y)
1829  0048 90bf00        	ldw	c_x,y
1830  004b 72bb0000      	addw	x,c_x
1831  004f 200d          	jra	L471
1832  0051               L271:
1833  0051 90ee02        	ldw	y,(2,y)
1834  0054 1e01          	ldw	x,(OFST-1,sp)
1835  0056 fe            	ldw	x,(x)
1836  0057 90bf00        	ldw	c_x,y
1837  005a 72b00000      	subw	x,c_x
1838  005e               L471:
1839  005e a30000        	cpw	x,#0
1840  0061 27ad          	jreq	L576
1842  0063 1e03          	ldw	x,(OFST+1,sp)
1843  0065 2005          	jra	L117
1844  0067               L707:
1845                     ; 307 		return_array++;
1847  0067 1e03          	ldw	x,(OFST+1,sp)
1848  0069 5c            	incw	x
1849  006a 1f03          	ldw	(OFST+1,sp),x
1850  006c               L117:
1851                     ; 306 	while ( USART_IRQ_RecvByte(return_array) == ERR_OK ) {
1853  006c cd0000        	call	_USART_IRQ_RecvByte
1855  006f 4d            	tnz	a
1856  0070 27f5          	jreq	L707
1857                     ; 310 	return ERR_OK;
1859  0072 4f            	clr	a
1861  0073               L002:
1863  0073 5b04          	addw	sp,#4
1864  0075 81            	ret	
1926                     ; 319 ERR_TypeDef USART_IRQ_RecvBytesWithLength( uint8_t * return_array, uint8_t * length ) {
1927                     .text:	section	.text,new
1928  0000               _USART_IRQ_RecvBytesWithLength:
1930  0000 89            	pushw	x
1931  0001 89            	pushw	x
1932       00000002      OFST:	set	2
1935                     ; 320 	struct USART_Buffer *ptr = &USART_RxBuffer;
1937  0002 ae0000        	ldw	x,#L51_USART_RxBuffer
1938  0005 1f01          	ldw	(OFST-1,sp),x
1939                     ; 321 	*length ^= *length;
1941  0007 1e07          	ldw	x,(OFST+5,sp)
1942  0009 7f            	clr	(x)
1944  000a 5f            	clrw	x
1945  000b cf0086        	ldw	L3_errTimeout+2,x
1946  000e cf0084        	ldw	L3_errTimeout,x
1948  0011 201a          	jra	L157
1949  0013               L547:
1950                     ; 323 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1952  0013 ae0084        	ldw	x,#L3_errTimeout
1953  0016 cd0000        	call	c_ltor
1955  0019 ae0000        	ldw	x,#L27
1956  001c cd0000        	call	c_lcmp
1958  001f 2504          	jrult	L557
1959                     ; 324 		return ERR_RXEMPTY;
1961  0021 a60a          	ld	a,#10
1963  0023 2051          	jra	L212
1964  0025               L557:
1965                     ; 323 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1967  0025 ae0084        	ldw	x,#L3_errTimeout
1968  0028 a601          	ld	a,#1
1969  002a cd0000        	call	c_lgadc
1971  002d               L157:
1974  002d 1e01          	ldw	x,(OFST-1,sp)
1975  002f 9093          	ldw	y,x
1976  0031 fe            	ldw	x,(x)
1977  0032 90e302        	cpw	x,(2,y)
1978  0035 241a          	jruge	L402
1979  0037 ae0080        	ldw	x,#128
1980  003a 90ee02        	ldw	y,(2,y)
1981  003d 90bf00        	ldw	c_x,y
1982  0040 1601          	ldw	y,(OFST-1,sp)
1983  0042 72b00000      	subw	x,c_x
1984  0046 90fe          	ldw	y,(y)
1985  0048 90bf00        	ldw	c_x,y
1986  004b 72bb0000      	addw	x,c_x
1987  004f 200d          	jra	L602
1988  0051               L402:
1989  0051 90ee02        	ldw	y,(2,y)
1990  0054 1e01          	ldw	x,(OFST-1,sp)
1991  0056 fe            	ldw	x,(x)
1992  0057 90bf00        	ldw	c_x,y
1993  005a 72b00000      	subw	x,c_x
1994  005e               L602:
1995  005e a30000        	cpw	x,#0
1996  0061 27b0          	jreq	L547
1998  0063 2008          	jra	L167
1999  0065               L757:
2000                     ; 328 		return_array++;
2002  0065 1e03          	ldw	x,(OFST+1,sp)
2003  0067 5c            	incw	x
2004  0068 1f03          	ldw	(OFST+1,sp),x
2005                     ; 329 		(*length)++;
2007  006a 1e07          	ldw	x,(OFST+5,sp)
2008  006c 7c            	inc	(x)
2009  006d               L167:
2010                     ; 327 	while ( USART_IRQ_RecvByte(return_array) == ERR_OK ) {
2012  006d 1e03          	ldw	x,(OFST+1,sp)
2013  006f cd0000        	call	_USART_IRQ_RecvByte
2015  0072 4d            	tnz	a
2016  0073 27f0          	jreq	L757
2017                     ; 332 	return ERR_OK;
2019  0075 4f            	clr	a
2021  0076               L212:
2023  0076 5b04          	addw	sp,#4
2024  0078 81            	ret	
2069                     ; 341 void USART_InterruptHandler( void ) {
2070                     .text:	section	.text,new
2071  0000               _USART_InterruptHandler:
2073  0000 89            	pushw	x
2074       00000002      OFST:	set	2
2077                     ; 367 	if ( USART_GetITStatus( USART, USART_IT_RXNE ) == SET ) {
2079  0001 ae0255        	ldw	x,#597
2080  0004 89            	pushw	x
2081  0005 ae5230        	ldw	x,#21040
2082  0008 cd0000        	call	_USART_GetITStatus
2084  000b 4a            	dec	a
2085  000c 85            	popw	x
2086  000d 2654          	jrne	L5001
2087                     ; 368 		if ( USART_GetFlagStatus( USART, USART_FLAG_RXNE )) {
2089  000f ae0020        	ldw	x,#32
2090  0012 89            	pushw	x
2091  0013 ae5230        	ldw	x,#21040
2092  0016 cd0000        	call	_USART_GetFlagStatus
2094  0019 4d            	tnz	a
2095  001a 85            	popw	x
2096  001b 273b          	jreq	L7001
2097                     ; 369 			USART_ClearFlag( USART, USART_FLAG_RXNE );
2099  001d ae0020        	ldw	x,#32
2100  0020 89            	pushw	x
2101  0021 ae5230        	ldw	x,#21040
2102  0024 cd0000        	call	_USART_ClearFlag
2104  0027 85            	popw	x
2105                     ; 370 			ptr = &USART_RxBuffer;
2107                     ; 371 			if ((( ptr->in - ptr->out ) & ~(USART_BUFFER_SIZE - 1)) == 0) {
2109  0028 ce0000        	ldw	x,L51_USART_RxBuffer
2110  002b 72b00002      	subw	x,L51_USART_RxBuffer+2
2111  002f 01            	rrwa	x,a
2112  0030 a480          	and	a,#128
2113  0032 02            	rlwa	x,a
2114  0033 5d            	tnzw	x
2115  0034 261f          	jrne	L1101
2116                     ; 372         ptr->buffer[USART_IDX_PTR(ptr->in)] = USART_ReceiveData8( USART );
2118  0036 ce0000        	ldw	x,L51_USART_RxBuffer
2119  0039 725c0001      	inc	L51_USART_RxBuffer+1
2120  003d 2604          	jrne	L422
2121  003f 725c0000      	inc	L51_USART_RxBuffer
2122  0043               L422:
2123  0043 01            	rrwa	x,a
2124  0044 a47f          	and	a,#127
2125  0046 5f            	clrw	x
2126  0047 02            	rlwa	x,a
2127  0048 89            	pushw	x
2128  0049 ae5230        	ldw	x,#21040
2129  004c cd0000        	call	_USART_ReceiveData8
2131  004f 85            	popw	x
2132  0050 d70004        	ld	(L51_USART_RxBuffer+4,x),a
2134  0053 2003          	jra	L7001
2135  0055               L1101:
2136                     ; 374 				USART_BufferInit();
2138  0055 cd0000        	call	_USART_BufferInit
2140  0058               L7001:
2141                     ; 378 		USART_ClearITPendingBit( USART, USART_IT_RXNE );
2143  0058 ae0255        	ldw	x,#597
2144  005b 89            	pushw	x
2145  005c ae5230        	ldw	x,#21040
2146  005f cd0000        	call	_USART_ClearITPendingBit
2148  0062 85            	popw	x
2149  0063               L5001:
2150                     ; 382 }
2153  0063 85            	popw	x
2154  0064 81            	ret	
2167                     	xdef	_USART_BufferInit
2168                     	xdef	_USART_InterruptHandler
2169                     	xdef	_USART_IRQ_RecvBytesWithLength
2170                     	xdef	_USART_IRQ_RecvBytes
2171                     	xdef	_USART_IRQ_RecvByte
2172                     	xdef	_USART_RecvBytesWithLength
2173                     	xdef	_USART_RecvBytes
2174                     	xdef	_USART_RecvByte
2175                     	xdef	_USART_SendLimitBytes
2176                     	xdef	_USART_SendBytes
2177                     	xdef	_USART_SendByte
2178                     	xdef	_USART_ReceiveNotEmptyInterrupt
2179                     	xdef	_USART_TransmissionCompleteInterrupt
2180                     	xdef	_USART_TransmitEmptyInterrupt
2181                     	xdef	_USART_DeInitialize
2182                     	xdef	_USART_Initialize
2183                     	switch	.bss
2184  0000               L51_USART_RxBuffer:
2185  0000 000000000000  	ds.b	132
2186  0084               L3_errTimeout:
2187  0084 00000000      	ds.b	4
2188                     	xref	_USART_ClearITPendingBit
2189                     	xref	_USART_GetITStatus
2190                     	xref	_USART_ClearFlag
2191                     	xref	_USART_GetFlagStatus
2192                     	xref	_USART_ITConfig
2193                     	xref	_USART_ReceiveData8
2194                     	xref	_USART_SendData8
2195                     	xref	_USART_Cmd
2196                     	xref	_USART_Init
2197                     	xref	_USART_DeInit
2198                     	xref	_GPIO_ExternalPullUpConfig
2199                     	xref	_GPIO_Init
2200                     	xref	_CLK_PeripheralClockConfig
2201                     	xref.b	c_x
2221                     	xref	c_lgadc
2222                     	xref	c_lcmp
2223                     	xref	c_ltor
2224                     	end
