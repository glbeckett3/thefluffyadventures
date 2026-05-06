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
	.file	"level2Game.c"
	.text
	.align	2
	.syntax unified
	.arm
	.type	setWindTiles, %function
setWindTiles:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r4, #0
	mov	r6, r1
	mov	r5, r4
	ldr	r2, .L16
	ldr	r3, .L16+4
	ldr	ip, [r2]
	ldr	r2, [r3, ip, lsl #2]
	add	r3, r3, ip, lsl #2
	ldr	r3, [r3, #12]
	adds	r8, r2, #8
	addmi	r8, r2, #15
	cmp	r3, r4
	addlt	r3, r3, #7
	ldr	lr, .L16+8
	ldr	r9, .L16+12
	mov	r10, r0
	asr	r8, r8, #3
	asr	r0, r3, #3
	and	r7, r1, #1
.L8:
	cmp	r0, #31
	movle	r2, #18
	movgt	r2, #19
	subgt	ip, r0, #32
	movle	ip, r0
	lsl	r1, r4, #16
	lsr	r1, r1, #16
	add	r3, r1, #344
	add	r3, r3, #3
	lsl	r2, r2, #11
	lsl	r3, r3, #16
	add	ip, r8, ip, lsl #5
	add	r2, r2, #100663296
	cmp	r10, #0
	lsr	r3, r3, #16
	add	r2, r2, ip, lsl #1
	beq	.L2
	lsl	r1, r1, #1
	add	r1, r1, #688
	add	r1, r1, #3
.L5:
	cmp	r6, #0
	orrne	ip, r3, #61440
	subeq	ip, r1, r3
	orreq	ip, ip, r9
	lsleq	ip, ip, #16
	lsreq	ip, ip, #16
.L7:
	sub	r3, r3, #1
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	orr	ip, ip, r7, lsl #10
	cmp	r3, lr
	strh	ip, [r2], #2	@ movhi
	bne	.L5
.L6:
	add	lr, lr, #4
	add	r4, r4, #4
	lsl	lr, lr, #16
	cmp	r4, #16
	add	r0, r0, #1
	lsr	lr, lr, #16
	bne	.L8
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L2:
	sub	r3, r3, #2
	lsl	r3, r3, #16
	lsr	r3, r3, #16
	cmp	lr, r3
	strh	r5, [r2]	@ movhi
	strh	r5, [r2, #2]	@ movhi
	add	r2, r2, #4
	bne	.L2
	b	.L6
.L17:
	.align	2
.L16:
	.word	.LANCHOR0
	.word	.LANCHOR1
	.word	343
	.word	-4096
	.size	setWindTiles, .-setWindTiles
	.align	2
	.global	cloudWidth
	.syntax unified
	.arm
	.type	cloudWidth, %function
cloudWidth:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	cmp	r0, #0
	movne	r0, #32
	moveq	r0, #64
	bx	lr
	.size	cloudWidth, .-cloudWidth
	.align	2
	.global	cloudHeight
	.syntax unified
	.arm
	.type	cloudHeight, %function
cloudHeight:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r0, #32
	bx	lr
	.size	cloudHeight, .-cloudHeight
	.align	2
	.global	initClouds
	.syntax unified
	.arm
	.type	initClouds, %function
initClouds:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, .L26
	add	r0, r1, #24
	push	{r4, r5, r6, r7, r8, r9, lr}
	mov	r9, r0
	ldr	r3, .L26+4
	add	r4, r1, #48
	add	lr, r1, #72
	add	ip, r1, #96
.L23:
	ldr	r2, [r1, #4]!
	ldr	r8, [r0, #4]!
	ldr	r7, [r4, #4]!
	ldr	r6, [lr, #4]!
	ldr	r5, [ip, #4]!
	lsl	r2, r2, #2
	cmp	r1, r9
	stm	r3, {r2, r8}
	str	r7, [r3, #8]
	str	r6, [r3, #12]
	str	r5, [r3, #16]
	add	r3, r3, #20
	bne	.L23
	pop	{r4, r5, r6, r7, r8, r9, lr}
	bx	lr
.L27:
	.align	2
.L26:
	.word	.LANCHOR1+20
	.word	clouds
	.size	initClouds, .-initClouds
	.align	2
	.global	updateClouds
	.syntax unified
	.arm
	.type	updateClouds, %function
updateClouds:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mvn	r6, #0
	mov	r5, #0
	mov	r4, #1
	ldr	r3, .L38
	add	lr, r3, #120
.L34:
	ldr	r1, [r3, #12]
	cmp	r1, #0
	beq	.L30
	ldr	r2, [r3]
	ldr	ip, [r3, #8]
	mla	r2, ip, r1, r2
	ldr	r0, [r3, #16]
	cmp	r0, #0
	movne	r1, #892
	moveq	r1, #764
	cmp	r2, #0
	str	r2, [r3]
	strlt	r4, [r3, #8]
	strlt	r5, [r3]
	blt	.L30
	cmp	r2, r1
	strgt	r6, [r3, #8]
	strgt	r1, [r3]
.L30:
	add	r3, r3, #20
	cmp	lr, r3
	bne	.L34
	pop	{r4, r5, r6, lr}
	bx	lr
.L39:
	.align	2
.L38:
	.word	clouds
	.size	updateClouds, .-updateClouds
	.align	2
	.global	checkCloudCollision
	.syntax unified
	.arm
	.type	checkCloudCollision, %function
checkCloudCollision:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	mov	r10, #32
	ldr	r5, .L61
	ldr	r1, [r5]
	ldr	r4, .L61+4
	ldr	r6, [r5, #4]
	sub	sp, sp, #28
	ldr	r9, .L61+8
	str	r1, [sp, #20]
	add	r8, r1, #8
	add	r6, r6, #16
	add	r7, r4, #120
.L49:
	ldr	r3, [r4]
	ldr	r1, [r4, #16]
	cmp	r3, #0
	ldr	r2, [r5, #12]
	addlt	r3, r3, #3
	cmp	r1, #0
	movne	r1, #32
	moveq	r1, #64
	cmp	r2, #0
	ldr	fp, [r4, #4]
	asr	r3, r3, #2
	beq	.L43
	ldr	r2, [r4, #12]
	cmp	r2, #0
	ble	.L43
	sub	r0, fp, #2
	cmp	r0, r6
	bgt	.L43
	add	r0, fp, #2
	cmp	r0, r6
	bge	.L59
.L43:
	ldr	r2, [r5, #8]
	cmp	r2, #0
	ble	.L47
	sub	r2, r6, r2
	cmp	fp, r2
	cmpge	r6, fp
	bge	.L60
.L47:
	add	r4, r4, #20
	cmp	r7, r4
	bne	.L49
	mov	r0, #0
.L40:
	add	sp, sp, #28
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, fp, lr}
	bx	lr
.L60:
	str	r3, [sp]
	str	r1, [sp, #8]
	str	r10, [sp, #12]
	str	fp, [sp, #4]
	mov	r3, #16
	mov	r2, #32
	mov	r0, r8
	ldr	r1, [r5, #4]
	mov	lr, pc
	bx	r9
	cmp	r0, #0
	beq	.L47
	mov	r3, #1
	mov	r2, #0
	sub	fp, fp, #16
	mov	r0, r3
	str	fp, [r5, #4]
	str	r2, [r5, #8]
	str	r3, [r5, #12]
	b	.L40
.L59:
	ldr	r0, [sp, #20]
	add	r0, r0, #39
	cmp	r0, r3
	blt	.L43
	add	r0, r3, r1
	cmp	r0, r8
	ble	.L43
	ldr	r0, [r4, #8]
	mul	r2, r0, r2
	ldr	r0, [r5]
	cmp	r2, #0
	addlt	r2, r2, #3
	adds	r0, r0, r2, asr #2
	movmi	r2, #0
	strmi	r2, [r5]
	bmi	.L43
	cmp	r0, #208
	movgt	r2, #208
	strle	r0, [r5]
	strgt	r2, [r5]
	b	.L43
.L62:
	.align	2
.L61:
	.word	gus
	.word	clouds
	.word	collision
	.size	checkCloudCollision, .-checkCloudCollision
	.align	2
	.global	drawClouds
	.syntax unified
	.arm
	.type	drawClouds, %function
drawClouds:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	mov	r8, #0
	mov	r7, #512
	ldr	r4, .L74
	ldr	r5, .L74+4
	ldr	r6, .L74+8
	b	.L69
.L65:
	cmp	r8, #6
	strh	r7, [r5, #8]	@ movhi
	add	r4, r4, #20
	add	r5, r5, #8
	beq	.L73
.L69:
	ldr	r3, [r6]
	ldr	r2, [r4, #4]
	ldr	r0, [r4, #16]
	sub	r2, r2, r3
	cmp	r0, #0
	add	r1, r2, #32
	movne	r3, #32
	moveq	r3, #64
	cmp	r1, #191
	add	r8, r8, #1
	bhi	.L65
	ldr	r1, [r4]
	cmp	r1, #0
	addlt	r1, r1, #3
	asr	r1, r1, #2
	rsb	r3, r3, #0
	sub	r1, r1, #8
	cmp	r1, #239
	cmple	r3, r1
	bgt	.L65
	cmp	r0, #0
	ldreq	r3, .L74+12
	ldrne	r3, .L74+16
	mov	r0, r8
	mov	lr, pc
	bx	r3
	cmp	r8, #6
	add	r4, r4, #20
	add	r5, r5, #8
	bne	.L69
.L73:
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
.L75:
	.align	2
.L74:
	.word	clouds
	.word	shadowOAM
	.word	camY
	.word	drawLargeCloud
	.word	drawSmallCloud
	.size	drawClouds, .-drawClouds
	.align	2
	.global	initWinds
	.syntax unified
	.arm
	.type	initWinds, %function
initWinds:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r1, #0
	mvn	ip, #0
	ldr	r3, .L77
	ldr	r2, .L77+4
	mov	r0, r1
	str	r1, [r3, #4]
	str	r1, [r3]
	str	r1, [r3, #8]
	str	ip, [r2]
	b	setWindTiles
.L78:
	.align	2
.L77:
	.word	.LANCHOR0
	.word	.LANCHOR2
	.size	initWinds, .-initWinds
	.align	2
	.global	updateWindTiles
	.syntax unified
	.arm
	.type	updateWindTiles, %function
updateWindTiles:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L84
	str	lr, [sp, #-4]!
	ldr	r2, [r3, #4]
	add	r2, r2, #1
	cmp	r2, #300
	sub	sp, sp, #12
	bge	.L80
	cmp	r2, #179
	movgt	r0, #0
	movle	r0, #1
	str	r2, [r3, #4]
.L81:
	ldr	r2, .L84+4
	ldr	r1, [r2]
	cmp	r1, r0
	beq	.L82
	ldr	ip, [r3]
	ldr	r1, .L84+8
	ldr	r1, [r1, ip, lsl #2]
	cmp	r1, #119
	movgt	r1, #0
	movle	r1, #1
	str	r0, [sp, #4]
	bl	setWindTiles
	ldr	r0, [sp, #4]
	ldr	r2, .L84+4
	ldr	r3, .L84
	str	r0, [r2]
.L82:
	str	r0, [r3, #8]
	add	sp, sp, #12
	@ sp needed
	ldr	lr, [sp], #4
	bx	lr
.L80:
	mov	r0, #1
	mov	ip, #0
	ldr	r1, [r3]
	ldr	r2, .L84+12
	add	r1, r1, r0
	smull	lr, r2, r1, r2
	sub	r2, r2, r1, asr #31
	add	r2, r2, r2, lsl r0
	sub	r1, r1, r2
	stm	r3, {r1, ip}
	b	.L81
.L85:
	.align	2
.L84:
	.word	.LANCHOR0
	.word	.LANCHOR2
	.word	.LANCHOR1
	.word	1431655766
	.size	updateWindTiles, .-updateWindTiles
	.align	2
	.global	updateWinds
	.syntax unified
	.arm
	.type	updateWinds, %function
updateWinds:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r3, .L102
	ldr	r2, [r3, #8]
	cmp	r2, #0
	bxeq	lr
	ldr	ip, [r3]
	ldr	r0, .L102+4
	ldr	r1, .L102+8
	add	r2, r0, ip, lsl #2
	ldr	r2, [r2, #12]
	ldr	r3, [r1, #4]
	push	{r4, lr}
	ldr	r4, [r1, #4]
	add	lr, r3, #16
	add	r3, r2, #32
	cmp	r4, r3
	movge	r3, #0
	movlt	r3, #1
	cmp	lr, r2
	movle	r3, #0
	cmp	r3, #0
	beq	.L86
	ldr	r2, [r0, ip, lsl #2]
	cmp	r2, #119
	ldr	r3, [r1]
	ble	.L101
	subs	r3, r3, #1
	movmi	r3, #0
.L100:
	str	r3, [r1]
.L86:
	pop	{r4, lr}
	bx	lr
.L101:
	add	r3, r3, #1
	cmp	r3, #208
	movgt	r3, #208
	strgt	r3, [r1]
	bgt	.L86
	b	.L100
.L103:
	.align	2
.L102:
	.word	.LANCHOR0
	.word	.LANCHOR1
	.word	gus
	.size	updateWinds, .-updateWinds
	.align	2
	.global	drawWinds
	.syntax unified
	.arm
	.type	drawWinds, %function
drawWinds:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r2, #512
	ldr	r3, .L105
	strh	r2, [r3, #104]	@ movhi
	strh	r2, [r3, #112]	@ movhi
	strh	r2, [r3, #120]	@ movhi
	bx	lr
.L106:
	.align	2
.L105:
	.word	shadowOAM
	.size	drawWinds, .-drawWinds
	.global	windVisible
	.global	windIndex
	.global	windTimer
	.section	.rodata
	.align	3
	.set	.LANCHOR1,. + 0
	.type	windX, %object
	.size	windX, 12
windX:
	.word	160
	.word	40
	.word	150
	.type	windMapY, %object
	.size	windMapY, 12
windMapY:
	.word	370
	.word	257
	.word	142
	.type	cloudInitX, %object
	.size	cloudInitX, 24
cloudInitX:
	.word	20
	.word	160
	.word	40
	.word	150
	.word	15
	.word	155
	.type	cloudInitMapY, %object
	.size	cloudInitMapY, 24
cloudInitMapY:
	.word	400
	.word	345
	.word	285
	.word	230
	.word	170
	.word	115
	.type	cloudInitDir, %object
	.size	cloudInitDir, 24
cloudInitDir:
	.word	1
	.word	-1
	.word	1
	.word	-1
	.word	1
	.word	-1
	.type	cloudInitSpeed, %object
	.size	cloudInitSpeed, 24
cloudInitSpeed:
	.word	0
	.word	8
	.word	12
	.word	0
	.word	8
	.word	16
	.type	cloudInitType, %object
	.size	cloudInitType, 24
cloudInitType:
	.word	0
	.word	1
	.word	0
	.word	1
	.word	0
	.word	1
	.data
	.align	2
	.set	.LANCHOR2,. + 0
	.type	prevWindVis, %object
	.size	prevWindVis, 4
prevWindVis:
	.word	-1
	.bss
	.align	2
	.set	.LANCHOR0,. + 0
	.type	windIndex, %object
	.size	windIndex, 4
windIndex:
	.space	4
	.type	windTimer, %object
	.size	windTimer, 4
windTimer:
	.space	4
	.type	windVisible, %object
	.size	windVisible, 4
windVisible:
	.space	4
	.ident	"GCC: (devkitARM) 15.2.0"
