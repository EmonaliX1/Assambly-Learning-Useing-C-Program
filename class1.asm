section .text
    global _start

_start:
    mov rax , 15
    mov rbx , 25
    mov rdi , rbx

    mov rax , 60
    syscall