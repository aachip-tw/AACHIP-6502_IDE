; Ex02: 16-bit Addition & Subtraction (CLC/ADC, SEC/SBC)
    ORG $0200

start:
    ; $1234 + $0150 = $1384 -> stored at $10-$11
    CLC
    LDA #$34
    ADC #$50
    STA $10
    LDA #$12
    ADC #$01
    STA $11

    ; $1384 - $0090 = $12F4 -> stored at $12-$13
    SEC
    LDA $10
    SBC #$90
    STA $12
    LDA $11
    SBC #$00
    STA $13
halt:
    JMP halt
