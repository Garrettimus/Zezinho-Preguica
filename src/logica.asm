; ===================== BANCO 7: logica dos minijogos =====================
 BANCO 7
XMIN=26
XMAX=122
; por jogo:        0inv 1atr 2bal 3nav 4ovo 5lan 6sub 7cor 8cav
G_Mov  .byte 1,   3,   1,   2,   1,   6,   1,   1,   3, 3 ; 1=horizontal 2=faixas 4=pula de 2 em 2
G_Tiro .byte 1,   0,   1,   3,   0,   4,   2,   0,   0, 5 ; 1 cima 2 baixo 3 direita 4 esquerda
G_My   .byte 7,   7,   7,   3,   7,   3,   1,   7,   7, 6 
G_Mx   .byte 76,  76,  76,  30,  76,  118, 76,  76,  30, 76 
G_Meta .byte $24, $06, $20, $20, $15, $20, $15, $15, $08, $24 
G_Lan  .byte 0, %01111110, %00111110, %11111111, 0, %10101010, %11111000, 0, %01111111, %11111111 ; faixas com inimigo solto
G_Dir  .byte 0,   2,   2,   1,   0,   0,   2,   0,   2, 2 ; 0 p/ direita 1 p/ esquerda 2 alterna
G_Vel  .byte 0,   4,   3,   4,   0,   2,   2,   0,   3, 2 
G_Tp0  .byte 1,   3,   6,   9,   0,   11,  12,  0,   14, 1 
G_Tm   .byte 0,   3,   3,   1,   0,   0,   0,   0,   0,  1 ; variacoes do tipo (mascara)
G_Pto  .byte $10, $50, $10, $20, $20, $20, $20, $20, $50, $50 
SecG .byte 0,SEC_DISCO,SEC_SENT,SEC_BISPO,0,0,0,0,0,0,0,0,0,SEC_BUM
Bit .byte 1,2,4,8,16,32,64,128
; copias dos invasores: mascara -> NUSIZ e deslocamento
C_Nus .byte 0,0,0,2,0,4,2,6
C_Off .byte 0,64,32,32,0,0,0,0
JogoI
 ldx #FIMRAM-mx-1
 lda #0
 ldy mjogo
.z sta mx,x
 dex
 bpl .z
 sta passo
 lda G_My,y
 sta my
 lda G_Mx,y
 sta mx
 lda G_Meta,y
 sta meta
 lda #$60
 sta mt
 lda #3
 sta mvid
 lda #60
 sta minv
 cpy #0
 bne .n0
 jmp Onda
.n0 ldx #7
.f jsr Nasce
 jsr Rnd7          ; espalha na largura
 and #127
 ldy mjogo
 cpy #5
 bne .e5
 lsr               ; fregueses: so no fundo do balcao
 lsr
.e5
 clc
 adc #8
 sta bx,x
 dex
 bpl .f
 lda mjogo
 cmp #8
 bne .g
 ldx #2
 jsr Gema
.g rts
; lado do jogador (o jogo 0 usa mdir para os invasores)
Vira
 ldy mjogo
 beq .r
 sta mdir
.r rts
Rnd7
 lda rnd
 lsr
 bcc .n
 eor #$B4
.n sta rnd
 rts
; ---- nova onda de invasores
Onda
 ldx #4
.l lda #7
 sta bn,x
 txa
 and #1
 clc
 adc #1
 sta bt,x
 lda #24
 sta bx,x
 lda #0
 sta bv,x
 dex
 bne .l
 lda #0
 sta mdir
 rts
Gema
 lda #15
 sta bt,x
 lda #0
 sta bv,x
 jsr Rnd7
 and #63
 clc
 adc #44
 sta bx,x
 rts
; ---- nasce um inimigo na faixa X (se o jogo usa)
Nasce
 ldy mjogo
 lda #0
 sta bn,x
 sta bt,x
 lda G_Lan,y
 and Bit,x
 bne .s
 rts
.s jsr Rnd7
 and #3
 cmp #3
 bcc .t0
 lda #0
.t0 and G_Tm,y
 clc
 adc G_Tp0,y
.t sta bt,x
 cpy #9
 bne .nb
 txa
 bne .nb
 lda #3           ; na fila do alto, o Bispo
 sta bt
