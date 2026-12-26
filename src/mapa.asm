; ===================== BANCO 1: quarteiroes da tela 1 =====================
 BANCO 1
 include "strip00.inc"
 jmp Volta1
 include "strip10.inc"
 jmp Volta1
 include "strip20.inc"
Volta1
 PULA RuaTopo,3
; ---- textos numericos -> tx
TxHora
 lda dia
 asl
 adc dia
 tax
 lda TDias,x
 sta tx
 lda TDias+1,x
 sta tx+1
 lda TDias+2,x
 sta tx+2
 lda #C_ESP
 sta tx+3
 sta tx+9
 lda hora
 lsr
 clc
 adc #7
 ldy #0
.dz cmp #10
 bcc .dz1
 sbc #10
 iny
 bne .dz
.dz1 sta tx+5
 sty tx+4
 lda #C_H
 sta tx+6
 lda hora
 lsr
 lda #0
 sta tx+8
 bcc .h0
 lda #3
.h0 sta tx+7
 rts
TxPlac
 ldx #0
 ldy #0
.s lda score,x
 lsr
 lsr
 lsr
 lsr
 sta tx,y
 lda score,x
 and #15
 sta tx+1,y
 iny
 iny
 inx
 cpx #3
 bne .s
 ldx #5
 lda #C_ESP
.e sta tx+6,x
 dex
 bpl .e
 ldx vidas
 beq .v
 lda #C_COR
.vl sta tx+6,x
 dex
 bne .vl
.v lda fita
 beq .m
 lda #C_FITA
 sta tx+11
.m rts
TxNum
 ldx #11
 lda #C_ESP
.e sta tx,x
 dex
 bpl .e
 lda mpts
 jsr Bcd2
 stx tx
 sta tx+1
 lda #C_TRACO
 sta tx+2
 lda meta
 jsr Bcd2
 stx tx+3
 sta tx+4
 lda mt
 jsr Bcd2
 stx tx+10
 sta tx+11
 ldx mvid
 beq .m
 lda #C_COR
.v sta tx+5,x
 dex
 bne .v
.m rts
Bcd2 pha
 lsr
 lsr
 lsr
 lsr
 tax
 pla
 and #15
 rts
; marca o minijogo vencido (X) e conta os diferentes -> tmp
Marca
 ldx mjogo
 lda #0
 sta tmp
 sec
.b rol
 rol tmp
 dex
 bpl .b
 ora jogados
 sta jogados
 sta tmp2
 lda tmp
 ora jogados+1
 sta jogados+1
 ldx #0
 lsr
 bcc .c1
 inx
.c1 lda tmp2
 beq .c2
 lsr
 sta tmp2
 bcc .c1
 inx
 bne .c1
.c2 stx tmp
 cpx #6
 bcc .r
 lda #0
 sta jogados
 sta jogados+1
.r rts
 include "dias.inc"
 FIMBANCO 1
; ===================== BANCO 2: quarteiroes da tela 2 =====================
 BANCO 2
 include "strip30.inc"
 jmp Volta2
 include "strip40.inc"
 jmp Volta2
 include "strip50.inc"
Volta2
 PULA RuaTopo,3
; ---- minigame de bolso: monta as faixas do visor (so posicoes fixas)
LcdI
 lda #$10
 sta meta
 lda #$60
 sta mt
 lda #3
 sta mvid
 lda #0
 sta sx
 sta ox
 sta bx+4
 sta bx+5
 sta mfim
LcdT              ; tela nova
 lda #0
 sta bx
 sta bx+1
 sta bt
 lda rnd
 and #3
 tax
 inx
 stx bv
 lda #7
 sta bn
 lda rnd
 lsr
 lsr
 lsr
 and #3
 clc
 adc #3
 sta bx+3
 rts
LcdD
 lda bx
 cmp #8
 bcc .d
 jsr LcdT
.d ldx #7
.l lda #0
 sta SCW+B_X,x
 sta SCW+B_G,x
 sta SCW+B_N,x
 sta SCW+B_P,x
 lda #<TiroT
 sta SCW+B_S,x
 sta SCW+B_B,x
 dex
 bpl .l
 ldx bx+3        ; tesouro, no alto
 bmi .st
 lda LcdX,x
 sta SCW+B_X+4
 lda #LCD_TES
 sta SCW+B_G+4
