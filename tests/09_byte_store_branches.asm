# Cubre: sb en offsets 0,1,2,3 preservando los demás bytes; beq/bne
# tomados y no tomados; incluye un bne tomado hacia atrás.
.data
.align 2
word: .word 0x11223344
.text
main:
    la   $t0, word
    li   $t1, 0x55
    sb   $t1, 0($t0)
    li   $t1, 0x66
    sb   $t1, 1($t0)
    li   $t1, 0x77
    sb   $t1, 2($t0)
    li   $t1, 0x08
    sb   $t1, 3($t0)
    lw   $t2, 0($t0)        # debe quedar 0x08776655
    li   $t3, 0
    beq  $t3, $zero, taken  # tomado
    addi $t4, $zero, 9      # no se ejecuta
taken:
    bne  $t3, $zero, wrong  # no tomado
    addi $t3, $t3, 1
    addi $t4, $zero, 0
loop:
    addi $t4, $t4, 1
    slti $t5, $t4, 2
    bne  $t5, $zero, loop   # tomado hacia atrás
    beq  $t3, $zero, wrong  # no tomado
    li   $t5, 0x08776655
    beq  $t2, $t5, correct
    addi $a0, $zero, 48     # imprime '0' si algún byte no coincide
    j    print
correct:
    addi $a0, $zero, 49     # imprime '1' si los cuatro bytes coinciden
print:
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall
wrong:
    addi $a0, $zero, 48
    li   $v0, 11
    syscall
    li   $v0, 10
    syscall
