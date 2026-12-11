; Ex10: Indirect Jump Table Dispatch JMP (addr)
    ORG $0200

start:
    LDA #$01        ; Select handler #1
    ASL A           ; Index * 2 (word offset)
    TAX
    LDA jump_table,X
    STA $70
    LDA jump_table+1,X
    STA $71
    JMP ($0070)

handler0:
    LDA #$AA
    STA $80
    JMP halt

handler1:
    LDA #$BB
    STA $80
    JMP halt

halt:
    JMP halt

jump_table:
    DB $11, $02     ; handler0 ($0211)
    DB $18, $02     ; handler1 ($0218)
