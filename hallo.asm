section .data
    msg db "Hello, Assembly!", 10  ; মেসেজ এবং শেষে নিউলাইন (10)
    len equ $ - msg                ; মেসেজের দৈর্ঘ্য হিসাব করা

section .text
    global _start

_start:
    ; স্ক্রিনে লেখা প্রিন্ট করা (sys_write)
    mov rax, 1          ; syscall নম্বর 1 (sys_write)
    mov rdi, 1          ; ফাইল ডেস্ক্রিপ্টর 1 (stdout / স্ক্রিন)
    mov rsi, msg        ; মেসেজের মেমোরি অ্যাড্রেস
    mov rdx, len        ; মেসেজের দৈর্ঘ্য
    syscall             ; কার্নেলকে কল করা

    ; প্রোগ্রাম বন্ধ করা (sys_exit)
    mov rax, 60         ; syscall নম্বর 60 (sys_exit)
    xor rdi, rdi        ; এক্সিট কোড 0 (rdi = 0)
    syscall