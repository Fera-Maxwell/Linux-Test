; hello.asm
; A basic Hello World in x86_64 assembly (NASM syntax)
; Runs as a normal Linux program — not a bootloader yet

; ──────────────────────────────────────────────
; The .data section holds things that don't change
; Think of it as: "here is my data, stored in memory"
; ──────────────────────────────────────────────
section .data
    msg db "Hello, World!", 0x0A, "I am gay!" ; 0x0A is a newline character
    len equ $ - msg                           ; $ means "current position", so len = length of msg

; ──────────────────────────────────────────────
; The .text section holds your actual code
; ──────────────────────────────────────────────
section .text
    global _start                  ; _start is where Linux looks to begin running your program

_start:
    ; --- Write "Hello, World!" to the screen ---
    mov rax, 1                     ; syscall number 1 = write
    mov rdi, 1                     ; file descriptor 1 = stdout (the screen)
    mov rsi, msg                   ; pointer to the message we want to print
    mov rdx, len                   ; how many bytes to write
    syscall                        ; tell the kernel to do it

    ; --- Exit the program cleanly ---
    mov rax, 60                    ; syscall number 60 = exit
    mov rdi, 0                     ; exit code 0 = success
    syscall                        ; tell the kernel to do it
