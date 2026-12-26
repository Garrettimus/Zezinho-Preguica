Strip2K
 sta WSYNC
 sta HMOVE
 lda SCR+0
 sta GRP0
 lda SCR+31
 sta COLUP0
 lda #$30
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$00
 sta PF2
 lda #$06
 ldx #$18
 nop
 nop
 nop
 nop
 sta COLUPF
 stx PF1
; 50
 sta WSYNC
 lda SCR+1
 sta GRP0
 lda SCR+32
 sta COLUP0
 lda #$78
 sta PF1
 lda #$C6
 sta COLUPF
 lda #$10
 sta PF2
 lda #$03
 ldx #$46
 ldy #$1F
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+2
 sta GRP0
 lda SCR+33
 sta COLUP0
 lda #$7C
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$38
 sta PF2
 lda #$07
 ldx #$44
 ldy #$3F
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+3
 sta GRP0
 lda SCR+34
 sta COLUP0
 lda #$7C
 sta PF1
 lda #$CA
 sta COLUPF
 lda #$38
 sta PF2
 lda #$0F
 ldx #$46
 ldy #$7F
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+4
 sta GRP0
 lda SCR+35
 sta COLUP0
 lda #$FC
 sta PF1
 lda #$C6
 sta COLUPF
 lda #$38
 sta PF2
 lda #$0F
 ldx #$44
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+5
 sta GRP0
 lda SCR+36
 sta COLUP0
 lda #$FC
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$38
 sta PF2
 lda #$1F
 ldx #$46
 ldy #$FF
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+6
 sta GRP0
 lda SCR+37
 sta COLUP0
 lda #$FC
 sta PF1
 lda #$C4
 sta COLUPF
 lda #$38
 sta PF2
 lda #$1F
 ldx #$44
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+7
 sta GRP0
 lda SCR+38
 sta COLUP0
 lda #$FE
 sta PF1
 lda #$C6
 sta COLUPF
 lda #$3C
 sta PF2
 lda #$3F
 ldx #$46
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+8
 sta GRP0
 lda SCR+39
 sta COLUP0
 lda #$FE
 sta PF1
 lda #$C4
 sta COLUPF
 lda #$3C
 sta PF2
 lda #$3F
 ldx #$44
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+9
 sta GRP0
 lda SCR+40
 sta COLUP0
 lda #$FE
 sta PF1
 lda #$C2
 sta COLUPF
 lda #$3C
 sta PF2
 lda #$3F
 ldx #$32
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+10
 sta GRP0
 lda SCR+41
 sta COLUP0
 lda #$7C
 sta PF1
 lda #$C4
 sta COLUPF
 lda #$3C
 sta PF2
 lda #$1F
 ldx #$58
 ldy #$7F
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+11
 sta GRP0
 lda SCR+42
 sta COLUP0
 lda #$38
 sta PF1
 lda #$C2
 sta COLUPF
 lda #$18
 sta PF2
 lda #$1F
 ldx #$5C
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+12
 sta GRP0
 lda SCR+43
 sta COLUP0
 lda #$38
 sta PF1
 lda #$C0
 sta COLUPF
 lda #$18
 sta PF2
 lda #$1F
 ldx #$5E
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+13
 sta GRP0
 lda SCR+44
 sta COLUP0
 lda #$10
 sta PF1
 ldy #$24
 sty COLUPF
 sta PF2
 lda #$11
 ldy #$7F
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+14
 sta GRP0
 lda SCR+45
 sta COLUP0
 lda #$10
 sta PF1
 ldy #$22
 sty COLUPF
 sta PF2
 lda #$11
 ldy #$7F
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+15
 sta GRP0
 lda SCR+46
 sta COLUP0
 lda #$10
 sta PF1
 ldy #$24
 sty COLUPF
 sta PF2
 lda #$11
 ldy #$7F
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+16
 sta GRP0
 lda SCR+47
 sta COLUP0
 lda #$10
 sta PF1
 ldx #$22
 stx COLUPF
 sta PF2
 lda #$1F
 ldx #$5C
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+17
 sta GRP0
 lda SCR+48
 sta COLUP0
 lda #$10
 sta PF1
 ldx #$20
 stx COLUPF
 sta PF2
 lda #$11
 ldx #$5E
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+18
 sta GRP0
 lda SCR+49
 sta COLUP0
 lda #$FF
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$11
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+19
 sta GRP0
 lda SCR+50
 sta COLUP0
 lda #$FF
 sta PF1
 lda #$C6
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$11
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+20
 sta GRP0
 lda SCR+51
 sta COLUP0
 lda #$FF
 sta PF1
 lda #$D8
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$1F
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+21
 sta GRP0
 lda SCR+52
 sta COLUP0
 lda #$FF
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$1F
 ldx #$5C
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+22
 sta GRP0
 lda SCR+53
 sta COLUP0
 lda #$FF
 sta PF1
 lda #$D6
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$1F
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+23
 sta GRP0
 lda SCR+54
 sta COLUP0
 lda #$FF
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$1F
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+24
 sta GRP0
 lda SCR+55
 sta COLUP0
 lda #$FF
 sta PF1
 lda #$C6
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$C4
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta COLUPF
; 47
 sta WSYNC
 lda SCR+25
 sta GRP0
 lda SCR+56
 sta COLUP0
 lda #$D8
 sta COLUPF
 lda #$C6
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta COLUPF
; 47
 sta WSYNC
 lda SCR+26
 sta GRP0
 lda SCR+57
 sta COLUP0
 lda #$C8
 sta COLUPF
; 19
 sta WSYNC
 lda SCR+27
 sta GRP0
 lda SCR+58
 sta COLUP0
 lda #$C4
 sta COLUPF
; 19
 sta WSYNC
 lda SCR+28
 sta GRP0
 lda SCR+59
 sta COLUP0
 lda #$C2
 sta COLUPF
 lda #$06
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta COLUPF
; 47
 sta WSYNC
 lda SCR+29
 sta GRP0
 lda SCR+60
 sta COLUP0
 lda #$0C
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 sta COLUPF
; 47
 sta WSYNC
 lda SCR+30
 sta GRP0
 lda SCR+61
 sta COLUP0
; 14
