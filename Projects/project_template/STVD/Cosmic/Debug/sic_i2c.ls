   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.8.32 - 23 Mar 2010
   3                     ; Generator V4.3.4 - 23 Mar 2010
   4                     ; Optimizer V4.3.3 - 10 Feb 2010
  42                     	switch	.data
  43  0000               L12_I2C_TxEmpty:
  44  0000 01            	dc.b	1
 158                     ; 12 void I2C_BufferInit( void ) {
 160                     .text:	section	.text,new
 161  0000               _I2C_BufferInit:
 163  0000 5204          	subw	sp,#4
 164       00000004      OFST:	set	4
 167                     ; 14 	struct I2C_Buffer *ptrTx = &I2C_TxBuffer;
 169                     ; 18 	struct I2C_Buffer *ptrRx = &I2C_RxBuffer;
 171                     ; 22 	ptrTx->in ^= ptrTx->in;
 173  0002 5f            	clrw	x
 174  0003 cf0024        	ldw	L51_I2C_TxBuffer,x
 175                     ; 23   ptrTx->out ^= ptrTx->out;
 177  0006 cf0026        	ldw	L51_I2C_TxBuffer+2,x
 178                     ; 27 	ptrRx->in ^= ptrRx->in;
 180  0009 cf0000        	ldw	L71_I2C_RxBuffer,x
 181                     ; 28   ptrRx->out ^= ptrRx->out;
 183  000c cf0002        	ldw	L71_I2C_RxBuffer+2,x
 184                     ; 30 }
 187  000f 5b04          	addw	sp,#4
 188  0011 81            	ret	
 219                     ; 38 void I2C_Initialize( void ) {
 220                     .text:	section	.text,new
 221  0000               _I2C_Initialize:
 225                     ; 39 	I2C_DeInit( I2C );
 227  0000 ae5210        	ldw	x,#21008
 228  0003 cd0000        	call	_I2C_DeInit
 230                     ; 41 	CLK_PeripheralClockConfig( I2C_CLK_PPL, ENABLE );
 232  0006 ae0001        	ldw	x,#1
 233  0009 a603          	ld	a,#3
 234  000b 95            	ld	xh,a
 235  000c cd0000        	call	_CLK_PeripheralClockConfig
 237                     ; 42 	GPIO_Init( I2C_GPIO_CH1, I2C_CH1_SDA, GPIO_Mode_Out_PP_Low_Slow ); 
 239  000f 4bc0          	push	#192
 240  0011 4b08          	push	#8
 241  0013 ae500a        	ldw	x,#20490
 242  0016 cd0000        	call	_GPIO_Init
 244  0019 85            	popw	x
 245                     ; 43 	GPIO_Init( I2C_GPIO_CH1, I2C_CH1_SCL, GPIO_Mode_Out_PP_Low_Slow ); 
 247  001a 4bc0          	push	#192
 248  001c 4b04          	push	#4
 249  001e ae500a        	ldw	x,#20490
 250  0021 cd0000        	call	_GPIO_Init
 252  0024 85            	popw	x
 253                     ; 45 	GPIO_ExternalPullUpConfig( I2C_GPIO_CH1, I2C_CH1_SDA, ENABLE );
 255  0025 4b01          	push	#1
 256  0027 4b08          	push	#8
 257  0029 ae500a        	ldw	x,#20490
 258  002c cd0000        	call	_GPIO_ExternalPullUpConfig
 260  002f 85            	popw	x
 261                     ; 46 	GPIO_ExternalPullUpConfig( I2C_GPIO_CH1, I2C_CH1_SCL, ENABLE );
 263  0030 4b01          	push	#1
 264  0032 4b04          	push	#4
 265  0034 ae500a        	ldw	x,#20490
 266  0037 cd0000        	call	_GPIO_ExternalPullUpConfig
 268  003a 85            	popw	x
 269                     ; 48 	I2C_Init(
 269                     ; 49 		I2C,
 269                     ; 50 		I2C_CLOCK_FREQUENCY,
 269                     ; 51 		I2C_OWN_ADDRESS,
 269                     ; 52 		I2C_MODE,
 269                     ; 53 		I2C_DUTY_CYCLE,
 269                     ; 54 		I2C_ACK,
 269                     ; 55 		I2C_ACKNOWLEDGED_ADDRESS
 269                     ; 56 	);
 271  003b 4b00          	push	#0
 272  003d 4b00          	push	#0
 273  003f 4b00          	push	#0
 274  0041 4b00          	push	#0
 275  0043 5f            	clrw	x
 276  0044 89            	pushw	x
 277  0045 ae0900        	ldw	x,#2304
 278  0048 89            	pushw	x
 279  0049 ae003d        	ldw	x,#61
 280  004c 89            	pushw	x
 281  004d ae5210        	ldw	x,#21008
 282  0050 cd0000        	call	_I2C_Init
 284  0053 5b0a          	addw	sp,#10
 285                     ; 69 	I2C_ITConfig( I2C, I2C_IT_TXE, DISABLE );
 287  0055 4b00          	push	#0
 288  0057 ae1680        	ldw	x,#5760
 289  005a 89            	pushw	x
 290  005b ae5210        	ldw	x,#21008
 291  005e cd0000        	call	_I2C_ITConfig
 293  0061 5b03          	addw	sp,#3
 294                     ; 70 	I2C_Cmd( I2C, ENABLE );
 296  0063 4b01          	push	#1
 297  0065 ae5210        	ldw	x,#21008
 298  0068 cd0000        	call	_I2C_Cmd
 300  006b 84            	pop	a
 301                     ; 72 	I2C_BufferInit();
 304                     ; 73 }
 307  006c cc0000        	jp	_I2C_BufferInit
 335                     ; 80 void I2C_DeInitialize( void ) {
 336                     .text:	section	.text,new
 337  0000               _I2C_DeInitialize:
 341                     ; 82 	CLK_PeripheralClockConfig( I2C_CLK_PPL, DISABLE );
 343  0000 5f            	clrw	x
 344  0001 a603          	ld	a,#3
 345  0003 95            	ld	xh,a
 346  0004 cd0000        	call	_CLK_PeripheralClockConfig
 348                     ; 84 	GPIO_Init( I2C_GPIO_CH1, I2C_CH1_SDA, GPIO_Mode_In_FL_No_IT ); 
 350  0007 4b00          	push	#0
 351  0009 4b08          	push	#8
 352  000b ae500a        	ldw	x,#20490
 353  000e cd0000        	call	_GPIO_Init
 355  0011 85            	popw	x
 356                     ; 85 	GPIO_Init( I2C_GPIO_CH1, I2C_CH1_SCL, GPIO_Mode_In_FL_No_IT );  
 358  0012 4b00          	push	#0
 359  0014 4b04          	push	#4
 360  0016 ae500a        	ldw	x,#20490
 361  0019 cd0000        	call	_GPIO_Init
 363  001c 85            	popw	x
 364                     ; 87 	GPIO_ExternalPullUpConfig( I2C_GPIO_CH1, I2C_CH1_SDA, DISABLE );
 366  001d 4b00          	push	#0
 367  001f 4b08          	push	#8
 368  0021 ae500a        	ldw	x,#20490
 369  0024 cd0000        	call	_GPIO_ExternalPullUpConfig
 371  0027 85            	popw	x
 372                     ; 88 	GPIO_ExternalPullUpConfig( I2C_GPIO_CH1, I2C_CH1_SCL, DISABLE );
 374  0028 4b00          	push	#0
 375  002a 4b04          	push	#4
 376  002c ae500a        	ldw	x,#20490
 377  002f cd0000        	call	_GPIO_ExternalPullUpConfig
 379  0032 85            	popw	x
 380                     ; 90 	I2C_DeInit( I2C );
 382  0033 ae5210        	ldw	x,#21008
 383  0036 cd0000        	call	_I2C_DeInit
 385                     ; 92 	I2C_Cmd( I2C, DISABLE );
 387  0039 4b00          	push	#0
 388  003b ae5210        	ldw	x,#21008
 389  003e cd0000        	call	_I2C_Cmd
 391  0041 84            	pop	a
 392                     ; 93 }
 395  0042 81            	ret	
 452                     ; 103 void I2C_TransmitEmptyInterrupt( FunctionalState newState ) {
 453                     .text:	section	.text,new
 454  0000               _I2C_TransmitEmptyInterrupt:
 458                     ; 104 	I2C_ITConfig( I2C, I2C_IT_TXE, newState ) ;
 460  0000 88            	push	a
 461  0001 ae1680        	ldw	x,#5760
 462  0004 89            	pushw	x
 463  0005 ae5210        	ldw	x,#21008
 464  0008 cd0000        	call	_I2C_ITConfig
 466  000b 5b03          	addw	sp,#3
 467                     ; 105 }
 470  000d 81            	ret	
 507                     ; 112 void I2C_ReceiveNotEmptyInterrupt( FunctionalState newState ) {
 508                     .text:	section	.text,new
 509  0000               _I2C_ReceiveNotEmptyInterrupt:
 513                     ; 113 	I2C_ITConfig( I2C, I2C_IT_RXNE, newState ) ;
 515  0000 88            	push	a
 516  0001 ae1640        	ldw	x,#5696
 517  0004 89            	pushw	x
 518  0005 ae5210        	ldw	x,#21008
 519  0008 cd0000        	call	_I2C_ITConfig
 521  000b 5b03          	addw	sp,#3
 522                     ; 114 }
 525  000d 81            	ret	
 956                     .const:	section	.text
 957  0000               L66:
 958  0000 00000fff      	dc.l	4095
 959                     ; 124 ERR_TypeDef I2C_SendByte( uint8_t data ) {
 960                     .text:	section	.text,new
 961  0000               _I2C_SendByte:
 963  0000 88            	push	a
 964       00000000      OFST:	set	0
 967  0001 5f            	clrw	x
 968  0002 cf004a        	ldw	L3_errTimeout+2,x
 969  0005 cf0048        	ldw	L3_errTimeout,x
 970  0008 201b          	jra	L173
 971  000a               L563:
 972                     ; 125 	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_TXE ) == RESET ) {
 974  000a ae0048        	ldw	x,#L3_errTimeout
 975  000d cd0000        	call	c_ltor
 977  0010 ae0000        	ldw	x,#L66
 978  0013 cd0000        	call	c_lcmp
 980  0016 2505          	jrult	L573
 981                     ; 126 		return ERR_BUSY;
 983  0018 a608          	ld	a,#8
 986  001a 5b01          	addw	sp,#1
 987  001c 81            	ret	
 988  001d               L573:
 989                     ; 125 	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_TXE ) == RESET ) {
 991  001d ae0048        	ldw	x,#L3_errTimeout
 992  0020 a601          	ld	a,#1
 993  0022 cd0000        	call	c_lgadc
 995  0025               L173:
 998  0025 ae0180        	ldw	x,#384
 999  0028 89            	pushw	x
1000  0029 ae5210        	ldw	x,#21008
1001  002c cd0000        	call	_I2C_GetFlagStatus
1003  002f 4d            	tnz	a
1004  0030 85            	popw	x
1005  0031 27d7          	jreq	L563
1006                     ; 128 	I2C_ClearFlag( I2C, I2C_FLAG_TXE );
1008  0033 ae0180        	ldw	x,#384
1009  0036 89            	pushw	x
1010  0037 ae5210        	ldw	x,#21008
1011  003a cd0000        	call	_I2C_ClearFlag
1013  003d 85            	popw	x
1014                     ; 130 	I2C_SendData( I2C, data );
1016  003e 7b01          	ld	a,(OFST+1,sp)
1017  0040 88            	push	a
1018  0041 ae5210        	ldw	x,#21008
1019  0044 cd0000        	call	_I2C_SendData
1021  0047 84            	pop	a
1022                     ; 132 	return ERR_OK; 
1024  0048 4f            	clr	a
1027  0049 5b01          	addw	sp,#1
1028  004b 81            	ret	
1065                     ; 140 ERR_TypeDef I2C_SendBytes( uint8_t *data ) {
1066                     .text:	section	.text,new
1067  0000               _I2C_SendBytes:
1069  0000 89            	pushw	x
1070       00000000      OFST:	set	0
1073  0001 2010          	jra	L714
1074  0003               L514:
1075                     ; 142 		if ( I2C_SendByte( *data++ ) == ERR_BUSY ) {
1077  0003 5c            	incw	x
1078  0004 1f01          	ldw	(OFST+1,sp),x
1079  0006 5a            	decw	x
1080  0007 f6            	ld	a,(x)
1081  0008 cd0000        	call	_I2C_SendByte
1083  000b a108          	cp	a,#8
1084  000d 2604          	jrne	L714
1085                     ; 143 			return ERR_BUSY;
1087  000f a608          	ld	a,#8
1089  0011 2005          	jra	L201
1090  0013               L714:
1091                     ; 141 	while ( *data ) {
1093  0013 1e01          	ldw	x,(OFST+1,sp)
1094  0015 f6            	ld	a,(x)
1095  0016 26eb          	jrne	L514
1096                     ; 147 	return ERR_OK;
1099  0018               L201:
1101  0018 85            	popw	x
1102  0019 81            	ret	
1146                     ; 156 ERR_TypeDef I2C_SendLimitBytes( uint8_t *data, uint8_t length ) {
1147                     .text:	section	.text,new
1148  0000               _I2C_SendLimitBytes:
1150  0000 89            	pushw	x
1151       00000000      OFST:	set	0
1154  0001 2012          	jra	L744
1155  0003               L544:
1156                     ; 158 		if ( I2C_SendByte( *data++ ) == ERR_BUSY ) {
1158  0003 1e01          	ldw	x,(OFST+1,sp)
1159  0005 5c            	incw	x
1160  0006 1f01          	ldw	(OFST+1,sp),x
1161  0008 5a            	decw	x
1162  0009 f6            	ld	a,(x)
1163  000a cd0000        	call	_I2C_SendByte
1165  000d a108          	cp	a,#8
1166  000f 2604          	jrne	L744
1167                     ; 159 			return ERR_BUSY;
1169  0011 a608          	ld	a,#8
1171  0013 2007          	jra	L011
1172  0015               L744:
1173                     ; 157 	while ( length-- ) {
1175  0015 7b05          	ld	a,(OFST+5,sp)
1176  0017 0a05          	dec	(OFST+5,sp)
1177  0019 4d            	tnz	a
1178  001a 26e7          	jrne	L544
1179                     ; 163 	return ERR_OK;
1182  001c               L011:
1184  001c 85            	popw	x
1185  001d 81            	ret	
1225                     ; 171 ERR_TypeDef I2C_RecvByte( uint8_t *return_byte ) {
1226                     .text:	section	.text,new
1227  0000               _I2C_RecvByte:
1229  0000 89            	pushw	x
1230       00000000      OFST:	set	0
1233  0001 5f            	clrw	x
1234  0002 cf004a        	ldw	L3_errTimeout+2,x
1235  0005 cf0048        	ldw	L3_errTimeout,x
1236  0008 201a          	jra	L774
1237  000a               L374:
1238                     ; 172 	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE ) == RESET ) {
1240  000a ae0048        	ldw	x,#L3_errTimeout
1241  000d cd0000        	call	c_ltor
1243  0010 ae0000        	ldw	x,#L66
1244  0013 cd0000        	call	c_lcmp
1246  0016 2504          	jrult	L305
1247                     ; 173 		return ERR_RXEMPTY;
1249  0018 a60a          	ld	a,#10
1251  001a 202b          	jra	L221
1252  001c               L305:
1253                     ; 172 	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE ) == RESET ) {
1255  001c ae0048        	ldw	x,#L3_errTimeout
1256  001f a601          	ld	a,#1
1257  0021 cd0000        	call	c_lgadc
1259  0024               L774:
1262  0024 ae0140        	ldw	x,#320
1263  0027 89            	pushw	x
1264  0028 ae5210        	ldw	x,#21008
1265  002b cd0000        	call	_I2C_GetFlagStatus
1267  002e 4d            	tnz	a
1268  002f 85            	popw	x
1269  0030 27d8          	jreq	L374
1270                     ; 174 	}I2C_ClearFlag( I2C, I2C_FLAG_RXNE );
1272  0032 ae0140        	ldw	x,#320
1273  0035 89            	pushw	x
1274  0036 ae5210        	ldw	x,#21008
1275  0039 cd0000        	call	_I2C_ClearFlag
1277  003c 85            	popw	x
1278                     ; 176 	*return_byte = I2C_ReceiveData( I2C );
1280  003d ae5210        	ldw	x,#21008
1281  0040 cd0000        	call	_I2C_ReceiveData
1283  0043 1e01          	ldw	x,(OFST+1,sp)
1284  0045 f7            	ld	(x),a
1285                     ; 178 	return ERR_OK;
1287  0046 4f            	clr	a
1289  0047               L221:
1291  0047 85            	popw	x
1292  0048 81            	ret	
1331                     ; 186 ERR_TypeDef I2C_RecvBytes( uint8_t *return_array ) {
1332                     .text:	section	.text,new
1333  0000               _I2C_RecvBytes:
1335  0000 89            	pushw	x
1336       00000000      OFST:	set	0
1339  0001 5f            	clrw	x
1340  0002 cf004a        	ldw	L3_errTimeout+2,x
1341  0005 cf0048        	ldw	L3_errTimeout,x
1342  0008 2025          	jra	L725
1343  000a               L325:
1344                     ; 187 	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE ) == RESET ) {
1346  000a ae0048        	ldw	x,#L3_errTimeout
1347  000d cd0000        	call	c_ltor
1349  0010 ae0000        	ldw	x,#L66
1350  0013 cd0000        	call	c_lcmp
1352  0016 250f          	jrult	L335
1353                     ; 188 		I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE );
1355  0018 ae0140        	ldw	x,#320
1356  001b 89            	pushw	x
1357  001c ae5210        	ldw	x,#21008
1358  001f cd0000        	call	_I2C_GetFlagStatus
1360  0022 a60a          	ld	a,#10
1361  0024 85            	popw	x
1362                     ; 189 		return ERR_RXEMPTY;
1365  0025 2026          	jra	L431
1366  0027               L335:
1367                     ; 187 	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE ) == RESET ) {
1369  0027 ae0048        	ldw	x,#L3_errTimeout
1370  002a a601          	ld	a,#1
1371  002c cd0000        	call	c_lgadc
1373  002f               L725:
1376  002f ae0140        	ldw	x,#320
1377  0032 89            	pushw	x
1378  0033 ae5210        	ldw	x,#21008
1379  0036 cd0000        	call	_I2C_GetFlagStatus
1381  0039 4d            	tnz	a
1382  003a 85            	popw	x
1383  003b 27cd          	jreq	L325
1385  003d 1e01          	ldw	x,(OFST+1,sp)
1386  003f 2005          	jra	L735
1387  0041               L535:
1388                     ; 193 		return_array++;
1390  0041 1e01          	ldw	x,(OFST+1,sp)
1391  0043 5c            	incw	x
1392  0044 1f01          	ldw	(OFST+1,sp),x
1393  0046               L735:
1394                     ; 192 	while ( I2C_RecvByte(return_array) == ERR_OK ) {
1396  0046 cd0000        	call	_I2C_RecvByte
1398  0049 4d            	tnz	a
1399  004a 27f5          	jreq	L535
1400                     ; 196 	return ERR_OK;
1402  004c 4f            	clr	a
1404  004d               L431:
1406  004d 85            	popw	x
1407  004e 81            	ret	
1458                     ; 205 ERR_TypeDef I2C_RecvBytesWithLength( uint8_t * return_array, uint8_t *length ) {
1459                     .text:	section	.text,new
1460  0000               _I2C_RecvBytesWithLength:
1462  0000 89            	pushw	x
1463       00000000      OFST:	set	0
1466                     ; 206 	*length = 0;
1468  0001 1e05          	ldw	x,(OFST+5,sp)
1469  0003 7f            	clr	(x)
1471  0004 5f            	clrw	x
1472  0005 cf004a        	ldw	L3_errTimeout+2,x
1473  0008 cf0048        	ldw	L3_errTimeout,x
1475  000b 201a          	jra	L175
1476  000d               L565:
1477                     ; 207 	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE ) == RESET ) {
1479  000d ae0048        	ldw	x,#L3_errTimeout
1480  0010 cd0000        	call	c_ltor
1482  0013 ae0000        	ldw	x,#L66
1483  0016 cd0000        	call	c_lcmp
1485  0019 2504          	jrult	L575
1486                     ; 208 		return ERR_RXEMPTY;
1488  001b a60a          	ld	a,#10
1490  001d 2034          	jra	L641
1491  001f               L575:
1492                     ; 207 	ERR_TIMEOUT( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE ) == RESET ) {
1494  001f ae0048        	ldw	x,#L3_errTimeout
1495  0022 a601          	ld	a,#1
1496  0024 cd0000        	call	c_lgadc
1498  0027               L175:
1501  0027 ae0140        	ldw	x,#320
1502  002a 89            	pushw	x
1503  002b ae5210        	ldw	x,#21008
1504  002e cd0000        	call	_I2C_GetFlagStatus
1506  0031 4d            	tnz	a
1507  0032 85            	popw	x
1508  0033 27d8          	jreq	L565
1509                     ; 210 	I2C_ClearFlag( I2C, I2C_FLAG_RXNE );
1511  0035 ae0140        	ldw	x,#320
1512  0038 89            	pushw	x
1513  0039 ae5210        	ldw	x,#21008
1514  003c cd0000        	call	_I2C_ClearFlag
1516  003f 85            	popw	x
1518  0040 2008          	jra	L106
1519  0042               L775:
1520                     ; 213 		return_array++;
1522  0042 1e01          	ldw	x,(OFST+1,sp)
1523  0044 5c            	incw	x
1524  0045 1f01          	ldw	(OFST+1,sp),x
1525                     ; 214 		(*length)++;
1527  0047 1e05          	ldw	x,(OFST+5,sp)
1528  0049 7c            	inc	(x)
1529  004a               L106:
1530                     ; 212 	while ( I2C_RecvByte(return_array) == ERR_OK ) {
1532  004a 1e01          	ldw	x,(OFST+1,sp)
1533  004c cd0000        	call	_I2C_RecvByte
1535  004f 4d            	tnz	a
1536  0050 27f0          	jreq	L775
1537                     ; 217 	return ERR_OK;
1539  0052 4f            	clr	a
1541  0053               L641:
1543  0053 85            	popw	x
1544  0054 81            	ret	
1593                     ; 229 ERR_TypeDef I2C_IRQ_SendByte( uint8_t data ) {
1594                     .text:	section	.text,new
1595  0000               _I2C_IRQ_SendByte:
1597  0000 88            	push	a
1598  0001 89            	pushw	x
1599       00000002      OFST:	set	2
1602                     ; 230 	struct I2C_Buffer *ptr = &I2C_TxBuffer;
1604  0002 ae0024        	ldw	x,#L51_I2C_TxBuffer
1605  0005 1f01          	ldw	(OFST-1,sp),x
1607  0007 5f            	clrw	x
1608  0008 cf004a        	ldw	L3_errTimeout+2,x
1609  000b cf0048        	ldw	L3_errTimeout,x
1611  000e 201a          	jra	L336
1612  0010               L726:
1613                     ; 232   ERR_TIMEOUT( I2C_LENGTH(ptr) >= I2C_BUFFER_SIZE )
1615  0010 ae0048        	ldw	x,#L3_errTimeout
1616  0013 cd0000        	call	c_ltor
1618  0016 ae0000        	ldw	x,#L66
1619  0019 cd0000        	call	c_lcmp
1621  001c 2504          	jrult	L736
1622                     ; 233     return ERR_TXFULL;
1624  001e a60b          	ld	a,#11
1626  0020 206e          	jra	L261
1627  0022               L736:
1628                     ; 232   ERR_TIMEOUT( I2C_LENGTH(ptr) >= I2C_BUFFER_SIZE )
1630  0022 ae0048        	ldw	x,#L3_errTimeout
1631  0025 a601          	ld	a,#1
1632  0027 cd0000        	call	c_lgadc
1634  002a               L336:
1637  002a 1e01          	ldw	x,(OFST-1,sp)
1638  002c 9093          	ldw	y,x
1639  002e fe            	ldw	x,(x)
1640  002f 90e302        	cpw	x,(2,y)
1641  0032 241a          	jruge	L251
1642  0034 ae0020        	ldw	x,#32
1643  0037 90ee02        	ldw	y,(2,y)
1644  003a 90bf00        	ldw	c_x,y
1645  003d 1601          	ldw	y,(OFST-1,sp)
1646  003f 72b00000      	subw	x,c_x
1647  0043 90fe          	ldw	y,(y)
1648  0045 90bf00        	ldw	c_x,y
1649  0048 72bb0000      	addw	x,c_x
1650  004c 200d          	jra	L451
1651  004e               L251:
1652  004e 90ee02        	ldw	y,(2,y)
1653  0051 1e01          	ldw	x,(OFST-1,sp)
1654  0053 fe            	ldw	x,(x)
1655  0054 90bf00        	ldw	c_x,y
1656  0057 72b00000      	subw	x,c_x
1657  005b               L451:
1658  005b a30020        	cpw	x,#32
1659  005e 24b0          	jruge	L726
1660                     ; 235   ptr->buffer[I2C_IDX_PTR(ptr->in)] = data;
1662  0060 1e01          	ldw	x,(OFST-1,sp)
1663  0062 9093          	ldw	y,x
1664  0064 90fe          	ldw	y,(y)
1665  0066 6c01          	inc	(1,x)
1666  0068 2601          	jrne	L651
1667  006a 7c            	inc	(x)
1668  006b               L651:
1669  006b 93            	ldw	x,y
1670  006c 01            	rrwa	x,a
1671  006d a41f          	and	a,#31
1672  006f 5f            	clrw	x
1673  0070 02            	rlwa	x,a
1674  0071 72fb01        	addw	x,(OFST-1,sp)
1675  0074 7b03          	ld	a,(OFST+1,sp)
1676  0076 e704          	ld	(4,x),a
1677                     ; 238   if ( I2C_TxEmpty ) {										
1679  0078 c60000        	ld	a,L12_I2C_TxEmpty
1680  007b 2712          	jreq	L146
1681                     ; 239     I2C_TxEmpty ^= I2C_TxEmpty;
1683  007d 725f0000      	clr	L12_I2C_TxEmpty
1684                     ; 242 		I2C_ITConfig(I2C, I2C_IT_TXE, ENABLE);
1686  0081 4b01          	push	#1
1687  0083 ae1680        	ldw	x,#5760
1688  0086 89            	pushw	x
1689  0087 ae5210        	ldw	x,#21008
1690  008a cd0000        	call	_I2C_ITConfig
1692  008d 5b03          	addw	sp,#3
1693  008f               L146:
1694                     ; 245 	return ERR_OK;
1696  008f 4f            	clr	a
1698  0090               L261:
1700  0090 5b03          	addw	sp,#3
1701  0092 81            	ret	
1738                     ; 253 ERR_TypeDef I2C_IRQ_SendBytes( uint8_t * data ) {
1739                     .text:	section	.text,new
1740  0000               _I2C_IRQ_SendBytes:
1742  0000 89            	pushw	x
1743       00000000      OFST:	set	0
1746  0001 2010          	jra	L366
1747  0003               L166:
1748                     ; 255 		if ( I2C_IRQ_SendByte( *data++ ) == ERR_TXFULL ) {
1750  0003 5c            	incw	x
1751  0004 1f01          	ldw	(OFST+1,sp),x
1752  0006 5a            	decw	x
1753  0007 f6            	ld	a,(x)
1754  0008 cd0000        	call	_I2C_IRQ_SendByte
1756  000b a10b          	cp	a,#11
1757  000d 2604          	jrne	L366
1758                     ; 256 			return ERR_TXFULL;
1760  000f a60b          	ld	a,#11
1762  0011 2005          	jra	L071
1763  0013               L366:
1764                     ; 254 	while ( *data ) {
1766  0013 1e01          	ldw	x,(OFST+1,sp)
1767  0015 f6            	ld	a,(x)
1768  0016 26eb          	jrne	L166
1769                     ; 260 	return ERR_OK;
1772  0018               L071:
1774  0018 85            	popw	x
1775  0019 81            	ret	
1820                     ; 269 ERR_TypeDef I2C_IRQ_SendLimitBytes( uint8_t * data, uint8_t length ) {
1821                     .text:	section	.text,new
1822  0000               _I2C_IRQ_SendLimitBytes:
1824  0000 89            	pushw	x
1825       00000000      OFST:	set	0
1828  0001 2012          	jra	L317
1829  0003               L117:
1830                     ; 271 		if ( I2C_IRQ_SendByte( *data++ ) == ERR_TXFULL ) {
1832  0003 1e01          	ldw	x,(OFST+1,sp)
1833  0005 5c            	incw	x
1834  0006 1f01          	ldw	(OFST+1,sp),x
1835  0008 5a            	decw	x
1836  0009 f6            	ld	a,(x)
1837  000a cd0000        	call	_I2C_IRQ_SendByte
1839  000d a10b          	cp	a,#11
1840  000f 2604          	jrne	L317
1841                     ; 272 			return ERR_TXFULL;
1843  0011 a60b          	ld	a,#11
1845  0013 2007          	jra	L671
1846  0015               L317:
1847                     ; 270 	while ( length-- ) {
1849  0015 7b05          	ld	a,(OFST+5,sp)
1850  0017 0a05          	dec	(OFST+5,sp)
1851  0019 4d            	tnz	a
1852  001a 26e7          	jrne	L117
1853                     ; 275 	return ERR_OK;
1856  001c               L671:
1858  001c 85            	popw	x
1859  001d 81            	ret	
1909                     ; 285 ERR_TypeDef I2C_IRQ_RecvByte( uint8_t * return_byte ) {
1910                     .text:	section	.text,new
1911  0000               _I2C_IRQ_RecvByte:
1913  0000 89            	pushw	x
1914  0001 89            	pushw	x
1915       00000002      OFST:	set	2
1918                     ; 286 	struct I2C_Buffer *ptr = &I2C_RxBuffer;
1920  0002 ae0000        	ldw	x,#L71_I2C_RxBuffer
1921  0005 1f01          	ldw	(OFST-1,sp),x
1923  0007 5f            	clrw	x
1924  0008 cf004a        	ldw	L3_errTimeout+2,x
1925  000b cf0048        	ldw	L3_errTimeout,x
1927  000e 201a          	jra	L157
1928  0010               L547:
1929                     ; 288 	ERR_TIMEOUT( I2C_LENGTH(ptr) == 0 ) {
1931  0010 ae0048        	ldw	x,#L3_errTimeout
1932  0013 cd0000        	call	c_ltor
1934  0016 ae0000        	ldw	x,#L66
1935  0019 cd0000        	call	c_lcmp
1937  001c 2504          	jrult	L557
1938                     ; 289 		return ERR_RXEMPTY;
1940  001e a60a          	ld	a,#10
1942  0020 205a          	jra	L012
1943  0022               L557:
1944                     ; 288 	ERR_TIMEOUT( I2C_LENGTH(ptr) == 0 ) {
1946  0022 ae0048        	ldw	x,#L3_errTimeout
1947  0025 a601          	ld	a,#1
1948  0027 cd0000        	call	c_lgadc
1950  002a               L157:
1953  002a 1e01          	ldw	x,(OFST-1,sp)
1954  002c 9093          	ldw	y,x
1955  002e fe            	ldw	x,(x)
1956  002f 90e302        	cpw	x,(2,y)
1957  0032 241a          	jruge	L202
1958  0034 ae0020        	ldw	x,#32
1959  0037 90ee02        	ldw	y,(2,y)
1960  003a 90bf00        	ldw	c_x,y
1961  003d 1601          	ldw	y,(OFST-1,sp)
1962  003f 72b00000      	subw	x,c_x
1963  0043 90fe          	ldw	y,(y)
1964  0045 90bf00        	ldw	c_x,y
1965  0048 72bb0000      	addw	x,c_x
1966  004c 200d          	jra	L402
1967  004e               L202:
1968  004e 90ee02        	ldw	y,(2,y)
1969  0051 1e01          	ldw	x,(OFST-1,sp)
1970  0053 fe            	ldw	x,(x)
1971  0054 90bf00        	ldw	c_x,y
1972  0057 72b00000      	subw	x,c_x
1973  005b               L402:
1974  005b a30000        	cpw	x,#0
1975  005e 27b0          	jreq	L547
1976                     ; 292 	*return_byte = ptr->buffer[I2C_IDX_PTR(ptr->out)];
1978  0060 1e01          	ldw	x,(OFST-1,sp)
1979  0062 9093          	ldw	y,x
1980  0064 90ee02        	ldw	y,(2,y)
1981  0067 6c03          	inc	(3,x)
1982  0069 2602          	jrne	L602
1983  006b 6c02          	inc	(2,x)
1984  006d               L602:
1985  006d 93            	ldw	x,y
1986  006e 01            	rrwa	x,a
1987  006f a41f          	and	a,#31
1988  0071 5f            	clrw	x
1989  0072 02            	rlwa	x,a
1990  0073 72fb01        	addw	x,(OFST-1,sp)
1991  0076 e604          	ld	a,(4,x)
1992  0078 1e03          	ldw	x,(OFST+1,sp)
1993  007a f7            	ld	(x),a
1994                     ; 294 	return ERR_OK;
1996  007b 4f            	clr	a
1998  007c               L012:
2000  007c 5b04          	addw	sp,#4
2001  007e 81            	ret	
2053                     ; 302 ERR_TypeDef I2C_IRQ_RecvBytes( uint8_t * return_array ) {
2054                     .text:	section	.text,new
2055  0000               _I2C_IRQ_RecvBytes:
2057  0000 89            	pushw	x
2058  0001 89            	pushw	x
2059       00000002      OFST:	set	2
2062                     ; 303 	struct I2C_Buffer *ptr = &I2C_RxBuffer;
2064  0002 ae0000        	ldw	x,#L71_I2C_RxBuffer
2065  0005 1f01          	ldw	(OFST-1,sp),x
2067  0007 5f            	clrw	x
2068  0008 cf004a        	ldw	L3_errTimeout+2,x
2069  000b cf0048        	ldw	L3_errTimeout,x
2071  000e 201d          	jra	L7001
2072  0010               L3001:
2073                     ; 304 	ERR_TIMEOUT( I2C_LENGTH(ptr) == 0 ) {
2075  0010 ae0048        	ldw	x,#L3_errTimeout
2076  0013 cd0000        	call	c_ltor
2078  0016 ae0000        	ldw	x,#L66
2079  0019 cd0000        	call	c_lcmp
2081  001c 2507          	jrult	L3101
2082                     ; 305 		I2C_BufferInit();
2084  001e cd0000        	call	_I2C_BufferInit
2086                     ; 306 		return ERR_RXEMPTY;
2088  0021 a60a          	ld	a,#10
2090  0023 204e          	jra	L422
2091  0025               L3101:
2092                     ; 304 	ERR_TIMEOUT( I2C_LENGTH(ptr) == 0 ) {
2094  0025 ae0048        	ldw	x,#L3_errTimeout
2095  0028 a601          	ld	a,#1
2096  002a cd0000        	call	c_lgadc
2098  002d               L7001:
2101  002d 1e01          	ldw	x,(OFST-1,sp)
2102  002f 9093          	ldw	y,x
2103  0031 fe            	ldw	x,(x)
2104  0032 90e302        	cpw	x,(2,y)
2105  0035 241a          	jruge	L612
2106  0037 ae0020        	ldw	x,#32
2107  003a 90ee02        	ldw	y,(2,y)
2108  003d 90bf00        	ldw	c_x,y
2109  0040 1601          	ldw	y,(OFST-1,sp)
2110  0042 72b00000      	subw	x,c_x
2111  0046 90fe          	ldw	y,(y)
2112  0048 90bf00        	ldw	c_x,y
2113  004b 72bb0000      	addw	x,c_x
2114  004f 200d          	jra	L022
2115  0051               L612:
2116  0051 90ee02        	ldw	y,(2,y)
2117  0054 1e01          	ldw	x,(OFST-1,sp)
2118  0056 fe            	ldw	x,(x)
2119  0057 90bf00        	ldw	c_x,y
2120  005a 72b00000      	subw	x,c_x
2121  005e               L022:
2122  005e a30000        	cpw	x,#0
2123  0061 27ad          	jreq	L3001
2125  0063 1e03          	ldw	x,(OFST+1,sp)
2126  0065 2005          	jra	L7101
2127  0067               L5101:
2128                     ; 310 		return_array++;
2130  0067 1e03          	ldw	x,(OFST+1,sp)
2131  0069 5c            	incw	x
2132  006a 1f03          	ldw	(OFST+1,sp),x
2133  006c               L7101:
2134                     ; 309 	while ( I2C_IRQ_RecvByte(return_array) == ERR_OK ) {
2136  006c cd0000        	call	_I2C_IRQ_RecvByte
2138  006f 4d            	tnz	a
2139  0070 27f5          	jreq	L5101
2140                     ; 313 	return ERR_OK;
2142  0072 4f            	clr	a
2144  0073               L422:
2146  0073 5b04          	addw	sp,#4
2147  0075 81            	ret	
2209                     ; 322 ERR_TypeDef I2C_IRQ_RecvBytesWithLength( uint8_t * return_array, uint8_t * length ) {
2210                     .text:	section	.text,new
2211  0000               _I2C_IRQ_RecvBytesWithLength:
2213  0000 89            	pushw	x
2214  0001 89            	pushw	x
2215       00000002      OFST:	set	2
2218                     ; 323 	struct I2C_Buffer *ptr = &I2C_RxBuffer;
2220  0002 ae0000        	ldw	x,#L71_I2C_RxBuffer
2221  0005 1f01          	ldw	(OFST-1,sp),x
2222                     ; 324 	*length ^= *length;
2224  0007 1e07          	ldw	x,(OFST+5,sp)
2225  0009 7f            	clr	(x)
2227  000a 5f            	clrw	x
2228  000b cf004a        	ldw	L3_errTimeout+2,x
2229  000e cf0048        	ldw	L3_errTimeout,x
2231  0011 201a          	jra	L7501
2232  0013               L3501:
2233                     ; 326 	ERR_TIMEOUT( I2C_LENGTH(ptr) == 0 ) {
2235  0013 ae0048        	ldw	x,#L3_errTimeout
2236  0016 cd0000        	call	c_ltor
2238  0019 ae0000        	ldw	x,#L66
2239  001c cd0000        	call	c_lcmp
2241  001f 2504          	jrult	L3601
2242                     ; 327 		return ERR_RXEMPTY;
2244  0021 a60a          	ld	a,#10
2246  0023 2051          	jra	L632
2247  0025               L3601:
2248                     ; 326 	ERR_TIMEOUT( I2C_LENGTH(ptr) == 0 ) {
2250  0025 ae0048        	ldw	x,#L3_errTimeout
2251  0028 a601          	ld	a,#1
2252  002a cd0000        	call	c_lgadc
2254  002d               L7501:
2257  002d 1e01          	ldw	x,(OFST-1,sp)
2258  002f 9093          	ldw	y,x
2259  0031 fe            	ldw	x,(x)
2260  0032 90e302        	cpw	x,(2,y)
2261  0035 241a          	jruge	L032
2262  0037 ae0020        	ldw	x,#32
2263  003a 90ee02        	ldw	y,(2,y)
2264  003d 90bf00        	ldw	c_x,y
2265  0040 1601          	ldw	y,(OFST-1,sp)
2266  0042 72b00000      	subw	x,c_x
2267  0046 90fe          	ldw	y,(y)
2268  0048 90bf00        	ldw	c_x,y
2269  004b 72bb0000      	addw	x,c_x
2270  004f 200d          	jra	L232
2271  0051               L032:
2272  0051 90ee02        	ldw	y,(2,y)
2273  0054 1e01          	ldw	x,(OFST-1,sp)
2274  0056 fe            	ldw	x,(x)
2275  0057 90bf00        	ldw	c_x,y
2276  005a 72b00000      	subw	x,c_x
2277  005e               L232:
2278  005e a30000        	cpw	x,#0
2279  0061 27b0          	jreq	L3501
2281  0063 2008          	jra	L7601
2282  0065               L5601:
2283                     ; 331 		return_array++;
2285  0065 1e03          	ldw	x,(OFST+1,sp)
2286  0067 5c            	incw	x
2287  0068 1f03          	ldw	(OFST+1,sp),x
2288                     ; 332 		(*length)++;
2290  006a 1e07          	ldw	x,(OFST+5,sp)
2291  006c 7c            	inc	(x)
2292  006d               L7601:
2293                     ; 330 	while ( I2C_IRQ_RecvByte(return_array) == ERR_OK ) {
2295  006d 1e03          	ldw	x,(OFST+1,sp)
2296  006f cd0000        	call	_I2C_IRQ_RecvByte
2298  0072 4d            	tnz	a
2299  0073 27f0          	jreq	L5601
2300                     ; 335 	return ERR_OK;
2302  0075 4f            	clr	a
2304  0076               L632:
2306  0076 5b04          	addw	sp,#4
2307  0078 81            	ret	
2356                     ; 344 void I2C_InterruptHandler( void ) {
2357                     .text:	section	.text,new
2358  0000               _I2C_InterruptHandler:
2360  0000 89            	pushw	x
2361       00000002      OFST:	set	2
2364                     ; 348 	if ( I2C_GetITStatus( I2C, I2C_IT_TXE ) == SET ) {
2366  0001 ae1680        	ldw	x,#5760
2367  0004 cd00c1        	call	LC001
2368  0007 2662          	jrne	L3111
2369                     ; 349 		if ( I2C_GetFlagStatus( I2C, I2C_FLAG_TXE )) {
2371  0009 ae0180        	ldw	x,#384
2372  000c cd00cb        	call	LC002
2373  000f 274f          	jreq	L5111
2374                     ; 350 			I2C_ClearFlag( I2C, I2C_FLAG_TXE );
2376  0011 ae0180        	ldw	x,#384
2377  0014 89            	pushw	x
2378  0015 ae5210        	ldw	x,#21008
2379  0018 cd0000        	call	_I2C_ClearFlag
2381  001b 85            	popw	x
2382                     ; 351 			ptr = &I2C_TxBuffer;
2384                     ; 352 			if ( ptr->in != ptr->out ) {
2386  001c ce0024        	ldw	x,L51_I2C_TxBuffer
2387  001f c30026        	cpw	x,L51_I2C_TxBuffer+2
2388  0022 2723          	jreq	L7111
2389                     ; 353 				I2C_SendData( I2C, ptr->buffer[I2C_IDX_PTR(ptr->out)] );
2391  0024 ce0026        	ldw	x,L51_I2C_TxBuffer+2
2392  0027 725c0027      	inc	L51_I2C_TxBuffer+3
2393  002b 2604          	jrne	L252
2394  002d 725c0026      	inc	L51_I2C_TxBuffer+2
2395  0031               L252:
2396  0031 01            	rrwa	x,a
2397  0032 a41f          	and	a,#31
2398  0034 5f            	clrw	x
2399  0035 02            	rlwa	x,a
2400  0036 d60028        	ld	a,(L51_I2C_TxBuffer+4,x)
2401  0039 88            	push	a
2402  003a ae5210        	ldw	x,#21008
2403  003d cd0000        	call	_I2C_SendData
2405  0040 725f0000      	clr	L12_I2C_TxEmpty
2406  0044 84            	pop	a
2407                     ; 354 				I2C_TxEmpty ^= I2C_TxEmpty;
2410  0045 2019          	jra	L5111
2411  0047               L7111:
2412                     ; 356 				ptr->in ^= ptr->in;
2414  0047 5f            	clrw	x
2415  0048 cf0024        	ldw	L51_I2C_TxBuffer,x
2416                     ; 357 				ptr->out ^= ptr->out;
2418  004b cf0026        	ldw	L51_I2C_TxBuffer+2,x
2419                     ; 358         I2C_TxEmpty = 1;
2421  004e 35010000      	mov	L12_I2C_TxEmpty,#1
2422                     ; 361 				I2C_ITConfig(I2C, I2C_IT_TXE, DISABLE);
2424  0052 4b00          	push	#0
2425  0054 ae1680        	ldw	x,#5760
2426  0057 89            	pushw	x
2427  0058 ae5210        	ldw	x,#21008
2428  005b cd0000        	call	_I2C_ITConfig
2430  005e 5b03          	addw	sp,#3
2431  0060               L5111:
2432                     ; 365 		I2C_ClearITPendingBit(I2C, I2C_IT_TXE);
2434  0060 ae1680        	ldw	x,#5760
2435  0063 89            	pushw	x
2436  0064 ae5210        	ldw	x,#21008
2437  0067 cd0000        	call	_I2C_ClearITPendingBit
2439  006a 85            	popw	x
2440  006b               L3111:
2441                     ; 370 	if ( I2C_GetITStatus( I2C, I2C_IT_RXNE ) == SET ) {
2443  006b ae1640        	ldw	x,#5696
2444  006e ad51          	call	LC001
2445  0070 264d          	jrne	L3211
2446                     ; 371 		if ( I2C_GetFlagStatus( I2C, I2C_FLAG_RXNE )) {
2448  0072 ae0140        	ldw	x,#320
2449  0075 ad54          	call	LC002
2450  0077 273b          	jreq	L5211
2451                     ; 372 			I2C_ClearFlag( I2C, I2C_FLAG_RXNE );
2453  0079 ae0140        	ldw	x,#320
2454  007c 89            	pushw	x
2455  007d ae5210        	ldw	x,#21008
2456  0080 cd0000        	call	_I2C_ClearFlag
2458  0083 85            	popw	x
2459                     ; 373 			ptr = &I2C_RxBuffer;
2461                     ; 374 			if ((( ptr->in - ptr->out ) & ~(I2C_BUFFER_SIZE - 1)) == 0) {
2463  0084 ce0000        	ldw	x,L71_I2C_RxBuffer
2464  0087 72b00002      	subw	x,L71_I2C_RxBuffer+2
2465  008b 01            	rrwa	x,a
2466  008c a4e0          	and	a,#224
2467  008e 02            	rlwa	x,a
2468  008f 5d            	tnzw	x
2469  0090 261f          	jrne	L7211
2470                     ; 375         ptr->buffer[I2C_IDX_PTR(ptr->in)] = I2C_ReceiveData( I2C );
2472  0092 ce0000        	ldw	x,L71_I2C_RxBuffer
2473  0095 725c0001      	inc	L71_I2C_RxBuffer+1
2474  0099 2604          	jrne	L662
2475  009b 725c0000      	inc	L71_I2C_RxBuffer
2476  009f               L662:
2477  009f 01            	rrwa	x,a
2478  00a0 a41f          	and	a,#31
2479  00a2 5f            	clrw	x
2480  00a3 02            	rlwa	x,a
2481  00a4 89            	pushw	x
2482  00a5 ae5210        	ldw	x,#21008
2483  00a8 cd0000        	call	_I2C_ReceiveData
2485  00ab 85            	popw	x
2486  00ac d70004        	ld	(L71_I2C_RxBuffer+4,x),a
2488  00af 2003          	jra	L5211
2489  00b1               L7211:
2490                     ; 377 				I2C_BufferInit();
2492  00b1 cd0000        	call	_I2C_BufferInit
2494  00b4               L5211:
2495                     ; 381 		I2C_ClearITPendingBit( I2C, I2C_IT_RXNE );
2497  00b4 ae1640        	ldw	x,#5696
2498  00b7 89            	pushw	x
2499  00b8 ae5210        	ldw	x,#21008
2500  00bb cd0000        	call	_I2C_ClearITPendingBit
2502  00be 85            	popw	x
2503  00bf               L3211:
2504                     ; 385 }
2507  00bf 85            	popw	x
2508  00c0 81            	ret	
2509  00c1               LC001:
2510  00c1 89            	pushw	x
2511  00c2 ae5210        	ldw	x,#21008
2512  00c5 cd0000        	call	_I2C_GetITStatus
2514  00c8 4a            	dec	a
2515  00c9 85            	popw	x
2516  00ca 81            	ret	
2517  00cb               LC002:
2518  00cb 89            	pushw	x
2519  00cc ae5210        	ldw	x,#21008
2520  00cf cd0000        	call	_I2C_GetFlagStatus
2522  00d2 4d            	tnz	a
2523  00d3 85            	popw	x
2524  00d4 81            	ret	
2537                     	xdef	_I2C_BufferInit
2538                     	xdef	_I2C_InterruptHandler
2539                     	xdef	_I2C_IRQ_RecvBytesWithLength
2540                     	xdef	_I2C_IRQ_RecvBytes
2541                     	xdef	_I2C_IRQ_RecvByte
2542                     	xdef	_I2C_IRQ_SendLimitBytes
2543                     	xdef	_I2C_IRQ_SendBytes
2544                     	xdef	_I2C_IRQ_SendByte
2545                     	xdef	_I2C_RecvBytesWithLength
2546                     	xdef	_I2C_RecvBytes
2547                     	xdef	_I2C_RecvByte
2548                     	xdef	_I2C_SendLimitBytes
2549                     	xdef	_I2C_SendBytes
2550                     	xdef	_I2C_SendByte
2551                     	xdef	_I2C_ReceiveNotEmptyInterrupt
2552                     	xdef	_I2C_TransmitEmptyInterrupt
2553                     	xdef	_I2C_DeInitialize
2554                     	xdef	_I2C_Initialize
2555                     	switch	.bss
2556  0000               L71_I2C_RxBuffer:
2557  0000 000000000000  	ds.b	36
2558  0024               L51_I2C_TxBuffer:
2559  0024 000000000000  	ds.b	36
2560  0048               L3_errTimeout:
2561  0048 00000000      	ds.b	4
2562                     	xref	_I2C_ClearITPendingBit
2563                     	xref	_I2C_GetITStatus
2564                     	xref	_I2C_ClearFlag
2565                     	xref	_I2C_GetFlagStatus
2566                     	xref	_I2C_ITConfig
2567                     	xref	_I2C_ReceiveData
2568                     	xref	_I2C_SendData
2569                     	xref	_I2C_Cmd
2570                     	xref	_I2C_Init
2571                     	xref	_I2C_DeInit
2572                     	xref	_GPIO_ExternalPullUpConfig
2573                     	xref	_GPIO_Init
2574                     	xref	_CLK_PeripheralClockConfig
2575                     	xref.b	c_x
2595                     	xref	c_lgadc
2596                     	xref	c_lcmp
2597                     	xref	c_ltor
2598                     	end
