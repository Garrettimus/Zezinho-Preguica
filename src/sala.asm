; ===================== BANCO 5: fliperamas e videoclube por dentro =====================
 BANCO 5
 align 16
SetX5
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
Txt5a
 TXT48 TB1,SetX5
Txt5b
 TXT48 TB2,SetX5
LetrA .byte 0,$52,$54,$56,$64,$62
LetrB .byte 0,$90,$92,$94,$92,$90
; ---- logica
SalaL
 lda minv
 bne .m0
 lda joy          ; espera soltar o controle ao entrar
 bne .an
 inc minv
.m0
 lda joy
 and #8
 beq .e
 lda mx
 cmp #124
 bcs .e
 inc mx
 lda #0
 sta mdir
.e lda joy
 and #4
 beq .an
 lda #8
 sta mdir
 dec mx
 lda mx
 cmp #4
 bcs .an
.sai lda #1
 sta acao
 rts
.an
 lda minv
 beq .sel
 lda joy
 and #2
 bne .sai
; maquina em frente: centros 48, 80, 112
.sel ldy #0
 lda mx
 cmp #56
 bcc .c
 iny
 cmp #88
 bcc .c
 iny
.c sty mt
 lda local
 cmp #2
 beq .b
 iny
 iny
 iny
 cmp #9
 beq .b
 iny
 iny
 iny
.b sty mjogo
 lda fire
 beq .r
 ldx #2           ; joga; so o fliperama cobra ficha
 cpy #6
 bcs .g
 lda moedas
 beq .r
.g stx acao
.r rts
; ---- desenho
SalaK
 lda #$0E
 sta COLUP0
 sta COLUP1
 lda #1
 sta CTRLPF
 lda #0
 sta PF0
 sta PF1
 sta PF2
 lda #<LetrA
 ldy #>LetrA
 ldx local
 cpx #3
 bne .l0
 lda #<LetrB
 ldy #>LetrB
.l0 sta p0p
 sty p0p+1
 sta WSYNC
 lda #0
 sta VBLANK
 sta WSYNC
 sta WSYNC
 jsr Txt5a
; graficos do local
 ldx local
 lda #<Maq0
 ldy #>Maq0
 cpx #3
 bne .g0
 lda #<Est0
 ldy #>Est0
.g0 sta p0p
 sty p0p+1
 sta WSYNC
 clc
 adc #32
 sta p1p
 tya
 adc #0
 sta p1p+1
 lda p1p
 clc
 adc #32
 sta p2p
 lda p1p+1
 adc #0
 sta p2p+1
 sta WSYNC
 lda #0
 sta COLUBK
 lda #<Par0
 ldy #>Par0
 cpx #2
 beq .p
 lda #<Par1
 ldy #>Par1
 cpx #3
 beq .p
 lda #<Par2
 ldy #>Par2
.p sta p3p
 sty p3p+1
 sta WSYNC
; tiras das telas correm com o quadro
 lda frame
 lsr
 lsr
 lsr
 and #15
 clc
 adc #<Telas
 sta p4p
 lda #>Telas
 sta p4p+1
 sta p5p+1
 sta vec+1
 lda p4p
 clc
 adc #48
 sta p5p
 lda frame
 lsr
 lsr
 and #15
 adc #<Telas+96
 sta vec
 lda #6
 sta NUSIZ0
 sta NUSIZ1
 ldx #0
 lda #36
 jsr SetX5
 ldx #1
 lda #44
 jsr SetX5
; parede de cima
 ldy #31
 lda (p3p),y
 ldx #22
 sta WSYNC
 sta HMOVE
.t sta WSYNC
 sta COLUBK
 sta HMCLR
 dex
 bne .t
; destaque da maquina escolhida: letreiro pisca
 ldy #31
.k
 lda (p2p),y
 tax
 sta WSYNC
 lda (p0p),y
 sta GRP0
 lda (p1p),y
 sta GRP1
 stx COLUP0
 stx COLUP1        ;19
 lda (p4p),y
 sta COLUPF        ;27
 nop
 nop
 nop
 nop
 lda (p5p),y       ;40
 sta COLUPF        ;43
 nop
 lda (vec),y       ;50
 sta COLUPF        ;53
 lda (p3p),y       ;58
 tax               ;60
 lda SalaPf,y      ;64
 sta tmp           ;67
 sta WSYNC
 stx COLUBK        ;3
 lda tmp           ;6
 sta PF1           ;9
 sta PF2           ;12
 lda (p4p),y
 sta COLUPF        ;20
 bit tmp
 nop
 nop
 nop
 nop
 nop
 nop
 lda (p5p),y       ;40
 sta COLUPF        ;43
 nop
 lda (vec),y       ;50
 sta COLUPF        ;53
 dey
 bpl .k
 sta WSYNC
 lda #0
 sta GRP0
 sta GRP1
 sta PF1
 sta PF2
 lda #$02
 sta COLUBK