.nb
; velocidade
 lda rnd
 lsr
 lsr
 lsr
 and #3
 cpy #5
 bne .v
 and #1
.v clc
 adc G_Vel,y
 adc nivel
 sta bv,x
 lda G_Dir,y
 beq .dir
 cmp #1
 beq .esq
 txa
 lsr
 bcc .dir
.esq lda bv,x
 ora #$80
 sta bv,x
 lda #146
 sta bx,x
 rts
.dir lda #8
 sta bx,x
 rts
; ================= um quadro =================
JogoL
 lda mfim
 beq .vai
; fim: espera e sai
 inc mfim
 lda mfim
 cmp #150
 bcc .q
 ldx #1
 lda mvid
 beq .pp
 lda mpts
 cmp meta
 bcc .pp
 inx
.pp stx acao
.q jmp Desenha
.vai
; relogio
 inc mt2
 lda mt2
 cmp #60
 bcc .r
 lda #0
 sta mt2
 sed
 lda mt
 sec
 sbc #1
 sta mt
 cld
 bne .r
 jmp Acaba
.r
 lda minv
 beq .iv
 dec minv
.iv
; ---- jogador
 ldy mjogo
 lda G_Mov,y
 sta tmp
 lsr
 bcc .lan
 lda joy
 and #8
 beq .e
 lda mx
 cmp #XMAX
 bcs .e
 adc #2
 sta mx
 lda #0
 jsr Vira
.e lda joy
 and #4
 beq .lan
 lda mx
 cmp #XMIN
 bcc .lan
 sbc #2
 sta mx
 lda #8
 jsr Vira
.lan
 lda tmp
 and #6
 beq .tiro
 lda joy
 and #3
 bne .m1
 sta passo         ; soltou
 beq .tiro
.m1 ldx passo
 beq .m2
 dec passo
 jmp .tiro
.m2 ldx #9
 stx passo
 lsr
 bcc .des
; sobe
 lda my
 sec
 sbc #1
 ldx tmp
 cpx #6
 bne .s1
 sbc #1
 jmp .s1
.des lda my
 clc
 adc #1
 ldx tmp
 cpx #6
 bne .s1
 adc #0           ; carry=1 do cpx: soma mais 1
.s1 cmp #8
 bcs .tiro
 sta my
.som lda #6
 jsr Efe7
.tiro
 lda son
 bne .voa
 lda fire
 beq .fimt
 ldy mjogo
 lda G_Tiro,y
 beq .fimt
 cmp #5         ; secreto: laser para o lado em que olha
 bne .st
 lda #3
 ldx mdir
 beq .st
 lda #4
.st sta son
 lda mx
 clc
 adc #3
 sta sx
 lda #3
 jsr Efe7
 ldx my
 lda L18,x
 clc
 adc #6
 sta sy
 jmp .fimt
.voa
 cmp #1
 bne .v2
 lda sy
 sec
 sbc #5
 bcs .vy
.some lda #0
 sta son
 beq .fimt
.v2 cmp #2
 bne .v3
 lda sy
 clc
 adc #2
 cmp #133
 bcs .some
.vy sta sy
 jmp .fimt
.v3 cmp #3
 bne .v4
 lda sx
 clc
 adc #5
 cmp #140
 bcs .some
 sta sx
 bne .fimt
.v4 lda sx
 sec
 sbc #4
 cmp #14
 bcc .some
 sta sx
.fimt
; ---- inimigos
 lda mjogo
 beq .inv
 cmp #4
 beq .cai
 cmp #7
 beq .cai
 jsr Soltos
 jmp .pos
.inv jsr Invasores
 jmp .pos
.cai jsr Caindo
.pos
 jsr TiroHit
 jsr BolaL
 lda mjogo
 cmp #1
 bne .nc
; atravessou a avenida?
 lda my
 bne .nc
 lda #7
 sta my
 jsr Ponto
.nc
 lda mvid
 beq .ac
 lda mpts
 cmp meta
 bcc Desenha
.ac jmp Acaba
; ================= monta os arranjos do kernel =================
Desenha
 lda mjogo
 cmp #4
 beq .cd
 cmp #7
 bne .nn
