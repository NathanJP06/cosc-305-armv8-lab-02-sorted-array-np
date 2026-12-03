// x0=array, x1=length, x2=value -> x0=new length/-1 missing.
.text
.global delete
.type delete, %function
delete:
    // Save arguments and the return address across helper calls.
    sub sp, sp, #48
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x29, x30, [sp, #32]

    mov x19, x0
    mov x20, x1
    mov x21, x2

    // Find the position and require an exact value match.
    mov x2, x21
    bl find_position
    mov x22, x0

    cmp x22, x20
    b.ge .Ldelete_missing

    lsl x3, x22, #3
    ldr x3, [x19, x3]
    cmp x3, x21
    b.ne .Ldelete_missing

    mov x0, x19
    add x1, x22, #1
    mov x2, x20
    bl shift_left

    sub x0, x20, #1
    b .Ldelete_restore

.Ldelete_missing:
    mov x0, #-1

.Ldelete_restore:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x29, x30, [sp, #32]
    add sp, sp, #48
    ret
.size delete, .-delete
.section .note.GNU-stack,"",@progbits
