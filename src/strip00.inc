Strip0
 sta WSYNC
 sta HMOVE
 lda #$60
 sta PF1
 lda #$34
 sta COLUPF
 lda #$00
 sta PF2
 ldx #$82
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
 stx COLUPF
 sta GRP0
 sta GRP1
 sty PF1
; 56
 sta WSYNC
 lda #$6F
 sta PF1
 lda #$46
 sta COLUPF
 lda #$07
 sta PF2
 lda #$84
 ldx #$0F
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
 stx PF1
; 53
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$44
 sta COLUPF
 stx PF2
 lda #$88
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
 nop
 bit $80
 sta COLUPF
 stx PF1
; 50
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$48
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$9A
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
 bit $80
 stx PF2
 sta COLUPF
 sty PF1
; 53
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$46
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$84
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
 ldy #$0E
 bit $80
 stx PF2
 sta COLUPF
 sty COLUP0
 sty COLUP1
; 56
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$44
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$79
 sta GRP0
 lda #$CE
 sta GRP1
 lda #$FF
 ldy #$82
 nop
 nop
 bit $80
 sta PF1
 lda #$64
 bit $80
 stx PF2
 sty COLUPF
 ldx #$18
 nop
 nop
 sta GRP0
 stx GRP1
; 62
 sta WSYNC
 lda #$48
 sta COLUPF
 lda #$42
 sta GRP0
 lda #$10
 ldx #$94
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
 lda #$24
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$44
 sta COLUPF
 lda #$42
 sta GRP0
 lda #$10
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
 lda #$24
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$46
 sta COLUPF
 lda #$71
 sta GRP0
 lda #$90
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
 lda #$3C
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$42
 sta COLUPF
 lda #$40
 sta GRP0
 lda #$50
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
 lda #$24
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$40
 sta COLUPF
 sta GRP0
 lda #$50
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
 sty COLUPF
 sta GRP1
 lda #$24
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$26
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$7B
 sta GRP0
 lda #$8E
 sta GRP1
 lda #$FF
 ldx #$3F
 nop
 nop
 bit $80
 sta PF1
 lda #$67
 bit $80
 stx PF2
 sty COLUPF
 ldx #$A4
 nop
 nop
 sta GRP0
 stx GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$2C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$00
 sta GRP0
 sta GRP1
 ldx #$FF
 lda #$3F
 ldy #$9A
 nop
 nop
 bit $80
 stx PF1
 ldx #$00
 bit $80
 sta PF2
 sty COLUPF
 stx HMP0
 lda #$10
 sta HMP1
; 58
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$2E
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$04
 sta NUSIZ0
 sta NUSIZ1
 lda #$FF
 ldx #$3F
 ldy #$0C
 nop
 bit $80
 sta RESP0
 sta RESP1
 sta PF1
 lda #$82
 stx PF2
 sty COLUPF
 sta COLUP0
 lda #$36
 sta COLUP1
; 59
 sta WSYNC
 sta HMOVE
 ldy #$4D
 sty PF1
 ldy #$2E
 sty COLUPF
 ldy #$1F
 sty PF2
 ldy #$FC
 sty GRP0
 ldy #$3E
 sty GRP1
 ldy #$FF
 lda #$07
 nop
 nop
 sty PF1
 sta GRP0
 lda #$0E
 stx PF2
 sta COLUPF
 lda #$36
 sta COLUP0
 lda #$E0
 sta GRP1
; 60
 sta WSYNC
 lda #$4D
 sta PF1
 lda #$2E
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$B4
 sta GRP0
 lda #$9C
 sta COLUP0
 lda #$3E
 sta GRP1
 lda #$97
 ldx #$0F
 ldy #$25
 sta PF1
 stx GRP0
 lda #$0E
 sty PF2
 sta COLUPF
 lda #$36
 sta COLUP0
 lda #$F0
 sta GRP1
; 60
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$2C
 sta COLUPF
 lda #$1F
 sta PF2
 ldx #$B4
 stx GRP0
 ldx #$9C
 stx COLUP0
 ldx #$3E
 stx GRP1
 ldx #$97
 nop
 nop
 stx PF1
 sta GRP0
 lda #$0E
 sty PF2
 sta COLUPF
 lda #$36
 sta COLUP0
 lda #$F8
 sta GRP1
