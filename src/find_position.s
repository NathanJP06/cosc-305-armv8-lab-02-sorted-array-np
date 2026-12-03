// x0=array, x1=length, x2=value -> x0=lower-bound index.
.text
.global find_position
.type find_position, %function
find_position:
    // Search from index 0 until the first value is not less than the target.
    mov x3, #0
.Lfind_loop:
    cmp x3, x1
    b.ge .Lfind_end
    lsl x4, x3, #3
    ldr x5, [x0, x4]
    cmp x5, x2
    b.ge .Lfind_found
    add x3, x3, #1
    b .Lfind_loop
.Lfind_found:
    mov x0, x3
    ret
.Lfind_end:
    mov x0, x1
    ret
.size find_position, .-find_position
.section .note.GNU-stack,"",@progbits
