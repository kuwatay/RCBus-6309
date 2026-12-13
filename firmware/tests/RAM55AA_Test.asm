; Reconstructed from original binary and supplied test notes
        ORG $E000
START:  LDA #$55
        STA $0000
        LDA #$AA
        STA $0000
        BRA START
        ORG $FFFE
        FDB START
