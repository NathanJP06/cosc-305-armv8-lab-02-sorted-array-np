// x0=array, x1=length, x2=capacity, x3=value -> x0=new length/-1 duplicate/-2 full.
.text
.global insert
.type insert, %function
insert:
    // Save arguments and the return address across helper calls.
    sub sp, sp, #64
    stp x19, x20, [sp, #0]
    stp x21, x22, [sp, #16]
    stp x23, x24, [sp, #32]
    stp x29, x30, [sp, #48]

    mov x19, x0
    mov x20, x1
    mov x21, x2
    mov x22, x3

    // Find the insertion position, then check duplicate and capacity cases.
    mov x2, x22
    bl find_position
    mov x23, x0

    cmp x23, x20
    b.ge .Linsert_capacity
    lsl x24, x23, #3
    ldr x24, [x19, x24]
    cmp x24, x22
    b.eq .Linsert_duplicate

.Linsert_capacity:
    cmp x20, x21
    b.ge .Linsert_full

    mov x0, x19
    mov x1, x23
    mov x2, x20
    bl shift_right

    lsl x24, x23, #3
    str x22, [x19, x24]
    add x0, x20, #1
    b .Linsert_restore

.Linsert_duplicate:
    mov x0, #-1
    b .Linsert_restore

.Linsert_full:
    mov x0, #-2

.Linsert_restore:
    ldp x19, x20, [sp, #0]
    ldp x21, x22, [sp, #16]
    ldp x23, x24, [sp, #32]
    ldp x29, x30, [sp, #48]
    add sp, sp, #64
    ret
.size insert, .-insert
.section .note.GNU-stack,"",@progbits
