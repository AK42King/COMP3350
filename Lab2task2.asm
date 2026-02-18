
.data
A:      .word 7, 42, 0, 27, 16, 8, 4, 15, 31, 45    # Array A
n:      .word 10                                   # Size of array A

.text
.globl main

main:
    la $a0, A               # Load address of array A
    lw $a1, n               # Load size of array A
    jal sort                # Call sort procedure
    li $v0, 10              # System call code for exit
    syscall                 # Exit program
    
# Procedure to swap elements in the array
swap:
    # Save registers
    addi $sp, $sp, -4
    sw $t0, 0($sp)
    
    lw $t0, 0($a0)          # Load v[k] into $t0
    lw $t1, 4($a0)          # Load v[k+1] into $t1
    sw $t1, 0($a0)          # Store v[k+1] at v[k]
    sw $t0, 4($a0)          # Store v[k] at v[k+1]
    
    # Restore registers
    lw $t0, 0($sp)
    addi $sp, $sp, 4
    jr $ra                  # Return to caller

# Procedure to perform insertion sort
sort:
    addi $sp, $sp, -12      # Allocate space on stack
    sw $ra, 0($sp)          # Save return address
    sw $s0, 4($sp)          # Save $s0
    sw $s1, 8($sp)          # Save $s1

    li $s0, 0               # Initialize i = 0
loop_outer:
    bge $s0, $a1, end_sort  # If i >= n, exit loop_outer

    li $s1, 0               # Initialize j = 0
loop_inner:
    sub $t0, $s0, $s1       # Calculate j = i - 1
    blt $t0, $zero, end_inner  # If j < 0, exit loop_inner
    sll $t1, $t0, 2         # Calculate offset for array access
    add $t1, $a0, $t1       # Calculate address of v[j]
    lw $t2, 0($t1)          # Load v[j] into $t2
    lw $t3, 4($t1)          # Load v[j+1] into $t3
    ble $t2, $t3, end_inner # If v[j] <= v[j+1], exit loop_inner
    jal swap                # Otherwise, swap v[j] and v[j+1]
    addi $s1, $s1, 1        # Increment j
    j loop_inner            # Repeat loop_inner

end_inner:
    addi $s0, $s0, 1        # Increment i
    j loop_outer            # Repeat loop_outer

end_sort:
    lw $ra, 0($sp)          # Restore return address
    lw $s0, 4($sp)          # Restore $s0
    lw $s1, 8($sp)          # Restore $s1
    addi $sp, $sp, 12       # Deallocate space on stack
    jr $ra                  # Return to caller
    