.st ldx bn        ; escorpiao, no chao
 lda LcdX,x
 sta SCW+B_X+5
 lda #LCD_ESC
 sta SCW+B_G+5
 lda bx+1
 and #8
 sta SCW+B_N+5
 ldx bv          ; jacare, no buraco
 lda LcdX,x
 sta SCW+B_X+6
 lda #LCD_JAC
 sta SCW+B_G+6
 lda mt2
 and #32
 lsr
 lsr
 sta SCW+B_N+6
 ldx bx          ; heroi
 lda LcdX,x
 sta mx
 lda minv
 and #8
 bne .r
 ldx #5
 lda #LCD_HER
 ldy bt
 beq .p
 dex
 lda #LCD_PUL
.p sta SCW+B_P,x
.r rts
LcdX .byte 22,35,48,61,74,87,100,113,120
 FIMBANCO 2
; ===================== BANCO 3: ceu, ruas, textos =====================
 BANCO 3
ASFALTO=$02
; ---- posiciona objeto X na coluna A (gasta 1 linha)
 align 16
SetX3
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
; ---- faixa de texto de 48 px, 10 linhas (+4); fundo por linha dupla em (p0p) 5..1
Txt48
 TXT48 TB1,SetX3
Txt48b
 TXT48 TB2,SetX3
; ---- monta tx (12 letras) no buffer TB1 (MontaTx) ou TB2 (MontaTx2)
MontaTx2
 ldy #30
 .byte $2C
MontaTx
 ldy #0
 ldx #0
.c stx tmp3
 sty tmp
 ldy tx+1,x
 lda tx,x
 tax
 lda FE0,x
 ora FD0,y
 sta p2p
 lda FE1,x
 ora FD1,y
 sta p2p+1
 lda FE2,x
 ora FD2,y
 sta p3p
 lda FE3,x
 ora FD3,y
 sta p3p+1
 lda FE4,x
 ora FD4,y
 ldy tmp
 sta SCW+TB1+4,y
 lda p2p
 sta SCW+TB1,y
 lda p2p+1
 sta SCW+TB1+1,y
 lda p3p
 sta SCW+TB1+2,y
 lda p3p+1
 sta SCW+TB1+3,y
 tya
 clc
 adc #5
 tay
 ldx tmp3
 inx
 inx
 cpx #12
 bne .c
 rts
; ---- enche os buffers do menino no quarteirao (0 = linha de baixo)
EncheK
 lda #16
 sec
 sbc kd
 tay
 ldx #0
.l cpy #12
 bcs .v
 lda (p0p),y
 sta SCW,x
 lda KCor,y
 sta SCW+31,x
.c iny
 inx
 cpx #29
 bne .l
 rts
.v lda #0
 sta SCW,x
 beq .c
; ================= KERNEL DO BAIRRO =================
MapaK
 lda tela
 asl
 adc tela
 sta stri
 lda #$0E
 sta COLUP0
 sta COLUP1
 lda #1
 sta CTRLPF
 lda #0
 sta PF0
 sta PF1
 sta PF2
 sta REFP0
 sta REFP1
 ldx ceu
 lda CeuL,x
 sta p0p
 lda CeuH,x
 sta p0p+1
 ldy #5
 lda (p0p),y
 sta WSYNC
 sta COLUBK
 lda #0
 sta VBLANK
 jsr Txt48        ; 1+2+1+10 = 14 linhas (0..13)
; serras: 14 linhas
 lda ceu
 asl
 asl
 asl
 asl
 sta tmp3
 ldy #0
.s
 tya
 clc
 adc tmp3
 tax
 lda CeuBaixo,x
 pha
 lda CeuSerra,x
 tax
 pla
 sta WSYNC
 sta COLUBK
 stx COLUPF
 lda SerraA,y
 sta PF0
 lda SerraB,y
 sta PF1
 lda SerraC,y
 sta PF2
 iny
 cpy #9
 bne .s
 sta WSYNC
 lda #ASFALTO
 sta COLUBK
 lda #0
 sta PF0
 sta PF1
 sta PF2
