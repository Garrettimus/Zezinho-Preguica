Strip1
 sta WSYNC
 sta HMOVE
 lda #$FF
 sta PF1
 lda #$5A
 sta COLUPF
 lda #$00
 sta GRP0
 sta GRP1
 ldx #$3F
 stx PF2
 ldx #$03
 lda #$0A
 ldy #$00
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
 lda #$FF
 sta PF1
 lda #$54
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$08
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
 ldy #$5E
 bit $80
 stx PF2
 sta COLUPF
 sty COLUP0
 sty COLUP1
; 56
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$50
 sta COLUPF
 lda #$E8
 sta GRP0
 lda #$B3
 sta GRP1
 lda #$3F
 sta PF2
 lda #$62
 ldx #$52
 ldy #$1F
 nop
 sta GRP0
 stx GRP1
 lda #$9E
 ldx #$7F
 nop
 sty PF2
 sta COLUPF
 stx PF1
; 54
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$50
 sta COLUPF
 lda #$88
 sta GRP0
 lda #$AA
 sta GRP1
 lda #$3F
 sta PF2
 lda #$55
 ldx #$75
 bit $80
 sta GRP0
 stx GRP1
 lda #$9C
 ldx #$7F
 nop
 sty PF2
 sta COLUPF
 stx PF1
; 53
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$50
 sta COLUPF
 lda #$88
 sta GRP0
 lda #$AA
 sta GRP1
 lda #$3F
 sta PF2
 lda #$55
 ldx #$75
 bit $80
 sta GRP0
 stx GRP1
 lda #$9A
 ldx #$7F
 nop
 sty PF2
 sta COLUPF
 stx PF1
; 53
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$50
 sta COLUPF
 lda #$C8
 sta GRP0
 lda #$B3
 sta GRP1
 lda #$3F
 sta PF2
 lda #$67
 ldx #$57
 ldy #$98
 nop
 sta GRP0
 stx GRP1
 nop
 bit $80
 sty COLUPF
; 47
 sta WSYNC
 lda #$50
 sta COLUPF
 lda #$88
 sta GRP0
 lda #$A2
 sta GRP1
 lda #$55
 ldx #$96
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta GRP0
 sta GRP1
 nop
 nop
 nop
 stx COLUPF
; 47
 sta WSYNC
 ldx #$50
 stx COLUPF
 ldx #$88
 stx GRP0
 ldx #$A2
 stx GRP1
 ldx #$94
 nop
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta GRP0
 sta GRP1
 nop
 nop
 nop
 stx COLUPF
; 47
 sta WSYNC
 ldx #$50
 stx COLUPF
 ldx #$8E
 stx GRP0
 ldx #$A3
 stx GRP1
 ldx #$92
 nop
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta GRP0
 sta GRP1
 nop
 nop
 nop
 stx COLUPF
; 47
 sta WSYNC
 lda #$50
 sta COLUPF
 lda #$00
 sta GRP0
 sta GRP1
 ldx #$1C
 lda #$F0
 ldy #$00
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
 stx COLUPF
 sta HMP0
 sty HMP1
; 53
 sta WSYNC
 lda #$54
 sta COLUPF
 lda #$01
 sta NUSIZ0
 sta NUSIZ1
 lda #$1E
 sta COLUP0
 ldx #$90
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
 nop
 nop
 sta RESP0
 sta RESP1
 sta COLUP1
; 60
 sta WSYNC
 sta HMOVE
 ldy #$AA
 sty PF1
 sta COLUPF
 lda #$15
 sta PF2
 lda #$AB
 sta GRP0
 lda #$37
 sta GRP1
 lda #$FF
 ldx #$3F
 ldy #$90
 nop
 nop
 sta PF1
 lda #$6A
 bit $80
 stx PF2
 sty COLUPF
 ldx #$B3
 nop
 nop
 sta GRP0
 stx GRP1
