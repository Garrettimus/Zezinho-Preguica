Strip5
 sta WSYNC
 sta HMOVE
 lda #$00
 sta PF1
 sta PF2
 sta GRP0
 sta GRP1
 lda #$0F
 ldx #$36
 ldy #$3F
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
 sta PF2
 stx COLUPF
 sty PF1
 lda #$1E
 sta COLUP1
; 58
 sta WSYNC
 lda #$0F
 sta PF1
 lda #$06
 sta COLUPF
 lda #$07
 sta PF2
 lda #$32
 ldx #$FF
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
 lda #$0C
 nop
 nop
 sta GRP1
; 62
 sta WSYNC
 lda #$1F
 sta PF1
 lda #$04
 sta COLUPF
 lda #$0F
 sta PF2
 lda #$00
 sta GRP1
 lda #$32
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
 sty PF2
 sta COLUPF
 stx PF1
 lda #$12
 nop
 nop
 sta GRP1
; 62
 sta WSYNC
 sty PF1
 lda #$06
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$00
 sta GRP1
 lda #$32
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
 sty PF2
 sta COLUPF
 stx PF1
 lda #$1E
 sta COLUP0
; 58
 sta WSYNC
 sty PF1
 ldy #$04
 sty COLUPF
 ldy #$1F
 sty PF2
 ldy #$7A
 sty GRP0
 sta GRP1
 lda #$3F
 ldy #$32
 nop
 nop
 nop
 nop
 bit $80
 stx PF1
 ldx #$FB
 bit $80
 sta PF2
 sty COLUPF
 lda #$8C
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$06
 sta COLUPF
 lda #$42
 sta GRP0
 lda #$10
 sta GRP1
 lda #$FF
 ldx #$22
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
 lda #$52
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$04
 sta COLUPF
 lda #$72
 sta GRP0
 lda #$1C
 sta GRP1
 lda #$FF
 ldx #$23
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
 lda #$92
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 ldx #$06
 stx COLUPF
 ldx #$42
 stx GRP0
 lda #$10
 ldx #$22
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
 lda #$92
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$04
 sta COLUPF
 lda #$7B
 sta GRP0
 lda #$DE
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
 lda #$4C
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$02
 sta COLUPF
 lda #$00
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
 sty COLUPF
 sta GRP0
 sta GRP1
; 53
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$84
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$12
 sta GRP0
 lda #$47
 sta GRP1
 lda #$FF
 ldx #$3F
 nop
 nop
 bit $80
 sta PF1
 lda #$18
 bit $80
 stx PF2
 sty COLUPF
 ldx #$70
 nop
 nop
 sta GRP0
 stx GRP1
; 62
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$86
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$1A
 sta GRP0
 lda #$48
 sta GRP1
 lda #$FF
 ldx #$3F
 nop
 nop
 bit $80
 sta PF1
 lda #$24
 bit $80
 stx PF2
 sty COLUPF
 ldx #$80
 nop
 nop
 sta GRP0
 stx GRP1
; 62
 sta WSYNC
 ldx #$7F
 stx PF1
 ldx #$88
 stx COLUPF
 ldx #$1F
 stx PF2
 ldx #$16
 stx GRP0
 ldx #$48
 stx GRP1
 ldx #$FF
 lda #$3F
 nop
 nop
 bit $80
 stx PF1
 ldx #$24
 bit $80
 sta PF2
 sty COLUPF
 lda #$60
 nop
 nop
 stx GRP0
 sta GRP1
; 62
 sta WSYNC
 lda #$47
 sta PF1
 lda #$88
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$12
 sta GRP0
 lda #$48
 sta GRP1
 lda #$FF
 ldx #$3F
 nop
 nop
 bit $80
 sta PF1
 lda #$24
 bit $80
 stx PF2
 sty COLUPF
 ldx #$10
 nop
 nop
 sta GRP0
 stx GRP1
; 62
 sta WSYNC
 lda #$47
 sta PF1
 ldx #$88
 stx COLUPF
 ldx #$1F
 stx PF2
 ldx #$12
 stx GRP0
 sta GRP1
 lda #$FF
 ldx #$3F
 nop
 nop
 nop
 bit $80
 sta PF1
 lda #$18
 bit $80
 stx PF2
 sty COLUPF
 ldx #$E0
 nop
 nop
 sta GRP0
 stx GRP1