; posiciona detalhes do quarteirao 0
 lda #0

 sta tmp3         ; rua atual
 jmp Quart
; ---- depois de cada quarteirao
RuaTopo
 sta WSYNC
 lda #$FF
 sta PF1
 ldx tmp3
 lda CalF2,x
 sta PF2
 lda Zebra2,x
 sta zeb
 lda #$0C
 sta COLUPF
 lda #0
 sta GRP0
 sta GRP1
 ldx tmp3
 lda skl,x
 sta p0p
 lda skh,x
 sta p0p+1
 lda skc,x
 sta p3p
 lda #>KCor
 sta p3p+1
 lda sal,x
 sta p1p
 lda scl_,x
 sta p2p
 lda #>GPai
 sta p1p+1
 lda #>CPai
 sta p2p+1
 lda anus,x
 sta NUSIZ1
 lda kref
 sta REFP0
 lda aref,x
 sta REFP1
 ldy #0
 sty NUSIZ0
 ldy #15
 lda kx
 jmp RuaPos
 align 32
RuaPos
 sta WSYNC        ; linha 2: menino
 sec
.d0 sbc #15
 bcs .d0
 eor #7
 asl
 asl
 asl
 asl
 sta.w HMP0
 sta.w RESP0
 lda ax,x
 sta WSYNC        ; linha 3: quem passa
 sec
.d1 sbc #15
 bcs .d1
 eor #7
 asl
 asl
 asl
 asl
 sta.w HMP1
 sta.w RESP1
 sta WSYNC
 sta HMOVE
 lda (p2p),y
 tax
 lda #0
 sta PF0
 sta PF1
 sta PF2
 lda #$0C
 sta COLUPF
.r
 sta WSYNC
 stx COLUP1        ;3
 lda Faixa,y
 sta PF1           ;10
 lda (p0p),y
 sta GRP0          ;18
 lda (p3p),y
 sta COLUP0        ;26
 lda (p1p),y
 sta GRP1          ;34
 lda ZebraT,y
 and zeb
 sta PF0           ;44
 and #$C0
 ora FaixaB,y
 nop
 nop
 nop
 sta PF2           ;59: vale para a linha seguinte, nos dois lados
 dey
 bmi .f
 lda (p2p),y
 tax
 jmp .r            ;73
.f
 sta WSYNC
 lda #0
 sta PF0
 sta GRP0
 sta GRP1
 sta GRP0
 lda #$FF
 sta PF1
 lda #$3F
 sta PF2
 lda #$0C
 sta COLUPF
 inc stri
 inc tmp3
 lda tmp3
 cmp #3
 bne .nr
 jmp Rodape
.nr
; ---- desenha o quarteirao tmp3 da tela atual
Quart
 lda tmp3
 beq .n
 cmp kkid
 bne .n
 jmp QuartK
.n
 lda #0
 sta REFP0
 sta REFP1
 ldy stri
 lda PosN,y
 sta NUSIZ0
 sta NUSIZ1
 lda PosP1,y
 ldx #1
 jsr SetX3
 sta WSYNC
 lda StL,y
 sta vec
 lda StH,y
 sta vec+1
 ldx tela
 inx
 lda PosP0,y
 POSI HMP0,RESP0
 jmp Pula
PosP0 .byte 96,24,44,96,96,96
PosP1 .byte 104,32,52,104,104,104
PosN  .byte 1,1,4,1,1,1
StL .byte <Strip0,<Strip1,<Strip2,<Strip3,<Strip4,<Strip5
StH .byte >Strip0,>Strip1,>Strip2,>Strip3,>Strip4,>Strip5
; ---- quarteirao com o menino atravessando (quadros alternados)
 MAC KQ ; numero
.k sta WSYNC
 lda SCR,x
 sta GRP0
 lda SCR+31,x
 sta COLUP0
 lda K{1}_PF1L,x
 sta PF1
 lda K{1}_CPL,x
 sta COLUPF
 lda K{1}_PF2L,x
 sta PF2          ;35
 lda K{1}_CPR,x   ;39
 ldy K{1}_PF2R,x  ;43
 bit tmp          ;46
 sty PF2          ;49
 sta COLUPF       ;52
 lda K{1}_PF1R,x
 sta PF1          ;59
 dex
 bpl .k
 jmp RuaTopo
 ENDM
