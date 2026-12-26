Strip2
 sta WSYNC
 sta HMOVE
 lda #$30
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$00
 sta PF2
 sta GRP0
 sta GRP1
 lda #$06
 ldx #$18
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
; 53
 sta WSYNC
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
; 53
 sta WSYNC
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
; 53
 sta WSYNC
 ldx #$FC
 stx PF1
 ldx #$C6
 stx COLUPF
 ldx #$38
 stx PF2
 ldx #$44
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
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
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
; 53
 sta WSYNC
 ldx #$FC
 stx PF1
 ldx #$C4
 stx COLUPF
 ldx #$38
 stx PF2
 ldx #$44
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
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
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
; 53
 sta WSYNC
 ldx #$FE
 stx PF1
 ldx #$C4
 stx COLUPF
 ldx #$3C
 stx PF2
 ldx #$44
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
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 ldx #$FE
 stx PF1
 ldx #$C2
 stx COLUPF
 ldx #$3C
 stx PF2
 ldx #$32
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
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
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
; 53
 sta WSYNC
 ldx #$38
 stx PF1
 ldx #$C2
 stx COLUPF
 ldx #$18
 stx PF2
 ldx #$5C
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
 sta PF2
 stx COLUPF
 sty PF1
; 53
 sta WSYNC
 ldx #$38
 stx PF1
 ldx #$C0
 stx COLUPF
 ldx #$18
 stx PF2
 ldx #$5E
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
 sta PF2
 stx COLUPF
 sty PF1
 lda #$9E
 sta COLUP0
; 58
 sta WSYNC
 lda #$10
 sta PF1
 ldx #$24
 stx COLUPF
 sta PF2
 lda #$01
 sta GRP0
 lda #$11
 ldx #$5E
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 sty PF1
 ldy #$00
 bit $80
 sta PF2
 stx COLUPF
 sty GRP0
 lda #$9E
 sta COLUP1
; 58
 sta WSYNC
 lda #$10
 sta PF1
 ldy #$22
 sty COLUPF
 sta PF2
 lda #$05
 sta GRP0
 lda #$40
 sta GRP1
 lda #$7F
 ldx #$FC
 ldy #$11
 nop
 nop
 bit $80
 sta PF1
 stx GRP0
 lda #$5E
 sty PF2
 sta COLUPF
 lda #$3E
 sta GRP1
 lda #$34
 sta COLUP1
; 60
 sta WSYNC
 ldx #$10
 stx PF1
 lda #$24
 sta COLUPF
 stx PF2
 lda #$09
 sta GRP0
 lda #$20
 sta GRP1
 lda #$9C
 sta COLUP1
 lda #$7F
 ldx #$B4
 nop
 nop
 sta PF1
 stx GRP0
 lda #$5E
 sty PF2
 sta COLUPF
 lda #$3E
 sta GRP1
 lda #$34
 sta COLUP1
; 60
 sta WSYNC
 ldy #$10
 sty PF1
 lda #$22
 sta COLUPF
 sty PF2
 lda #$13
 sta GRP0
 lda #$90
 sta GRP1
 lda #$9E
 sta COLUP1
 lda #$7F
 ldy #$1F
 nop
 nop
 sta PF1
 stx GRP0
 lda #$5C
 sty PF2
 sta COLUPF
 lda #$3E
 sta GRP1
 lda #$34
 sta COLUP1
; 60
 sta WSYNC
 ldx #$10
 stx PF1
 ldy #$20
 sty COLUPF
 stx PF2
 ldy #$11
 sty GRP0
 stx GRP1
 ldx #$9C
 stx COLUP1
 ldx #$7F
 lda #$FC
 nop
 nop
 nop
 stx PF1
 sta GRP0
 lda #$5E
 sty PF2
 sta COLUPF
 lda #$3E
 sta GRP1
 lda #$34
 sta COLUP1
; 60
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$03
 sta GRP0
 lda #$80
 sta GRP1
 lda #$0C
 sta COLUP1
 lda #$B4
 nop
 nop
 stx PF1
 sta GRP0
 lda #$5E
 sty PF2
 sta COLUPF
 lda #$2E
 sta GRP1
 lda #$34
 sta COLUP1
; 60
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$C6
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$1F
 sta GRP0
 lda #$F8
 sta GRP1
 lda #$9C
 sta COLUP1
 lda #$B4
 nop
 nop
 stx PF1
 sta GRP0
 lda #$5E
 sty PF2
 sta COLUPF
 lda #$3E
 sta GRP1
 lda #$34
 sta COLUP1
; 60
 sta WSYNC
 ldy #$FF
 sty PF1
 ldy #$D8
 sty COLUPF
 ldy #$3F
 sty PF2
 sty GRP0
 ldy #$FC
 sty GRP1
 ldy #$9A
 sty COLUP1
 lda #$B4
 ldy #$1F
 nop
 nop
 stx PF1
 sta GRP0
 lda #$5E
 sty PF2
 sta COLUPF
 lda #$3E
 sta GRP1
 lda #$34
 sta COLUP1
; 60
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$37
 sta GRP0
 lda #$DC
 sta GRP1
 lda #$0E
 sta COLUP1
 lda #$FC
 nop
 nop
 stx PF1
 sta GRP0
 lda #$5C
 sty PF2
 sta COLUPF
 lda #$3E
 sta GRP1
 lda #$34
 sta COLUP1
; 60
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$D6
 sta COLUPF
 lda #$3F
 sta PF2
 sty GRP0
 lda #$0A
 sta COLUP0
 sta COLUP1
 lda #$F8
 sta GRP1
 lda #$00
 bit $80
 stx PF1
 sta GRP0
 lda #$5C
 sty PF2
 sta COLUPF
 lda #$3E
 sta GRP1
 lda #$34
 sta COLUP1
; 60
 sta WSYNC
 lda #$FF
 sta PF1
 lda #$C8
 sta COLUPF
 lda #$3F
 sta PF2
 lda #$07
 sta GRP0
 lda #$06
 sta COLUP0
 ldy #$E0
 sty GRP1
 sta COLUP1
 lda #$00
 ldy #$1F
 stx PF1
 sta GRP0
 lda #$5C
 sty PF2
 sta COLUPF
 lda #$3E
 sta GRP1
 lda #$34
 sta COLUP1
; 61
 sta WSYNC
 ldx #$FF
 stx PF1
 ldx #$C6
 stx COLUPF
 ldx #$3F
 stx PF2
 ldx #$0F
 stx GRP0
 ldx #$08
 stx COLUP0
 ldy #$F0
 sty GRP1
 stx COLUP1
 ldx #$C4
 lda #$00
 ldy #$3E
 nop
 bit $80
 stx COLUPF
 sta GRP0
 sty GRP1
 lda #$34
 sta COLUP1
; 58
 sta WSYNC
 lda #$D8
 sta COLUPF
 lda #$00
 sta GRP1
 lda #$C6
 ldx #$7F
 ldy #$0A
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
 stx GRP1
 sty COLUP1
 lda #$5A
 sta COLUP0
; 58
 sta WSYNC
 lda #$C8
 sta COLUPF
 lda #$90
 sta GRP0
 lda #$09
 sta GRP1
 lda #$1E
 sta COLUP1
 lda #$00
 nop
 nop
 nop
 nop
 nop
 nop
 nop
 bit $80
 sta GRP0
 sta GRP1
; 45
 sta WSYNC
 lda #$06
 sta COLUPF
; 5
 sta WSYNC
 lda #$0C
 sta COLUPF
; 5