; 60
 sta WSYNC
 lda #$4D
 sta PF1
 lda #$2E
 sta COLUPF
 lda #$1F
 sta PF2
 ldy #$FC
 sty GRP0
 ldy #$9C
 sty COLUP0
 ldy #$3E
 sty GRP1
 ldy #$25
 nop
 nop
 stx PF1
 sta GRP0
 lda #$0E
 sty PF2
 sta COLUPF
 lda #$36
 sta COLUP0
 lda #$F8
 sta GRP1
; 60
 sta WSYNC
 lda #$4D
 sta PF1
 lda #$2E
 sta COLUPF
 ldx #$1F
 stx PF2
 ldx #$B4
 stx GRP0
 ldx #$9A
 stx COLUP0
 sta GRP1
 lda #$FF
 ldx #$12
 ldy #$3F
 nop
 sta PF1
 stx GRP0
 lda #$9C
 sty PF2
 sta COLUPF
 lda #$36
 sta COLUP0
 lda #$98
 sta GRP1
; 60
 sta WSYNC
 ldy #$4D
 sty PF1
 ldy #$2E
 sty COLUPF
 ldy #$1F
 sty PF2
 ldy #$B4
 sty GRP0
 ldy #$9A
 sty COLUP0
 ldy #$3E
 sty GRP1
 ldy #$97
 lda #$25
 nop
 sty PF1
 stx GRP0
 ldx #$0E
 sta PF2
 stx COLUPF
 lda #$36
 sta COLUP0
 lda #$98
 sta GRP1
; 60
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$2E
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$B4
 sta GRP0
 lda #$9A
 sta COLUP0
 lda #$3E
 sta GRP1
 lda #$12
 ldx #$25
 nop
 sty PF1
 sta GRP0
 lda #$0E
 stx PF2
 sta COLUPF
 lda #$36
 sta COLUP0
 lda #$98
 sta GRP1
; 60
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$2C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$FC
 sta GRP0
 lda #$82
 sta COLUP0
 lda #$3E
 sta GRP1
 lda #$1E
 nop
 nop
 sty PF1
 sta GRP0
 lda #$0E
 stx PF2
 sta COLUPF
 lda #$34
 sta COLUP0
 lda #$F8
 sta GRP1
; 60
 sta WSYNC
 ldx #$7F
 stx PF1
 ldx #$2C
 stx COLUPF
 ldx #$1F
 stx PF2
 ldx #$00
 stx GRP0
 ldx #$3E
 stx GRP1
 ldx #$34
 stx COLUP1
 ldx #$FF
 lda #$3F
 ldy #$0C
 stx PF1
 ldx #$1E
 bit $80
 sta PF2
 sty COLUPF
 stx GRP0
 lda #$F8
 sta GRP1
; 58
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$2C
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$00
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$FF
 ldx #$3F
 nop
 nop
 bit $80
 sta PF1
 lda #$1E
 bit $80
 stx PF2
 sty COLUPF
 sta GRP0
 lda #$F8
 sta GRP1
; 58
 sta WSYNC
 ldy #$7F
 sty PF1
 ldy #$2A
 sty COLUPF
 ldy #$1F
 sty PF2
 ldy #$00
 sty GRP0
 ldy #$3E
 sty GRP1
 ldy #$FF
 lda #$0A
 nop
 nop
 bit $80
 sty PF1
 ldy #$1E
 bit $80
 stx PF2
 sta COLUPF
 sty GRP0
 lda #$F8
 sta GRP1
; 58
 sta WSYNC
 lda #$F0
 sta PF0
 lda #$C4
 sta COLUPF
 lda #$FF
 sta PF2
 lda #$49
 sta GRP0
 lda #$4A
 sta COLUP0
 lda #$3E
 sta GRP1
 lda #$0A
 sta COLUP1
 ldy #$FC
 nop
 stx GRP0
 sta COLUP0
 sty GRP1
; 48
 sta WSYNC
 lda #$C6
 sta COLUPF
 lda #$B6
 sta GRP0
 lda #$46
 sta COLUP0
 lda #$7F
 sta GRP1
 ldx #$0C
 stx COLUP1
 ldy #$FE
 nop
 nop
 nop
 nop
 nop
 nop
 sta GRP0
 stx COLUP0
 sty GRP1
; 48
 sta WSYNC
 lda #$06
 sta COLUPF
 lda #$00
 sta GRP0
 sta GRP1
; 13
 sta WSYNC
 stx COLUPF
; 3
