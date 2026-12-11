; Ex07: Indexed Lookup Table (LDA table,X & DB)
    ORG $0200

start:
    LDX #$00
copy_loop:
    LDA squares,X
    STA $0300,X
    INX
    CPX #$08
    BNE copy_loop
halt:
    JMP halt

squares:
    DB $00, $01, $04, $09, $10, $19, $24, $31
