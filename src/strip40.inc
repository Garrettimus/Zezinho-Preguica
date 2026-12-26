Strip4
 sta WSYNC
 sta HMOVE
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 sta PF2
 stx COLUPF
 sta GRP0
 sta GRP1
 sty PF1
; 59
 sta WSYNC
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
 nop
 nop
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
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta COLUPF
 stx PF1
; 50
 sta WSYNC
 lda #$26
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$FF
 ldy #$34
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
 sta PF1
 lda #$1E
 bit $80
 stx PF2
 sty COLUPF
 sta COLUP0
 sta COLUP1
; 56
 sta WSYNC
 stx PF1
 lda #$24
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$E8
 sta GRP0
 lda #$B3
 sta GRP1
 lda #$FF
 ldy #$30
 nop
 nop
 nop
 bit $80
 sta PF1
 lda #$62
 bit $80
 stx PF2
 sty COLUPF
 ldx #$52
 nop
 nop
 sta GRP0
 stx GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$26
 sta COLUPF
 lda #$88
 sta GRP0
 lda #$AA
 sta GRP1
 lda #$FF
 ldx #$55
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
 sty COLUPF
 sta PF1
 lda #$75
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$24
 sta COLUPF
 lda #$88
 sta GRP0
 lda #$AA
 sta GRP1
 lda #$FF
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
 sty COLUPF
 sta PF1
 lda #$75
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$26
 sta COLUPF
 lda #$C8
 sta GRP0
 lda #$B3
 ldx #$67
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
 nop
 sty COLUPF
 sta GRP1
 lda #$57
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$24
 sta COLUPF
 lda #$88
 sta GRP0
 lda #$A2
 ldx #$55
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
 nop
 sty COLUPF
 sta GRP1
 nop
 nop
 nop
 stx GRP0
 stx GRP1
; 62
 sta WSYNC
 ldx #$22
 stx COLUPF
 ldx #$88
 stx GRP0
 ldx #$55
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
 nop
 nop
 sty COLUPF
 sta GRP1
 nop
 nop
 nop
 stx GRP0
 stx GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$1A
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$8E
 sta GRP0
 lda #$A3
 sta GRP1
 lda #$FF
 ldx #$3F
 nop
 nop
 bit $80
 sta PF1
 lda #$55
 bit $80
 stx PF2
 sty COLUPF
 nop
 nop
 nop
 sta GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$1C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$00
 sta GRP0
 sta GRP1
 ldy #$FF
 lda #$32
 nop
 nop
 nop
 bit $80
 sty PF1
 ldy #$00
 bit $80
 stx PF2
 sta COLUPF
 sty HMP0
 lda #$10
 sta HMP1
; 58
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$04
 sta NUSIZ0
 sta NUSIZ1
 lda #$FF
 nop
 nop
 nop
 bit $80
 sta RESP0
 sta RESP1
 nop
 nop
 stx PF2
 sta PF1
; 50
 sta WSYNC
 sta HMOVE
 ldy #$47
 sty PF1
 ldy #$1F
 sty PF2
 ldy #$1C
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
 sta PF1
 lda #$92
 bit $80
 stx PF2
 sty COLUPF
 sta COLUP0
 lda #$46
 sta COLUP1
; 58
 sta WSYNC
 lda #$47
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$FC
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$AA
 ldx #$15
 ldy #$DA
 nop
 bit $80
 sta PF1
 lda #$00
 bit $80
 stx PF2
 sty COLUPF
 sta GRP0
 sta GRP1
; 56
 sta WSYNC
 ldy #$47
 sty PF1
 ldy #$1E
 sty COLUPF
 ldy #$1F
 sty PF2
 ldy #$B4
 sty GRP0
 ldy #$3E
 sty GRP1
 ldy #$AA
 lda #$D8
 nop
 nop
 bit $80
 sty PF1
 ldy #$00
 bit $80
 stx PF2
 sta COLUPF
 sty GRP0
 sty GRP1
; 56
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$1C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$B4
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$36
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta COLUPF
 sty GRP0
 sty GRP1
; 53
 sta WSYNC
 lda #$47
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$FC
 sta GRP0
 lda #$3E
 sta GRP1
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
 nop
 nop
 sta COLUPF
 stx PF1
 sty GRP0
 sty GRP1
; 56
 sta WSYNC
 lda #$47
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$B4
 sta GRP0
 lda #$2E
 sta GRP1
 lda #$4F
 ldx #$1F
 ldy #$11
 nop
 nop
 nop
 nop
 nop
 sta PF1
 stx GRP0
 lda #$36
 sty PF2
 sta COLUPF
 lda #$0C
 sta COLUP0
 lda #$F0
 sta GRP1
; 60
 sta WSYNC
 lda #$47
 sta PF1
 lda #$1E
 sta COLUPF
 stx PF2
 lda #$B4
 sta GRP0
 lda #$92
 sta COLUP0
 lda #$3E
 sta GRP1
 lda #$4F
 ldx #$10
 nop
 nop
 sta PF1
 stx GRP0
 lda #$36
 sty PF2
 sta COLUPF
 lda #$9C
 sta COLUP0
 stx GRP1
 sta COLUP1
; 61
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$1E
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$B4
 sta GRP0
 lda #$92
 sta COLUP0
 lda #$3E
 sta GRP1
 lda #$46
 sta COLUP1
 lda #$4F
 sta PF1
 lda #$38
 ldx #$14
 sty PF2
 sta COLUPF
 stx GRP0
 lda #$50
 sta GRP1
; 58
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$1C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$FC
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$4F
 ldx #$13
 nop
 nop
 bit $80
 sta PF1
 stx GRP0
 lda #$36
 sty PF2
 sta COLUPF
 lda #$0E
 sta COLUP0
 lda #$90
 sta GRP1
; 60
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$1C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$00
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$4F
 ldx #$14
 nop
 nop
 bit $80
 sta PF1
 stx GRP0
 lda #$36
 sty PF2
 sta COLUPF
 lda #$0A
 sta COLUP0
 lda #$50
 sta GRP1
; 60
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$1C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$00
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$4F
 ldx #$10
 nop
 nop
 bit $80
 sta PF1
 stx GRP0
 lda #$38
 sty PF2
 sta COLUPF
 lda #$06
 sta COLUP0
 stx GRP1
 sta COLUP1
; 61
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$C4
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$00
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$46
 sta COLUP1
 lda #$7F
 ldx #$1F
 ldy #$36
 sta PF1
 stx GRP0
 lda #$08
 stx PF2
 sty COLUPF
 sta COLUP0
 ldx #$F0
 stx GRP1
 sta COLUP1
; 61
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$C6
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$00
 sta GRP0
 lda #$7F
 sta GRP1
 ldy #$0A
 sty COLUP1
 ldx #$1F
 ldy #$34
 nop
 sta PF1
 stx GRP0
 lda #$02
 stx PF2
 sty COLUPF
 sta COLUP0
 ldx #$F0
 stx GRP1
 sta COLUP1
; 61
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$00
 sta GRP0
 sta GRP1
 lda #$7F
 ldx #$1F
 ldy #$32
 nop
 nop
 bit $80
 sta PF1
 lda #$F0
 bit $80
 stx PF2
 sty COLUPF
 stx GRP0
 sta GRP1
; 56
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$06
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$00
 sta GRP0
 sta GRP1
; 23
 sta WSYNC
 lda #$0C
 sta COLUPF
; 5