.cd jmp DesCai
.nn ldx #7
.l
 lda mjogo
 cmp #9
 bne .g0
 ldy bt,x
 lda SecG,y
 jmp .g1
.g0 lda bt,x
 asl
 asl
 asl
 asl
.g1 sta SCW+B_G,x
 ldy bn,x
 lda mjogo
 bne .um
 lda C_Off,y
 clc
 adc bx,x
 sta SCW+B_X,x
 lda C_Nus,y
 bpl .nu
.um lda bx,x
 sta SCW+B_X,x
 lda #8           ; vira o desenho conforme a direcao
 ldy bv,x
 bpl .vd
 lda #0
.vd
 ldy bt,x
 cpy #3
 beq .dob
 cpy #4
 beq .dob
 cpy #12
 bne .nu
.dob ora #5
.nu sta SCW+B_N,x
 dex
 bpl .l
DesP
; jogador
 ldx #7
.p lda #0
 sta SCW+B_P,x
 lda #<TiroT
 sta SCW+B_S,x
 sta SCW+B_B,x
 dex
 bpl .p
 ldx mjogo        ; figura do jogador = jogo+1, com passos em alguns
 txa
 clc
 adc #1
 cpx #9
 beq .nove
 ldy joy
 beq .p2
 cpx #8
 beq .an
 cpx #1
 bne .p2
 lda #12
 .byte $2C
.nove lda #14
.an sta tmp
 lda frame
 and #8
 cmp #8
 lda tmp
 adc #0
.p2 asl
 asl
 asl
 asl
 tay
 lda minv
 and #4
 beq .p3
 ldy #0
.p3 ldx my
 lda mfim
 beq .p4
 lda mvid
 bne .p4
 ldy #11*16
.p4 tya
 sta SCW+B_P,x
; tiros
 lda son
 beq .nb
 lda sy
 jsr LinhaF       ; X=faixa, A=linha
 clc
 adc #<TiroT+4
 sta SCW+B_S,x
.nb lda oon
 beq .rts
 lda oy
 jsr LinhaF
 clc
 adc #<TiroT+4
 sta SCW+B_B,x
.rts rts
L18 .byte 0,17,34,51,68,85,102,119
; A=linha 0..135 -> X=faixa, A=resto 0..16
LinhaF
 ldx #0
.l cmp #17
 bcc .f
 sbc #17
 inx
 bne .l
.f cpx #8
 bcc .o
 ldx #7
.o rts
; ================= inimigos soltos em faixas =================
Soltos
 ldx #7
.l lda bt,x
 bne .t
 jmp .prox
.t cmp #13
 bne .viv
; explodindo
 dec bn,x
 beq .ren
 jmp .prox
.ren ldy mjogo
 lda G_Lan,y
 cmp #$FF
 bne .nova
 lda #0           ; Helicaos e Bispo: faixa limpa fica limpa
 sta bt,x
 beq .px
.viv
; disco voador: pula para a faixa vazia do lado do jogador
 cmp #10
 bne .and
 txa
 eor frame
 and #31
 bne .and
 lda bx,x
 cmp #90
 bcc .and
 txa
 tay
 cpx my
 beq .and
 dey
 bcs .pl
 iny
 iny
.pl lda bt,y
 bne .and
 lda bv,x
 sta bv,y
 lda bx,x
 sta bx,y
 lda bt,x
 sta bt,y
 lda #0
 sta bt,x
.px jmp .prox
.nova jsr Nasce
 jmp .prox
.and
 lda bv,x
 beq .col
 and #15
 sta tmp
 lda frame
 and #3
 clc
 adc tmp
 lsr
 lsr
 sta tmp
 lda bv,x
 bmi .esq
 lda bx,x
 clc
 adc tmp
 cmp #147
 bcc .g
 bcs .nova
.esq lda bx,x
 sec
 sbc tmp
 bcc .rn
 cmp #8
 bcs .g
.rn jmp .nova
.g sta bx,x
; lanchonete: fregues chegou no fim do balcao
 ldy mjogo
 cpy #5
 bne .col
 cmp #112
 bcc .prox
 jsr Nasce
 jsr Machuca
 jmp .prox
