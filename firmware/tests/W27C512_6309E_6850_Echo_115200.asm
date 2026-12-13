; HD63C09E + 6850 ACIA echo test
; RCBus I/O $80 -> CPU $FE80
; 7.3728 MHz serial clock, /64 = 115200 bps
; 8N1, no flow control

ACIA_CTRL   EQU     $FE80
ACIA_DATA   EQU     $FE81

        ORG     $E000

START:
        LDA     #$03
        STA     ACIA_CTRL

        LDA     #$16
        STA     ACIA_CTRL

RX_WAIT:
        LDA     ACIA_CTRL
        BITA    #$01
        BEQ     RX_WAIT

        LDB     ACIA_DATA

TX_WAIT:
        LDA     ACIA_CTRL
        BITA    #$02
        BEQ     TX_WAIT

        STB     ACIA_DATA
        BRA     RX_WAIT

        ORG     $FFFE
        FDB     START