; 62
 sta WSYNC
 lda #$1E
 sta COLUPF
 lda #$AA
 sta GRP0
 lda #$A5
 ldx #$4A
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
 lda #$AA
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 ldx #$5A
 stx COLUPF
 sta GRP0
 lda #$A5
 ldx #$4A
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
 lda #$AA
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 ldx #$48
 stx COLUPF
 sta GRP0
 lda #$B5
 ldx #$4A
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
 lda #$B3
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$46
 sta COLUPF
 lda #$AA
 sta GRP0
 lda #$A5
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
 lda #$AA
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 sta PF1
 ldx #$44
 stx COLUPF
 ldx #$15
 stx PF2
 sta GRP0
 ldx #$A5
 stx GRP1
 ldx #$FF
 lda #$3F
 nop
 nop
 nop
 nop
 bit $80
 stx PF1
 ldx #$4B
 bit $80
 sta PF2
 sty COLUPF
 lda #$AA
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$52
 sta COLUPF
 lda #$37
 ldx #$6C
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
 sty COLUPF
 sta GRP1
 lda #$33
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$52
 sta COLUPF
 lda #$00
 ldx #$10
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
 sty COLUPF
 sta GRP0
 sta GRP1
 sta HMP0
 stx HMP1
; 59
 sta WSYNC
 lda #$8F
 sta PF1
 lda #$54
 sta COLUPF
 lda #$27
 sta PF2
 lda #$04
 sta NUSIZ0
 sta NUSIZ1
 lda #$FF
 ldx #$3F
 ldy #$1C
 nop
 bit $80
 sta RESP0
 sta RESP1
 sta PF1
 lda #$9E
 stx PF2
 sty COLUPF
 sta COLUP0
 lda #$90
 sta COLUP1
; 59
 sta WSYNC
 sta HMOVE
 lda #$8F
 sta PF1
 lda #$56
 sta COLUPF
 lda #$27
 sta PF2
 lda #$DB
 sta GRP0
 lda #$FC
 sta GRP1
 lda #$7F
 ldx #$10
 ldy #$9C
 nop
 sta PF1
 lda #$6C
 bit $80
 stx PF2
 sty COLUPF
 sta GRP0
 lda #$7E
 sta GRP1
; 58
 sta WSYNC
 lda #$8F
 sta PF1
 lda #$54
 sta COLUPF
 lda #$27
 sta PF2
 lda #$DB
 sta GRP0
 sty COLUP0
 lda #$0C
 sta GRP1
 lda #$7F
 ldy #$9A
 nop
 nop
 sta PF1
 lda #$6C
 bit $80
 stx PF2
 sty COLUPF
 sta GRP0
 lda #$42
 sta GRP1
; 58
 sta WSYNC
 lda #$8F
 sta PF1
 lda #$54
 sta COLUPF
 lda #$27
 sta PF2
 lda #$DB
 sta GRP0
 lda #$1E
 sta COLUP0
 lda #$6C
 sta GRP1
 ldy #$9E
 sty COLUP1
 ldy #$7F
 sty PF1
 lda #$9C
 ldy #$6C
 stx PF2
 sta COLUPF
 sty GRP0
 lda #$5A
 sta GRP1
; 58
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$56
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$DB
 sta GRP0
 sty GRP1
 lda #$7F
 ldy #$9A
 nop
 nop
 nop
 bit $80
 sta PF1
 lda #$00
 bit $80
 stx PF2
 sty COLUPF
 sta GRP0
 lda #$5A
 sta GRP1
; 58
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$54
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$93
 sta GRP0
 lda #$1C
 sta COLUP0
 lda #$6C
 sta GRP1
 ldx #$7F
 lda #$1F
 ldy #$98
 stx PF1
 ldx #$6C
 bit $80
 sta PF2
 sty COLUPF
 stx GRP0
 lda #$42
 sta GRP1
; 58
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$52
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$DB
 sta GRP0
 lda #$46
 sta COLUP0
 lda #$0C
 sta GRP1
 lda #$90
 sta COLUP1
 lda #$7F
 sta PF1
 lda #$1F
 ldx #$96
 sta PF2
 stx COLUPF
 lda #$6C
 sta GRP0
 lda #$7E
 sta GRP1
; 60
 sta WSYNC
 ldx #$FF
 stx PF1
 ldx #$52
 stx COLUPF
 ldx #$3F
 stx PF2
 ldx #$DB
 stx GRP0
 ldx #$44
 stx COLUP0
 ldx #$FC
 stx GRP1
 ldx #$7F
 lda #$1F
 ldy #$94
 stx PF1
 ldx #$00
 bit $80
 sta PF2
 sty COLUPF
 stx GRP0
 lda #$7E
 sta GRP1
; 58
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$06
 sta COLUPF
 lda #$3F
 sta PF2
 stx GRP1
; 18
 sta WSYNC
 lda #$0C
 sta COLUPF
; 5
