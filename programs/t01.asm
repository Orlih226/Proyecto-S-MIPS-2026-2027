.text
.globl main

main:

# ==========================
# Caso 1
# (-5)+(-10)
# FFFFFFE9
# ==========================

addi $t0,$zero,-5
addi $t1,$zero,-10
add  $a0,$t0,$t1

jal print_hex
jal newline


# ==========================
# Caso 2
# 20-50
# FFFFFFE2
# ==========================

addi $t0,$zero,20
addi $t1,$zero,50
sub  $a0,$t0,$t1

jal print_hex
jal newline


# ==========================
# Caso 3
# AND
# FFFFFFF0 & 0000000F
# =00000000
# ==========================

addi $t0,$zero,-16
addi $t1,$zero,15
and  $a0,$t0,$t1

jal print_hex
jal newline


# ==========================
# Caso 4
# OR
# FFFFFFF0 | 0000000F
# =FFFFFFFF
# ==========================

addi $t0,$zero,-16
addi $t1,$zero,15
or   $a0,$t0,$t1

jal print_hex
jal newline


# ==========================
# Caso 5
# SLT signed
# -5 < 7
# =1
# ==========================

addi $t0,$zero,-5
addi $t1,$zero,7
slt  $a0,$t0,$t1

jal print_hex
jal newline


# ==========================
# Caso 6
# SLT signed
# 7 < -5
# =0
# ==========================

addi $t0,$zero,7
addi $t1,$zero,-5
slt  $a0,$t0,$t1

jal print_hex
jal newline


# ==========================
# Caso 7
# SLTI
# -100 < -50
# =1
# ==========================

addi $t0,$zero,-100
slti $a0,$t0,-50

jal print_hex
jal newline


# ==========================
# Caso 8
# SLTI
# -50 < -100
# =0
# ==========================

addi $t0,$zero,-50
slti $a0,$t0,-100

jal print_hex
jal newline


# ==========================
# Caso 9
#
# ((-10+5)-(-20))
#
# =15
#
# Usa add + sub + addi
# ==========================

addi $t0,$zero,-10
addi $t1,$zero,5
add  $t2,$t0,$t1

addi $t3,$zero,-20
sub  $a0,$t2,$t3

jal print_hex
jal newline


# ==========================
# Caso 10
#
# (-1 AND -32768)
#
# =FFFF8000
# ==========================

addi $t0,$zero,-1
addi $t1,$zero,-32768
and  $a0,$t0,$t1

jal print_hex
jal newline


# ==========================
# Caso 11
#
# (-32768 OR 15)
#
# =FFFF800F
# ==========================

addi $t0,$zero,-32768
addi $t1,$zero,15
or   $a0,$t0,$t1

jal print_hex
jal newline


li $v0,10
syscall


###################################################
# print_hex
###################################################

print_hex:

move $t0,$a0
li   $t1,8

loop_hex:

srl  $t2,$t0,28

slti $t3,$t2,10
beq  $t3,$zero,letter

addi $a0,$t2,48
j emit

letter:
addi $a0,$t2,55

emit:
li   $v0,11
syscall

sll  $t0,$t0,4
addi $t1,$t1,-1
bne  $t1,$zero,loop_hex

jr $ra


###################################################
# newline
###################################################

newline:

li $a0,10
li $v0,11
syscall
jr $ra