; =============================================================
; Generated NMOS 6502 Assembly by 6502 C Compiler
; (Supports Multi-Dimensional Arrays, Structs, 16-bit Math)
; =============================================================
    ORG $0200
_crt0_start:
    SEI
    CLD
    LDX #$FF
    TXS
    JSR _main
_halt_loop:
    JMP _halt_loop

_main:
;#CLINE:11
;#CLINE:12
    LDA #$55
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
;#CLINE:13
    LDA $80
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    LDA $72
    STA $1000
;#CLINE:14
    LDA $80
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$FF
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    EOR $72
    STA $72
    LDA $75
    EOR $73
    STA $73
    LDA $72
    STA $1001
;#CLINE:15
    LDA $1000
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $1002
;#CLINE:16
    LDA $1001
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    LDX $74
    STX $72
    STA $74
    LDA $73
    LDX $75
    STX $73
    STA $75
    CLC
    LDA $72
    ADC $74
    STA $72
    LDA $73
    ADC $75
    STA $73
    LDA $72
    STA $1003
    RTS

