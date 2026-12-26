Strip4K
 sta WSYNC
 sta HMOVE
 lda SCR+0
 sta GRP0
 lda SCR+31
 sta COLUP0
 lda #$00
 sta PF1
 ldx #$06
 stx COLUPF
 stx PF2
 ldx #$1E
 ldy #$03
 nop
 nop
 nop
 nop
 nop
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+1
 sta GRP0
 lda SCR+32
 sta COLUP0
 lda #$0F
 sta PF1
 lda #$26
 sta COLUPF
 lda #$07
 sta PF2
 lda #$1C
 nop
 nop
 nop
 nop
 nop
 bit $80
 sty PF2
 sta COLUPF
; 50
 sta WSYNC
 lda SCR+2
 sta GRP0
 lda SCR+33
 sta COLUP0
 lda #$1F
 sta PF1
 lda #$24
 sta COLUPF
 lda #$0F
 sta PF2
 lda #$36
 ldx #$3F
 nop
 nop
 nop
 nop
 bit $80
 sta COLUPF
 stx PF1
; 50
 sta WSYNC
 lda SCR+3
 sta GRP0
 lda SCR+34
 sta COLUP0
 lda #$26
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$34
 ldy #$FF
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 stx PF2
 sta COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+4
 sta GRP0
 lda SCR+35
 sta COLUP0
 stx PF1
 lda #$24
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$30
 nop
 nop
 nop
 nop
 nop
 nop
 bit $80
 stx PF2
 sta COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+5
 sta GRP0
 lda SCR+36
 sta COLUP0
 lda #$7F
 sta PF1
 lda #$26
 sta COLUPF
 lda #$30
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
 sty PF1
; 50
 sta WSYNC
 lda SCR+6
 sta GRP0
 lda SCR+37
 sta COLUP0
 lda #$7F
 sta PF1
 lda #$24
 sta COLUPF
 lda #$30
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
 sty PF1
; 50
 sta WSYNC
 lda SCR+7
 sta GRP0
 lda SCR+38
 sta COLUP0
 lda #$26
 sta COLUPF
 lda #$30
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
 lda SCR+8
 sta GRP0
 lda SCR+39
 sta COLUP0
 lda #$24
 sta COLUPF
 lda #$30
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
 lda SCR+9
 sta GRP0
 lda SCR+40
 sta COLUP0
 lda #$22
 sta COLUPF
 lda #$30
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
 lda SCR+10
 sta GRP0
 lda SCR+41
 sta COLUP0
 lda #$7F
 sta PF1
 lda #$1A
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$30
 nop
 nop
 nop
 nop
 nop
 bit $80
 stx PF2
 sta COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+11
 sta GRP0
 lda SCR+42
 sta COLUP0
 lda #$7F
 sta PF1
 lda #$1C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$32
 nop
 nop
 nop
 nop
 nop
 bit $80
 stx PF2
 sta COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+12
 sta GRP0
 lda SCR+43
 sta COLUP0
 lda #$7F
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$1F
 sta PF2
 nop
 nop
 nop
 nop
 nop
 nop
 bit $80
 stx PF2
 sty PF1
; 50
 sta WSYNC
 lda SCR+13
 sta GRP0
 lda SCR+44
 sta COLUP0
 lda #$47
 sta PF1
 lda #$1F
 sta PF2
 lda #$1C
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 stx PF2
 sta COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+14
 sta GRP0
 lda SCR+45
 sta COLUP0
 lda #$47
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$15
 ldx #$DA
 ldy #$AA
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
 lda #$47
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$15
 ldx #$D8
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
 lda #$7F
 sta PF1
 lda #$1C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$36
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta COLUPF
; 47
 sta WSYNC
 lda SCR+17
 sta GRP0
 lda SCR+48
 sta COLUP0
 lda #$47
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$38
 ldx #$7F
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 sta COLUPF
 stx PF1
; 50
 sta WSYNC
 lda SCR+18
 sta GRP0
 lda SCR+49
 sta COLUP0
 lda #$47
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$11
 ldx #$36
 ldy #$4F
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 lda SCR+19
 sta GRP0
 lda SCR+50
 sta COLUP0
 lda #$47
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$1F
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
 lda #$7F
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$11
 ldx #$38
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
 lda #$7F
 sta PF1
 lda #$1C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$11
 ldx #$36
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
 lda #$7F
 sta PF1
 lda #$1C
 sta COLUPF
 lda #$1F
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
 lda SCR+23
 sta GRP0
 lda SCR+54
 sta COLUP0
 lda #$7F
 sta PF1
 lda #$1C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$11
 ldx #$38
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
 lda #$C4
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$1F
 ldx #$36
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
 lda SCR+25
 sta GRP0
 lda SCR+56
 sta COLUP0
 lda #$FF
 sta PF1
 lda #$C6
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$1F
 ldx #$34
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
 lda SCR+26
 sta GRP0
 lda SCR+57
 sta COLUP0
 lda #$FF
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$1F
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
 lda SCR+27
 sta GRP0
 lda SCR+58
 sta COLUP0
 lda #$FF
 sta PF1
 lda #$C4
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$06
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta COLUPF
; 47
 sta WSYNC
 lda SCR+28
 sta GRP0
 lda SCR+59
 sta COLUP0
 lda #$0A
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
 lda SCR+29
 sta GRP0
 lda SCR+60
 sta COLUP0
 lda #$0C
 sta COLUPF
 lda #$08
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
 lda SCR+30
 sta GRP0
 lda SCR+61
 sta COLUP0
 lda #$0C
 sta COLUPF
; 19
