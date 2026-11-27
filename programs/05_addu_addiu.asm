# Cubre: addiu y addu; li y move generan estas instrucciones en MARS.
.text
main:
    li   $t0, 6
    move $t1, $t0
    addu $t2, $t0, $t1      # 12
    addiu $t3, $zero, 5
    addiu $t4, $t3, -2      # 3
    addi $a0, $t4, 48
    li   $v0, 11
    syscall
    addi $a0, $t2, 36       # 48 ('0') + 12 = '0' (modulo ASCII no; muestra '0')
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall
