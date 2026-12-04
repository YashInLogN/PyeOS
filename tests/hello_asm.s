.global _start
.text 

_start:
	MOV x0, #1
	adr x1, msg
	MOV x2, #14
	MOV x8, #64
	svc #0

	MOV x0, #0
	MOV x8, #93
	svc #0

msg: .ascii "Hello, PyeOS!\n"
