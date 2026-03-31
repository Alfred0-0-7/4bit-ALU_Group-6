# -------------------------------
# MODULE 4: MEMORY (Input from memory)
# -------------------------------

.data
A: .word 5          # Input A in memory
B: .word 3          # Input B in memory
RESULT: .word 0     # Output location

.text
.globl main

main:

# -------------------------------
# FETCH (Module 3)
# Load values from memory
# -------------------------------
la x1, A            # address of A
lw x2, 0(x1)        # x2 = A

la x3, B            # address of B
lw x4, 0(x3)        # x4 = B

# -------------------------------
# DECODE (Control Unit Simulation)
# opcode in x10
# -------------------------------
addi x10, x0, 2     # Change this value:
                    # 0=ADD, 1=SUB, 2=AND, 3=OR, 4=XOR

                    # -------------------------------
                    # CONTROL UNIT (Branching)
                    # -------------------------------
                    beq x10, x0, ADD_OP

                    addi x11, x0, 1
                    beq x10, x11, SUB_OP

                    addi x11, x0, 2
                    beq x10, x11, AND_OP

                    addi x11, x0, 3
                    beq x10, x11, OR_OP

                    addi x11, x0, 4
                    beq x10, x11, XOR_OP

                    j END

                    # -------------------------------
                    # EXECUTE (ALU - Module 3)
                    # -------------------------------
                    ADD_OP:
                    add x5, x2, x4
                    j STORE

                    SUB_OP:
                    sub x5, x2, x4
                    j STORE

                    AND_OP:
                    and x5, x2, x4
                    j STORE

                    OR_OP:
                    or x5, x2, x4
                    j STORE

                    XOR_OP:
                    xor x5, x2, x4
                    j STORE

                    # -------------------------------
                    # WRITE BACK (Memory - Module 4)
                    # -------------------------------
                    STORE:
                    la x6, RESULT       # address of RESULT
                    sw x5, 0(x6)        # store result in memory

                    # -------------------------------
                    # END
                    # -------------------------------
                    END:
                    addi x7, x5, 0      # also keep result in register