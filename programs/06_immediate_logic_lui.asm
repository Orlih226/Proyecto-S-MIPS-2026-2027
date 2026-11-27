# Cubre: andi/ori con bit 15 del inmediato=1 y lui con bit 15=1.
.text
main:
    lui  $t0, 0x8001
    andi $t1, $t0, 0x8001   # extensión con ceros
    ori  $t2, $zero, 0x8001 # extensión con ceros
    srl  $a0, $t1, 31
    addi $a0, $a0, 48
    li   $v0, 11
    syscall
    srl  $a0, $t2, 15
    andi $a0, $a0, 1
    addi $a0, $a0, 48
    li   $v0, 11
    syscall
    srl  $a0, $t0, 31
    addi $a0, $a0, 48
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall
