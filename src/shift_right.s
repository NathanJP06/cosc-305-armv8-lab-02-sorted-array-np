// x0=array, x1=from, x2=to; move [from,to) one slot right, copying backward.
.text
.global shift_right
.type shift_right, %function
shift_right:
    // Copy backward so each source value is read before it is overwritten.
    cmp x1, x2
    b.ge .Lshift_right_done

    mov x3, x2
.Lshift_right_loop:
    cmp x3, x1
    b.le .Lshift_right_done

    sub x3, x3, #1
    lsl x4, x3, #3
    ldr x5, [x0, x4]
    add x4, x4, #8
    str x5, [x0, x4]
    b .Lshift_right_loop

.Lshift_right_done:
    ret
.size shift_right, .-shift_right
.section .note.GNU-stack,"",@progbits
