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
;#CLINE:8
;#CLINE:9
    LDA #$5A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $85
;#CLINE:10
    LDA #$3C
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $86
;#CLINE:11
    LDA $85
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $86
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    AND $72
    STA $72
    LDA $75
    AND $73
    STA $73
    LDA $72
    STA $80
;#CLINE:12
    LDA $85
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $86
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    PLA
    STA $75
    PLA
    STA $74
    LDA $74
    ORA $72
    STA $72
    LDA $75
    ORA $73
    STA $73
    LDA $72
    STA $81
;#CLINE:13
    LDA $85
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $86
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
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
    STA $82
;#CLINE:14
    LDA $85
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    ASL $72
    ROL $73
    LDA $72
    STA $83
;#CLINE:15
    LDA $86
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    LSR $73
    ROR $72
    LSR $73
    ROR $72
    LDA $72
    STA $84
    RTS