.col
; encostou no jogador?
 cpx my
 bne .prox
 lda bx,x
 sec
 sbc mx
 clc
 adc #7
 cmp #14
 bcc .bat
 cmp #249         ; metade direita: so carros largos e o Bispo
 bcc .prox
 lda bt,x
 sbc #3
 cmp #2
 bcs .prox
.bat lda bt,x
 cmp #15
 bne .mau
; pegou a pedra
 jsr Nasce
 txa
 pha
 jsr Ponto
.sorte jsr Rnd7
 and #7
 cmp my
 beq .sorte
 cmp #7
 beq .sorte
 tax
 jsr Gema
 pla
 tax
 jmp .prox
.mau jsr Machuca
.prox dex
 bmi .fim
 jmp .l
.fim
; Helicaos e Bispo: so vem outra onda quando todas as faixas esvaziam
 ldy mjogo
 lda G_Lan,y
 cmp #$FF
 bne .on2
 ldx #7
.on0 lda bt,x
 bne .on2
 dex
 bpl .on0
 ldx #7
.on1 jsr Nasce
 dex
 bpl .on1
 pla              ; quadro cheio: repete a imagem anterior
 pla
 rts
.on2
; tiro dos inimigos: nave, submarino
 lda oon
 bne .rts
 lda mjogo
 cmp #9
 bne .n9
 lda rnd
 and #15
 bne .rts
 lda bt
 cmp #3
 bne .rts
 lda bx
 clc
 adc #8
 cmp #140         ; ja saindo da tela: nao atira
 bcs .rts
 sta ox
 lda #14
 sta oy
 lda #1
 sta oon
 rts
.n9 cmp #6
 bne .rts
 lda rnd
 and #31
 bne .rts
 lda frame
 and #3
 clc
 adc #4
 tax
 lda bx,x
 cmp #XMIN
 bcc .rts
 cmp #XMAX
 bcs .rts
 sta ox
 lda L18,x
 sta oy
 lda #2
 sta oon
.rts rts
; ================= invasores =================
Invasores
 lda #0
 sta tmp3         ; vivos
 ldx #4
.c ldy bn,x
 lda C_Bits,y
 clc
 adc tmp3
 sta tmp3
 dex
 bne .c
 lda tmp3
 bne .viv
 jmp Onda
.viv
; velocidade: mais rapido com menos invasores
 lsr
 lsr
 clc
 adc #1
 sta tmp
 inc passo
 lda passo
 cmp tmp
 bcc .bomba
 lda #0
 sta passo
 lda mdir
 bne .esq
 inc bx+1
 inc bx+2
 inc bx+3
 inc bx+4
 lda bx+1
 cmp #62
 bcc .bomba
 lda #1
 sta mdir
 bne .bomba
.esq dec bx+1
 dec bx+2
 dec bx+3
 dec bx+4
 lda bx+1
 cmp #25
 bcs .bomba
 lda #0
 sta mdir
.bomba
 lda oon
 bne .r
 lda rnd
 and #31
 bne .r
 lda frame        ; rnd aqui e multiplo de 32: nao serve
 and #3
 tax
 inx
 ldy bn,x
 beq .r
 lda C_Off,y
 clc
 adc bx,x
 adc #4
 sta ox
 lda L18,x
 adc #14
 sta oy
 lda #1
 sta oon
.r rts
C_Bits .byte 0,1,1,2,1,2,2,3
; ================= bola inimiga: 1 desce, 2 sobe =================
BolaL
 lda oon
 beq .r
 cmp #1
 bne .sobe
 lda oy
 clc
 adc #2
 cmp #133
 bcs .some
 sta oy
 ldy mjogo
 cpy #9
 bne .com
 jsr LinhaF      ; secreto: a bola pega em qualquer fila
 cpx my
 beq .ve
 rts
.com
 cmp #119
 bcc .r
 bcs .ve
.sobe lda oy
 sec
 sbc #1
 cmp #18
 bcc .some
 sta oy
 cmp #30
 bcs .r
.ve lda ox
 sec
 sbc mx
 cmp #9
 bcs .r
 jsr Machuca
.some lda #0
 sta oon
.r rts
; ================= o tiro acertou? =================
TiroHit
 lda son
 bne .tem
