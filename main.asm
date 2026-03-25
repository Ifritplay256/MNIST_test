format ELF64 executable 3
entry start
segment readable writeable

train_images:
    file 'train-images-idx3-ubyte'
train_labels:
    file 'train-labels-idx1-ubyte'

ASCII_Palette: db ' ', '.', '-', '=', 'o', '#', '%', '@', 10

current_label rb 1

segment executable

macro print msg, msg_len{
    mov eax, 1
    mov edi, 1
    lea rsi, [msg]
    mov edx, msg_len
    syscall
}

exit:
    mov rax, 60
    mov rdi, 1
    syscall

start:
mov r8, 28

loop_y:
mov r9, 28

loop_x:
xor rbx, rbx

mov rax, r8
mov rcx, 28
sub rcx, rax
mov rax, rcx
dec rax
imul rax, 28

mov rbx, r9
mov rcx, 28
sub rcx, rbx
mov rbx, rcx

add rbx, rax
add rbx, 16

xor r15, r15

mov rax, image*784

mov r15b, byte [train_images+rbx+rax]

shr r15, 5

mov r10, r15
add r10, ASCII_Palette
dec r9

mov eax, 1
mov edi, 1
lea rsi, [r10]
mov edx, 1
syscall

mov rax, ASCII_Palette+8
cmovz r10, rax

mov eax, 1
mov edi, 1
lea rsi, [r10]
mov edx, 1
syscall

inc r9
dec r9

jnz loop_x

dec r8
jnz loop_y

mov rax, [train_labels+image+8]
add rax, 48
mov byte [current_label], al
print current_label, 1

mov eax, 1
mov edi, 1
lea rsi, [ASCII_Palette+8]
mov edx, 1
syscall

jmp exit

image = 3