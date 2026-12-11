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
;#CLINE:10
;#CLINE:11
    LDA #$7B
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
;#CLINE:12
    LDA #$07
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $88
    LDA $73
    STA $89
;#CLINE:13
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $88
    STA $72
    LDA $89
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
    JSR __rt_mul16
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:14
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$0A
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
    JSR __rt_div16
    LDA $72
    STA $82
    LDA $73
    STA $83
;#CLINE:15
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$0A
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
    JSR __rt_div16
    LDA $74
    STA $72
    LDA $75
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
    RTS

__rt_mul16:
    PHA
    LDA #$00
    STA $78
    PLA
    PHA
    LDA #$00
    STA $79
    PLA
    LDX #$10
__rt_mul_loop:
    LSR $75
    ROR $74
    BCC __rt_mul_skip
    CLC
    LDA $78
    ADC $72
    STA $78
    LDA $79
    ADC $73
    STA $79
__rt_mul_skip:
    ASL $72
    ROL $73
    DEX
    BNE __rt_mul_loop
    LDA $78
    STA $72
    LDA $79
    STA $73
    RTS

__rt_div16:
    PHA
    LDA #$00
    STA $78
    PLA
    PHA
    LDA #$00
    STA $79
    PLA
    LDX #$10
__rt_div_loop:
    ASL $72
    ROL $73
    ROL $78
    ROL $79
    SEC
    LDA $78
    SBC $74
    TAY
    LDA $79
    SBC $75
    BCC __rt_div_skip
    STA $79
    STY $78
    INC $72
__rt_div_skip:
    DEX
    BNE __rt_div_loop
    LDA $78
    STA $74
    LDA $79
    STA $75
    RTS

