
BITS 16
ORG 0x7C00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    ; Clear the screen
    mov ax, 0x0003
    int 0x10

    ; Print Lindows 3.1 startup message
    mov si, message

print:
    lodsb
    cmp al, 0
    je halt

    mov ah, 0x0E
    mov bh, 0
    int 0x10
    jmp print

halt:
    cli
.loop:
    hlt
    jmp .loop

message:
    db 'Lindows 3.1 MBR bootloader', 13, 10
    db 'Boot sector loaded successfully.', 0

; Pad boot code to 446 bytes.
times 446-($-$$) db 0

; Four empty partition entries (64 bytes).
times 64 db 0

; MBR signature.
dw 0xAA55
