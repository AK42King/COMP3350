.data
A:      .word 21, 50, 63, 72, 0, 95, 11, 28, 4, 5, 16, 7   # Array A
n:      .word 12                                           # Size of array A

.text
.globl main

main:
    # Initialize variables i, j, and v
    la $t5, A               # Load address of array A into $t5
    lw $t0, n               # Load size of array A into $t0
    addi $t0, $t0, -1       # Adjust size to get last index
    li $t1, 1               # Initialize i = 1
    li $t7, 4               # Size of each element in bytes

outer_loop:
    bgt $t1, $t0, end_for   # If i > n, exit outer loop

    subi $t2, $t1, 1        # Initialize j = i - 1
    mul $t4, $t1, $t7       # Calculate offset for A[i]
    add $t4, $t5, $t4       # Calculate address of A[i]
    lw $t3, 0($t4)          # Load v = A[i]

inner_loop:
    blt $t2, $zero, end_while  # If j < 0, exit inner loop

    mul $t4, $t2, $t7       # Calculate offset for A[j]
    add $t4, $t5, $t4       # Calculate address of A[j]
    lw $t6, 0($t4)          # Load A[j]
    ble $t6, $t3, end_while # If A[j] <= v, exit inner loop

    sw $t6, 4($t4)          # A[j+1] = A[j]
    subi $t2, $t2, 1        # Decrement j
    j inner_loop            # Repeat inner loop

end_while:
    mul $t4, $t2, $t7       # Calculate offset for A[j+1]
    add $t4, $t5, $t4       # Calculate address of A[j+1]
    sw $t3, 4($t4)          # A[j+1] = v

    addi $t1, $t1, 1        # Increment i
    j outer_loop            # Repeat outer loop

end_for:
    li $v0, 10              # System call code for exit
    syscall                 # Exit program