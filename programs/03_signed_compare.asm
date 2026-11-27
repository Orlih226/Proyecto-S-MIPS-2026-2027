# Cubre: slt/slti con resultados 1 y 0; comparación con signo y negativo.
.text
main:
    li   $t0, -2
    li   $t1, 1
    slt  $t2, $t0, $t1       # 1
    slt  $t3, $t1, $t0       # 0
    slti $t4, $t0, -1        # 1
    slti $t5, $t1, 0         # 0
    addi $a0, $t2, 48
    li   $v0, 11
    syscall
    addi $a0, $t3, 48
    addi $a0, $a0, 0
    li   $v0, 11
    syscall
    addi $a0, $t4, 48
    li   $v0, 11
    syscall
    addi $a0, $t5, 48
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall
