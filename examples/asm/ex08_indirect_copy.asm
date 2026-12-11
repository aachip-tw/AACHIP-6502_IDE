; Ex08: Zero-Page Indirect Indexed Copy (zp),Y
    ORG $0200

start:
    ; Source pointer at $50-$51 -> src_msg
    LDA #$20
    STA $50
    LDA #$02
    STA $51
    ; Dest pointer at $52-$53 -> $0300
    LDA #$00
    STA $52
    LDA #$03
    STA $53

    LDY #$00
copy_str:
    LDA ($50),Y
    BEQ done
    STA ($52),Y
    INY
    JMP copy_str
done:
    JMP done

    ORG $0220
src_msg:
    DB $48, $45, $4C, $4C, $4F, $00
