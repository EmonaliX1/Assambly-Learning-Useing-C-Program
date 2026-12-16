section .text
    global _start

_start:
    mov rax , 1 
    mov rdi , 1 
    lea rsi , [localhost]
    mov rdx , localLn
    syscall

    mov rax , 1 
    mov rdi , 1 
    lea rsi , [message]
    mov rdx , mesLn
    syscall
    
    mov rax , 60
    xor rdi , rdi
    syscall 



section .data
    localhost db "hello world "  , 10
    localLn equ $ - localhost

    message db "what is your name boy " , 10 
    mesLn equ $ - message