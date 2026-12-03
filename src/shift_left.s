// x0=array, x1=from, x2=to; move [from,to) one slot left, copying forward.
.text
.global shift_left
.type shift_left, %function
shift_left:
    // Copy forward to close the deleted slot.
    cmp x1, x2
    b.ge .Lshift_left_done

    mov x3, x1
.Lshift_left_loop:
    cmp x3, x2
    b.ge .Lshift_left_done

    lsl x4, x3, #3
    ldr x5, [x0, x4]
    sub x4, x4, #8
    str x5, [x0, x4]

    add x3, x3, #1
    b .Lshift_left_loop

.Lshift_left_done:
    ret
.size shift_left, .-shift_left
.section .note.GNU-stack,"",@progbits
