   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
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
 209  0006 ae0501        	ldw	x,#1281
 210  0009 cd0000        	call	_CLK_PeripheralClockConfig
 212                     ; 43 	GPIO_Init( USART_GPIO_CH1, USART_CH1_TX, GPIO_Mode_Out_PP_High_Slow ); 
 214  000c 4bd0          	push	#208
 215  000e 4b08          	push	#8
 216  0010 ae500a        	ldw	x,#20490
 217  0013 cd0000        	call	_GPIO_Init
 219  0016 85            	popw	x
 220                     ; 44 	GPIO_Init( USART_GPIO_CH1, USART_CH1_RX, GPIO_Mode_In_FL_No_IT );  
 222  0017 4b00          	push	#0
 223  0019 4b04          	push	#4
 224  001b ae500a        	ldw	x,#20490
 225  001e cd0000        	call	_GPIO_Init
 227  0021 85            	popw	x
 228                     ; 46 	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_TX, ENABLE );
 230  0022 4b01          	push	#1
 231  0024 4b08          	push	#8
 232  0026 ae500a        	ldw	x,#20490
 233  0029 cd0000        	call	_GPIO_ExternalPullUpConfig
 235  002c 85            	popw	x
 236                     ; 47 	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_RX, ENABLE );
 238  002d 4b01          	push	#1
 239  002f 4b04          	push	#4
 240  0031 ae500a        	ldw	x,#20490
 241  0034 cd0000        	call	_GPIO_ExternalPullUpConfig
 243  0037 85            	popw	x
 244                     ; 49 	USART_Init(
 244                     ; 50 		USART, 
 244                     ; 51 		USART_BAUDRATE,
 244                     ; 52 		USART_WORDLENGTH,
 244                     ; 53 		USART_STOPBITS,
 244                     ; 54 		USART_PARITY,
 244                     ; 55 		USART_MODE
 244                     ; 56 	);
 246  0038 4b0c          	push	#12
 247  003a 4b00          	push	#0
 248  003c 4b00          	push	#0
 249  003e 4b00          	push	#0
 250  0040 aec200        	ldw	x,#49664
 251  0043 89            	pushw	x
 252  0044 ae0001        	ldw	x,#1
 253  0047 89            	pushw	x
 254  0048 ae5230        	ldw	x,#21040
 255  004b cd0000        	call	_USART_Init
 257  004e 5b08          	addw	sp,#8
 258                     ; 58 	USART_ITConfig( USART, USART_IT_TXE, DISABLE );
 260  0050 4b00          	push	#0
 261  0052 ae0277        	ldw	x,#631
 262  0055 89            	pushw	x
 263  0056 ae5230        	ldw	x,#21040
 264  0059 cd0000        	call	_USART_ITConfig
 266  005c 5b03          	addw	sp,#3
 267                     ; 59 	USART_Cmd( USART, ENABLE );
 269  005e 4b01          	push	#1
 270  0060 ae5230        	ldw	x,#21040
 271  0063 cd0000        	call	_USART_Cmd
 273  0066 84            	pop	a
 274                     ; 61 	USART_BufferInit();
 277                     ; 62 }
 280  0067 cc0000        	jp	_USART_BufferInit
 308                     ; 69 void USART_DeInitialize( void ) {
 309                     .text:	section	.text,new
 310  0000               _USART_DeInitialize:
 314                     ; 70 	CLK_PeripheralClockConfig( USART_CLK_PPL, DISABLE );
 316  0000 ae0500        	ldw	x,#1280
 317  0003 cd0000        	call	_CLK_PeripheralClockConfig
 319                     ; 72 	GPIO_Init( USART_GPIO_CH1, USART_CH1_TX, GPIO_Mode_In_FL_No_IT ); 
 321  0006 4b00          	push	#0
 322  0008 4b08          	push	#8
 323  000a ae500a        	ldw	x,#20490
 324  000d cd0000        	call	_GPIO_Init
 326  0010 85            	popw	x
 327                     ; 73 	GPIO_Init( USART_GPIO_CH1, USART_CH1_RX, GPIO_Mode_In_FL_No_IT );  
 329  0011 4b00          	push	#0
 330  0013 4b04          	push	#4
 331  0015 ae500a        	ldw	x,#20490
 332  0018 cd0000        	call	_GPIO_Init
 334  001b 85            	popw	x
 335                     ; 75 	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_TX, DISABLE );
 337  001c 4b00          	push	#0
 338  001e 4b08          	push	#8
 339  0020 ae500a        	ldw	x,#20490
 340  0023 cd0000        	call	_GPIO_ExternalPullUpConfig
 342  0026 85            	popw	x
 343                     ; 76 	GPIO_ExternalPullUpConfig( USART_GPIO_CH1, USART_CH1_RX, DISABLE );
 345  0027 4b00          	push	#0
 346  0029 4b04          	push	#4
 347  002b ae500a        	ldw	x,#20490
 348  002e cd0000        	call	_GPIO_ExternalPullUpConfig
 350  0031 85            	popw	x
 351                     ; 78 	USART_DeInit( USART );
 353  0032 ae5230        	ldw	x,#21040
 354  0035 cd0000        	call	_USART_DeInit
 356                     ; 80 	USART_Cmd( USART, DISABLE );
 358  0038 4b00          	push	#0
 359  003a ae5230        	ldw	x,#21040
 360  003d cd0000        	call	_USART_Cmd
 362  0040 84            	pop	a
 363                     ; 81 }
 366  0041 81            	ret	
 423                     ; 91 void USART_TransmitEmptyInterrupt( FunctionalState newState ) {
 424                     .text:	section	.text,new
 425  0000               _USART_TransmitEmptyInterrupt:
 429                     ; 92 	USART_ITConfig( USART, USART_IT_TXE, newState ) ;
 431  0000 88            	push	a
 432  0001 ae0277        	ldw	x,#631
 433  0004 89            	pushw	x
 434  0005 ae5230        	ldw	x,#21040
 435  0008 cd0000        	call	_USART_ITConfig
 437  000b 5b03          	addw	sp,#3
 438                     ; 93 }
 441  000d 81            	ret	
 478                     ; 100 void USART_TransmissionCompleteInterrupt( FunctionalState newState ) {
 479                     .text:	section	.text,new
 480  0000               _USART_TransmissionCompleteInterrupt:
 484                     ; 101 	USART_ITConfig( USART, USART_IT_TC, newState ) ;
 486  0000 88            	push	a
 487  0001 ae0266        	ldw	x,#614
 488  0004 89            	pushw	x
 489  0005 ae5230        	ldw	x,#21040
 490  0008 cd0000        	call	_USART_ITConfig
 492  000b 5b03          	addw	sp,#3
 493                     ; 102 }
 496  000d 81            	ret	
 533                     ; 109 void USART_ReceiveNotEmptyInterrupt( FunctionalState newState ) {
 534                     .text:	section	.text,new
 535  0000               _USART_ReceiveNotEmptyInterrupt:
 539                     ; 110 	USART_ITConfig( USART, USART_IT_RXNE, newState ) ;
 541  0000 88            	push	a
 542  0001 ae0255        	ldw	x,#597
 543  0004 89            	pushw	x
 544  0005 ae5230        	ldw	x,#21040
 545  0008 cd0000        	call	_USART_ITConfig
 547  000b 5b03          	addw	sp,#3
 548                     ; 111 }
 551  000d 81            	ret	
 982                     .const:	section	.text
 983  0000               L27:
 984  0000 00000fff      	dc.l	4095
 985                     ; 121 ERR_TypeDef USART_SendByte( uint8_t data ) {
 986                     .text:	section	.text,new
 987  0000               _USART_SendByte:
 989  0000 88            	push	a
 990       00000000      OFST:	set	0
 993  0001 5f            	clrw	x
 994  0002 cf0086        	ldw	L3_errTimeout+2,x
 995  0005 cf0084        	ldw	L3_errTimeout,x
 996  0008 201b          	jra	L773
 997  000a               L373:
 998                     ; 122 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_TXE ) == RESET ) {
1000  000a ae0084        	ldw	x,#L3_errTimeout
1001  000d cd0000        	call	c_ltor
1003  0010 ae0000        	ldw	x,#L27
1004  0013 cd0000        	call	c_lcmp
1006  0016 2505          	jrult	L304
1007                     ; 123 		return ERR_BUSY;
1009  0018 a608          	ld	a,#8
1012  001a 5b01          	addw	sp,#1
1013  001c 81            	ret	
1014  001d               L304:
1015                     ; 122 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_TXE ) == RESET ) {
1017  001d ae0084        	ldw	x,#L3_errTimeout
1018  0020 a601          	ld	a,#1
1019  0022 cd0000        	call	c_lgadc
1021  0025               L773:
1024  0025 ae0080        	ldw	x,#128
1025  0028 89            	pushw	x
1026  0029 ae5230        	ldw	x,#21040
1027  002c cd0000        	call	_USART_GetFlagStatus
1029  002f 4d            	tnz	a
1030  0030 85            	popw	x
1031  0031 27d7          	jreq	L373
1032                     ; 125 	USART_ClearFlag( USART, USART_FLAG_TXE );
1034  0033 ae0080        	ldw	x,#128
1035  0036 89            	pushw	x
1036  0037 ae5230        	ldw	x,#21040
1037  003a cd0000        	call	_USART_ClearFlag
1039  003d 85            	popw	x
1040                     ; 127 	USART_SendData8( USART, data );
1042  003e 7b01          	ld	a,(OFST+1,sp)
1043  0040 88            	push	a
1044  0041 ae5230        	ldw	x,#21040
1045  0044 cd0000        	call	_USART_SendData8
1047  0047 5b02          	addw	sp,#2
1048                     ; 129 	return ERR_OK; 
1050  0049 4f            	clr	a
1053  004a 81            	ret	
1090                     ; 137 ERR_TypeDef USART_SendBytes( uint8_t *data ) {
1091                     .text:	section	.text,new
1092  0000               _USART_SendBytes:
1094  0000 89            	pushw	x
1095       00000000      OFST:	set	0
1098  0001 200e          	jra	L524
1099  0003               L324:
1100                     ; 139 		if ( USART_SendByte( *data++ ) == ERR_BUSY ) {
1102  0003 5c            	incw	x
1103  0004 1f01          	ldw	(OFST+1,sp),x
1104  0006 cd0000        	call	_USART_SendByte
1106  0009 a108          	cp	a,#8
1107  000b 2604          	jrne	L524
1108                     ; 140 			return ERR_BUSY;
1110  000d a608          	ld	a,#8
1112  000f 2005          	jra	L601
1113  0011               L524:
1114                     ; 138 	while ( *data ) {
1116  0011 1e01          	ldw	x,(OFST+1,sp)
1117  0013 f6            	ld	a,(x)
1118  0014 26ed          	jrne	L324
1119                     ; 144 	return ERR_OK;
1122  0016               L601:
1124  0016 85            	popw	x
1125  0017 81            	ret	
1170                     ; 153 ERR_TypeDef USART_SendLimitBytes( uint8_t *data, uint8_t length ) {
1171                     .text:	section	.text,new
1172  0000               _USART_SendLimitBytes:
1174  0000 89            	pushw	x
1175       00000000      OFST:	set	0
1178  0001 2011          	jra	L554
1179  0003               L354:
1180                     ; 155 		if ( USART_SendByte( *data++ ) == ERR_BUSY ) {
1182  0003 1e01          	ldw	x,(OFST+1,sp)
1183  0005 f6            	ld	a,(x)
1184  0006 5c            	incw	x
1185  0007 1f01          	ldw	(OFST+1,sp),x
1186  0009 cd0000        	call	_USART_SendByte
1188  000c a108          	cp	a,#8
1189  000e 2604          	jrne	L554
1190                     ; 156 			return ERR_BUSY;
1192  0010 a608          	ld	a,#8
1194  0012 2007          	jra	L411
1195  0014               L554:
1196                     ; 154 	while ( length-- ) {
1198  0014 7b05          	ld	a,(OFST+5,sp)
1199  0016 0a05          	dec	(OFST+5,sp)
1200  0018 4d            	tnz	a
1201  0019 26e8          	jrne	L354
1202                     ; 160 	return ERR_OK;
1205  001b               L411:
1207  001b 85            	popw	x
1208  001c 81            	ret	
1248                     ; 168 ERR_TypeDef USART_RecvByte( uint8_t *return_byte ) {
1249                     .text:	section	.text,new
1250  0000               _USART_RecvByte:
1252  0000 89            	pushw	x
1253       00000000      OFST:	set	0
1256  0001 5f            	clrw	x
1257  0002 cf0086        	ldw	L3_errTimeout+2,x
1258  0005 cf0084        	ldw	L3_errTimeout,x
1259  0008 201a          	jra	L505
1260  000a               L105:
1261                     ; 169 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1263  000a ae0084        	ldw	x,#L3_errTimeout
1264  000d cd0000        	call	c_ltor
1266  0010 ae0000        	ldw	x,#L27
1267  0013 cd0000        	call	c_lcmp
1269  0016 2504          	jrult	L115
1270                     ; 170 		return ERR_RXEMPTY;
1272  0018 a60a          	ld	a,#10
1274  001a 202b          	jra	L621
1275  001c               L115:
1276                     ; 169 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1278  001c ae0084        	ldw	x,#L3_errTimeout
1279  001f a601          	ld	a,#1
1280  0021 cd0000        	call	c_lgadc
1282  0024               L505:
1285  0024 ae0020        	ldw	x,#32
1286  0027 89            	pushw	x
1287  0028 ae5230        	ldw	x,#21040
1288  002b cd0000        	call	_USART_GetFlagStatus
1290  002e 4d            	tnz	a
1291  002f 85            	popw	x
1292  0030 27d8          	jreq	L105
1293                     ; 171 	}USART_ClearFlag( USART, USART_FLAG_RXNE );
1295  0032 ae0020        	ldw	x,#32
1296  0035 89            	pushw	x
1297  0036 ae5230        	ldw	x,#21040
1298  0039 cd0000        	call	_USART_ClearFlag
1300  003c 85            	popw	x
1301                     ; 173 	*return_byte = USART_ReceiveData8( USART );
1303  003d ae5230        	ldw	x,#21040
1304  0040 cd0000        	call	_USART_ReceiveData8
1306  0043 1e01          	ldw	x,(OFST+1,sp)
1307  0045 f7            	ld	(x),a
1308                     ; 175 	return ERR_OK;
1310  0046 4f            	clr	a
1312  0047               L621:
1314  0047 85            	popw	x
1315  0048 81            	ret	
1354                     ; 183 ERR_TypeDef USART_RecvBytes( uint8_t *return_array ) {
1355                     .text:	section	.text,new
1356  0000               _USART_RecvBytes:
1358  0000 89            	pushw	x
1359       00000000      OFST:	set	0
1362  0001 5f            	clrw	x
1363  0002 cf0086        	ldw	L3_errTimeout+2,x
1364  0005 cf0084        	ldw	L3_errTimeout,x
1365  0008 2025          	jra	L535
1366  000a               L135:
1367                     ; 184 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1369  000a ae0084        	ldw	x,#L3_errTimeout
1370  000d cd0000        	call	c_ltor
1372  0010 ae0000        	ldw	x,#L27
1373  0013 cd0000        	call	c_lcmp
1375  0016 250f          	jrult	L145
1376                     ; 185 		USART_GetFlagStatus( USART, USART_FLAG_RXNE );
1378  0018 ae0020        	ldw	x,#32
1379  001b 89            	pushw	x
1380  001c ae5230        	ldw	x,#21040
1381  001f cd0000        	call	_USART_GetFlagStatus
1383  0022 a60a          	ld	a,#10
1384  0024 85            	popw	x
1385                     ; 186 		return ERR_RXEMPTY;
1388  0025 2026          	jra	L041
1389  0027               L145:
1390                     ; 184 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1392  0027 ae0084        	ldw	x,#L3_errTimeout
1393  002a a601          	ld	a,#1
1394  002c cd0000        	call	c_lgadc
1396  002f               L535:
1399  002f ae0020        	ldw	x,#32
1400  0032 89            	pushw	x
1401  0033 ae5230        	ldw	x,#21040
1402  0036 cd0000        	call	_USART_GetFlagStatus
1404  0039 4d            	tnz	a
1405  003a 85            	popw	x
1406  003b 27cd          	jreq	L135
1408  003d 1e01          	ldw	x,(OFST+1,sp)
1409  003f 2005          	jra	L545
1410  0041               L345:
1411                     ; 190 		return_array++;
1413  0041 1e01          	ldw	x,(OFST+1,sp)
1414  0043 5c            	incw	x
1415  0044 1f01          	ldw	(OFST+1,sp),x
1416  0046               L545:
1417                     ; 189 	while ( USART_RecvByte(return_array) == ERR_OK ) {
1419  0046 cd0000        	call	_USART_RecvByte
1421  0049 4d            	tnz	a
1422  004a 27f5          	jreq	L345
1423                     ; 193 	return ERR_OK;
1425  004c 4f            	clr	a
1427  004d               L041:
1429  004d 85            	popw	x
1430  004e 81            	ret	
1481                     ; 202 ERR_TypeDef USART_RecvBytesWithLength( uint8_t * return_array, uint8_t *length ) {
1482                     .text:	section	.text,new
1483  0000               _USART_RecvBytesWithLength:
1485  0000 89            	pushw	x
1486       00000000      OFST:	set	0
1489                     ; 203 	*length = 0;
1491  0001 1e05          	ldw	x,(OFST+5,sp)
1492  0003 7f            	clr	(x)
1494  0004 5f            	clrw	x
1495  0005 cf0086        	ldw	L3_errTimeout+2,x
1496  0008 cf0084        	ldw	L3_errTimeout,x
1498  000b 201a          	jra	L775
1499  000d               L375:
1500                     ; 204 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1502  000d ae0084        	ldw	x,#L3_errTimeout
1503  0010 cd0000        	call	c_ltor
1505  0013 ae0000        	ldw	x,#L27
1506  0016 cd0000        	call	c_lcmp
1508  0019 2504          	jrult	L306
1509                     ; 205 		return ERR_RXEMPTY;
1511  001b a60a          	ld	a,#10
1513  001d 2034          	jra	L251
1514  001f               L306:
1515                     ; 204 	ERR_TIMEOUT( USART_GetFlagStatus( USART, USART_FLAG_RXNE ) == RESET ) {
1517  001f ae0084        	ldw	x,#L3_errTimeout
1518  0022 a601          	ld	a,#1
1519  0024 cd0000        	call	c_lgadc
1521  0027               L775:
1524  0027 ae0020        	ldw	x,#32
1525  002a 89            	pushw	x
1526  002b ae5230        	ldw	x,#21040
1527  002e cd0000        	call	_USART_GetFlagStatus
1529  0031 4d            	tnz	a
1530  0032 85            	popw	x
1531  0033 27d8          	jreq	L375
1532                     ; 207 	USART_ClearFlag( USART, USART_FLAG_RXNE );
1534  0035 ae0020        	ldw	x,#32
1535  0038 89            	pushw	x
1536  0039 ae5230        	ldw	x,#21040
1537  003c cd0000        	call	_USART_ClearFlag
1539  003f 85            	popw	x
1541  0040 2008          	jra	L706
1542  0042               L506:
1543                     ; 210 		return_array++;
1545  0042 1e01          	ldw	x,(OFST+1,sp)
1546  0044 5c            	incw	x
1547  0045 1f01          	ldw	(OFST+1,sp),x
1548                     ; 211 		(*length)++;
1550  0047 1e05          	ldw	x,(OFST+5,sp)
1551  0049 7c            	inc	(x)
1552  004a               L706:
1553                     ; 209 	while ( USART_RecvByte(return_array) == ERR_OK ) {
1555  004a 1e01          	ldw	x,(OFST+1,sp)
1556  004c cd0000        	call	_USART_RecvByte
1558  004f 4d            	tnz	a
1559  0050 27f0          	jreq	L506
1560                     ; 214 	return ERR_OK;
1562  0052 4f            	clr	a
1564  0053               L251:
1566  0053 85            	popw	x
1567  0054 81            	ret	
1617                     ; 282 ERR_TypeDef USART_IRQ_RecvByte( uint8_t * return_byte ) {
1618                     .text:	section	.text,new
1619  0000               _USART_IRQ_RecvByte:
1621  0000 89            	pushw	x
1622  0001 89            	pushw	x
1623       00000002      OFST:	set	2
1626                     ; 283 	struct USART_Buffer *ptr = &USART_RxBuffer;
1628  0002 ae0000        	ldw	x,#L51_USART_RxBuffer
1629  0005 1f01          	ldw	(OFST-1,sp),x
1632  0007 5f            	clrw	x
1633  0008 cf0086        	ldw	L3_errTimeout+2,x
1634  000b cf0084        	ldw	L3_errTimeout,x
1636  000e 201a          	jra	L346
1637  0010               L736:
1638                     ; 285 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1640  0010 ae0084        	ldw	x,#L3_errTimeout
1641  0013 cd0000        	call	c_ltor
1643  0016 ae0000        	ldw	x,#L27
1644  0019 cd0000        	call	c_lcmp
1646  001c 2504          	jrult	L746
1647                     ; 286 		return ERR_RXEMPTY;
1649  001e a60a          	ld	a,#10
1651  0020 2051          	jra	L461
1652  0022               L746:
1653                     ; 285 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1655  0022 ae0084        	ldw	x,#L3_errTimeout
1656  0025 a601          	ld	a,#1
1657  0027 cd0000        	call	c_lgadc
1659  002a               L346:
1662  002a 1e01          	ldw	x,(OFST-1,sp)
1663  002c 9093          	ldw	y,x
1664  002e fe            	ldw	x,(x)
1665  002f 90e302        	cpw	x,(2,y)
1666  0032 2414          	jruge	L651
1667  0034 ae0080        	ldw	x,#128
1668  0037 01            	rrwa	x,a
1669  0038 90e003        	sub	a,(3,y)
1670  003b 01            	rrwa	x,a
1671  003c 90e202        	sbc	a,(2,y)
1672  003f 02            	rlwa	x,a
1673  0040 90eb01        	add	a,(1,y)
1674  0043 01            	rrwa	x,a
1675  0044 90f9          	adc	a,(y)
1676  0046 200b          	jra	L061
1677  0048               L651:
1678  0048 1e01          	ldw	x,(OFST-1,sp)
1679  004a fe            	ldw	x,(x)
1680  004b 01            	rrwa	x,a
1681  004c 90e003        	sub	a,(3,y)
1682  004f 01            	rrwa	x,a
1683  0050 90e202        	sbc	a,(2,y)
1684  0053               L061:
1685  0053 01            	rrwa	x,a
1686  0054 5d            	tnzw	x
1687  0055 27b9          	jreq	L736
1688                     ; 289 	*return_byte = ptr->buffer[USART_IDX_PTR(ptr->out)];
1690  0057 1e01          	ldw	x,(OFST-1,sp)
1691  0059 9093          	ldw	y,x
1692  005b 90ee02        	ldw	y,(2,y)
1693  005e 6c03          	inc	(3,x)
1694  0060 2602          	jrne	L261
1695  0062 6c02          	inc	(2,x)
1696  0064               L261:
1697  0064 93            	ldw	x,y
1698  0065 01            	rrwa	x,a
1699  0066 a47f          	and	a,#127
1700  0068 5f            	clrw	x
1701  0069 02            	rlwa	x,a
1702  006a 72fb01        	addw	x,(OFST-1,sp)
1703  006d e604          	ld	a,(4,x)
1704  006f 1e03          	ldw	x,(OFST+1,sp)
1705  0071 f7            	ld	(x),a
1706                     ; 291 	return ERR_OK;
1708  0072 4f            	clr	a
1710  0073               L461:
1712  0073 5b04          	addw	sp,#4
1713  0075 81            	ret	
1766                     ; 299 ERR_TypeDef USART_IRQ_RecvBytes( uint8_t * return_array ) {
1767                     .text:	section	.text,new
1768  0000               _USART_IRQ_RecvBytes:
1770  0000 89            	pushw	x
1771  0001 89            	pushw	x
1772       00000002      OFST:	set	2
1775                     ; 300 	struct USART_Buffer *ptr = &USART_RxBuffer;
1777  0002 ae0000        	ldw	x,#L51_USART_RxBuffer
1778  0005 1f01          	ldw	(OFST-1,sp),x
1781  0007 5f            	clrw	x
1782  0008 cf0086        	ldw	L3_errTimeout+2,x
1783  000b cf0084        	ldw	L3_errTimeout,x
1785  000e 201d          	jra	L107
1786  0010               L576:
1787                     ; 301 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1789  0010 ae0084        	ldw	x,#L3_errTimeout
1790  0013 cd0000        	call	c_ltor
1792  0016 ae0000        	ldw	x,#L27
1793  0019 cd0000        	call	c_lcmp
1795  001c 2507          	jrult	L507
1796                     ; 302 		USART_BufferInit();
1798  001e cd0000        	call	_USART_BufferInit
1800                     ; 303 		return ERR_RXEMPTY;
1802  0021 a60a          	ld	a,#10
1804  0023 2045          	jra	L002
1805  0025               L507:
1806                     ; 301 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1808  0025 ae0084        	ldw	x,#L3_errTimeout
1809  0028 a601          	ld	a,#1
1810  002a cd0000        	call	c_lgadc
1812  002d               L107:
1815  002d 1e01          	ldw	x,(OFST-1,sp)
1816  002f 9093          	ldw	y,x
1817  0031 fe            	ldw	x,(x)
1818  0032 90e302        	cpw	x,(2,y)
1819  0035 2414          	jruge	L271
1820  0037 ae0080        	ldw	x,#128
1821  003a 01            	rrwa	x,a
1822  003b 90e003        	sub	a,(3,y)
1823  003e 01            	rrwa	x,a
1824  003f 90e202        	sbc	a,(2,y)
1825  0042 02            	rlwa	x,a
1826  0043 90eb01        	add	a,(1,y)
1827  0046 01            	rrwa	x,a
1828  0047 90f9          	adc	a,(y)
1829  0049 200b          	jra	L471
1830  004b               L271:
1831  004b 1e01          	ldw	x,(OFST-1,sp)
1832  004d fe            	ldw	x,(x)
1833  004e 01            	rrwa	x,a
1834  004f 90e003        	sub	a,(3,y)
1835  0052 01            	rrwa	x,a
1836  0053 90e202        	sbc	a,(2,y)
1837  0056               L471:
1838  0056 01            	rrwa	x,a
1839  0057 5d            	tnzw	x
1840  0058 27b6          	jreq	L576
1842  005a 1e03          	ldw	x,(OFST+1,sp)
1843  005c 2005          	jra	L117
1844  005e               L707:
1845                     ; 307 		return_array++;
1847  005e 1e03          	ldw	x,(OFST+1,sp)
1848  0060 5c            	incw	x
1849  0061 1f03          	ldw	(OFST+1,sp),x
1850  0063               L117:
1851                     ; 306 	while ( USART_IRQ_RecvByte(return_array) == ERR_OK ) {
1853  0063 cd0000        	call	_USART_IRQ_RecvByte
1855  0066 4d            	tnz	a
1856  0067 27f5          	jreq	L707
1857                     ; 310 	return ERR_OK;
1859  0069 4f            	clr	a
1861  006a               L002:
1863  006a 5b04          	addw	sp,#4
1864  006c 81            	ret	
1926                     ; 319 ERR_TypeDef USART_IRQ_RecvBytesWithLength( uint8_t * return_array, uint8_t * length ) {
1927                     .text:	section	.text,new
1928  0000               _USART_IRQ_RecvBytesWithLength:
1930  0000 89            	pushw	x
1931  0001 89            	pushw	x
1932       00000002      OFST:	set	2
1935                     ; 320 	struct USART_Buffer *ptr = &USART_RxBuffer;
1937  0002 ae0000        	ldw	x,#L51_USART_RxBuffer
1938  0005 1f01          	ldw	(OFST-1,sp),x
1940                     ; 321 	*length ^= *length;
1942  0007 1e07          	ldw	x,(OFST+5,sp)
1943  0009 7f            	clr	(x)
1945  000a 5f            	clrw	x
1946  000b cf0086        	ldw	L3_errTimeout+2,x
1947  000e cf0084        	ldw	L3_errTimeout,x
1949  0011 201a          	jra	L157
1950  0013               L547:
1951                     ; 323 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1953  0013 ae0084        	ldw	x,#L3_errTimeout
1954  0016 cd0000        	call	c_ltor
1956  0019 ae0000        	ldw	x,#L27
1957  001c cd0000        	call	c_lcmp
1959  001f 2504          	jrult	L557
1960                     ; 324 		return ERR_RXEMPTY;
1962  0021 a60a          	ld	a,#10
1964  0023 2048          	jra	L212
1965  0025               L557:
1966                     ; 323 	ERR_TIMEOUT( USART_LENGTH(ptr) == 0 ) {
1968  0025 ae0084        	ldw	x,#L3_errTimeout
1969  0028 a601          	ld	a,#1
1970  002a cd0000        	call	c_lgadc
1972  002d               L157:
1975  002d 1e01          	ldw	x,(OFST-1,sp)
1976  002f 9093          	ldw	y,x
1977  0031 fe            	ldw	x,(x)
1978  0032 90e302        	cpw	x,(2,y)
1979  0035 2414          	jruge	L402
1980  0037 ae0080        	ldw	x,#128
1981  003a 01            	rrwa	x,a
1982  003b 90e003        	sub	a,(3,y)
1983  003e 01            	rrwa	x,a
1984  003f 90e202        	sbc	a,(2,y)
1985  0042 02            	rlwa	x,a
1986  0043 90eb01        	add	a,(1,y)
1987  0046 01            	rrwa	x,a
1988  0047 90f9          	adc	a,(y)
1989  0049 200b          	jra	L602
1990  004b               L402:
1991  004b 1e01          	ldw	x,(OFST-1,sp)
1992  004d fe            	ldw	x,(x)
1993  004e 01            	rrwa	x,a
1994  004f 90e003        	sub	a,(3,y)
1995  0052 01            	rrwa	x,a
1996  0053 90e202        	sbc	a,(2,y)
1997  0056               L602:
1998  0056 01            	rrwa	x,a
1999  0057 5d            	tnzw	x
2000  0058 27b9          	jreq	L547
2002  005a 2008          	jra	L167
2003  005c               L757:
2004                     ; 328 		return_array++;
2006  005c 1e03          	ldw	x,(OFST+1,sp)
2007  005e 5c            	incw	x
2008  005f 1f03          	ldw	(OFST+1,sp),x
2009                     ; 329 		(*length)++;
2011  0061 1e07          	ldw	x,(OFST+5,sp)
2012  0063 7c            	inc	(x)
2013  0064               L167:
2014                     ; 327 	while ( USART_IRQ_RecvByte(return_array) == ERR_OK ) {
2016  0064 1e03          	ldw	x,(OFST+1,sp)
2017  0066 cd0000        	call	_USART_IRQ_RecvByte
2019  0069 4d            	tnz	a
2020  006a 27f0          	jreq	L757
2021                     ; 332 	return ERR_OK;
2023  006c 4f            	clr	a
2025  006d               L212:
2027  006d 5b04          	addw	sp,#4
2028  006f 81            	ret	
2073                     ; 341 void USART_InterruptHandler( void ) {
2074                     .text:	section	.text,new
2075  0000               _USART_InterruptHandler:
2077  0000 89            	pushw	x
2078       00000002      OFST:	set	2
2081                     ; 367 	if ( USART_GetITStatus( USART, USART_IT_RXNE ) == SET ) {
2083  0001 ae0255        	ldw	x,#597
2084  0004 89            	pushw	x
2085  0005 ae5230        	ldw	x,#21040
2086  0008 cd0000        	call	_USART_GetITStatus
2088  000b 4a            	dec	a
2089  000c 85            	popw	x
2090  000d 2654          	jrne	L5001
2091                     ; 368 		if ( USART_GetFlagStatus( USART, USART_FLAG_RXNE )) {
2093  000f ae0020        	ldw	x,#32
2094  0012 89            	pushw	x
2095  0013 ae5230        	ldw	x,#21040
2096  0016 cd0000        	call	_USART_GetFlagStatus
2098  0019 4d            	tnz	a
2099  001a 85            	popw	x
2100  001b 273b          	jreq	L7001
2101                     ; 369 			USART_ClearFlag( USART, USART_FLAG_RXNE );
2103  001d ae0020        	ldw	x,#32
2104  0020 89            	pushw	x
2105  0021 ae5230        	ldw	x,#21040
2106  0024 cd0000        	call	_USART_ClearFlag
2108  0027 85            	popw	x
2109                     ; 370 			ptr = &USART_RxBuffer;
2111                     ; 371 			if ((( ptr->in - ptr->out ) & ~(USART_BUFFER_SIZE - 1)) == 0) {
2113  0028 ce0000        	ldw	x,L51_USART_RxBuffer
2114  002b 72b00002      	subw	x,L51_USART_RxBuffer+2
2115  002f 01            	rrwa	x,a
2116  0030 a480          	and	a,#128
2117  0032 02            	rlwa	x,a
2118  0033 5d            	tnzw	x
2119  0034 261f          	jrne	L1101
2120                     ; 372         ptr->buffer[USART_IDX_PTR(ptr->in)] = USART_ReceiveData8( USART );
2122  0036 ce0000        	ldw	x,L51_USART_RxBuffer
2123  0039 725c0001      	inc	L51_USART_RxBuffer+1
2124  003d 2604          	jrne	L422
2125  003f 725c0000      	inc	L51_USART_RxBuffer
2126  0043               L422:
2127  0043 01            	rrwa	x,a
2128  0044 a47f          	and	a,#127
2129  0046 5f            	clrw	x
2130  0047 02            	rlwa	x,a
2131  0048 89            	pushw	x
2132  0049 ae5230        	ldw	x,#21040
2133  004c cd0000        	call	_USART_ReceiveData8
2135  004f 85            	popw	x
2136  0050 d70004        	ld	(L51_USART_RxBuffer+4,x),a
2138  0053 2003          	jra	L7001
2139  0055               L1101:
2140                     ; 374 				USART_BufferInit();
2142  0055 cd0000        	call	_USART_BufferInit
2144  0058               L7001:
2145                     ; 378 		USART_ClearITPendingBit( USART, USART_IT_RXNE );
2147  0058 ae0255        	ldw	x,#597
2148  005b 89            	pushw	x
2149  005c ae5230        	ldw	x,#21040
2150  005f cd0000        	call	_USART_ClearITPendingBit
2152  0062 85            	popw	x
2153  0063               L5001:
2154                     ; 382 }
2157  0063 85            	popw	x
2158  0064 81            	ret	
2171                     	xdef	_USART_BufferInit
2172                     	xdef	_USART_InterruptHandler
2173                     	xdef	_USART_IRQ_RecvBytesWithLength
2174                     	xdef	_USART_IRQ_RecvBytes
2175                     	xdef	_USART_IRQ_RecvByte
2176                     	xdef	_USART_RecvBytesWithLength
2177                     	xdef	_USART_RecvBytes
2178                     	xdef	_USART_RecvByte
2179                     	xdef	_USART_SendLimitBytes
2180                     	xdef	_USART_SendBytes
2181                     	xdef	_USART_SendByte
2182                     	xdef	_USART_ReceiveNotEmptyInterrupt
2183                     	xdef	_USART_TransmissionCompleteInterrupt
2184                     	xdef	_USART_TransmitEmptyInterrupt
2185                     	xdef	_USART_DeInitialize
2186                     	xdef	_USART_Initialize
2187                     	switch	.bss
2188  0000               L51_USART_RxBuffer:
2189  0000 000000000000  	ds.b	132
2190  0084               L3_errTimeout:
2191  0084 00000000      	ds.b	4
2192                     	xref	_USART_ClearITPendingBit
2193                     	xref	_USART_GetITStatus
2194                     	xref	_USART_ClearFlag
2195                     	xref	_USART_GetFlagStatus
2196                     	xref	_USART_ITConfig
2197                     	xref	_USART_ReceiveData8
2198                     	xref	_USART_SendData8
2199                     	xref	_USART_Cmd
2200                     	xref	_USART_Init
2201                     	xref	_USART_DeInit
2202                     	xref	_GPIO_ExternalPullUpConfig
2203                     	xref	_GPIO_Init
2204                     	xref	_CLK_PeripheralClockConfig
2224                     	xref	c_lgadc
2225                     	xref	c_lcmp
2226                     	xref	c_ltor
2227                     	end