.r0 rts
.tem
 lda sy
 jsr LinhaF
 lda bt,x
 beq .r0
 cmp #13
 beq .r0
 lda mjogo
 bne .um
; invasores: qual das 3 copias?
 lda sx
 sec
 sbc bx,x
 bcc .r
 ldy #4
 cmp #9
 bcc .achou
 sec
 sbc #32
 bcc .r
 ldy #2
 cmp #9
 bcc .achou
 sec
 sbc #32
 bcc .r
 ldy #1
 cmp #9
 bcs .r
.achou sty tmp
 lda bn,x
 and tmp
 beq .r
 lda bn,x
 eor tmp
 sta bn,x
 bne .ch
 sta bt,x         ; fileira vazia: nao desenha mais
.ch lda #0
 sta son
 jmp Ponto
.um
 lda bx,x
 ldy bt,x
 cpy #3         ; o Bispo e largo como o submarino
 bne .lg
 ldy #12
.lg
 sta tmp
 lda sx
 cpy #12
 bne .c8
 sbc tmp          ; carry=1 do cpy
 cmp #18
 bcs .r
 bcc .bum
.c8 sec
 sbc tmp
 clc
 adc #3
 cmp #13
 bcs .r
.bum
 lda #0
 sta son
 ldy bt,x
 lda #13
 sta bt,x
 lda #16
 sta bn,x
 cpy #8          ; pomba nao!
 beq .pomba
 jmp Ponto
.pomba jmp Machuca
.r rts
; ================= coisas caindo (ovos, pista) =================
Caindo
 lda mpts
 lsr
 lsr
 lsr
 lsr
 clc
 adc #1
 adc nivel
 sta tmp
 lda mjogo
 cmp #7
 bne .v
 inc tmp
 lda mx           ; saiu da pista?
 sbc #36
 cmp #81
 bcc .v
 jsr Machuca
.v ldx #2
.l
 lda bt,x
 bne .tem
; nasce no alto quando todos os outros ja desceram 48 linhas
 ldy #2
.n1 lda bt,y
 beq .n2
 lda bv,y
 cmp #48
 bcc .prox
.n2 dey
 bpl .n1
.nas
 lda frame
 and #15
 bne .prox
 jsr Rnd7
 and #63
 clc
 adc #44
 sta bx,x
 jsr Rnd7
 and #3
 cmp #1
 lda #2           ; 1 em 4 da 1, o resto da 2
 sbc #0
 ldy mjogo
 cpy #4
 bne .tp1
 eor #3           ; nos ovos e o contrario: a maioria e boa
.tp1 sta bt,x
 lda #2
 sta bv,x
 bne .prox
.tem
 lda bv,x
 clc
 adc tmp
 sta bv,x
 cmp #108
 bcc .prox
 cmp #132
 bcs .chao
; na altura do jogador
 lda bx,x
 sec
 sbc mx
 clc
 adc #7
 cmp #15
 bcs .prox
 ldy bt,x
 lda #0
 sta bt,x
 dey
 bne .mau
 jsr Ponto
 jmp .prox
.mau jsr Machuca
 jmp .prox
.chao
 ldy bt,x
 lda #0
 sta bt,x
 lda mjogo
 cmp #4
 bne .prox
 cpy #1
 bne .prox
 jsr Machuca       ; ovo quebrou no chao
.prox dex
 bmi .r
 jmp .l
.r rts
FalT .byte 0,FALL_OVO,FALL_PODRE,0,0,FALL_MOEDA,FALL_CARRO
DesCai
 ldx #7
 lda #0
.z sta SCW+B_G,x
 sta SCW+B_N,x
 sta SCW+B_X,x
 dex
 bpl .z
 ldx #2
.o lda bt,x
 beq .prox
 ldy mjogo
 cpy #7
 bne .a
 clc
 adc #4
.a tay
 lda FalT,y
 sta tmp
 lda bx,x
 sta tmp2
 stx tmp3
 lda bv,x
 jsr LinhaF       ; X=faixa A=resto
 pha
 clc
 adc tmp
 sta SCW+B_G,x
 lda tmp2
 sta SCW+B_X,x
 pla
 inx
 cpx #8
 bcs .x
 sec
 sbc #17
 clc
 adc tmp
 sta SCW+B_G,x
 lda tmp2
 sta SCW+B_X,x
