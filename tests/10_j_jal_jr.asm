# Cubre: j; jal y jr con procedimiento no hoja y $ra guardado en pila.
.text
main:
    jal  outer
    j    done
outer:
    addi $sp, $sp, -4
    sw   $ra, 0($sp)
    jal  inner
    lw   $ra, 0($sp)
    addi $sp, $sp, 4
    jr   $ra
inner:
    addi $v0, $zero, 11
    addi $a0, $zero, 49
    syscall                 # imprime el valor calculado: ASCII '1'
    jr   $ra
done:
    addi $v0, $zero, 10
    syscall
