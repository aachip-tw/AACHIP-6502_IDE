; Ex03: BCD Decimal Mode Arithmetic (SED / CLD)
    ORG $0200

start:
    SED             ; Enable Decimal mode
    CLC
    LDA #$48        ; 48 (BCD)
    ADC #$37        ; + 37 (BCD) = 85 (BCD)
    STA $20
    CLD             ; Restore Binary mode
halt:
    JMP halt
