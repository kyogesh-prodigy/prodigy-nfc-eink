   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  81                     ; 42 void EPD_InitDisplay(uint8_t EPD_type_index) {
  83                     .text:	section	.text,new
  84  0000               _EPD_InitDisplay:
  86  0000 88            	push	a
  87       00000000      OFST:	set	0
  90                     ; 44   EPD_Init();
  92  0001 cd0000        	call	_EPD_Init
  94                     ; 47   EPD_PowerOn( );
  96  0004 cd0000        	call	_EPD_PowerOn
  98                     ; 50   EPD_InitDriver( EPD_type_index );
 100  0007 7b01          	ld	a,(OFST+1,sp)
 101  0009 cd0000        	call	_EPD_InitDriver
 103                     ; 51 }
 106  000c 84            	pop	a
 107  000d 81            	ret	
 165                     ; 63 void EPD_display_from_pointer(uint8_t EPD_type_index,uint8_t *previous_image_ptr,
 165                     ; 64 	uint8_t *new_image_ptr) {
 166                     .text:	section	.text,new
 167  0000               _EPD_display_from_pointer:
 169  0000 88            	push	a
 170       00000000      OFST:	set	0
 173                     ; 66 	EPD_Init();
 175  0001 cd0000        	call	_EPD_Init
 177                     ; 69 	EPD_PowerOn( );
 179  0004 cd0000        	call	_EPD_PowerOn
 181                     ; 72 	if ( EPD_InitDriver( EPD_type_index ) == RES_OK ) {
 183  0007 7b01          	ld	a,(OFST+1,sp)
 184  0009 cd0000        	call	_EPD_InitDriver
 186  000c 4d            	tnz	a
 187  000d 260d          	jrne	L36
 188                     ; 74 		EPD_display_from_array_prt(EPD_type_index,previous_image_ptr,new_image_ptr);
 190  000f 1e06          	ldw	x,(OFST+6,sp)
 191  0011 89            	pushw	x
 192  0012 1e06          	ldw	x,(OFST+6,sp)
 193  0014 89            	pushw	x
 194  0015 7b05          	ld	a,(OFST+5,sp)
 195  0017 cd0000        	call	_EPD_display_from_array_prt
 197  001a 5b04          	addw	sp,#4
 198  001c               L36:
 199                     ; 78 	EPD_PowerOff ( EPD_type_index );
 201  001c 7b01          	ld	a,(OFST+1,sp)
 202  001e cd0000        	call	_EPD_PowerOff
 204                     ; 79 }
 207  0021 84            	pop	a
 208  0022 81            	ret	
 235                     ; 86 void EPD_InitPower(void) 
 235                     ; 87 {
 236                     .text:	section	.text,new
 237  0000               _EPD_InitPower:
 241                     ; 89 	EPD_Init();
 243  0000 cd0000        	call	_EPD_Init
 245                     ; 91 	EPD_PowerOn( );
 247  0003 cd0000        	call	_EPD_PowerOn
 249                     ; 94 	EPD_InitDriver( USE_EPD_Type );
 251  0006 a602          	ld	a,#2
 252  0008 cd0000        	call	_EPD_InitDriver
 254                     ; 97 	EPD_PowerOff ( USE_EPD_Type );
 256  000b a602          	ld	a,#2
 258                     ; 98 }
 261  000d cc0000        	jp	_EPD_PowerOff
 274                     	xdef	_EPD_display_from_pointer
 275                     	xdef	_EPD_InitPower
 276                     	xdef	_EPD_InitDisplay
 277                     	xref	_EPD_PowerOff
 278                     	xref	_EPD_display_from_array_prt
 279                     	xref	_EPD_InitDriver
 280                     	xref	_EPD_PowerOn
 281                     	xref	_EPD_Init
 300                     	end
