; Ex04: Loop Sum (1 + 2 + ... + 10 = 55 = $37)
    ORG $0200

start:
    LDA #$00
    STA $10         ; sum = 0
    LDX #$0A        ; counter = 10
loop:
    CLC
    TXA
    ADC $10
    STA $10
    DEX
    BNE loop
halt:
    JMP halt
