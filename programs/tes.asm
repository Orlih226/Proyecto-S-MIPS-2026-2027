.text
.globl main

main:

# ==========================
# FFFFFFFF
# ==========================
addi $a0,$zero,-1
jal print_hex
jal newline

# ==========================
# FFFF8000
# ==========================
addi $a0,$zero,-32768
jal print_hex
jal newline

# ==========================
# (-10)+(-20)=FFFFFFE2
# ==========================
addi $t0,$zero,-10
addi $a0,$t0,-20
jal print_hex
jal newline

# ==========================
# (-5)+10=00000005
# ==========================
addi $t0,$zero,-5
addi $a0,$t0,10
jal print_hex
jal newline

# ==========================
# slti -5,-2 => 1
# ==========================
addi $t0,$zero,-5
slti $a0,$t0,-2
jal print_hex
jal newline

# ==========================
# slti -2,-5 => 0
# ==========================
addi $t0,$zero,-2
slti $a0,$t0,-5
jal print_hex
jal newline

# ==========================
# slti 7,-1 => 0
# ==========================
addi $t0,$zero,7
slti $a0,$t0,-1
jal print_hex
jal newline

# ==========================
# slti -1,7 => 1
# ==========================
addi $t0,$zero,-1
slti $a0,$t0,7
jal print_hex
jal newline

li $v0,10
syscall


# ====================================================
# print_hex
#
# Entrada:
#   $a0 = valor a imprimir
#
# Salida:
#   imprime 8 dígitos hexadecimales
# ====================================================
print_hex:

move $t0,$a0
li   $t1,8

hex_loop:

srl  $t2,$t0,28      # nibble superior

slti $t3,$t2,10
beq  $t3,$zero,letter

addi $a0,$t2,48      # '0'
j emit

letter:
addi $a0,$t2,55      # 'A'-10

emit:
li   $v0,11
syscall

sll  $t0,$t0,4
addi $t1,$t1,-1
bne  $t1,$zero,hex_loop

jr $ra


# ====================================================
# newline
# ====================================================
newline:
li $a0,10
li $v0,11
syscall
jr $ra