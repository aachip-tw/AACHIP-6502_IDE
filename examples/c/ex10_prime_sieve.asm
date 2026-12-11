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

_is_prime:
;#CLINE:9
;#CLINE:10
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$02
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_4
    EOR #$80
_noov_4:
    BMI _rel_t_1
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
;#CLINE:10
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
_else_5:
;#CLINE:11
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
_for_cond_8:
    LDA $84
    STA $72
    LDA $85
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
    JSR __rt_mul16
    LDA $72
    PHA
    LDA $73
    PHA
    LDA $82
    STA $72
    LDA $83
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
    BVC _noov_15
    EOR #$80
_noov_15:
    BMI _rel_t_12
    ORA $78
    BEQ _rel_t_12
    JMP _rel_f_13
_rel_t_12:
    LDA #$01
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    JMP _rel_end_14
_rel_f_13:
    PHA
    LDA #$00
    STA $72
    PLA
    PHA
    LDA #$00
    STA $73
    PLA
_rel_end_14:
    LDA $72
    ORA $73
    BNE _skip_16
    JMP _for_end_11
_skip_16:
    JMP _for_body_10
_for_step_9:
    LDA $84
    STA $72
    LDA $85
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
    JMP _for_cond_8
_for_body_10:
;#CLINE:12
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
    JSR __rt_div16
    LDA $74
    STA $72
    LDA $75
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    PLA
    STA $75
    PLA
    STA $74
    LDA $72
    CMP $74
    BNE _cmp_f_17
    LDA $73
    CMP $75
    BNE _cmp_f_17
    LDA #$01
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    JMP _cmp_end_18
_cmp_f_17:
    LDA #$00
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
_cmp_end_18:
    LDA $72
    ORA $73
    BNE _skip_21
    JMP _else_19
_skip_21:
;#CLINE:12
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
_else_19:
    JMP _for_step_9
_for_end_11:
;#CLINE:14
    LDA #$01
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $76
    LDA $73
    STA $77
    RTS
    RTS

_main:
;#CLINE:18
;#CLINE:19
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:20
    LDA #$02
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
_for_cond_22:
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$1E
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
    SEC
    LDA $72
    SBC $74
    STA $78
    LDA $73
    SBC $75
    BVC _noov_29
    EOR #$80
_noov_29:
    BMI _rel_t_26
    ORA $78
    BEQ _rel_t_26
    JMP _rel_f_27
_rel_t_26:
    LDA #$01
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    JMP _rel_end_28
_rel_f_27:
    PHA
    LDA #$00
    STA $72
    PLA
    PHA
    LDA #$00
    STA $73
    PLA
_rel_end_28:
    LDA $72
    ORA $73
    BNE _skip_30
    JMP _for_end_25
_skip_30:
    JMP _for_body_24
_for_step_23:
    LDA $86
    STA $72
    LDA $87
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $86
    LDA $73
    STA $87
    JMP _for_cond_22
_for_body_24:
;#CLINE:21
    LDA $86
    STA $72
    LDA $87
    STA $73
    LDA $72
    STA $82
    LDA $73
    STA $83
    JSR _is_prime
    LDA $76
    STA $72
    LDA $77
    STA $73
    LDA $72
    ORA $73
    BNE _skip_33
    JMP _else_31
_skip_33:
;#CLINE:22
    PHA
    LDA #$00
    STA $7A
    PLA
    PHA
    LDA #$00
    STA $7B
    PLA
    LDA $7A
    PHA
    LDA $7B
    PHA
    LDA $80
    STA $72
    LDA $81
    STA $73
    ASL $72
    ROL $73
    PLA
    STA $79
    PLA
    STA $78
    CLC
    LDA $72
    ADC $78
    STA $7A
    LDA $73
    ADC $79
    STA $7B
    CLC
    LDA #$00
    ADC $7A
    STA $70
    LDA #$08
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $86
    STA $72
    LDA $87
    STA $73
    PLA
    STA $71
    PLA
    STA $70
    LDY #$00
    LDA $72
    STA ($70),Y
    INY
    LDA $73
    STA ($70),Y
;#CLINE:23
    LDA $80
    STA $72
    LDA $81
    STA $73
    CLC
    LDA $72
    ADC #$01
    STA $72
    LDA $73
    ADC #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
_else_31:
    JMP _for_step_23
_for_end_25:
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

