; Ex06: Subroutine Call (JSR / RTS) & Stack (PHA / PLA)
    ORG $0200

start:
    LDX #$FF
    TXS             ; Init Stack Pointer = $FF
    LDA #$10
    JSR add_five
    PHA
    LDA #$20
    JSR add_five
    STA $40         ; $25
    PLA
    STA $41         ; $15
halt:
    JMP halt

add_five:
    CLC
    ADC #$05
    RTS
