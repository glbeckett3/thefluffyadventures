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
	.file	"level1Game.c"
	.text
	.align	2
	.global	initBees
	.syntax unified
	.arm
	.type	initBees, %function
initBees:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	ldr	r1, .L6
	add	r0, r1, #24
	push	{r4, r5, r6, r7, lr}
	mov	r7, r0
	ldr	r3, .L6+4
	add	lr, r1, #48
	add	ip, r1, #72
.L2:
	ldr	r2, [r1, #4]!
	ldr	r6, [r0, #4]!
	ldr	r5, [lr, #4]!
	ldr	r4, [ip, #4]!
	lsl	r2, r2, #2
	cmp	r1, r7
	stm	r3, {r2, r6}
	str	r5, [r3, #8]
	str	r4, [r3, #12]
	add	r3, r3, #16
	bne	.L2
	mov	r2, #0
	ldr	r3, .L6+8
	pop	{r4, r5, r6, r7, lr}
	str	r2, [r3]
	bx	lr
.L7:
	.align	2
.L6:
	.word	.LANCHOR0-4
	.word	bees
	.word	gusStunTimer
	.size	initBees, .-initBees
	.align	2
	.global	updateBees
	.syntax unified
	.arm
	.type	updateBees, %function
updateBees:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, lr}
	mov	r6, #928
	mvn	r5, #0
	mov	r4, #32
	mov	lr, #1
	ldr	r3, .L15
	add	ip, r3, #96
.L12:
	ldr	r2, [r3]
	ldr	r1, [r3, #8]
	ldr	r0, [r3, #12]
	mla	r2, r0, r1, r2
	cmp	r2, #31
	strle	r4, [r3]
	strle	lr, [r3, #8]
	ble	.L10
	cmp	r2, #928
	strle	r2, [r3]
	strgt	r6, [r3]
	strgt	r5, [r3, #8]
.L10:
	add	r3, r3, #16
	cmp	r3, ip
	bne	.L12
	pop	{r4, r5, r6, lr}
	bx	lr
.L16:
	.align	2
.L15:
	.word	bees
	.size	updateBees, .-updateBees
	.align	2
	.global	setGusPaletteRed
	.syntax unified
	.arm
	.type	setGusPaletteRed, %function
setGusPaletteRed:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L20
	mov	r1, r0
	ldr	ip, .L20+4
	add	r0, r0, #32
	sub	ip, ip, r1
.L18:
	ldrh	r2, [r1], #2
	lsr	r3, r2, #1
	and	r2, r3, #15360
	and	r3, r3, #480
	orr	r3, r3, r2
	orr	r3, r3, #31
	cmp	r0, r1
	strh	r3, [ip, r1]	@ movhi
	bne	.L18
	mov	r2, #1
	ldr	r3, .L20+8
	str	r2, [r3]
	bx	lr
.L21:
	.align	2
.L20:
	.word	spriteSheetPal
	.word	83886590
	.word	gusPalRed
	.size	setGusPaletteRed, .-setGusPaletteRed
	.align	2
	.global	restoreGusPalette
	.syntax unified
	.arm
	.type	restoreGusPalette, %function
restoreGusPalette:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r0, .L25
	mov	r3, r0
	rsb	ip, r3, #83886080
	add	r0, r0, #32
	add	ip, ip, #512
.L23:
	add	r2, ip, r3
	ldrh	r1, [r3], #2
	cmp	r3, r0
	strh	r1, [r2]	@ movhi
	bne	.L23
	mov	r2, #0
	ldr	r3, .L25+4
	str	r2, [r3]
	bx	lr
.L26:
	.align	2
.L25:
	.word	spriteSheetPal
	.word	gusPalRed
	.size	restoreGusPalette, .-restoreGusPalette
	.align	2
	.global	checkBeeCollision
	.syntax unified
	.arm
	.type	checkBeeCollision, %function
checkBeeCollision:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	ldr	r10, .L40
	ldr	r3, [r10]
	cmp	r3, #0
	sub	sp, sp, #16
	bgt	.L38
	mov	r5, #16
	ldr	r7, .L40+4
	ldr	r4, .L40+8
	ldr	r6, [r7]
	ldr	r8, .L40+12
	add	r9, r4, #96
	add	r6, r6, #8
.L34:
	ldr	r3, [r4]
	cmp	r3, #0
	movge	ip, r3
	ldr	r1, [r4, #4]
	stmib	sp, {r1, r5}
	addlt	ip, r3, #3
	str	r5, [sp, #12]
	asr	ip, ip, #2
	ldr	r1, [r7, #4]
	mov	r3, #16
	mov	r2, #32
	mov	r0, r6
	str	ip, [sp]
	mov	lr, pc
	bx	r8
	cmp	r0, #0
	add	r4, r4, #16
	bne	.L39
	cmp	r4, r9
	bne	.L34
.L27:
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L38:
	mov	r1, #0
	sub	r3, r3, #1
	ldr	r2, .L40+4
	cmp	r3, r1
	str	r3, [r10]
	str	r1, [r2, #12]
	bne	.L27
	ldr	r0, .L40+16
	mov	r3, r0
	rsb	ip, r3, #83886080
	add	r0, r0, #32
	add	ip, ip, #512
.L30:
	add	r2, ip, r3
	ldrh	r1, [r3], #2
	cmp	r3, r0
	strh	r1, [r2]	@ movhi
	bne	.L30
	mov	r2, #0
	ldr	r3, .L40+20
	str	r2, [r3]
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L39:
	mov	r3, #0
	ldr	r1, [r7, #8]
	cmp	r1, #1
	mov	r2, #60
	str	r3, [r7, #12]
	movle	r3, #2
	str	r2, [r10]
	strle	r3, [r7, #8]
	bl	setGusPaletteRed
	mov	r0, #6
	ldr	r3, .L40+24
	mov	lr, pc
	bx	r3
	add	sp, sp, #16
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L41:
	.align	2
.L40:
	.word	gusStunTimer
	.word	gus
	.word	bees
	.word	collision
	.word	spriteSheetPal
	.word	gusPalRed
	.word	playAnalogSound
	.size	checkBeeCollision, .-checkBeeCollision
	.align	2
	.global	drawBees
	.syntax unified
	.arm
	.type	drawBees, %function
drawBees:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, r10, lr}
	mov	r10, #7
	ldr	r4, .L53
	ldr	r5, .L53+4
	ldr	r6, .L53+8
	ldr	r8, .L53+12
	ldr	r7, .L53+16
	ldr	r9, .L53+20
	sub	sp, sp, #8
	b	.L47
.L52:
	ldr	r1, [r4]
	cmp	r1, #0
	addlt	r1, r1, #3
	asr	r1, r1, #2
	add	r3, r1, #8
	cmp	r3, #255
	bhi	.L43
	ldr	r3, [r8]
	cmp	r3, #0
	movgt	r3, #2
	sub	r1, r1, #8
	bgt	.L46
	ldr	r3, [r9]
	cmp	r3, #0
	addlt	r3, r3, #7
	asrs	r3, r3, #3
	and	r3, r3, #1
	rsbmi	r3, r3, #0
.L46:
	ldr	ip, [r4, #8]
	cmn	ip, #1
	movne	ip, #0
	moveq	ip, #1
	mov	r0, r10
	str	ip, [sp]
	mov	lr, pc
	bx	r7
.L45:
	add	r10, r10, #1
	cmp	r10, #13
	add	r4, r4, #16
	add	r5, r5, #8
	beq	.L51
.L47:
	ldr	r3, [r6]
	ldr	r2, [r4, #4]
	sub	r2, r2, r3
	add	r3, r2, #16
	cmp	r3, #175
	bls	.L52
.L43:
	mov	r3, #512
	strh	r3, [r5, #56]	@ movhi
	b	.L45
.L51:
	add	sp, sp, #8
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, r10, lr}
	bx	lr
.L54:
	.align	2
.L53:
	.word	bees
	.word	shadowOAM
	.word	camY
	.word	gusStunTimer
	.word	drawBee
	.word	beeAnimFrame
	.size	drawBees, .-drawBees
	.section	.rodata
	.align	3
	.set	.LANCHOR0,. + 0
	.type	beeInitX, %object
	.size	beeInitX, 24
beeInitX:
	.word	60
	.word	180
	.word	80
	.word	160
	.word	50
	.word	140
	.type	beeInitMapY, %object
	.size	beeInitMapY, 24
beeInitMapY:
	.word	450
	.word	390
	.word	320
	.word	240
	.word	160
	.word	80
	.type	beeInitDir, %object
	.size	beeInitDir, 24
beeInitDir:
	.word	1
	.word	-1
	.word	1
	.word	-1
	.word	1
	.word	-1
	.type	beeInitSpeed, %object
	.size	beeInitSpeed, 24
beeInitSpeed:
	.word	3
	.word	4
	.word	3
	.word	5
	.word	4
	.word	3
	.ident	"GCC: (devkitARM) 15.2.0"
