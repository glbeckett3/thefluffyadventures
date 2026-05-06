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
	.file	"drawSprites.c"
	.text
	.align	2
	.global	drawGus
	.syntax unified
	.arm
	.type	drawGus, %function
drawGus:
	@ Function supports interworking.
	@ args = 8, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	ip, [sp, #8]
	subs	lr, ip, #0
	movne	lr, #1
	lsl	r1, r1, #23
	lsr	r1, r1, #23
	orr	r1, r1, lr, lsl #12
	mvn	r1, r1, lsl #17
	ldr	ip, [sp, #12]
	subs	ip, ip, #0
	movne	ip, #1
	mvn	r1, r1, lsr #17
	ldr	r4, .L4
	and	r2, r2, #255
	ldr	r4, [r4, r3, lsl #2]
	ldr	r3, .L4+4
	orr	r2, r2, ip, lsl #12
	orr	r2, r2, #16384
	lsl	ip, r0, #3
	add	r0, r3, r0, lsl #3
	strh	r4, [r0, #4]	@ movhi
	strh	r2, [r3, ip]	@ movhi
	strh	r1, [r0, #2]	@ movhi
	pop	{r4, lr}
	bx	lr
.L5:
	.align	2
.L4:
	.word	.LANCHOR0
	.word	shadowOAM
	.size	drawGus, .-drawGus
	.align	2
	.global	drawBlake
	.syntax unified
	.arm
	.type	drawBlake, %function
drawBlake:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	lsl	r1, r1, #23
	lsr	r1, r1, #23
	mvn	r1, r1, lsl #17
	str	lr, [sp, #-4]!
	mvn	r1, r1, lsr #17
	mov	lr, #4160
	ldr	r3, .L8
	and	r2, r2, #255
	lsl	ip, r0, #3
	orr	r2, r2, #16384
	add	r0, r3, r0, lsl #3
	strh	lr, [r0, #4]	@ movhi
	strh	r2, [r3, ip]	@ movhi
	strh	r1, [r0, #2]	@ movhi
	ldr	lr, [sp], #4
	bx	lr
.L9:
	.align	2
.L8:
	.word	shadowOAM
	.size	drawBlake, .-drawBlake
	.align	2
	.global	drawBee
	.syntax unified
	.arm
	.type	drawBee, %function
drawBee:
	@ Function supports interworking.
	@ args = 4, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	str	lr, [sp, #-4]!
	ldr	ip, [sp, #4]
	subs	ip, ip, #0
	movne	ip, #1
	ldr	lr, .L12
	add	lr, lr, r3, lsl #2
	ldr	r3, [lr, #16]
	lsl	r1, r1, #23
	lsr	r1, r1, #23
	orr	r1, r1, ip, lsl #12
	orr	ip, r3, #4096
	ldr	r3, .L12+4
	lsl	lr, r0, #3
	and	r2, r2, #255
	strh	r2, [r3, lr]	@ movhi
	orr	r1, r1, #16384
	add	r3, r3, r0, lsl #3
	strh	r1, [r3, #2]	@ movhi
	strh	ip, [r3, #4]	@ movhi
	ldr	lr, [sp], #4
	bx	lr
.L13:
	.align	2
.L12:
	.word	.LANCHOR0
	.word	shadowOAM
	.size	drawBee, .-drawBee
	.align	2
	.global	drawSmallCloud
	.syntax unified
	.arm
	.type	drawSmallCloud, %function
drawSmallCloud:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	lsl	r1, r1, #23
	lsr	r1, r1, #23
	mvn	r1, r1, lsl #17
	str	lr, [sp, #-4]!
	mvn	r1, r1, lsr #17
	mov	lr, #4224
	ldr	r3, .L16
	lsl	ip, r0, #3
	and	r2, r2, #255
	add	r0, r3, r0, lsl #3
	strh	lr, [r0, #4]	@ movhi
	strh	r2, [r3, ip]	@ movhi
	strh	r1, [r0, #2]	@ movhi
	ldr	lr, [sp], #4
	bx	lr
.L17:
	.align	2
.L16:
	.word	shadowOAM
	.size	drawSmallCloud, .-drawSmallCloud
	.align	2
	.global	drawLargeCloud
	.syntax unified
	.arm
	.type	drawLargeCloud, %function
drawLargeCloud:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	lsl	r1, r1, #23
	lsr	r1, r1, #23
	mvn	r1, r1, lsl #18
	mvn	r1, r1, lsr #18
	ldr	r3, .L20
	str	lr, [sp, #-4]!
	and	r2, r2, #255
	ldr	lr, .L20+4
	lsl	ip, r0, #3
	orr	r2, r2, #16384
	add	r0, r3, r0, lsl #3
	strh	lr, [r0, #4]	@ movhi
	strh	r2, [r3, ip]	@ movhi
	strh	r1, [r0, #2]	@ movhi
	ldr	lr, [sp], #4
	bx	lr
.L21:
	.align	2
.L20:
	.word	shadowOAM
	.word	4228
	.size	drawLargeCloud, .-drawLargeCloud
	.section	.rodata
	.align	2
	.set	.LANCHOR0,. + 0
	.type	gusTiles, %object
	.size	gusTiles, 16
gusTiles:
	.word	0
	.word	4
	.word	8
	.word	12
	.type	beeTiles, %object
	.size	beeTiles, 12
beeTiles:
	.word	68
	.word	70
	.word	72
	.ident	"GCC: (devkitARM) 15.2.0"
