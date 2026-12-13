; HD63C09E / 6850 RAM diagnostic, no stack
ACIA_CTRL EQU $FE80
ACIA_DATA EQU $FE81
        ORG $E000
START:
        ORCC #$50
        LDA #$03
        STA ACIA_CTRL
        LDA #$16
        STA ACIA_CTRL
        LDY #banner
print_banner:
        LDA ,Y+
        BEQ print_banner_done
print_banner_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_banner_tx
        STA ACIA_DATA
        BRA print_banner
print_banner_done:
        LDY #p0msg
print_p0msg:
        LDA ,Y+
        BEQ print_p0msg_done
print_p0msg_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p0msg_tx
        STA ACIA_DATA
        BRA print_p0msg
print_p0msg_done:
        LDX #$0000
p0fill:
        LDA #$00
        STA ,X
        LEAX 1,X
        CMPX #$8000
        BNE p0fill
        LDX #$0000
p0verify:
        LDA #$00
        CMPA ,X
        BEQ p0match
        JMP FAIL
p0match:
        LEAX 1,X
        CMPX #$8000
        BNE p0verify
        LDY #p0ok
print_p0ok:
        LDA ,Y+
        BEQ print_p0ok_done
print_p0ok_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p0ok_tx
        STA ACIA_DATA
        BRA print_p0ok
print_p0ok_done:
        LDY #p1msg
print_p1msg:
        LDA ,Y+
        BEQ print_p1msg_done
print_p1msg_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p1msg_tx
        STA ACIA_DATA
        BRA print_p1msg
print_p1msg_done:
        LDX #$0000
p1fill:
        LDA #$FF
        STA ,X
        LEAX 1,X
        CMPX #$8000
        BNE p1fill
        LDX #$0000
p1verify:
        LDA #$FF
        CMPA ,X
        BEQ p1match
        JMP FAIL
p1match:
        LEAX 1,X
        CMPX #$8000
        BNE p1verify
        LDY #p1ok
print_p1ok:
        LDA ,Y+
        BEQ print_p1ok_done
print_p1ok_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p1ok_tx
        STA ACIA_DATA
        BRA print_p1ok
print_p1ok_done:
        LDY #p2msg
print_p2msg:
        LDA ,Y+
        BEQ print_p2msg_done
print_p2msg_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p2msg_tx
        STA ACIA_DATA
        BRA print_p2msg
print_p2msg_done:
        LDX #$0000
p2fill:
        LDA #$55
        STA ,X
        LEAX 1,X
        CMPX #$8000
        BNE p2fill
        LDX #$0000
p2verify:
        LDA #$55
        CMPA ,X
        BEQ p2match
        JMP FAIL
p2match:
        LEAX 1,X
        CMPX #$8000
        BNE p2verify
        LDY #p2ok
print_p2ok:
        LDA ,Y+
        BEQ print_p2ok_done
print_p2ok_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p2ok_tx
        STA ACIA_DATA
        BRA print_p2ok
print_p2ok_done:
        LDY #p3msg
print_p3msg:
        LDA ,Y+
        BEQ print_p3msg_done
print_p3msg_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p3msg_tx
        STA ACIA_DATA
        BRA print_p3msg
print_p3msg_done:
        LDX #$0000
p3fill:
        LDA #$AA
        STA ,X
        LEAX 1,X
        CMPX #$8000
        BNE p3fill
        LDX #$0000
p3verify:
        LDA #$AA
        CMPA ,X
        BEQ p3match
        JMP FAIL
p3match:
        LEAX 1,X
        CMPX #$8000
        BNE p3verify
        LDY #p3ok
print_p3ok:
        LDA ,Y+
        BEQ print_p3ok_done
print_p3ok_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p3ok_tx
        STA ACIA_DATA
        BRA print_p3ok
print_p3ok_done:
        LDY #p4msg
print_p4msg:
        LDA ,Y+
        BEQ print_p4msg_done
print_p4msg_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p4msg_tx
        STA ACIA_DATA
        BRA print_p4msg
print_p4msg_done:
        LDX #$0000
p4fill:
        TFR X,D
        TFR B,A
        STA ,X
        LEAX 1,X
        CMPX #$8000
        BNE p4fill
        LDX #$0000
p4verify:
        TFR X,D
        TFR B,A
        CMPA ,X
        BEQ p4match
        JMP FAIL
p4match:
        LEAX 1,X
        CMPX #$8000
        BNE p4verify
        LDY #p4ok
print_p4ok:
        LDA ,Y+
        BEQ print_p4ok_done
print_p4ok_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p4ok_tx
        STA ACIA_DATA
        BRA print_p4ok