QuartK
 sta WSYNC
 sta WSYNC
 sta WSYNC
 sta WSYNC
 ldx #28
 lda tela
 bne .t1
 lda tmp3
 lsr
 bcs .k1
 jmp K2
.k1 jmp K1
.t1 lda tmp3
 lsr
 bcs .k4
 jmp K5
.k4 jmp K4
K1
 KQ 1
K2
 KQ 2
K4
 KQ 4
K5
 KQ 5
; ---- gatinho na rua tmp3: adir conta de 60 a 0; acima de 24 ainda esta atras do quarteirao
XGATO=76
Gato
 ldx tmp3
 lda #XGATO
 sta ax,x
 lda #0
 sta anus,x
 lda frame
 and #16
 lsr
 sta aref,x        ; o rabo balanca: o desenho espelha
 lda adir,x
 cmp #15           ; no meio da rua, para e olha
 bne .and
 lda frame
 and #63
 bne .pos
.and lda frame
 and #3
 bne .pos
 dec adir,x
 bne .pos
 sta akind,x       ; chegou: some e aparece na rua seguinte
 lda #90
 sta spawn,x
 cpx #2
 bcs .fora
 lda akind+1,x
 bne .fora
 lda #7
 sta akind+1,x
 lda #39           ; cerca de 1 segundo atras do quarteirao
 sta adir+1,x
.fora lda #<GNada
 sta sal,x
 rts
.pos lda adir,x
 cmp #25
 bcs .fora
 lda #<GCat+9
 sec
 sbc adir,x
 sta sal,x
 lda #<CGaA+17
 sbc adir,x
 sta scl_,x
 rts
 include "stripk.inc"
; ---- rodape: placar
Rodape
 sta WSYNC
 lda #0
 sta PF1
 sta PF2
 sta COLUBK
 lda #<RodapeC
 sta p0p
 lda #>RodapeC
 sta p0p+1
 lda #$1E
 sta COLUP0
 sta COLUP1
 jsr Txt48b
 lda #2
 sta WSYNC
 sta VBLANK
 rts
RodapeC .byte 0,$90,$92,$92,$90,$00
Faixa .byte 0,0,0,0,0,$66,0,0,0,0,0,0,0,0,0,0,0
FaixaB .byte 0,0,0,0,0,0,$06,0,0,0,0,0,0,0,0,0,0
CalF2 .byte $FF,$3F,$3F
Zebra2 .byte $F0,$F0,0
ZebraT .byte 0,$F0,0,0,$F0,0,0,$F0,0,0,$F0,0,0,$F0,0,0
SerraA .byte 0,0,0,0,0,0,$80,$C0,$F0,$F0,$F0
SerraB .byte 0,0,$02,$07,$0F,$1F,$3F,$BF,$FF,$FF,$FF
SerraC .byte 0,0,0,0,$01,$03,$07,$8F,$DF,$FF,$FF
CeuL .byte <Ceu0,<Ceu1,<Ceu2,<Ceu3
CeuH .byte >Ceu0,>Ceu1,>Ceu2,>Ceu3
; de baixo para cima
Ceu0 .byte $9C,$9A,$98,$96,$94,$92,$92
Ceu1 .byte $9C,$9A,$98,$96,$94,$94,$94
Ceu2 .byte $48,$46,$54,$52,$62,$80,$80
Ceu3 .byte $72,$70,$80,$00,$80,$00,$00
CeuBaixo .byte $9C,$9E,$AC,$AE,$2E,$2E,$1E,$2C,$1E,$1E,$1E,0,0,0,0,0
 .byte $AC,$AE,$AE,$BE,$BE,$DE,$DE,$DE,$DE,$DE,$DE,0,0,0,0,0
 .byte $4A,$48,$3A,$38,$3A,$2A,$2C,$1C,$2C,$1E,$1E,0,0,0,0,0
 .byte $72,$72,$74,$64,$74,$66,$56,$66,$58,$56,$58,0,0,0,0,0
