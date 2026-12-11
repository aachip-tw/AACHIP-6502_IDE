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
;#CLINE:15
;#CLINE:16
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $80
    LDA $73
    STA $81
;#CLINE:17
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $82
    LDA $73
    STA $83
;#CLINE:18
    LDA #$00
    STA $72
    LDA #$00
    STA $73
    LDA $72
    STA $84
    LDA $73
    STA $85
_for_cond_1:
    LDA $84
    STA $72
    LDA $85
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
    LDA #$04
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
    BVC _noov_8
    EOR #$80
_noov_8:
    BMI _rel_t_5
    JMP _rel_f_6
_rel_t_5:
    LDA #$01
    STA $72
    PHA
    LDA #$00
    STA $73
    PLA
    JMP _rel_end_7
_rel_f_6:
    PHA
    LDA #$00
    STA $72
    PLA
    PHA
    LDA #$00
    STA $73
    PLA
_rel_end_7:
    LDA $72
    ORA $73
    BNE _skip_9
    JMP _for_end_4
_skip_9:
    JMP _for_body_3
_for_step_2:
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
    JMP _for_cond_1
_for_body_3:
;#CLINE:19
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
    LDA $84
    STA $72
    LDA $85
    STA $73
    ASL $72
    ROL $73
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
    LDA $84
    STA $72
    LDA $85
    STA $73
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
    JSR __rt_mul16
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
;#CLINE:20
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
    LDA $84
    STA $72
    LDA $85
    STA $73
    ASL $72
    ROL $73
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
    LDA #$02
    ADC $7A
    STA $70
    LDA #$08
    ADC $7B
    STA $71
    LDA $70
    PHA
    LDA $71
    PHA
    LDA $84
    STA $72
    LDA $85
    STA $73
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
    PHA
    LDA $73
    PHA
    LDA #$05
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
    JSR __rt_mul16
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
;#CLINE:21
    LDA $80
    STA $72
    LDA $81
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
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
    LDA $84
    STA $72
    LDA $85
    STA $73
    ASL $72
    ROL $73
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
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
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
    STA $80
    LDA $73
    STA $81
;#CLINE:22
    LDA $82
    STA $72
    LDA $83
    STA $73
    LDA $72
    PHA
    LDA $73
    PHA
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
    LDA $84
    STA $72
    LDA $85
    STA $73
    ASL $72
    ROL $73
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
    LDA #$02
    ADC $7A
    STA $70
    LDA #$08
    ADC $7B
    STA $71
    LDY #$00
    LDA ($70),Y
    STA $72
    INY
    LDA ($70),Y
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
    STA $82
    LDA $73
    STA $83
    JMP _for_step_2
_for_end_4:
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