print_p4ok_done:
        LDY #p5msg
print_p5msg:
        LDA ,Y+
        BEQ print_p5msg_done
print_p5msg_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p5msg_tx
        STA ACIA_DATA
        BRA print_p5msg
print_p5msg_done:
        LDX #$0000
p5fill:
        TFR X,D
        STA ,X
        LEAX 1,X
        CMPX #$8000
        BNE p5fill
        LDX #$0000
p5verify:
        TFR X,D
        CMPA ,X
        BEQ p5match
        JMP FAIL
p5match:
        LEAX 1,X
        CMPX #$8000
        BNE p5verify
        LDY #p5ok
print_p5ok:
        LDA ,Y+
        BEQ print_p5ok_done
print_p5ok_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_p5ok_tx
        STA ACIA_DATA
        BRA print_p5ok
print_p5ok_done:
        LDY #passmsg
print_passmsg:
        LDA ,Y+
        BEQ print_passmsg_done
print_passmsg_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_passmsg_tx
        STA ACIA_DATA
        BRA print_passmsg
print_passmsg_done:
PASS_HALT:
        BRA PASS_HALT
FAIL:
        LDY #failmsg
print_failmsg:
        LDA ,Y+
        BEQ print_failmsg_done
print_failmsg_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_failmsg_tx
        STA ACIA_DATA
        BRA print_failmsg
print_failmsg_done:
        TFR X,D
        LSRA
        LSRA
        LSRA
        LSRA
        ANDA #$0F
        CMPA #$0A
        BCS hex0digit
        ADDA #$07
hex0digit:
        ADDA #$30
hex0tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ hex0tx
        STA ACIA_DATA
        TFR X,D
        ANDA #$0F
        CMPA #$0A
        BCS hex1digit
        ADDA #$07
hex1digit:
        ADDA #$30
hex1tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ hex1tx
        STA ACIA_DATA
        TFR X,D
        TFR B,A
        LSRA
        LSRA
        LSRA
        LSRA
        ANDA #$0F
        CMPA #$0A
        BCS hex2digit
        ADDA #$07
hex2digit:
        ADDA #$30
hex2tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ hex2tx
        STA ACIA_DATA
        TFR X,D
        TFR B,A
        ANDA #$0F
        CMPA #$0A
        BCS hex3digit
        ADDA #$07
hex3digit:
        ADDA #$30
hex3tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ hex3tx
        STA ACIA_DATA
        LDY #endmsg
print_endmsg:
        LDA ,Y+
        BEQ print_endmsg_done
print_endmsg_tx:
        LDB ACIA_CTRL
        BITB #$02
        BEQ print_endmsg_tx
        STA ACIA_DATA
        BRA print_endmsg
print_endmsg_done:
FAIL_HALT:
        BRA FAIL_HALT
banner:
        FCB $0D,$0A,$48,$44,$36,$33,$43,$30,$39,$45,$20,$52,$41,$4D,$20,$54,$45,$53,$54,$20,$30,$30,$30,$30,$2D,$37,$46,$46,$46,$0D,$0A,$00
p0msg:
        FCB $30,$30,$20,$2E,$2E,$2E,$20,$00
p0ok:
        FCB $4F,$4B,$0D,$0A,$00
p1msg:
        FCB $46,$46,$20,$2E,$2E,$2E,$20,$00
p1ok:
        FCB $4F,$4B,$0D,$0A,$00
p2msg:
        FCB $35,$35,$20,$2E,$2E,$2E,$20,$00
p2ok:
        FCB $4F,$4B,$0D,$0A,$00
p3msg:
        FCB $41,$41,$20,$2E,$2E,$2E,$20,$00
p3ok:
        FCB $4F,$4B,$0D,$0A,$00
p4msg:
        FCB $41,$44,$44,$52,$20,$4C,$4F,$57,$20,$2E,$2E,$2E,$20,$00
p4ok:
        FCB $4F,$4B,$0D,$0A,$00
p5msg:
        FCB $41,$44,$44,$52,$20,$48,$49,$47,$48,$20,$2E,$2E,$2E,$20,$00
p5ok:
        FCB $4F,$4B,$0D,$0A,$00
passmsg:
        FCB $50,$41,$53,$53,$3A,$20,$41,$4C,$4C,$20,$33,$32,$37,$36,$38,$20,$42,$59,$54,$45,$53,$0D,$0A,$00
failmsg:
        FCB $46,$41,$49,$4C,$20,$61,$74,$20,$24,$00
endmsg:
        FCB $0D,$0A,$00
        ORG $FFFE
        FDB START
        END START
