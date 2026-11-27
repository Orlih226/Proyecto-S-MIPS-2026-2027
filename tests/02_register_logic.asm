# Cubre: and y or con unos en los 16 bits altos.
.text
main:
    lui  $t0, 0xF0F0
    ori  $t0, $t0, 0x000F
    lui  $t1, 0x0FF0
    ori  $t1, $t1, 0x00F0
    and  $t2, $t0, $t1
    or   $t3, $t0, $t1
    srl  $a0, $t2, 24
    andi $a0, $a0, 15
    addi $a0, $a0, 48
    li   $v0, 11
    syscall
    srl  $a0, $t3, 28
    andi $a0, $a0, 15
    addi $a0, $a0, 48
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall
