	.cpu arm7tdmi
	.arch armv4t
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 2
	.eabi_attribute 34, 0
	.eabi_attribute 18, 4
	.file	"main.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	initGame0, %function
initGame0:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L4
	ldr	r4, .L4+4
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L4+8
	mov	lr, pc
	bx	r4
	mov	r3, #256
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L4+12
	mov	lr, pc
	bx	r4
	mov	r3, #2752
	mov	r0, #3
	ldr	r2, .L4+16
	ldr	r1, .L4+20
	mov	lr, pc
	bx	r4
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L4+24
	ldr	r1, .L4+28
	mov	lr, pc
	bx	r4
	mov	r3, #256
	mov	r0, #3
	ldr	r1, .L4+32
	ldr	r2, .L4+36
	mov	lr, pc
	bx	r4
	mov	r3, #16
	mov	r0, #3
	ldr	r2, .L4+40
	ldr	r1, .L4+32
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L4+44
	ldr	r1, .L4+48
	mov	lr, pc
	bx	r4
	mov	r3, #67108864
	mov	r2, #0
	mov	ip, #4352
	ldr	r0, .L4+52
	strh	r2, [r3, #16]	@ movhi
	ldr	r1, .L4+56
	strh	r2, [r3, #18]	@ movhi
	strh	ip, [r3]	@ movhi
	strh	r0, [r3, #8]	@ movhi
	mov	lr, pc
	bx	r1
	pop	{r4, lr}
	bx	lr
.L5:
	.align	2
.L4:
	.word	hideSprites
	.word	DMANow
	.word	.LANCHOR0
	.word	level0Pal
	.word	100696064
	.word	level0Tiles
	.word	100728832
	.word	spriteSheetTiles
	.word	spriteSheetPal
	.word	83886592
	.word	83886624
	.word	100708352
	.word	level0Map
	.word	5640
	.word	resetGus0
	.size	initGame0, .-initGame0
	.align	2
	.syntax unified
	.arm
	.type	initGame, %function
initGame:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, #256
	ldr	r4, .L8
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L8+4
	mov	lr, pc
	bx	r4
	mov	r2, #100663296
	mov	r0, #3
	ldr	r3, .L8+8
	ldr	r1, .L8+12
	mov	lr, pc
	bx	r4
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L8+16
	ldr	r1, .L8+20
	mov	lr, pc
	bx	r4
	mov	r3, #256
	mov	r0, #3
	ldr	r1, .L8+24
	ldr	r2, .L8+28
	mov	lr, pc
	bx	r4
	mov	r3, #16
	mov	r0, #3
	ldr	r2, .L8+32
	ldr	r1, .L8+24
	mov	lr, pc
	bx	r4
	mov	r3, #2048
	mov	r0, #3
	ldr	r2, .L8+36
	ldr	r1, .L8+40
	mov	lr, pc
	bx	r4
	mov	r3, #67108864
	mov	r0, #4352
	mov	r1, #37376
	strh	r0, [r3]	@ movhi
	ldr	r2, .L8+44
	strh	r1, [r3, #8]	@ movhi
	mov	lr, pc
	bx	r2
	pop	{r4, lr}
	bx	lr
.L9:
	.align	2
.L8:
	.word	DMANow
	.word	level1Pal
	.word	17760
	.word	level1Tiles
	.word	100728832
	.word	spriteSheetTiles
	.word	spriteSheetPal
	.word	83886592
	.word	83886624
	.word	100700160
	.word	level1Map
	.word	resetGus
	.size	initGame, .-initGame
	.align	2
	.syntax unified
	.arm
	.type	initGame2, %function
initGame2:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	mov	r3, #256
	ldr	r4, .L12
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L12+4
	mov	lr, pc
	bx	r4
	mov	r3, #5504
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L12+8
	mov	lr, pc
	bx	r4
	mov	r3, #16384
	mov	r0, #3
	ldr	r2, .L12+12
	ldr	r1, .L12+16
	mov	lr, pc
	bx	r4
	mov	r3, #256
	mov	r0, #3
	ldr	r1, .L12+20
	ldr	r2, .L12+24
	mov	lr, pc
	bx	r4
	mov	r3, #16
	mov	r0, #3
	ldr	r2, .L12+28
	ldr	r1, .L12+20
	mov	lr, pc
	bx	r4
	mov	r3, #256
	mov	r0, #3
	ldr	r2, .L12+32
	ldr	r1, .L12+36
	mov	lr, pc
	bx	r4
	mov	r3, #16
	mov	r0, #3
	ldr	r2, .L12+40
	ldr	r1, .L12+44
	mov	lr, pc
	bx	r4
	mov	r3, #2048
	mov	r0, #3
	ldr	r2, .L12+48
	ldr	r1, .L12+52
	mov	lr, pc
	bx	r4
	mov	r3, #67108864
	mov	r0, #4352
	mov	r1, #37376
	strh	r0, [r3]	@ movhi
	ldr	r2, .L12+56
	strh	r1, [r3, #8]	@ movhi
	mov	lr, pc
	bx	r2
	ldr	r3, .L12+60
	mov	lr, pc
	bx	r3
	pop	{r4, lr}
	bx	lr
.L13:
	.align	2
.L12:
	.word	DMANow
	.word	level2Pal
	.word	level2Tiles
	.word	100728832
	.word	spriteSheetTiles
	.word	spriteSheetPal
	.word	83886592
	.word	83886624
	.word	100674304
	.word	windTiles
	.word	83886560
	.word	windPal
	.word	100700160
	.word	level2Map
	.word	resetGus2
	.word	initWinds
	.size	initGame2, .-initGame2
	.align	2
	.global	interruptHandler
	.syntax unified
	.arm
	.type	interruptHandler, %function
interruptHandler:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, #0
	ldr	r3, .L24
	ldrh	r1, [r3, #2]
	tst	r1, #1
	push	{r4, lr}
	strh	r2, [r3, #8]	@ movhi
	beq	.L16
	ldr	r3, .L24+4
	ldr	r2, [r3, #8]
	cmp	r2, #0
	beq	.L16
	add	r1, r3, #16
	ldm	r1, {r1, r2}
	add	r2, r2, #1
	cmp	r2, r1
	str	r2, [r3, #20]
	blt	.L16
	ldr	r2, [r3, #12]
	cmp	r2, #0
	bne	.L23
	mov	r1, #67108864
	ldr	r0, .L24+8
	str	r2, [r3, #8]
	strh	r2, [r0, #2]	@ movhi
	str	r2, [r1, #196]
.L16:
	mov	r1, #1
	ldr	r3, .L24
	ldrh	r2, [r3, #2]
	strh	r1, [r3, #8]	@ movhi
	strh	r2, [r3, #2]	@ movhi
	pop	{r4, lr}
	bx	lr
.L23:
	ldm	r3, {r0, r1}
	ldr	r3, .L24+12
	mov	lr, pc
	bx	r3
	b	.L16
.L25:
	.align	2
.L24:
	.word	67109376
	.word	soundA
	.word	67109120
	.word	playSoundA
	.size	interruptHandler, .-interruptHandler
	.align	2
	.syntax unified
	.arm
	.type	initSplash, %function
initSplash:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	ldr	r3, .L28
	mov	lr, pc
	bx	r3
	ldr	r4, .L28+4
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	ldr	r1, .L28+8
	mov	lr, pc
	bx	r4
	mov	r5, #7296
	mov	ip, #67108864
	mov	lr, #0
	mov	r3, #256
	mov	r2, #83886080
	strh	r3, [ip]	@ movhi
	mov	r0, #3
	strh	r5, [ip, #8]	@ movhi
	ldr	r1, .L28+12
	strh	lr, [ip, #16]	@ movhi
	strh	lr, [ip, #18]	@ movhi
	mov	lr, pc
	bx	r4
	mov	r3, #12032
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L28+16
	mov	lr, pc
	bx	r4
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L28+20
	ldr	r1, .L28+24
	mov	lr, pc
	bx	r4
	pop	{r4, r5, r6, lr}
	bx	lr
.L29:
	.align	2
.L28:
	.word	hideSprites
	.word	DMANow
	.word	.LANCHOR0
	.word	splashPal
	.word	splashTiles
	.word	100720640
	.word	splashMap
	.size	initSplash, .-initSplash
	.align	2
	.global	getCollision
	.syntax unified
	.arm
	.type	getCollision, %function
getCollision:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L37
	ldr	r3, [r3]
	cmp	r3, #0
	bne	.L31
	orr	r3, r0, r1
	cmp	r3, #255
	bls	.L36
.L35:
	mov	r0, #1
	bx	lr
.L31:
	cmp	r0, #255
	cmpls	r1, #512
	bcs	.L35
	cmp	r3, #1
	asr	r2, r0, #2
	ldreq	r3, .L37+4
	ldrne	r3, .L37+8
	add	r2, r2, r1, lsl #6
	lsl	r2, r2, #1
	ldrh	r3, [r3, r2]
	and	r0, r0, #3
	lsl	r0, r0, #2
	asr	r0, r3, r0
	and	r0, r0, #15
	bx	lr
.L36:
	lsl	r1, r1, #6
	add	r1, r1, r0, asr #2
	ldr	r3, .L37+12
	lsl	r1, r1, #1
	ldrh	r3, [r3, r1]
	and	r0, r0, #3
	lsl	r0, r0, #2
	asr	r0, r3, r0
	and	r0, r0, #15
	bx	lr
.L38:
	.align	2
.L37:
	.word	.LANCHOR1
	.word	level1MapBitmap
	.word	level2MapBitmap
	.word	level0MapBitmap
	.size	getCollision, .-getCollision
	.align	2
	.global	collisionAtScreen
	.syntax unified
	.arm
	.type	collisionAtScreen, %function
collisionAtScreen:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L44
	ldr	r2, [r3]
	cmp	r2, #0
	ldrne	r3, [r3, #4]
	addne	r0, r0, #8
	addne	r1, r1, r3
	b	getCollision
.L45:
	.align	2
.L44:
	.word	.LANCHOR1
	.size	collisionAtScreen, .-collisionAtScreen
	.align	2
	.global	setupInterrupts
	.syntax unified
	.arm
	.type	setupInterrupts, %function
setupInterrupts:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #1
	mov	r1, #67108864
	ldr	r2, .L47
	ldrh	r3, [r2]
	orr	r3, r3, r0
	strh	r3, [r2]	@ movhi
	ldr	ip, .L47+4
	ldr	r3, .L47+8
	str	r3, [ip, #4092]
	ldrh	r3, [r1, #4]
	orr	r3, r3, #8
	strh	r0, [r2, #8]	@ movhi
	strh	r3, [r1, #4]	@ movhi
	bx	lr
.L48:
	.align	2
.L47:
	.word	67109376
	.word	50360320
	.word	interruptHandler
	.size	setupInterrupts, .-setupInterrupts
	.section	.text.startup,"ax",%progbits
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 264
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r3, #67108864
	mov	lr, #0
	mov	ip, #128
	mvn	r0, #170
	mov	r5, #9
	ldr	r1, .L184
	sub	sp, sp, #276
	strb	lr, [sp, #55]
	ldr	r2, .L184+4
	strh	ip, [r3, #132]	@ movhi
	strh	r0, [r3, #128]	@ movhi
	strh	r1, [r3, #130]	@ movhi
	mov	lr, pc
	bx	r2
	ldr	r9, .L184+8
	ldr	r3, .L184+12
	mov	lr, pc
	bx	r3
	ldr	r10, .L184+16
	ldr	r7, .L184+20
	ldr	r8, .L184+24
	ldr	fp, .L184+28
	add	r6, r9, #1024
.L108:
	ldr	r3, .L184+32
	ldrb	r4, [sp, #55]	@ zero_extendqisi2
	ldrh	r2, [r3, #48]
	ldrh	r3, [r6, #2]
	cmp	r4, r5
	strh	r2, [r6, #2]	@ movhi
	strh	r3, [r6]	@ movhi
	beq	.L109
	cmp	r5, #8
	beq	.L51
	ldr	r3, .L184+36
	cmp	r4, #9
	bhi	.L110
	add	r3, r3, r4
	ldrh	r3, [r3, r4]
	add	pc, pc, r3, lsl #2
.Lrtx54:
	nop
	.section	.rodata
	.align	1
.L54:
	.2byte	(.L174-.Lrtx54-4)/4
	.2byte	(.L62-.Lrtx54-4)/4
	.2byte	(.L61-.Lrtx54-4)/4
	.2byte	(.L60-.Lrtx54-4)/4
	.2byte	(.L59-.Lrtx54-4)/4
	.2byte	(.L58-.Lrtx54-4)/4
	.2byte	(.L57-.Lrtx54-4)/4
	.2byte	(.L56-.Lrtx54-4)/4
	.2byte	(.L55-.Lrtx54-4)/4
	.2byte	(.L53-.Lrtx54-4)/4
	.section	.text.startup
	.p2align 2
.L174:
	mov	r5, r4
	ldr	r3, .L184+40
	mov	lr, pc
	bx	r3
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
.L50:
	cmp	r3, #9
	bhi	.L52
	add	r3, r3, r3
	ldrh	r3, [r8, r3]
	add	pc, pc, r3, lsl #2
.Lrtx72:
	nop
	.section	.rodata
	.align	1
.L72:
	.2byte	(.L81-.Lrtx72-4)/4
	.2byte	(.L80-.Lrtx72-4)/4
	.2byte	(.L79-.Lrtx72-4)/4
	.2byte	(.L78-.Lrtx72-4)/4
	.2byte	(.L77-.Lrtx72-4)/4
	.2byte	(.L76-.Lrtx72-4)/4
	.2byte	(.L75-.Lrtx72-4)/4
	.2byte	(.L74-.Lrtx72-4)/4
	.2byte	(.L73-.Lrtx72-4)/4
	.2byte	(.L71-.Lrtx72-4)/4
	.section	.text.startup
	.p2align 2
.L71:
	ldr	r3, [r9, #1028]
	add	r2, r3, #508
	add	r2, r2, #3
	subs	r3, r3, #1
	movmi	r3, r2
	mov	r1, #67108864
	ldr	r2, [r9, #1036]
	str	r3, [r9, #1028]
	add	r2, r2, #1
	lsl	r3, r3, #16
	cmp	r2, #5
	lsr	r3, r3, #16
	str	r2, [r9, #1036]
	ldr	r2, [r9, #1032]
	strh	r3, [r1, #22]	@ movhi
	ble	.L176
	mov	r3, #0
	ldr	r1, [r7, #8]
	add	r2, r2, r1
	cmp	r2, #19
	str	r3, [r9, #1036]
	ble	.L106
	mov	r3, #20
	mvn	r2, #0
	str	r3, [r9, #1032]
	str	r2, [r7, #8]
.L105:
	mov	r2, #67108864
	strh	r3, [r2, #24]	@ movhi
	mov	r3, #48
	strh	r3, [r2, #26]	@ movhi
	ldrh	r3, [r6]
	tst	r3, #1
	beq	.L52
	ldrh	r3, [r6, #2]
	tst	r3, #1
	bne	.L52
.L88:
	mov	r3, #0
	strb	r3, [sp, #55]
.L52:
	mov	lr, pc
	bx	fp
	b	.L108
.L73:
	ldrh	r3, [r6]
	tst	r3, #8
	beq	.L87
	ldrh	r2, [r6, #2]
	tst	r2, #8
	bne	.L87
	ldr	r3, [r7]
	cmp	r3, #2
	beq	.L100
	cmp	r3, #0
	bne	.L102
.L101:
	mov	r3, #3
	strb	r3, [sp, #55]
	b	.L52
.L74:
	ldr	r3, .L184+44
	mov	lr, pc
	bx	r3
	ldr	r3, .L184+48
	mov	lr, pc
	bx	r3
	ldr	r3, .L184+52
	mov	lr, pc
	bx	r3
	add	r0, sp, #55
	ldr	r3, .L184+56
	mov	lr, pc
	bx	r3
	mov	r3, #67108864
	mov	r2, #8
	strh	r2, [r3, #16]	@ movhi
	ldrh	r2, [r7, #4]
	strh	r2, [r3, #18]	@ movhi
	ldr	r3, .L184+60
	mov	lr, pc
	bx	r3
	ldr	r3, .L184+64
	mov	lr, pc
	bx	r3
	ldr	r3, .L184+68
	mov	lr, pc
	bx	r3
	ldr	r2, [r7, #4]
	add	r3, r2, #89
	cmp	r3, #174
	movhi	r3, #512
	strhhi	r3, [r9, #128]	@ movhi
	bls	.L180
.L96:
	ldr	r3, [r9, #1060]
	cmp	r3, #0
	ble	.L97
	mov	r2, #67108864
	ldr	r1, .L184+72
	smull	r0, r1, r3, r1
	asr	r3, r3, #31
	rsb	r3, r3, r1, asr #3
	ldr	r1, .L184+76
	and	r1, r1, r3, lsl #12
	lsl	r3, r3, #8
	and	r3, r3, #3840
	orr	r3, r3, r1
	str	r3, [r2, #76]
.L98:
	ldr	r3, .L184+80
	ldr	r4, [r9, #1040]
	mov	lr, pc
	bx	r3
	ldr	r3, .L184+84
	str	r0, [sp, #12]
	mov	lr, pc
	bx	r3
	mov	r3, r0
	mov	r0, #0
	ldr	ip, [r9, #1060]
	cmp	ip, r0
	movle	ip, #0
	movgt	ip, #1
	mov	r1, r4
	ldr	r2, [sp, #12]
	str	ip, [sp, #4]
.L178:
	ldr	ip, [r9, #1280]
	sub	lr, ip, r0
	rsbs	ip, lr, #0
	adc	ip, ip, lr
	str	ip, [sp]
	ldr	ip, .L184+88
	mov	lr, pc
	bx	ip
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	mov	r1, r9
	mov	lr, pc
	bx	r10
	ldrh	r3, [r6]
	tst	r3, #2
	beq	.L52
	ldrh	r3, [r6, #2]
	tst	r3, #2
	moveq	r3, #8
	strbeq	r3, [sp, #55]
	b	.L52
.L76:
	ldr	r3, .L184+92
	mov	lr, pc
	bx	r3
	add	r0, sp, #55
	ldr	r3, .L184+56
	mov	lr, pc
	bx	r3
	mov	r4, #67108864
	mov	r3, #8
	strh	r3, [r4, #16]	@ movhi
	ldrh	r3, [r7, #4]
	strh	r3, [r4, #18]	@ movhi
	ldr	r3, .L184+60
	mov	lr, pc
	bx	r3
	ldr	r3, .L184+96
	mov	lr, pc
	bx	r3
	ldr	r3, [r9, #1060]
	cmp	r3, #0
	movle	r3, #0
	ldrgt	r2, .L184+72
	smullgt	r1, r2, r3, r2
	asrgt	r3, r3, #31
	rsbgt	r3, r3, r2, asr #3
	ldrgt	r2, .L184+76
	andgt	r2, r2, r3, lsl #12
	lslgt	r3, r3, #8
	andgt	r3, r3, #3840
	orrgt	r3, r3, r2
	str	r3, [r4, #76]
	b	.L98
.L77:
	ldrh	r3, [r6]
	tst	r3, #8
	beq	.L87
	ldrh	r2, [r6, #2]
	tst	r2, #8
	bne	.L87
.L102:
	mov	r3, #5
	strb	r3, [sp, #55]
	b	.L52
.L75:
	ldrh	r3, [r6]
	tst	r3, #8
	beq	.L87
	ldrh	r2, [r6, #2]
	tst	r2, #8
	bne	.L87
.L100:
	mov	r3, #7
	strb	r3, [sp, #55]
	b	.L52
.L78:
	mov	r4, #0
	mov	r3, #67108864
	add	r0, sp, #55
	strh	r4, [r3, #16]	@ movhi
	strh	r4, [r3, #18]	@ movhi
	ldr	r3, .L184+100
	mov	lr, pc
	bx	r3
	ldr	r3, .L184+60
	mov	lr, pc
	bx	r3
	ldr	r1, [r9, #1040]
	ldr	r2, [r9, #1044]
	ldr	r3, .L184+84
	str	r1, [sp, #16]
	str	r2, [sp, #12]
	mov	lr, pc
	bx	r3
	ldr	r2, [sp, #12]
	mov	r3, r0
	ldr	r1, [sp, #16]
	mov	r0, r4
	str	r4, [sp, #4]
	b	.L178
.L79:
	ldrh	r3, [r6]
	tst	r3, #8
	beq	.L87
	ldrh	r2, [r6, #2]
	tst	r2, #8
	beq	.L101
.L87:
	tst	r3, #4
	beq	.L52
	ldrh	r3, [r6, #2]
	tst	r3, #4
	beq	.L88
	b	.L52
.L80:
	ldrh	r3, [r6]
	tst	r3, #2
	beq	.L85
	ldrh	r2, [r6, #2]
	tst	r2, #2
	beq	.L88
.L85:
	tst	r3, #8
	beq	.L52
	ldrh	r3, [r6, #2]
	tst	r3, #8
	bne	.L52
.L86:
	mov	r3, #2
	strb	r3, [sp, #55]
	b	.L52
.L81:
	ldrh	r3, [r6]
	tst	r3, #8
	beq	.L82
	ldrh	r2, [r6, #2]
	tst	r2, #8
	beq	.L86
.L82:
	tst	r3, #1
	beq	.L52
	ldrh	r3, [r6, #2]
	tst	r3, #1
	moveq	r3, #1
	strbeq	r3, [sp, #55]
	b	.L52
.L53:
	ldr	r3, .L184+60
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	mov	r1, r9
	mov	lr, pc
	bx	r10
	mov	r3, #992
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L184+104
	mov	lr, pc
	bx	r10
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L184+108
	ldr	r1, .L184+112
	mov	lr, pc
	bx	r10
	mov	r3, #16
	mov	r2, #83886080
	mov	r0, #3
	ldr	r1, .L184+116
	mov	lr, pc
	bx	r10
	mov	r5, #0
	mov	r2, #83886080
	mov	r3, #67108864
	strh	r5, [r2]	@ movhi
	mov	r2, #7936
	mov	r0, #3
	strh	r2, [r3, #8]	@ movhi
	ldr	r1, .L184+120
	strh	r5, [r3, #16]	@ movhi
	ldr	r2, .L184+124
	strh	r5, [r3, #18]	@ movhi
	mov	r3, #3552
	mov	lr, pc
	bx	r10
	mov	r3, #2048
	mov	r0, #3
	ldr	r2, .L184+128
	ldr	r1, .L184+132
	mov	lr, pc
	bx	r10
	mov	r0, #3
	ldr	r2, .L184+136
	ldr	r1, .L184+140
	mov	r3, #16
	mov	lr, pc
	bx	r10
	mov	r2, r5
	ldr	r1, .L184+128
	ldr	r0, .L184+144
.L64:
	lsl	ip, r2, #1
	ldrh	r3, [r1, ip]
	add	r2, r2, #1
	and	r3, r3, r0
	orr	r3, r3, #4096
	cmp	r2, #2048
	strh	r3, [r1, ip]	@ movhi
	bne	.L64
	mov	r3, #67108864
	mov	r5, #0
	ldr	r2, .L184+148
	mov	r0, #3
	strh	r2, [r3, #10]	@ movhi
	ldr	r1, .L184+152
	strh	r5, [r3, #20]	@ movhi
	ldr	r2, .L184+156
	strh	r5, [r3, #22]	@ movhi
	mov	r3, #1520
	mov	lr, pc
	bx	r10
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L184+160
	ldr	r1, .L184+164
	mov	lr, pc
	bx	r10
	mov	r3, #16
	mov	r0, #3
	ldr	r2, .L184+168
	ldr	r1, .L184+172
	mov	lr, pc
	bx	r10
	mov	r3, #83886080
	mov	r2, r5
	strh	r5, [r3, #64]	@ movhi
	ldr	r0, .L184+160
	ldr	ip, .L184+144
.L65:
	lsl	r1, r2, #1
	ldrh	r3, [r0, r1]
	add	r2, r2, #1
	and	r3, r3, ip
	orr	r3, r3, #8192
	cmp	r2, #1024
	strh	r3, [r0, r1]	@ movhi
	bne	.L65
	mov	r3, #0
	mov	r2, #67108864
	mov	r0, #48
	mov	ip, #1792
	mov	r1, #1
	ldr	lr, .L184+176
	strh	lr, [r2, #12]	@ movhi
	strh	r3, [r2, #24]	@ movhi
	strh	r0, [r2, #26]	@ movhi
	strh	ip, [r2]	@ movhi
	mov	r5, r4
	str	r3, [r9, #1028]
	str	r3, [r9, #1032]
	str	r3, [r9, #1036]
	str	r0, [r7, #12]
	str	r1, [r7, #8]
	str	r1, [r7, #16]
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L50
.L55:
	ldr	r3, .L184+60
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	mov	r1, r9
	mov	lr, pc
	bx	r10
	mov	r5, #7296
	mov	ip, #67108864
	mov	lr, #0
	mov	r3, #256
	mov	r2, #83886080
	strh	r3, [ip]	@ movhi
	mov	r0, #3
	strh	r5, [ip, #8]	@ movhi
	ldr	r1, .L184+180
	strh	lr, [ip, #16]	@ movhi
	strh	lr, [ip, #18]	@ movhi
	mov	lr, pc
	bx	r10
	mov	r3, #6528
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L184+184
	mov	lr, pc
	bx	r10
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L184+128
	ldr	r1, .L184+188
	mov	lr, pc
	bx	r10
	mov	r5, r4
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L50
.L59:
	ldr	r3, .L184+60
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	mov	r1, r9
	mov	lr, pc
	bx	r10
	mov	r5, #7296
	mov	ip, #67108864
	mov	lr, #0
	mov	r3, #256
	mov	r2, #83886080
	strh	r3, [ip]	@ movhi
	mov	r0, #3
	strh	r5, [ip, #8]	@ movhi
	ldr	r1, .L184+192
	strh	lr, [ip, #16]	@ movhi
	strh	lr, [ip, #18]	@ movhi
	mov	lr, pc
	bx	r10
	mov	r3, #5760
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L184+196
	mov	lr, pc
	bx	r10
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L184+128
	ldr	r1, .L184+200
	mov	lr, pc
	bx	r10
	mov	r5, r4
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L50
.L60:
	ldr	r3, .L184+204
	mov	lr, pc
	bx	r3
	mov	r5, r4
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L50
.L61:
	ldr	r3, .L184+60
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	mov	r1, r9
	mov	lr, pc
	bx	r10
	mov	r5, #7296
	mov	ip, #67108864
	mov	lr, #0
	mov	r3, #256
	mov	r2, #83886080
	strh	r3, [ip]	@ movhi
	mov	r0, #3
	strh	r5, [ip, #8]	@ movhi
	ldr	r1, .L184+208
	strh	lr, [ip, #16]	@ movhi
	strh	lr, [ip, #18]	@ movhi
	mov	lr, pc
	bx	r10
	mov	r3, #4928
	mov	r2, #100663296
	mov	r0, #3
	ldr	r1, .L184+212
	mov	lr, pc
	bx	r10
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L184+128
	ldr	r1, .L184+216
	mov	lr, pc
	bx	r10
	mov	r5, r4
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L50
.L62:
	ldr	r3, .L184+60
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	mov	r1, r9
	mov	lr, pc
	bx	r10
	mov	r5, #7296
	mov	ip, #67108864
	mov	lr, #0
	mov	r3, #256
	mov	r2, #83886080
	strh	r3, [ip]	@ movhi
	mov	r0, #3
	strh	r5, [ip, #8]	@ movhi
	ldr	r1, .L184+220
	strh	lr, [ip, #16]	@ movhi
	strh	lr, [ip, #18]	@ movhi
	mov	lr, pc
	bx	r10
	mov	r2, #100663296
	mov	r0, #3
	ldr	r3, .L184+224
	ldr	r1, .L184+228
	mov	lr, pc
	bx	r10
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L184+128
	ldr	r1, .L184+232
	mov	lr, pc
	bx	r10
	mov	r5, r4
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L50
.L57:
	ldr	r3, .L184+60
	mov	lr, pc
	bx	r3
	mov	r3, #512
	mov	r2, #117440512
	mov	r0, #3
	mov	r1, r9
	mov	lr, pc
	bx	r10
	mov	r5, #7296
	mov	ip, #67108864
	mov	lr, #0
	mov	r3, #256
	mov	r2, #83886080
	strh	r3, [ip]	@ movhi
	mov	r0, #3
	strh	r5, [ip, #8]	@ movhi
	ldr	r1, .L184+236
	strh	lr, [ip, #16]	@ movhi
	strh	lr, [ip, #18]	@ movhi
	mov	lr, pc
	bx	r10
	mov	r2, #100663296
	mov	r0, #3
	ldr	r3, .L184+240
	ldr	r1, .L184+244
	mov	lr, pc
	bx	r10
	mov	r3, #1024
	mov	r0, #3
	ldr	r2, .L184+128
	ldr	r1, .L184+248
	mov	lr, pc
	bx	r10
	mov	r5, r4
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L50
.L58:
	ldr	r3, .L184+252
	mov	lr, pc
	bx	r3
	mov	r5, r4
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L50
.L56:
	ldr	r3, .L184+256
	mov	lr, pc
	bx	r3
	mov	r5, r4
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L50
.L109:
	mov	r3, r5
	b	.L50
.L51:
	cmp	r4, #0
	beq	.L174
	ldr	r3, [r9, #1044]
	str	r3, [sp, #32]
	ldr	r3, [r9, #1048]
	str	r3, [sp, #12]
	ldr	r3, [r9, #1052]
	str	r3, [sp, #36]
	ldr	r3, [r9, #1056]
	str	r3, [sp, #40]
	ldr	r3, [r7, #4]
	str	r3, [sp, #16]
	ldr	r3, [r9, #1060]
	str	r3, [sp, #20]
	ldr	r3, .L184+260
	ldr	r3, [r3]
	str	r3, [sp, #24]
	ldr	r3, .L184+264
	ldr	r3, [r3]
	mov	r2, #96
	ldr	r1, .L184+268
	str	r3, [sp, #28]
	add	r0, sp, #56
	ldr	r3, .L184+272
	ldr	r5, [r9, #1040]
	mov	lr, pc
	bx	r3
	mov	r2, #120
	ldr	r1, .L184+276
	ldr	r3, .L184+272
	add	r0, sp, #152
	mov	lr, pc
	bx	r3
	cmp	r4, #3
	beq	.L181
	cmp	r4, #5
	beq	.L182
	cmp	r4, #7
	movne	r3, r4
	beq	.L183
.L68:
	str	r3, [sp, #44]
	ldr	r3, [sp, #32]
	str	r3, [r9, #1044]
	ldr	r3, [sp, #12]
	str	r3, [r9, #1048]
	ldr	r3, [sp, #36]
	str	r3, [r9, #1052]
	ldr	r3, [sp, #40]
	str	r3, [r9, #1056]
	ldr	r3, [sp, #16]
	str	r3, [r7, #4]
	ldr	r3, [sp, #20]
	ldr	r2, [sp, #24]
	str	r3, [r9, #1060]
	ldr	r3, .L184+260
	str	r2, [r3]
	ldr	r3, .L184+264
	ldr	r2, [sp, #28]
	str	r5, [r9, #1040]
	str	r2, [r3]
	ldr	r5, .L184+272
	mov	r2, #96
	add	r1, sp, #56
	ldr	r0, .L184+268
	mov	lr, pc
	bx	r5
	mov	r2, #120
	ldr	r0, .L184+276
	add	r1, sp, #152
	mov	lr, pc
	bx	r5
	mov	r5, r4
	ldr	r3, [sp, #44]
	b	.L50
.L106:
	cmp	r2, #0
	ble	.L107
	str	r2, [r9, #1032]
.L176:
	lsl	r3, r2, #16
	lsr	r3, r3, #16
	b	.L105
.L97:
	mov	r3, #67108864
	mov	r2, #0
	str	r2, [r3, #76]
	b	.L98
.L180:
	mov	r1, #190
	mov	r0, #16
	ldr	r3, .L184+280
	rsb	r2, r2, #70
	mov	lr, pc
	bx	r3
	b	.L96
.L181:
	ldr	r3, .L184+204
	mov	lr, pc
	bx	r3
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L68
.L182:
	ldr	r3, .L184+252
	mov	lr, pc
	bx	r3
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L68
.L183:
	ldr	r3, .L184+256
	mov	lr, pc
	bx	r3
	ldrb	r3, [sp, #55]	@ zero_extendqisi2
	b	.L68
.L107:
	mov	r2, #1
	str	r3, [r9, #1032]
	str	r2, [r7, #8]
	b	.L105
.L110:
	mov	r5, r4
	b	.L52
.L185:
	.align	2
.L184:
	.word	-1266
	.word	setupInterrupts
	.word	.LANCHOR0
	.word	initMusic
	.word	DMANow
	.word	.LANCHOR1
	.word	.L72
	.word	waitForVBlank
	.word	67109120
	.word	.L54
	.word	initSplash
	.word	updateClouds
	.word	updateWindTiles
	.word	updateWinds
	.word	updateGus
	.word	hideSprites
	.word	drawClouds
	.word	drawWinds
	.word	1717986919
	.word	65535
	.word	gusScreenY
	.word	getGusAnimState
	.word	drawGus
	.word	updateBees
	.word	drawBees
	.word	updateGus0
	.word	winTiles
	.word	100726784
	.word	winMap
	.word	winPal
	.word	cloudsFlyTiles
	.word	100679680
	.word	100720640
	.word	cloudsFlyMap
	.word	83886112
	.word	cloudsFlyPal
	.word	4095
	.word	-25593
	.word	balloonDogsTiles
	.word	100696064
	.word	100724736
	.word	balloonDogsMap
	.word	83886144
	.word	balloonDogsPal
	.word	7690
	.word	pausePal
	.word	pauseTiles
	.word	pauseMap
	.word	level1StartScreenPal
	.word	level1StartScreenTiles
	.word	level1StartScreenMap
	.word	initGame0
	.word	level0StartScreenPal
	.word	level0StartScreenTiles
	.word	level0StartScreenMap
	.word	instructionsPal
	.word	8544
	.word	instructionsTiles
	.word	instructionsMap
	.word	level2StartScreenPal
	.word	5792
	.word	level2StartScreenTiles
	.word	level2StartScreenMap
	.word	initGame
	.word	initGame2
	.word	windTimer
	.word	windIndex
	.word	.LANCHOR0+1064
	.word	memcpy
	.word	.LANCHOR0+1160
	.word	drawBlake
	.size	main, .-main
	.global	bees
	.global	clouds
	.global	gusPalRed
	.global	gusStunTimer
	.global	gusFacingLeft
	.global	beeAnimFrame
	.global	gusAnimFrame
	.global	gravityFrame
	.global	gus
	.global	currentLevel
	.global	balloonYDir
	.global	balloonScrollY
	.global	balloonTimer
	.global	balloonDir
	.global	balloonScrollX
	.global	cloudsScrollY
	.global	camY
	.global	shadowOAM
	.global	oldButtons
	.global	buttons
	.data
	.align	2
	.set	.LANCHOR1,. + 0
	.type	currentLevel, %object
	.size	currentLevel, 4
currentLevel:
	.word	1
	.type	camY, %object
	.size	camY, 4
camY:
	.word	328
	.type	balloonDir, %object
	.size	balloonDir, 4
balloonDir:
	.word	1
	.type	balloonScrollY, %object
	.size	balloonScrollY, 4
balloonScrollY:
	.word	48
	.type	balloonYDir, %object
	.size	balloonYDir, 4
balloonYDir:
	.word	1
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	shadowOAM, %object
	.size	shadowOAM, 1024
shadowOAM:
	.space	1024
	.type	oldButtons, %object
	.size	oldButtons, 2
oldButtons:
	.space	2
	.type	buttons, %object
	.size	buttons, 2
buttons:
	.space	2
	.type	cloudsScrollY, %object
	.size	cloudsScrollY, 4
cloudsScrollY:
	.space	4
	.type	balloonScrollX, %object
	.size	balloonScrollX, 4
balloonScrollX:
	.space	4
	.type	balloonTimer, %object
	.size	balloonTimer, 4
balloonTimer:
	.space	4
	.type	gus, %object
	.size	gus, 20
gus:
	.space	20
	.type	gusStunTimer, %object
	.size	gusStunTimer, 4
gusStunTimer:
	.space	4
	.type	bees, %object
	.size	bees, 96
bees:
	.space	96
	.type	clouds, %object
	.size	clouds, 120
clouds:
	.space	120
	.type	gusFacingLeft, %object
	.size	gusFacingLeft, 4
gusFacingLeft:
	.space	4
	.type	gusPalRed, %object
	.size	gusPalRed, 4
gusPalRed:
	.space	4
	.type	beeAnimFrame, %object
	.size	beeAnimFrame, 4
beeAnimFrame:
	.space	4
	.type	gusAnimFrame, %object
	.size	gusAnimFrame, 4
gusAnimFrame:
	.space	4
	.type	gravityFrame, %object
	.size	gravityFrame, 4
gravityFrame:
	.space	4
	.ident	"GCC: (devkitARM) 15.2.0"
