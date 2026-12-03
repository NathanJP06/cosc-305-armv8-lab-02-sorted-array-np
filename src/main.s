// Insert 5, then delete 0; update demo_length after each success; return 0.
.text
.global main
.type main, %function
main:
    // Preserve registers while running the demo insert and delete.
    sub sp, sp, #32
    stp x19, x20, [sp, #0]
    stp x29, x30, [sp, #16]

    ldr x19, =demo_array
    ldr x20, =demo_length
    ldr x1, [x20]

    mov x0, x19
    ldr x2, =demo_capacity
    ldr x2, [x2]
    mov x3, #5
    bl insert
    str x0, [x20]

    mov x19, x0
    ldr x0, =demo_array
    mov x1, x19
    mov x2, #0
    bl delete
    str x0, [x20]

    mov x0, #0
    ldp x19, x20, [sp, #0]
    ldp x29, x30, [sp, #16]
    add sp, sp, #32
    ret
.size main, .-main
.section .note.GNU-stack,"",@progbits

.data
.balign 8
.global demo_array, demo_length, demo_capacity
demo_array: .quad -4, 0, 9, 0, 0, 0, 0, 0
demo_length: .quad 3
demo_capacity: .quad 8
