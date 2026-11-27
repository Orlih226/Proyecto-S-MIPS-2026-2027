# Cubre: lb/lbu sobre byte con bit 7=1 en dos posiciones distintas.
.data
.align 2
bytes: .word 0x00008080
.text
main:
    la   $t0, bytes
    lb   $t1, 0($t0)        # -128
    lbu  $t2, 1($t0)       # 128
    addi $a0, $t2, -80      # 48 ('0')
    li   $v0, 11
    syscall
    slt  $a0, $t1, $zero    # 1: lb sign-extends
    addi $a0, $a0, 48
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall
