# Cubre: sll/srl con shamt=0 y distinto de 0; srl de negativo; addi negativo.
.text
main:
    li   $t0, -8
    sll  $t1, $t0, 0
    sll  $t2, $t0, 1
    srl  $t3, $t0, 0
    srl  $t4, $t0, 4       # entran ceros
    addi $t5, $zero, -3
    addi $a0, $t5, 51      # 48 ('0') tras -3 + 51
    li   $v0, 11
    syscall
    srl  $a0, $t4, 28
    addi $a0, $a0, 48
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall
