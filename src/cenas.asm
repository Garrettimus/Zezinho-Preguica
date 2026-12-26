; ===================== BANCO 4: abertura e cenas =====================
 BANCO 4
 align 16
SetX4
 sta WSYNC
 sec
.d sbc #15
 bcs .d
 eor #7
 asl
 asl
 asl
 asl
 sta HMP0,x
 sta RESP0,x
 rts
Txt4a
 TXT48 TB1,SetX4
Txt4b
 TXT48 TB2,SetX4
Fig0
 FIG 0,40,1,FimFig
Fig1
 FIG 1,40,1,FimFig
Fig2
 FIG 2,40,1,FimFig
Fig3
 FIG 3,40,1,FimFig
Fig4
 FIG 4,40,1,FimFig
; prepara P0/P1 para a figura
PrepFig
 lda #3
 sta NUSIZ0
 sta NUSIZ1
 sta VDELP0
 sta VDELP1
 ldx #0
 lda #58
 jsr SetX4
 ldx #1
 lda #66
 jsr SetX4
 sta WSYNC
 sta HMOVE
 rts
FimFig
 sta WSYNC
 lda #0
 sta GRP0
 sta GRP1
 sta GRP0
 sta VDELP0
 sta VDELP1
 rts
CenaL
 inc timer
 bne .n
 dec timer
.n lda timer
 cmp #40
 bcc .r
 lda fire
 beq .t
.ok lda #1
 sta acao
.r rts
.t ldx cena       ; esconderijos e quarto esperam o botao
 cpx #6
 beq .r
 cpx #12
 beq .r
 cpx #2
 beq .r
 lda timer
 cmp #250
 bcs .ok
 rts
CenaK
 lda #$0E
 sta COLUP0
 sta COLUP1
 lda #<Letr4
 sta p0p
 lda #>Letr4
 sta p0p+1
 lda #0
 sta PF0
 sta PF1
 sta PF2
 sta COLUBK
 sta WSYNC
 sta VBLANK
 ldx #12
 jsr Linhas4
 jsr Txt4a
 lda FigE+3
 sta WSYNC
 sta COLUBK
 ldx #16
 jsr Linhas4
 jsr PrepFig
 jsr VaiFig
 lda FigE+4
 sta WSYNC
 sta COLUBK
 ldx #16
 jsr Linhas4
 lda #0
 sta COLUBK
 lda #$1E
 sta COLUP0
 sta COLUP1
 jsr Txt4b
 ldx #PADC
 jsr Linhas4
 lda #2
 sta VBLANK
 rts
PADC=38
VaiFig
 lda FigE
 sta vec
 lda FigE+1
 sta vec+1
 ldx FigE+2
 cpx #4
 bne .f
 jmp (vec)
.f jmp De4
Linhas4 sta WSYNC
 dex
 bne Linhas4
 rts
; ================= ABERTURA =================
TituloL
 inc timer
 bne .n
 dec timer
.n lda timer
 cmp #30
 bcc .r
 lda fire
 beq .r
 ldx #1
 lda joy         ; cima + botao: direto para o jogo secreto
 lsr
 bcc .s
 inx
.s stx acao
.r rts
; letras de playfield assimetrico: nome, linhas por ponto
 MAC LOGO ; prefixo, total de linhas, tabela de linha, cor
 ldx #{2}-1
.l ldy {3},x
 lda {4},x
 sta WSYNC
 sta COLUPF        ;3
 lda {1}_0,y
 sta PF0
 lda {1}_1,y
 sta PF1
 lda {1}_2,y
 sta PF2           ;24
 lda {1}_3,y
 nop
 sta PF0           ;33
 lda {1}_4,y       ;37
 nop
 sta PF1           ;42
 lda {1}_5,y       ;46
 nop
 nop
 sta PF2           ;53

 dex
 bpl .l
 sta WSYNC
 lda #0
 sta PF0
 sta PF1
 sta PF2
 ENDM
TituloK
 lda #0
 sta CTRLPF
 sta PF0
 sta PF1
 sta PF2
 lda #$80
 sta COLUBK
 sta WSYNC
 lda #0
 sta VBLANK
 ldx #15
 jsr Linhas4
 LOGO L1,35,Lin5,CorL1
 ldx #5
 jsr Linhas4
 jsr Logo2
 lda #$70
 sta COLUBK
 lda #$1E
 sta COLUP0
 sta COLUP1
 lda #<Letr5
 sta p0p
 lda #>Letr5
 sta p0p+1
 jsr Txt4a
 lda #<Letr6
 sta p0p
 lda #>Letr6
 sta p0p+1
 jsr Txt4b
 lda #$62
 sta fundoT
 sta WSYNC
 sta COLUBK
 jsr PrepFig
 jsr Fig5
 lda #$50
 sta WSYNC
 sta COLUBK
 ldx #PADT
 jsr Linhas4
 lda #2
 sta VBLANK
 rts
PADT=7
Logo2
 LOGO L2,28,Lin4,CorL2
 rts
Fig5
 FIG 5,35,0,FimFig
Lin5 .byte 0,0,0,0,0,1,1,1,1,1,2,2,2,2,2,3,3,3,3,3,4,4,4,4,4,5,5,5,5,5,6,6,6,6,6
Lin4 .byte 0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,6,6,6,6
CorL1 .byte $32,$34,$34,$36,$34,$36,$36,$38,$36,$38,$38,$3A,$38,$3A,$3A,$2A,$3A,$2A,$2A,$2C,$2A,$2C,$2C,$1C,$2C,$1C,$1C,$1E,$1C,$1E,$1E,$1E,$0E,$1E,$0E
CorL2 .byte $90,$92,$92,$94,$92,$94,$94,$96,$94,$96,$96,$98,$96,$98,$98,$9A,$98,$9A,$9A,$9C,$9A,$9C,$9C,$9E,$9C,$9E,$9E,$0E

 align 256
 include "arte4.inc"
 FIMBANCO 4
