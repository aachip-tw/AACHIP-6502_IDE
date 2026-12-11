; Ex01: Basic Load, Store & Register Transfers
    ORG $0200

start:
    LDA #$42
    TAX
    INX
    TAY
    INY
    STA $00
    STX $01
    STY $02
    STA $0300
halt:
    JMP halt
