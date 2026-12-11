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

_max2:
;#CLINE:8
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $84
    STA $72
    LDA $85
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_4
    EOR #$80
_noov_4:
    BMI _rel_f_2
    ORA $78
    BNE _rel_t_1
    JMP _rel_f_2
_rel_t_1:
    LDA #$01
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    JMP _rel_end_3
_rel_f_2:
    PHA
    LDA #$00
    STA $72
    PLA
    PHA
    LDA #$00
    STA $73
    PLA
_rel_end_3:
    LDA $72
    ORA $73
    BNE _skip_7
    JMP _else_5
_skip_7:
;#CLINE:8
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
_else_5:
;#CLINE:9
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
    RTS

_clamp:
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_11
    EOR #$80
_noov_11:
    BMI _rel_t_8
    JMP _rel_f_9
_rel_t_8:
    LDA #$01
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    JMP _rel_end_10
_rel_f_9:
    PHA
    LDA #$00
    STA $72
    PLA
    PHA
    LDA #$00
    STA $73
    PLA
_rel_end_10:
    LDA $72
    ORA $73
    BNE _skip_14
    JMP _else_12
_skip_14:
;#CLINE:13
    LDA $88
    STA $72
    LDA $89
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
_else_12:
;#CLINE:14
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $8A
    STA $72
    LDA $8B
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_18
    EOR #$80
_noov_18:
    BMI _rel_f_16
    ORA $78
    BNE _rel_t_15
    JMP _rel_f_16
_rel_t_15:
    LDA #$01
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    JMP _rel_end_17
_rel_f_16:
    PHA
    LDA #$00
    STA $72
    PLA
    PHA
    LDA #$00
    STA $73
    PLA
_rel_end_17:
    LDA $72
    ORA $73
    BNE _skip_21
    JMP _else_19
_skip_21:
;#CLINE:14
    LDA $8A
    STA $72
    LDA $8B
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
_else_19:
;#CLINE:15
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
    RTS

_main:
;#CLINE:19
;#CLINE:20
    LDA #$19
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $82
    LDA $73
    STA $83
    LDA #$2A
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
    JSR _max2
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $8C
    LDA $73
    STA $8D
;#CLINE:21
    LDA $8C
    STA $72
    LDA $8D
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$46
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
    STA $86
    LDA $73
    STA $87
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $88
    LDA $73
    STA $89
    LDA #$64
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $8A
    LDA $73
    STA $8B
    JSR _clamp
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
    RTS

