Strip3
 sta WSYNC
 sta HMOVE
 lda #$00
 sta PF1
 ldx #$06
 stx COLUPF
 stx PF2
 ldx #$0A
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
 lda #$D8
 sta COLUPF
 lda #$07
 sta PF2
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
 bit $80
 sty PF2
 sta COLUPF
; 50
 sta WSYNC
 lda #$1F
 sta PF1
 lda #$C6
 sta COLUPF
 lda #$0F
 sta PF2
 lda #$0E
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
 lda #$D8
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$0C
 ldy #$FF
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
 stx PF2
 sta COLUPF
 sty PF1
; 53
 sta WSYNC
 stx PF1
 lda #$C6
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$04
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
 sty PF1
 ldy #$1E
 bit $80
 stx PF2
 sta COLUPF
 sty COLUP0
 sty COLUP1
; 56
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$D8
 sta COLUPF
 lda #$14
 sta GRP0
 lda #$AF
 sta GRP1
 lda #$00
 ldx #$FF
 ldy #$33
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
 lda #$8C
 nop
 nop
 sty GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$C6
 sta COLUPF
 lda #$14
 sta GRP0
 lda #$A1
 sta GRP1
 lda #$00
 ldy #$4A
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
 lda #$52
 nop
 nop
 sty GRP0
 sta GRP1
; 62
 sta WSYNC
 ldx #$D8
 stx COLUPF
 ldx #$14
 stx GRP0
 ldx #$00
 lda #$A2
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
 stx COLUPF
 sta GRP1
 lda #$52
 nop
 nop
 sty GRP0
 sta GRP1
; 62
 sta WSYNC
 ldy #$C6
 sty COLUPF
 ldy #$14
 sty GRP0
 lda #$A4
 ldy #$7A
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
 stx COLUPF
 sta GRP1
 lda #$52
 nop
 nop
 sty GRP0
 sta GRP1
; 62
 sta WSYNC
 ldy #$D2
 sty COLUPF
 ldy #$14
 sty GRP0
 lda #$A8
 ldy #$4A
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
 stx COLUPF
 sta GRP1
 lda #$52
 nop
 nop
 sty GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$0A
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$94
 sta GRP0
 lda #$A8
 sta GRP1
 lda #$FF
 ldx #$3F
 ldy #$00
 nop
 bit $80
 sta PF1
 lda #$4A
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
 lda #$0C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$63
 sta GRP0
 lda #$2F
 sta GRP1
 lda #$FF
 ldx #$3F
 nop
 nop
 bit $80
 sta PF1
 lda #$4B
 bit $80
 stx PF2
 sty COLUPF
 ldx #$8C
 nop
 nop
 sta GRP0
 stx GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$0E
 sta COLUPF
 lda #$1F
 sta PF2
 sty GRP0
 sty GRP1
 lda #$FF
 ldx #$3F
 ldy #$04
 nop
 nop
 nop
 bit $80
 sta PF1
 lda #$00
 bit $80
 stx PF2
 sty COLUPF
 sta HMP0
 lda #$10
 sta HMP1
; 58
 sta WSYNC
 lda #$47
 sta PF1
 lda #$0E
 sta COLUPF
 lda #$1F
 sta PF2
 sty NUSIZ0
 sty NUSIZ1
 lda #$FF
 ldy #$0A
 nop
 nop
 nop
 bit $80
 sta RESP0
 sta RESP1
 sta PF1
 lda #$84
 stx PF2
 sty COLUPF
 sta COLUP0
 lda #$82
 sta COLUP1
; 59
 sta WSYNC
 sta HMOVE
 lda #$47
 sta PF1
 lda #$0E
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$FC
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$AA
 ldx #$0F
 ldy #$15
 nop
 sta PF1
 stx GRP0
 lda #$24
 sty PF2
 sta COLUP0
 ldx #$F0
 stx GRP1
 sta COLUP1
; 58
 sta WSYNC
 ldx #$47
 stx PF1
 ldx #$1F
 stx PF2
 ldx #$B4
 stx GRP0
 ldx #$84
 stx COLUP0
 ldx #$3E
 stx GRP1
 ldx #$82
 stx COLUP1
 ldx #$AA
 lda #$0A
 nop
 stx PF1
 sta GRP0
 lda #$24
 sty PF2
 sta COLUP0
 ldx #$50
 stx GRP1
 sta COLUP1
