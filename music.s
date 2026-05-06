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
	.file	"music.c"
	.text
	.align	2
	.global	initMusic
	.syntax unified
	.arm
	.type	initMusic, %function
initMusic:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	push	{r4, lr}
	ldr	r3, .L4
	mov	r2, #1
	ldr	r1, [r3]
	ldr	r0, .L4+4
	ldr	r3, .L4+8
	mov	lr, pc
	bx	r3
	pop	{r4, lr}
	bx	lr
.L5:
	.align	2
.L4:
	.word	bgMusic_length
	.word	bgMusic_data
	.word	playSoundA
	.size	initMusic, .-initMusic
	.align	2
	.global	stopMusic
	.syntax unified
	.arm
	.type	stopMusic, %function
stopMusic:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 0
	@ frame_needed = 0, uses_anonymous_args = 0
	@ link register save eliminated.
	mov	r3, #0
	mov	r2, #67108864
	ldr	r0, .L7
	ldr	r1, .L7+4
	str	r3, [r0, #8]
	strh	r3, [r1, #2]	@ movhi
	str	r3, [r2, #196]
	bx	lr
.L8:
	.align	2
.L7:
	.word	soundA
	.word	67109120
	.size	stopMusic, .-stopMusic
	.ident	"GCC: (devkitARM) 15.2.0"