; indicador: seta sob a maquina (bola nao; usa piso)
 ldx mt
 lda SetaX,x
 ldx #0
 stx NUSIZ1
 jsr SetX5
 lda #0
 sta NUSIZ0
 sta WSYNC
 sta HMOVE
 lda frame
 and #8
 ora #$16
 sta COLUP0
 ldy #4
.se sta WSYNC
 lda Seta,y
 sta GRP0
 dey
 bpl .se
 sta HMCLR
 lda #0
 sta WSYNC
 sta GRP0
; piso com o menino e o dono
 lda mdir
 sta REFP0
 lda #0
 sta REFP1
 ldx #0
 lda mx
 jsr SetX5
 lda mx
 cmp #105
 bcs .lg
 sta WSYNC      ; mesma conta de linhas em qualquer posicao
.lg
 ldx #1
 lda #136
 jsr SetX5
 lda #<SKP
 ldy #>SKP
 ldx joy
 beq .kp
 lda frame
 and #8
 beq .ka
 lda #<SKB
 ldy #>SKB
 bne .kp
.ka lda #<SKA
 ldy #>SKA
.kp sta p0p
 sty p0p+1
 sta WSYNC
 sta HMOVE
 ldy #13
.pi
 lda Piso+2,y
 sta WSYNC
 sta COLUBK
 lda (p0p),y
 sta GRP0
 lda SKCor,y
 sta COLUP0
 lda SDono,y
 sta GRP1
 lda SDonoC,y
 sta COLUP1
 sta WSYNC
 dey
 bpl .pi
 sta WSYNC
 lda #0
 sta GRP0
 sta GRP1
 sta GRP0
 ldx #16
 lda Piso
.pb sta WSYNC
 sta COLUBK
 dex
 bne .pb
 lda #$1E
 sta COLUP0
 sta COLUP1
 lda #<LetrA
 ldy #>LetrA
 ldx local
 cpx #3
 bne .l1
 lda #<LetrB
 ldy #>LetrB
.l1 sta p0p
 sty p0p+1
 jsr Txt5b
 lda #0
 sta WSYNC
 sta COLUBK
 ldx #PADS
.pd sta WSYNC
 dex
 bne .pd
 lda #2
 sta VBLANK
 rts
PADS=15
SetaX .byte 40,72,104
Seta .byte $FF,$7E,$3C,$18,$18
FimFig5
 sta WSYNC
 lda #0
 sta GRP0
 sta GRP1
 sta GRP0
 sta VDELP0
 sta VDELP1
 rts
 include "arte5.inc"
; ================= TESOUROS LCD: uma tela = 8 posicoes fixas =================
; bx=pos  bt=no ar  bv=jacare  bn=escorpiao  bx+1=lado  bx+2=tique  bx+3=tesouro  bx+4=repeticao  bx+5=pai
; ---- duas figuras de cena moram aqui (chamadas pelo banco 4)
FigV
 FIG 7,40,1,FimFig5
FigJ
 FIG 8,40,1,FimFig5
FigB
 FIG 9,40,1,FimFig5
FigS
 FIG 10,40,1,FimFig5
FigG              ; o minigame do menino
 lda #$EC
 sta fundoT
 ldx #15
.t sta WSYNC
 sta COLUBK
 dex
 bne .t
 FIG 12,25,0,FimG
FimG
 ldx #15
.u sta WSYNC
 stx tmp
 lda #0
 sta GRP0
 sta GRP1
 sta GRP0
 dex
 bne .u
 jmp FimFig5
; monta o meio do rosto na RAM (metade esquerda e seu espelho). X=cena... entra com p1p livre
PrepW
 ldy #39
.l lda (p1p),y
 cpy #10
 bcs .a
 lda RostoV,y      ; o vestido e um so
.a sta SCW,y
 sta tmp
 jsr EspelhaB
 sta MeioD,y
 dey
 bpl .l
 rts
 include "arte5c.inc"
 include "arte45.inc"
C12_0
C12_5
 .byte $00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$E7,$E7,$81,$81,$E7,$E7
 .byte $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00
C12_1
C12_4
 .byte $00,$FF,$FF,$FF,$00,$00,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00
 .byte $00,$00,$00,$00,$FF,$FF,$FF,$FF,$00
C12_2
 .byte $00,$FF,$FF,$FF,$00,$00,$FF,$00,$46,$6C,$38,$BA,$7C,$1C,$3F,$1C
 .byte $00,$00,$00,$00,$FF,$FF,$FF,$FF,$00
C12_3
 .byte $00,$FF,$FF,$FF,$00,$00,$FF,$5A,$7E,$9C,$C0,$00,$00,$FF,$99,$FF
 .byte $99,$7E,$00,$00,$FF,$FF,$FF,$FF,$00
C12_c
 .byte $90,$90,$90,$92,$92,$90,$90,$90,$90,$90,$90,$90,$90,$90,$90,$90
 .byte $90,$90,$90,$90,$92,$94,$96,$9A,$90
 FIMBANCO 5
