; arranjos por faixa no superchip
B_X=0
B_G=8
B_N=16
B_P=24
B_S=32
B_B=40
; ===================== BANCO 6: kernel dos minijogos =====================
 BANCO 6
 include "arte6.inc"
 align 16
SetX6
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
Txt6a
 TXT48 TB1,SetX6
Txt6b
 TXT48 TB2,SetX6
; cor da moldura por jogo (0-5 fliperama, 6-8 TV)
MoldC .byte 0,0,0,0,0,0,0,0,0,0,0
TitC .byte $5E,$CE,$9E,$1E,$2E,$DE,$9E,$1E,$3E,$CE,$EE
; faixas do letreiro (de cima para baixo) 5..1
Letr0 .byte 0,$52,$54,$56,$64,$62
Letr1 .byte 0,$20,$22,$24,$22,$20
Cantos .byte $FF,$FC,$F0
 ds 32,0           ; empurra LacoA..LacoB para uma pagina so
JogoK
 ldx mjogo
 lda MoldC,x
 sta COLUBK
 lda TitC,x
 sta COLUP0
 sta COLUP1
 lda #5
 sta CTRLPF
 lda #0
 sta PF0
 sta PF1
 sta PF2
 sta ENAM0
 sta ENABL
 ldy #<Letr0
 cpx #6
 bcc .a
 ldy #<Letr1
.a sty p0p
 lda #>Letr0
 sta p0p+1
 sta WSYNC
 lda #0
 sta VBLANK
 jsr Txt6a
 sta WSYNC
 ldx mjogo
 lda MoldC,x
 sta COLUBK
; posicoes: jogador, tiro, bola
 lda #0
 sta NUSIZ1
 lda mdir
 sta REFP0
 lda #$20
 sta NUSIZ0
 sta HMCLR
 lda mx
 POSI HMP0,RESP0
 lda sx
 POSI HMM0,RESM0
 lda ox
 POSI HMBL,RESBL
 sta WSYNC
 sta HMOVE
 lda #$25         ; bola de 4 pontos, PF com prioridade
 sta CTRLPF
; ponteiros fixos
 lda #>EnemA
 sta p1p+1
 lda frame
 and #8
 beq .fa
 inc p1p+1
.fa lda #>EnemC
 sta p2p+1
 lda mjogo
 cmp #4
 beq .cai
 cmp #9
 beq .cai
 cmp #7
 bne .nc
.cai lda #>CaiG
 sta p1p+1
 lda #>CaiC
 sta p2p+1
.nc
 lda #>JogG
 sta p0p+1
 lda #>JogC
 sta p3p+1
 sta WSYNC      ; linhas fixas: o tempo nao depende do jogo
 lda mjogo
 cmp #10
 bne .nl
 lda #>CaiG      ; visor: heroi e bichos em preto
 sta p0p+1
 lda #>CaiC
 sta p3p+1
 lda #>PfSeg
 sta p1p+1
 lda #>BkSeh
 sta p2p+1
.nl
 lda #>TiroT
 sta p4p+1
 sta p5p+1
 lda #>PfSeg
 sta vec+1
 lda #>BkSeg
 ldx mjogo
 cpx #6
 bcc .pg
 lda #>BkSeh
.pg cpx #10
 bne .pl
 lda #>LcdBk
.pl sta fundo+1
 sta WSYNC
; ponteiros do cenario
 lda mjogo
 asl
 asl
 asl
 sta fase
 sta HMCLR
; cantos arredondados
 ldx mjogo
 lda MoldC,x
 sta COLUPF
 lda #$FF
 ldy fase
 lda CenBk,y
 clc
 adc #14
 sta fundo
 ldy #0
 lda (fundo),y
 tay
 ldx #0
.ca lda Cantos,x
 sta WSYNC
 sta PF1
 sty COLUBK
 lda #$F0
 sta PF0
 lda PfC,x
 sta PF2
 inx
 cpx #3
 bne .ca
 sta WSYNC
 lda #$C0
 ldx mjogo
 cpx #7
 bne .bp
 lda #$C8         ; Avenidoida: beiras da pista
.bp sta PF1
 lda #0
 sta PF2
 sta faixa
 tax
 jmp Faixa0
PfC .byte $3F,$01,$00
Faixa0
 ldy fase
.fx
; ---- linha de preparo 1
 sta WSYNC
 lda CenBk,y       ;4
 sta fundo         ;7
 lda CenPf,y       ;11
 sta vec           ;14
 iny               ;16
 sty fase          ;19
 lda SCR+B_G,x     ;25
 sta p1p           ;28
 sta p2p           ;31
 lda SCR+B_P,x     ;35
 sta p0p           ;38
 sta p3p           ;41
 lda SCR+B_S,x     ;45
 sta p4p           ;48
 lda SCR+B_B,x     ;52
 sta p5p           ;55
 lda SCR+B_N,x     ;59
 sta NUSIZ1        ;62
 sta REFP1         ;65
 lda SCR+B_X,x     ;69
; ---- linha 2: posiciona
 sta WSYNC
 sec
.d sbc #15
 bcs .d
 eor #7
 asl
 asl
 asl
 asl
 sta.w HMP1
 sta.w RESP1
 ldy #14
 sta WSYNC
; ---- 15 linhas
 sta HMOVE         ;3
 lda (fundo),y     ; fundo
 sta COLUBK        ;11
 lda (p2p),y
 sta COLUP1        ;19
 jmp .e            ;22
LacoA = .
.l sta WSYNC
 stx COLUP1        ;3
 sta COLUBK        ;6
.e lda (p1p),y
 sta GRP1          ;14
 lda (p0p),y
 sta GRP0          ;22
 lda (p3p),y
 sta COLUP0        ;30
 lda (vec),y
 sta PF2           ;38
 lda (p4p),y
 sta ENAM0         ;46
 lda (p5p),y
 sta ENABL         ;54
 dey               ;56
 lda (p2p),y       ;61
 tax               ;63
 lda (fundo),y     ;68
 cpy #$FF          ;70
LacoB = .
 bne .l            ;73
 IF (>LacoA) != (>LacoB)
 ECHO "LACO DO MINIJOGO CRUZA PAGINA"
 ERR
 ENDIF
 inc faixa
 ldx faixa
 ldy fase
 cpx #8
 bcs .fim
 jmp .fx
.fim
; cantos de baixo
 lda #0
 sta GRP0
 sta GRP1
 sta GRP0         ; esvazia tambem a copia atrasada do GRP1
 sta ENAM0
 sta ENABL
 sta PF2
 ldx #2
.cb lda Cantos,x
 sta WSYNC
 sta PF1
 lda PfC,x
 sta PF2
 dex
 bpl .cb
 ldx mjogo
 lda MoldC,x
 sta WSYNC
 sta COLUBK
 lda #0
 sta PF0
 sta PF1
 sta PF2
; painel: faixas coloridas e placar
 lda #$0E
 sta COLUP0
 sta COLUP1
 lda #<Letr1
 ldx mjogo
 cpx #6
 bcs .pp
 lda #<Letr0
.pp sta p0p
 lda #>Letr0
 sta p0p+1
 jsr Txt6b
 lda #0
 sta WSYNC
 sta COLUBK
 lda #2
 sta VBLANK
 rts
 FIMBANCO 6