; 58
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$0C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$B4
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$82
 sta COLUP1
 lda #$AA
 ldx #$0A
 nop
 sta PF1
 stx GRP0
 lda #$0E
 sty PF2
 sta COLUPF
 lda #$50
 sta GRP1
 lda #$24
 sta COLUP1
; 60
 sta WSYNC
 lda #$47
 sta PF1
 lda #$1F
 sta PF2
 lda #$FC
 sta GRP0
 lda #$84
 sta COLUP0
 lda #$3E
 sta GRP1
 lda #$82
 sta COLUP1
 lda #$AA
 nop
 nop
 sta PF1
 stx GRP0
 lda #$24
 sty PF2
 sta COLUP0
 ldx #$50
 stx GRP1
 sta COLUP1
; 58
 sta WSYNC
 ldx #$47
 stx PF1
 ldx #$1F
 stx PF2
 ldx #$B4
 stx GRP0
 ldx #$84
 stx COLUP0
 ldx #$2E
 stx GRP1
 ldx #$82
 stx COLUP1
 ldx #$AA
 lda #$0A
 nop
 stx PF1
 sta GRP0
 lda #$24
 sty PF2
 sta COLUP0
 ldx #$50
 stx GRP1
 sta COLUP1
; 58
 sta WSYNC
 lda #$47
 sta PF1
 lda #$1F
 sta PF2
 lda #$B4
 sta GRP0
 lda #$84
 sta COLUP0
 lda #$3E
 sta GRP1
 lda #$82
 sta COLUP1
 lda #$AA
 ldx #$0E
 nop
 sta PF1
 stx GRP0
 lda #$22
 sty PF2
 sta COLUP0
 ldx #$70
 stx GRP1
 sta COLUP1
; 58
 sta WSYNC
 ldx #$7F
 stx PF1
 ldx #$1F
 stx PF2
 ldx #$B4
 stx GRP0
 ldx #$84
 stx COLUP0
 ldx #$3E
 stx GRP1
 ldx #$82
 stx COLUP1
 ldx #$AA
 lda #$0E
 nop
 stx PF1
 sta GRP0
 lda #$22
 sty PF2
 sta COLUP0
 ldx #$70
 stx GRP1
 sta COLUP1
; 58
 sta WSYNC
 ldx #$7F
 stx PF1
 ldx #$0C
 stx COLUPF
 ldx #$1F
 stx PF2
 ldx #$FC
 stx GRP0
 ldx #$84
 stx COLUP0
 ldx #$3E
 stx GRP1
 ldx #$82
 stx COLUP1
 ldx #$AA
 stx PF1
 ldx #$0E
 stx GRP0
 sty PF2
 stx COLUPF
 sta COLUP0
 ldx #$70
 stx GRP1
 sta COLUP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$0C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$00
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$82
 sta COLUP1
 lda #$AA
 ldx #$0E
 nop
 sta PF1
 stx GRP0
 lda #$70
 sty PF2
 stx COLUPF
 sta GRP1
 lda #$22
 sta COLUP1
; 58
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$0C
 sta COLUPF
 lda #$1F
 sta PF2
 ldx #$00
 stx GRP0
 ldx #$3E
 stx GRP1
 ldx #$82
 stx COLUP1
 ldx #$FF
 ldy #$3F
 nop
 stx PF1
 sta GRP0
 lda #$0A
 sty PF2
 sta COLUP0
 ldx #$F8
 stx GRP1
 sta COLUP1
; 58
 sta WSYNC
 ldx #$C2
 stx COLUPF
 ldx #$00
 stx GRP0
 ldx #$3E
 stx GRP1
 ldx #$82
 stx COLUP1
 ldx #$0C
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bit $80
 sty GRP0
 ldy #$FC
 sta COLUPF
 stx COLUP0
 sty GRP1
 stx COLUP1
; 56
 sta WSYNC
 ldx #$F0
 stx PF0
 ldx #$C4
 stx COLUPF
 ldx #$FF
 stx PF2
 ldx #$00
 stx GRP0
 ldy #$7F
 sty GRP1
 sta COLUP1
 lda #$C2
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 sta COLUPF
 stx GRP1
; 50
 sta WSYNC
 lda #$C6
 sta COLUPF
 lda #$C4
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
 nop
 bit $80
 sta COLUPF
; 47
 sta WSYNC
 lda #$06
 sta COLUPF
; 5
 sta WSYNC
 lda #$0C
 sta COLUPF
; 5
