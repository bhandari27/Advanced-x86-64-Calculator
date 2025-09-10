# Filename: calculator.s
# Purpose: Multiplies two non-negative integers using recursion and stack ops

.globl lessThan
.globl plus
.globl minus
.globl mul


# Description: compares two integers x and y passed in registers %edi and %esi. It returns 1 in %eax if x is less than y, otherwise it returns 0.
# isLess: returns 1 if x < y, else returns 0
# Arguments:
# x -> %edi
# y -> %esi
# Returns: 1 in %eax if x < y, otherwise 0

lessThan:
    xorl    %eax, %eax           # clear eax to return 0 by default
    cmpl    %esi, %edi           # compare x to y
    setl    %al                  # set low byte of eax to 1 if x < y
    ret



# Description: Performs integer addition
# plus: adds two numbers x and y
# Inputs: x is in %edi, y is in %esi
# Output: result (x + y) is stored in %rax

plus:
    lea     (%rdi, %rsi), %rax   # result = x + y using address calculation
    ret



# Description: Performs integer subtraction
# minus: subtracts y from x
# Inputs: x is in %edi, y is in %esi
# Output: result (x - y) is stored in %rax

minus:
    movl    %edi, %eax      # move x to eax
    subl    %esi, %eax      # eax = x - y
    cltq                   # sign-extend eax to rax
    ret



mul: # performs integer multiplication - when both operands are non-negative!
# x in edi, y in esi
# Requirements:
# - cannot use imul* instruction
# - you must use recursion (no loop) and the stack

    # BASE CASE: If y == 0, return 0 immediately
    testl %esi, %esi          # Check if multiplier (y) is zero
    jz .mul_return_zero       # If y == 0, jump to return 0 case

    # RECURSIVE CASE: Compute x + mul(x, y-1)
    pushq %rdi                # Save x on stack
    pushq %rsi                # Save y on stack

    decl %esi                 # Decrement y for recursive call (y = y-1)
    call mul                  # Recursive call: compute mul(x, y - 1)

    popq %rsi                 # Get original y back from stack
    popq %rdi                 # Get original x back from stack

    addl %edi, %eax           # Add x to recursive result (x*y = x + x*(y-1))
    ret

.mul_return_zero:
    xorl %eax, %eax           # Return 0
    ret