; 62
 sta WSYNC
 lda #$47
 sta PF1
 lda #$88
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$00
 sta GRP0
 sta GRP1
 ldx #$FF
 lda #$3F
 ldy #$36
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
 lda #$86
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$04
 sta NUSIZ0
 sta NUSIZ1
 lda #$FF
 ldx #$3F
 ldy #$1E
 nop
 bit $80
 sta RESP0
 sta RESP1
 sta PF1
 lda #$02
 stx PF2
 sty COLUPF
 sta COLUP0
 lda #$22
 sta COLUP1
; 59
 sta WSYNC
 sta HMOVE
 lda #$47
 sta PF1
 lda #$88
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$FC
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$40
 ldx #$10
 ldy #$34
 nop
 sta PF1
 lda #$00
 bit $80
 stx PF2
 sty COLUPF
 sta GRP0
 sta GRP1
; 56
 sta WSYNC
 lda #$47
 sta PF1
 lda #$88
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$B4
 sta GRP0
 lda #$2E
 sta GRP1
 lda #$0A
 sta COLUP1
 lda #$40
 ldx #$FE
 ldy #$10
 sta PF1
 stx GRP0
 lda #$34
 sty PF2
 sta COLUPF
 lda #$0A
 sta COLUP0
 lda #$7F
 sta GRP1
; 60
 sta WSYNC
 lda #$47
 sta PF1
 lda #$88
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$B4
 sta GRP0
 lda #$02
 sta COLUP0
 lda #$3E
 sta GRP1
 lda #$22
 sta COLUP1
 lda #$40
 sta PF1
 lda #$34
 ldx #$82
 sty PF2
 sta COLUPF
 stx GRP0
 lda #$41
 sta GRP1
; 58
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$88
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$B4
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$40
 ldx #$92
 nop
 nop
 bit $80
 sta PF1
 stx GRP0
 lda #$34
 sty PF2
 sta COLUPF
 lda #$55
 sta GRP1
 lda #$1E
 sta COLUP1
; 60
 sta WSYNC
 lda #$7F
 sta PF1
 lda #$86
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$FC
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$22
 sta COLUP1
 lda #$40
 ldx #$BA
 nop
 sta PF1
 stx GRP0
 lda #$34
 sty PF2
 sta COLUPF
 lda #$5E
 sta COLUP0
 lda #$49
 sta GRP1
; 60
 sta WSYNC
 lda #$7F
 sta PF1
 ldx #$86
 stx COLUPF
 ldx #$1F
 stx PF2
 ldx #$00
 stx GRP0
 ldx #$3E
 stx GRP1
 ldx #$0A
 stx COLUP1
 lda #$40
 ldx #$FE
 nop
 sta PF1
 stx GRP0
 lda #$34
 sty PF2
 sta COLUPF
 lda #$0A
 sta COLUP0
 lda #$7F
 sta GRP1
; 60
 sta WSYNC
 sta PF1
 lda #$86
 sta COLUPF
 lda #$1F
 sta PF2
 lda #$00
 sta GRP0
 lda #$3E
 sta GRP1
 lda #$22
 sta COLUP1
 lda #$38
 ldx #$34
 ldy #$06
 nop
 bit $80
 sta GRP0
 lda #$1C
 stx COLUPF
 sty COLUP0
 sta GRP1
 sty COLUP1
; 56
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$D2
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$00
 sta GRP0
 ldx #$3E
 stx GRP1
 ldx #$22
 stx COLUP1
 ldx #$1F
 lda #$32
 ldy #$7F
 nop
 nop
 nop
 nop
 stx PF2
 sta COLUPF
 sty PF1
 lda #$00
 sta GRP1
; 58
 sta WSYNC
 ldx #$FF
 stx PF1
 ldx #$D2
 stx COLUPF
 ldx #$3F
 stx PF2
 sty GRP1
 ldx #$0A
 stx COLUP1
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 sta GRP1
; 44
 sta WSYNC
 lda #$06
 sta COLUPF
; 5
 sta WSYNC
; 0
 sta WSYNC
 lda #$0C
 sta COLUPF
; 5
