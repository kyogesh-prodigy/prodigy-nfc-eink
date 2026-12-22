   1                     ; C Compiler for STM8 (COSMIC Software)
   2                     ; Parser V4.13.3 - 22 May 2025
   3                     ; Generator (Limited) V4.6.6 - 07 Jan 2026
   4                     ; Optimizer V4.6.6 - 07 Jan 2026
  22                     	switch	.data
  23  0000               _stm_studio_lock:
  24  0000 00            	dc.b	0
  25  0001 00            	dc.b	0
  26  0002 00            	dc.b	0
  57                     ; 63 void enterLock (void) {
  59                     .text:	section	.text,new
  60  0000               _enterLock:
  64                     ; 64     stm_studio_lock.flag[TARGET_LOCK_ID] = 1;
  66  0000 35010000      	mov	_stm_studio_lock,#1
  67                     ; 65     stm_studio_lock.turn = HOST_LOCK_ID;
  69  0004 35010002      	mov	_stm_studio_lock+2,#1
  71  0008               L52:
  72                     ; 66     while (stm_studio_lock.flag[HOST_LOCK_ID] && (stm_studio_lock.turn == HOST_LOCK_ID)) {}
  74  0008 725d0001      	tnz	_stm_studio_lock+1
  75  000c 2706          	jreq	L13
  77  000e c60002        	ld	a,_stm_studio_lock+2
  78  0011 4a            	dec	a
  79  0012 27f4          	jreq	L52
  80  0014               L13:
  81                     ; 67 }
  84  0014 81            	ret	
 108                     ; 69 void exitLock (void) {
 109                     .text:	section	.text,new
 110  0000               _exitLock:
 114                     ; 70     stm_studio_lock.flag[TARGET_LOCK_ID] = 0;
 116  0000 725f0000      	clr	_stm_studio_lock
 117                     ; 71 }
 120  0004 81            	ret	
 171                     	xdef	_stm_studio_lock
 172                     	xdef	_exitLock
 173                     	xdef	_enterLock
 192                     	end
