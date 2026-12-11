; Ex11: Toggle all P0 bits between high ($FF) and low ($00) using EOR
; P0 is memory-mapped at $E000. Runs continuously without a delay loop.
; Uses only NMOS 6502 instructions.
    ORG $0200

start:
    LDA #$5a

loop:
    EOR #$FF            ; Toggle every bit: $00 <-> $FF
    STA $E000           ; Write the value to P0
    JMP loop
