; HD63C09E I/O decode test
; Continuously reads $FE80

        ORG     $E000

LOOP:
        LDA     $FE80
        BRA     LOOP

        ORG     $FFFE
        FDB     LOOP
