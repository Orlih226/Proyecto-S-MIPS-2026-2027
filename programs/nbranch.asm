main:
addi $v0,$zero,11
addi $a0,$zero,65
syscall
beq $t0,$t1,equal

fin:
addi $a0,$zero,70
syscall
addi $v0,$zero,10
syscall

equal:
addi $a0,$zero,66
syscall
addi $t1,$zero,10
bne $t1,$zero,nonequal1

nonequal:
addi $a0,$zero,69
syscall
beq $zero,$t5,fin

equal1:
addi $a0,$zero,68
syscall
bne $t0,$t2,nonequal

nonequal1:
addi $a0,$zero,67
syscall
addi $t0,$t0,10
beq $t0,$t1,equal1