.x ldx tmp3
.prox dex
 bpl .o
 jmp DesP
; ================= pontos, vidas, fim =================
Ponto
 stx tmp2
 ldx mjogo
 sed
 lda mpts
 clc
 adc #1
 sta mpts
 lda score+2
 clc
 adc G_Pto,x
 sta score+2
 lda score+1
 adc #0
 sta score+1
 lda score
 adc #0
 sta score
 cld
 ldx tmp2
 lda #7
 jmp Efe7
Machuca
 lda minv
 bne .r
 lda mfim
 bne .r
 dec mvid
 lda #70
 sta minv
 lda #5
 jmp Efe7
.r rts
Acaba
 lda #1
 sta mfim
 lda mvid
 beq .p
 lda mpts
 cmp meta
 bcc .p
 lda #9
 .byte $2C
.p lda #4
 jsr Efe7
 jmp Desenha
; efeito sonoro (tabela de duracao repetida aqui)
Efe7
 sty tmp3
 tay
 sty sfx
 lda E7D,y
 sta sfxt
 ldy tmp3
 rts
E7D .byte 0,16,24,10,28,18,6,10,6,30
; ---- cena: figura, banco e cores do fundo -> zp (chamada ao entrar na cena)
CenF .byte 0,1,2,5,3,1,4,3,0,5,2,5,4,6,5,2,7,8,9,10,3,8,2,1
FigL .byte <Fig0,<Fig1,<Fig2,<Fig3,<Fig4,<FigV,<FigJ,<FigB,<FigS,<FigD,<FigG
FigH .byte >Fig0,>Fig1,>Fig2,>Fig3,>Fig4,>FigV,>FigJ,>FigB,>FigS,>FigD,>FigG
FigK .byte 4,4,4,4,4,5,5,5,5,7,5
CenT .byte $50,$08,$72,$80,$9C,$2A,$90,$80,$00,$9C,$9C
CenB .byte $22,$20,$04,$22,$C6,$C2,$90,$04,$C2,$04,$C6
FigD
 FIG 11,40,1,FimFig7
FimFig7
 sta WSYNC
 lda #0
 sta GRP0
 sta GRP1
 sta GRP0
 sta VDELP0
 sta VDELP1
 rts
; ---- texto p1p (deslocado p1p+1 letras) -> tx
CopiaTx
 lda #0
 sta p2p+1
 lda p1p          ; x12 (o indice vai ate 84)
 asl
 adc p1p
 asl
 rol p2p+1
 asl
 rol p2p+1
 adc p1p+1
 bcc .a
 inc p2p+1
 clc
.a adc #<TextoT
 sta p2p
 lda p2p+1
 adc #>TextoT
 sta p2p+1
 ldy #11
.l lda (p2p),y
 sta tx,y
 dey
 bpl .l
 rts
 include "textos3.inc"
 include "arte47.inc"
; mora no fim do banco, depois dos desenhos
PrepCena
 ldy cena
 cpy #9            ; fichas da vovo e da merenda: som de moeda
 beq .moe
 cpy #5
 bne .sm
.moe lda #1
 jsr Efe7
 ldy cena
.sm
 ldx CenF,y
 lda FigL,x
 sta FigE
 lda FigH,x
 sta FigE+1
 lda FigK,x
 sta FigE+2
 lda CenT,x
 sta FigE+3
 lda CenB,x
 sta FigE+4
; figura 7 (vovo, mae ou vizinha): cores e rosto, em tabelas do banco 5
 ldx #0
 lda cena
 cmp #3
 bne .n
 inx
.n cmp #11
 bne .m
 ldx #2
.m lda QCl,x
 sta CorFig
 lda QCh,x
 sta CorFig+1
 lda QRl,x
 sta p1p
 lda QRh,x
 sta p1p+1
 PULA PrepW,5
QCl .byte <C7_c,<CMae,<CViz
QCh .byte >C7_c,>CMae,>CViz
QRl .byte <RostoV,<RostoM,<RostoF
QRh .byte >RostoV,>RostoM,>RostoF
 FIMBANCO 7
