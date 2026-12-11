; Ex05: Bit Shift & Rotate (ASL, LSR, ROL, ROR)
    ORG $0200

start:
    LDA #$81
    ASL A           ; A = $02, C = 1
    STA $30
    ROL A           ; A = $05, C = 0
    STA $31
    LSR A           ; A = $02, C = 1
    STA $32
    ROR A           ; A = $81, C = 0
    STA $33
halt:
    JMP halt
