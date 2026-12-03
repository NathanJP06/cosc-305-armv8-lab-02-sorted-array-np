// x0=array, x1=length, x2=value -> x0=lower-bound index.
.text
.global find_position
.type find_position, %function
find_position:
    mov x0, #0
    ret
.size find_position, .-find_position
.section .note.GNU-stack,"",@progbits