CeuSerra .byte 0,0,$66,$66,$64,$64,$74,$74,$72,$72,$72,0,0,0,0,0
 .byte 0,0,$B8,$B8,$B6,$C6,$C4,$C6,$C4,$C2,$C2,0,0,0,0,0
 .byte 0,0,$44,$44,$42,$42,$42,$40,$40,$40,$40,0,0,0,0,0
 .byte 0,0,$50,$50,$50,$70,$70,$00,$00,$00,$00,0,0,0,0,0
; ---- Tesouros LCD, 2a parte
LcdM              ; 2a parte (a 1a mora no banco 3)
 lda tmp3
 bne .ai           ; caiu no jacare
; escorpiao anda aos pulinhos entre o jacare e a saida
 dec bx+2
 bpl .bate
 lda #30
 sec
 sbc mpts
 sbc dif
 sta bx+2
 ldx bn
 lda bx+1
 bne .vai
 dex
 txa
 sec
 sbc bv
 cmp #2
 bcs .an
 lda #8
 sta bx+1
 bne .an
.vai inx
 cpx #7
 bcc .an
 lda #0
 sta bx+1
.an stx bn
.bate
 lda bx
 cmp #8
 bcs .passou
 ldy bt
 bne .ar
 cmp bn
 bne .r
.ai lda minv
 bne .r
 dec mvid
 lda #5
 jsr EfM
 lda #60
 sta minv
 lda #0
 sta bx
 sta bt
 lda mvid
 bne .r
.acaba lda #1
 sta mfim
.r rts
.ar cmp bx+3
 bne .r
 lda #$FF          ; pegou o tesouro
 sta bx+3
 lda #1
 jmp LcdP
.passou             ; bx=8: o desenho sorteia a proxima tela
 sed
 lda mpts
 clc
 adc #1
 sta mpts
 cld
 cmp meta
 bne .ps
 lda #1
 sta mfim
.ps lda #7
 jmp LcdP
; mais 100 pontos, som A
LcdP jsr EfM
 sed
 clc
 lda score+1
 adc #1
 sta score+1
 lda score
 adc #0
 sta score
 cld
 rts
 align 256
 include "arte.inc"
 align 256
 include "fonte.inc"
; ---- Tesouros LCD, 1a parte: relogio, pai e controle
LcdL
 lda #0
 sta tmp3
; relogio
 dec mt2
 bpl .rel
 lda #59
 sta mt2
 sed
 lda mt
 sec
 sbc #1
 sta mt
 cld
 bne .rel0
 lda #1
 sta mfim
 rts
.rel0
 lda bx+5          ; de vez em quando, o pai vem vindo
 bne .rel
 lda mt
 cmp #$50         ; nos 10 primeiros segundos, sossego
 bcs .rel
 lda rnd
 and #31
 cmp #7
 bne .rel
 lda #180
 sta bx+5
 lda #2
 jsr EfM
.rel
 lda bx+5
 beq .np
 dec bx+5
 bne .np
 lda #3
 sta acao
.np lda joy
 and #2            ; baixo: larga o minigame e vai embora
 beq .fica
 lda #1
 sta acao
 rts
.fica
 lda minv
 beq .nv
 dec minv
.nv
 lda bt
 beq .chao
 dec bt
 bne .fora
 inc bx            ; cai uma posicao adiante
 bne .pousa
.chao
 lda fire
 beq .anda
 lda #24
 sta bt
 inc bx
 lda #0
 sta mdir
 lda #3
 jsr EfM
 rts
.anda
 lda bx+4
 beq .pode
 dec bx+4
 rts
.pode
 lda joy
 and #12
 beq .fora
 ldx #12
 stx bx+4
 and #8
 beq .esq
 lda #0
 sta mdir
 inc bx
 bne .pousa
.esq lda #8
 sta mdir
 lda bx
 beq .fora
 dec bx
.pousa
 lda #6
 jsr EfM
 lda bx
 cmp bv
 bne .fora
 inc tmp3
.fora rts
EfM sta sfx
 lda #12
 sta sfxt
 rts
 FIMBANCO 3
