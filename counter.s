.data
num: .word 0x12345678
count: .word 0

.text
.globl main
main:
    la x10,num
    lw x5,0(x10)
    li x6,0
loop:
    beq x5, x0, done
    andi x7,x5,1
    add x6,x6,x7
    srli x5,x5,1
    j loop
done:
    la x11, count
    sw x6,0(x11)
    nop
    