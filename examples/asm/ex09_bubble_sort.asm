; Ex09: Bubble Sort on Zero Page ($60-$65)
    ORG $0200

start:
    LDX #$00
init_loop:
    LDA init_data,X
    STA $60,X
    INX
    CPX #$06
    BNE init_loop

    LDY #$05        ; outer passes
outer:
    LDX #$00
inner:
    LDA $60,X
    CMP $61,X
    BCC no_swap
    BEQ no_swap
    PHA
    LDA $61,X
    STA $60,X
    PLA
    STA $61,X
no_swap:
    INX
    CPX #$05
    BNE inner
    DEY
    BNE outer
halt:
    JMP halt

init_data:
    DB $32, $07, $19, $03, $2A, $01
