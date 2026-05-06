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
	.file	"gusPhysics.c"
	.text
	.align	2
	.global	gusScreenY
	.syntax unified
	.arm
	.type	gusScreenY, %function
gusScreenY:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r2, .L3
	ldr	r3, .L3+4
	ldr	r0, [r2, #4]
	ldr	r3, [r3]
	sub	r0, r0, r3
	bx	lr
.L4:
	.align	2
.L3:
	.word	gus
	.word	camY
	.size	gusScreenY, .-gusScreenY
	.align	2
	.global	getGusAnimState
	.syntax unified
	.arm
	.type	getGusAnimState, %function
getGusAnimState:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	ldr	r3, .L12
	ldr	r0, [r3, #8]
	cmp	r0, #0
	blt	.L7
	bne	.L8
	ldr	r3, .L12+4
	ldrh	r3, [r3]
	and	r3, r3, #48
	cmp	r3, #48
	bxeq	lr
	ldr	r3, .L12+8
	ldr	r0, [r3]
	cmp	r0, #0
	addlt	r0, r0, #7
	asr	r0, r0, #3
	and	r0, r0, #1
	bx	lr
.L8:
	mov	r0, #3
	bx	lr
.L7:
	mov	r0, #2
	bx	lr
.L13:
	.align	2
.L12:
	.word	gus
	.word	buttons
	.word	gusAnimFrame
	.size	getGusAnimState, .-getGusAnimState
	.align	2
	.global	resetGus0
	.syntax unified
	.arm
	.type	resetGus0, %function
resetGus0:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r3, #0
	mov	r1, #1
	mov	r0, #30
	mov	ip, #102
	ldr	r2, .L16
	str	lr, [sp, #-4]!
	str	r0, [r2]
	ldr	lr, .L16+4
	str	r1, [r2, #12]
	str	r1, [r2, #16]
	str	r3, [r2, #8]
	ldr	r0, .L16+8
	str	ip, [r2, #4]
	ldr	r1, .L16+12
	ldr	r2, .L16+16
	str	r3, [lr]
	str	r3, [r0]
	str	r3, [r1]
	str	r3, [r2]
	ldr	lr, [sp], #4
	bx	lr
.L17:
	.align	2
.L16:
	.word	gus
	.word	gusFacingLeft
	.word	camY
	.word	currentLevel
	.word	gravityFrame
	.size	resetGus0, .-resetGus0
	.align	2
	.global	resetGus
	.syntax unified
	.arm
	.type	resetGus, %function
resetGus:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r2, #0
	ldr	r1, .L25
	ldr	r1, [r1]
	ldr	r3, .L25+4
	cmp	r1, r2
	push	{r4, lr}
	str	r2, [r3]
	bne	.L24
.L19:
	mov	r0, #472
	mov	r1, #0
	mov	r2, #1
	mov	lr, #104
	mov	ip, #328
	ldr	r3, .L25+8
	str	r0, [r3, #4]
	str	r1, [r3, #8]
	ldr	r0, .L25+12
	ldr	r1, .L25+16
	str	lr, [r3]
	str	r2, [r3, #12]
	ldr	r3, .L25+20
	str	ip, [r0]
	str	r2, [r1]
	mov	lr, pc
	bx	r3
	pop	{r4, lr}
	bx	lr
.L24:
	ldr	r3, .L25+24
	mov	lr, pc
	bx	r3
	b	.L19
.L26:
	.align	2
.L25:
	.word	gusPalRed
	.word	gusFacingLeft
	.word	gus
	.word	camY
	.word	currentLevel
	.word	initBees
	.word	restoreGusPalette
	.size	resetGus, .-resetGus
	.align	2
	.global	resetGus2
	.syntax unified
	.arm
	.type	resetGus2, %function
resetGus2:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	mov	r1, #105
	mov	r2, #0
	mov	r0, #1
	mov	ip, #2
	ldr	r3, .L29
	push	{r4, lr}
	str	r1, [r3]
	ldr	r1, .L29+4
	str	r0, [r3, #12]
	stmib	r3, {r1, r2}
	ldr	r1, .L29+8
	ldr	r3, .L29+12
	ldr	lr, .L29+16
	str	r3, [r1]
	ldr	r0, .L29+20
	ldr	r1, .L29+24
	ldr	r3, .L29+28
	str	r2, [lr]
	str	ip, [r0]
	str	r2, [r1]
	mov	lr, pc
	bx	r3
	pop	{r4, lr}
	bx	lr
.L30:
	.align	2
.L29:
	.word	gus
	.word	418
	.word	camY
	.word	290
	.word	gusFacingLeft
	.word	currentLevel
	.word	gusStunTimer
	.word	initClouds
	.size	resetGus2, .-resetGus2
	.align	2
	.global	updateGus0
	.syntax unified
	.arm
	.type	updateGus0, %function
updateGus0:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, lr}
	ldr	r6, .L97
	ldrh	r3, [r6]
	tst	r3, #32
	mov	r8, r0
	beq	.L89
	ldr	r4, .L97+4
	ldr	r5, .L97+8
.L32:
	ands	r2, r3, #16
	bne	.L34
	ldr	r0, [r4]
	add	r0, r0, #2
	cmp	r0, #208
	movge	r0, #208
	ldr	r1, [r4, #4]
	ldr	r3, .L97+12
	str	r0, [r4]
	add	r1, r1, #8
	add	r0, r0, #31
	str	r2, [r3]
	mov	lr, pc
	bx	r5
	cmp	r0, #1
	ldreq	r3, [r4]
	subeq	r3, r3, #2
	streq	r3, [r4]
	ldrh	r3, [r6]
.L34:
	ldr	r2, .L97+16
	ldrh	r2, [r2]
	tst	r2, #64
	beq	.L36
	ands	r2, r3, #64
	beq	.L94
.L36:
	ldr	r1, .L97+20
	ldr	r2, [r1]
	tst	r3, #32
	add	r2, r2, #1
	str	r2, [r1]
	moveq	r1, #1
	ldreq	r2, .L97+12
	streq	r1, [r2]
	ands	r3, r3, #16
	ldreq	r2, .L97+12
	streq	r3, [r2]
	ldr	r2, .L97+24
	ldr	r3, [r2]
	add	r3, r3, #1
	cmp	r3, #2
	str	r3, [r2]
	movgt	r3, #0
	ldr	r6, [r4, #8]
	strgt	r3, [r2]
	ldr	r3, [r4, #4]
	addgt	r6, r6, #1
	strgt	r6, [r4, #8]
	adds	r6, r6, r3
	bmi	.L95
	cmp	r6, #143
	movgt	r6, #144
	movgt	r3, #0
	movgt	r2, #1
	movgt	r7, #160
	strle	r6, [r4, #4]
	strgt	r2, [r4, #12]
	strgt	r6, [r4, #4]
	strgt	r3, [r4, #8]
	addle	r7, r6, #16
.L41:
	mov	r1, r7
	ldr	r0, [r4]
	mov	lr, pc
	bx	r5
	cmp	r0, #1
	bne	.L43
.L46:
	ldr	r3, [r4, #8]
	cmp	r3, #0
	blt	.L45
	ldr	r1, [r4, #4]
	b	.L48
.L52:
	sub	r1, r1, #1
	str	r1, [r4, #4]
.L48:
	ldr	r0, [r4]
	add	r1, r1, #16
	mov	lr, pc
	bx	r5
	cmp	r0, #1
	beq	.L54
	ldm	r4, {r0, r1}
	add	r1, r1, #16
	add	r0, r0, #16
	mov	lr, pc
	bx	r5
	cmp	r0, #1
	beq	.L54
	ldm	r4, {r0, r1}
	add	r1, r1, #16
	add	r0, r0, #31
	mov	lr, pc
	bx	r5
	cmp	r0, #1
	bne	.L53
.L54:
	ldr	r1, [r4, #4]
	cmp	r1, #0
	bgt	.L52
.L53:
	mov	r3, #0
	str	r3, [r4, #8]
.L45:
	mov	r3, #1
	str	r3, [r4, #12]
.L50:
	mov	r1, r6
	ldr	r0, [r4]
	mov	lr, pc
	bx	r5
	cmp	r0, #1
	bne	.L55
.L58:
	ldr	r3, [r4, #8]
	cmp	r3, #0
	blt	.L96
.L59:
	ldm	r4, {r0, r1}
	add	r1, r1, #8
	add	r0, r0, #16
	mov	lr, pc
	bx	r5
	cmp	r0, #3
	streq	r0, [r4, #16]
	ldm	r4, {r0, r1}
	add	r1, r1, #8
	add	r0, r0, #16
	mov	lr, pc
	bx	r5
	cmp	r0, #2
	bne	.L61
.L63:
	mov	r3, #4
	strb	r3, [r8]
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
.L96:
	mov	r3, #0
	str	r3, [r4, #8]
	b	.L59
.L94:
	ldr	r1, [r4, #12]
	cmp	r1, #0
	beq	.L36
	ldr	r3, [r4, #16]
	rsb	r3, r3, r3, lsl #30
	lsl	r3, r3, #2
	str	r3, [r4, #8]
	mov	r0, #14
	ldr	r3, .L97+28
	str	r2, [r4, #12]
	mov	lr, pc
	bx	r3
	ldrh	r3, [r6]
	b	.L36
.L89:
	mov	r2, #1
	ldr	r4, .L97+4
	ldr	r0, [r4]
	ldr	r1, [r4, #4]
	ldr	r3, .L97+12
	sub	r0, r0, #2
	bic	r0, r0, r0, asr #31
	ldr	r5, .L97+8
	add	r1, r1, #8
	str	r2, [r3]
	str	r0, [r4]
	mov	lr, pc
	bx	r5
	cmp	r0, #1
	ldreq	r3, [r4]
	addeq	r3, r3, #2
	streq	r3, [r4]
	ldrh	r3, [r6]
	b	.L32
.L61:
	ldm	r4, {r0, r1}
	add	r0, r0, #16
	mov	lr, pc
	bx	r5
	cmp	r0, #2
	beq	.L63
	pop	{r4, r5, r6, r7, r8, lr}
	bx	lr
.L43:
	ldr	r0, [r4]
	mov	r1, r7
	add	r0, r0, #16
	mov	lr, pc
	bx	r5
	cmp	r0, #1
	beq	.L46
	ldr	r0, [r4]
	mov	r1, r7
	add	r0, r0, #31
	mov	lr, pc
	bx	r5
	cmp	r0, #1
	beq	.L46
	ldr	r3, [r4, #8]
	cmp	r3, #0
	movne	r3, #0
	strne	r3, [r4, #12]
	b	.L50
.L55:
	ldr	r0, [r4]
	mov	r1, r6
	add	r0, r0, #31
	mov	lr, pc
	bx	r5
	cmp	r0, #1
	bne	.L59
	b	.L58
.L95:
	mov	r6, #0
	mov	r7, #16
	str	r6, [r4, #4]
	str	r6, [r4, #8]
	b	.L41
.L98:
	.align	2
.L97:
	.word	buttons
	.word	gus
	.word	collisionAtScreen
	.word	gusFacingLeft
	.word	oldButtons
	.word	gusAnimFrame
	.word	gravityFrame
	.word	playAnalogSound
	.size	updateGus0, .-updateGus0
	.align	2
	.global	updateGus
	.syntax unified
	.arm
	.type	updateGus, %function
updateGus:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, r5, r6, r7, r8, r9, lr}
	ldr	r8, .L157
	ldr	r3, [r8]
	ldr	r4, .L157+4
	ldr	r5, .L157+8
	cmp	r3, #0
	mov	r9, r0
	ldr	r1, [r4, #4]
	ldr	r0, [r5]
	sub	sp, sp, #12
	bne	.L100
	ldr	r2, .L157+12
	ldrh	r3, [r2]
	tst	r3, #32
	sub	r7, r1, r0
	beq	.L147
	ldr	r6, .L157+16
.L101:
	tst	r3, #16
	bne	.L104
	ldr	r0, [r4]
	add	r0, r0, #2
	cmp	r0, #208
	movge	r0, #208
	add	r1, r7, #8
	str	r0, [r4]
	add	r0, r0, #31
	str	r2, [sp, #4]
	mov	lr, pc
	bx	r6
	cmp	r0, #1
	ldreq	r3, [r4]
	subeq	r3, r3, #2
	ldr	r2, [sp, #4]
	streq	r3, [r4]
.L104:
	ldr	r7, .L157+20
	ldr	ip, [r7]
	cmp	ip, #1
	beq	.L132
.L106:
	ldr	r3, [r8]
	cmp	r3, #0
	ldrh	r3, [r2]
	bne	.L151
	ldr	r1, .L157+24
	ldrh	r1, [r1]
	tst	r1, #64
	beq	.L151
	tst	r3, #64
	bne	.L151
	ldr	r1, [r4, #12]
	cmp	r1, #0
	beq	.L151
	cmp	ip, #2
	ldr	r3, [r4, #16]
	beq	.L153
	cmp	r3, #1
	mvngt	r3, #8
	mvnle	r3, #5
.L113:
	str	r3, [r4, #8]
	mov	r3, #0
	mov	r0, #14
	str	r3, [r4, #12]
	ldr	r3, .L157+28
	str	r2, [sp, #4]
	mov	lr, pc
	bx	r3
	ldr	r2, [sp, #4]
	ldr	r1, [r4, #4]
	ldrh	r3, [r2]
	ldr	r0, [r5]
	ldr	ip, [r7]
	b	.L109
.L100:
	ldr	r7, .L157+20
	ldr	ip, [r7]
	cmp	ip, #1
	beq	.L154
	ldr	r3, .L157+12
	ldr	r6, .L157+16
	ldrh	r3, [r3]
.L109:
	ldr	r8, .L157+32
	ldr	r2, [r8]
	ldr	lr, .L157+36
	add	r2, r2, #1
	str	r2, [r8]
	ldr	r2, [lr]
	tst	r3, #32
	add	r2, r2, #1
	str	r2, [lr]
	moveq	lr, #1
	ldreq	r2, .L157+40
	streq	lr, [r2]
	ands	r3, r3, #16
	ldreq	r2, .L157+40
	ldr	lr, .L157+44
	streq	r3, [r2]
	ldr	r2, [lr]
	add	r2, r2, #1
	cmp	r2, #2
	str	r2, [lr]
	movgt	r2, #0
	ldr	r3, [r4, #8]
	addgt	r3, r3, #1
	strgt	r3, [r4, #8]
	strgt	r2, [lr]
	add	r3, r1, r3
	add	r2, r0, #143
	cmp	r3, r2
	movgt	r3, #0
	strgt	r3, [r4, #8]
	movgt	r3, #1
	strgt	r3, [r4, #12]
	addgt	r3, r0, #144
	cmp	ip, #2
	str	r3, [r4, #4]
	beq	.L155
.L119:
	ldr	r1, [r4, #4]
	sub	r1, r1, r0
	add	r1, r1, #16
	ldr	r0, [r4]
	mov	lr, pc
	bx	r6
	cmp	r0, #1
	beq	.L123
	ldr	r1, [r4, #4]
	ldr	r3, [r5]
	ldr	r0, [r4]
	sub	r1, r1, r3
	add	r1, r1, #16
	add	r0, r0, #16
	mov	lr, pc
	bx	r6
	cmp	r0, #1
	beq	.L123
	ldr	r1, [r4, #4]
	ldr	r3, [r5]
	ldr	r0, [r4]
	sub	r1, r1, r3
	add	r1, r1, #16
	add	r0, r0, #31
	mov	lr, pc
	bx	r6
	cmp	r0, #1
	beq	.L123
	ldr	r3, [r4, #4]
	b	.L122
.L147:
	ldr	r0, [r4]
	sub	r0, r0, #2
	bic	r0, r0, r0, asr #31
	ldr	r6, .L157+16
	add	r1, r7, #8
	str	r2, [sp, #4]
	str	r0, [r4]
	mov	lr, pc
	bx	r6
	cmp	r0, #1
	ldreq	r3, [r4]
	ldr	r2, [sp, #4]
	addeq	r3, r3, #2
	streq	r3, [r4]
	ldrh	r3, [r2]
	b	.L101
.L151:
	ldr	r1, [r4, #4]
	ldr	r0, [r5]
	b	.L109
.L123:
	ldr	r2, [r4, #8]
	cmp	r2, #0
	ldr	r3, [r4, #4]
	ble	.L122
	sub	r3, r3, r2
	mov	r2, #0
	str	r2, [r4, #8]
	mov	r2, #1
	str	r3, [r4, #4]
	str	r2, [r4, #12]
.L122:
	ldr	r1, [r5]
	ldr	r0, [r4]
	sub	r1, r3, r1
	mov	lr, pc
	bx	r6
	cmp	r0, #1
	beq	.L127
	ldr	r1, [r4, #4]
	ldr	r3, [r5]
	ldr	r0, [r4]
	sub	r1, r1, r3
	add	r0, r0, #31
	mov	lr, pc
	bx	r6
	cmp	r0, #1
	beq	.L127
.L128:
	ldm	r4, {r0, r1}
	sub	r3, r1, #80
	cmp	r3, #328
	movge	r3, #328
	bic	r3, r3, r3, asr #31
	sub	r1, r1, r3
	add	r0, r0, #16
	add	r1, r1, #8
	str	r3, [r5]
	mov	lr, pc
	bx	r6
	cmp	r0, #3
	moveq	r3, #2
	streq	r3, [r4, #16]
	beq	.L99
	cmp	r0, #2
	beq	.L156
.L99:
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	bx	lr
.L127:
	ldr	r3, [r4, #8]
	cmp	r3, #0
	movlt	r3, #0
	strlt	r3, [r4, #8]
	b	.L128
.L154:
	ldr	r2, .L157+12
	ldr	r6, .L157+16
.L132:
	ldr	r3, .L157+48
	str	r2, [sp, #4]
	mov	lr, pc
	bx	r3
	ldr	ip, [r7]
	ldr	r2, [sp, #4]
	b	.L106
.L155:
	ldr	r3, .L157+52
	mov	lr, pc
	bx	r3
	ldr	r0, [r5]
	b	.L119
.L156:
	ldr	r3, [r7]
	cmp	r3, #1
	moveq	r3, #6
	movne	r3, #9
	strb	r3, [r9]
	add	sp, sp, #12
	@ sp needed
	pop	{r4, r5, r6, r7, r8, r9, lr}
	bx	lr
.L153:
	cmp	r3, #1
	mvngt	r3, #8
	mvnle	r3, #6
	b	.L113
.L158:
	.align	2
.L157:
	.word	gusStunTimer
	.word	gus
	.word	camY
	.word	buttons
	.word	collisionAtScreen
	.word	currentLevel
	.word	oldButtons
	.word	playAnalogSound
	.word	gusAnimFrame
	.word	beeAnimFrame
	.word	gusFacingLeft
	.word	gravityFrame
	.word	checkBeeCollision
	.word	checkCloudCollision
	.size	updateGus, .-updateGus
	.ident	"GCC: (devkitARM) 15.2.0"
