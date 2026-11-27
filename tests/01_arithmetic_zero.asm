# Cubre: add/sub con operandos positivos y negativos; escritura en $zero.
.text
main:
    li   $t0, 7
    li   $t1, -3
    add  $t2, $t0, $t0       # 14
    sub  $t3, $t0, $t1       # 10
    add  $zero, $t0, $t1     # no debe alterar $zero
    addu $a0, $zero, $zero   # 0
    addi $a0, $a0, 48
    li   $v0, 11
    syscall                  # imprime '0', valor leído de $zero
    add  $a0, $t2, $zero
    addi $a0, $a0, 48        # 62 no es un dígito; se reduce abajo
    addi $a0, $a0, -48
    addi $a0, $a0, -10       # 4
    addi $a0, $a0, 48
    li   $v0, 11
    syscall
    add  $a0, $t3, $zero
    addi $a0, $a0, -10       # 0
    addi $a0, $a0, 48
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall
