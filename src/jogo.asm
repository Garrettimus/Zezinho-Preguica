 include "comum.asm"
E_TITULO=0
E_BAIRRO=1
E_SALA=2
E_CENA=3
E_JOGO=4
PASSO=52
BEIRA=4          ; altura em que ele anda, na beirada da rua
; ===================== BANCO 0 =====================
 BANCO 0
 sei
 cld
 ldx #$FF
 txs
 inx
 txa
.z sta 0,x
 inx
 bne .z
 lda INTIM
 ora #1
 sta rnd
 jsr IniTitulo
Quadro
 lda #2
 sta WSYNC
 sta VSYNC
 sta WSYNC
 sta WSYNC
 ldx estado
 lda TimV,x
 ldy #0
 sta WSYNC
 sty VSYNC
 sta TIM64T
 inc frame
 jsr Aleat
; controle
 lda SWCHA
 eor #$FF
 lsr
 lsr
 lsr
 lsr
 sta joy
 ldx #0
 lda INPT4
 bmi .nf
 lda fire0
 bne .f1
 inx
.f1 lda #1
 .byte $2C
.nf lda #0
 sta fire0
 stx fire
 lda SWCHB
 lsr
 bcs .nr
 jsr IniTitulo
.nr
 lda acao
 beq .roda
 jmp .esp        ; transicao pendente: nao roda logica
.roda
 ldx estado
 bne .e1
 CHAMA TituloL,4
 jmp .esp
.e1 dex
 bne .e2
 jsr BairroL
 jmp .esp
.e2 dex
 bne .e3
 CHAMA SalaL,5
 lda local
 cmp #3
 bne .jesp
 lda joy           ; videoclube: cima (depois de soltar) = leva a fita
 and minv
 beq .jesp
 lda acao
 bne .jesp
 lda #3
 sta acao
 bne .jesp
.e3 dex
 bne .e4
 CHAMA CenaL,4
.jesp jmp .esp
.e4
 lda mjogo
 cmp #10
 bne .jl
 lda mfim
 beq .lj
 inc mfim          ; acabou: espera e sai (1 = perdeu, 2 = venceu)
 cmp #149
 bcc .ld
 ldx #1
 lda mvid
 beq .lf
 lda mpts
 cmp meta
 bcc .lf
 inx
.lf stx acao
 bne .ld
.lj CHAMA LcdL,3
 CHAMA LcdM,3
.ld CHAMA LcdD,2
 jmp .esp
.jl
 CHAMA JogoL,7
.esp
.es2 lda INTIM
 bpl .es3
 lda #0
.es3 bne .es2
 sta WSYNC
 lda acao
 beq .mostra
; ---- quadro escuro: faz a troca de tela com folga
 lda #238
 sta TIM64T
 ldx estado
 bne .t1
 lda acao
 pha
 jsr NovoJogo
 pla
 lsr
 bcs .tf        ; acao 2 = codigo do jogo secreto
 lda #17
 jsr IrCena
 jmp .tf
.t1 dex
 bne .t2
 jsr AcaoBairro
 jmp .tf
.t2 dex
 bne .t3
 jsr AcaoSala
 jmp .tf
.t3 dex
 bne .t4
 jsr AcaoCena
 jmp .tf
.t4 jsr AcaoJogo
.tf lda #0
 sta acao
.tw lda INTIM
 bne .tw
 sta WSYNC
 jmp .fk
.mostra
 ldx estado
 bne .k1
 CHAMA TituloK,4
 jmp .fk
.k1 dex
 bne .k2
 CHAMA MapaK,3
 jmp .fk
.k2 dex
 bne .k3
 CHAMA SalaK,5
 jmp .fk
.k3 dex
 bne .k4
 CHAMA CenaK,4
 jmp .fk
.k4
 CHAMA JogoK,6
.fk
 ldx estado
 lda TimO,x
 sta WSYNC
 sta TIM64T
 jsr Som
 jsr Textos
.o lda INTIM
 bpl .o2
 lda #0
.o2 bne .o
 jmp Quadro
TimV .byte 42,38,38,42,44
TimO .byte 30,24,32,30,26
; -------- aleatorio (LFSR)
Aleat
 lda rnd
 lsr
 bcc .n
 eor #$B4
.n sta rnd
 rts
; -------- pontos: soma A (BCD, dezenas) ao placar
Pontos
 sed
 clc
 adc score+1
 sta score+1
 lda score
 adc #0
 sta score
 cld
 rts
IniTitulo
 lda #E_TITULO
 sta estado
 sta cena
 sta acao
 sta timer
 sta mt
 lda #M_titulo
 jmp Musica
NovoJogo
 lda #0
 sta score
 sta score+1
 sta score+2
 sta dia
 sta nivel
 sta jogados
 sta jogados+1
 sta fita
 lda #3
 sta vidas
NovoDia
; dificuldade: cresce todo dia e toda semana (0..9)
 lda dia
 ldx nivel
 beq .d0
 clc
 adc #5
 cmp #10
 bcc .d0
 lda #9
.d0 sta dif
 lda #3
 sta moedas
 lda #0
 sta hora
 sta minu
 sta local
 lda rnd         ; o menino do minigame: dia sim, dia nao, por sorteio
 and #8
 sta usou
IrBairro
 ldx #FIMRAM-loc-1
 lda #0
.l sta loc,x
 dex
 bpl .l
 lda #E_BAIRRO
 sta estado
 lda #1
 sta trava
 ldx local
 lda PortaX,x
 sta kx
 ldy #0
 txa
 cmp #6
 bcc .t0
 sbc #6
 iny
.t0 sty tela
 lsr
 sta krua
 lda #1
 sta kdir
 lda #M_manha
 jsr Musica
 jsr PoeSpawn
; a rua onde ele sai comeca vazia
 ldx krua
 lda #250
 sta spawn,x
PoeMenino         ; na tela 1, sentado na praca
 lda tela
 bne .r
 lda usou
 and #8
 beq .r
 lda #6
 sta akind+2
 lda #30
 sta ax+2
.r rts
; ================= LOGICA DO BAIRRO =================
PortaX .byte 52,112,54,116,34,116,52,112,52,111,52,112
MudaTela
 sty kx
 lda tela
 eor #1
 sta tela
 lda #0
 sta avis
 sta akind
 sta akind+1
 sta akind+2
 jsr PoeSpawn
 bne PoeMenino
PoeSpawn
 lda #60
 sta spawn
 lda #120
 sta spawn+1
 lda #200
 sta spawn+2
 rts
BairroL
; relogio
 inc minu
 bne .r0
 lda minu
.r0 lda minu
 cmp #240
 bne .r1
 lda #0
 sta minu
 lda frame     ; meia hora a cada 480 quadros
 inc hora
.r1
 lda hora
 cmp #26       ; 20h: o pai vem buscar
 bcc .r2
 lda #0
 jmp Castigo
.r2
 ldx #0
 cmp #9
 bcc .c
 inx
 cmp #18
 bcc .c
 inx
 cmp #22
 bcc .c
 inx
.c stx ceu
; ---- menino
 lda kd
 beq .rua
 jmp .atrav
.rua
 lda joy       ; bits: 0 cima 1 baixo 2 esq 3 dir
 and #8
 beq .d1
 lda kx
 cmp #145
 bcc .dd
 ldy #2
 jmp MudaTela
.dd inc kx
 lda #1
 sta kdir
.d1 lda joy
 and #4
 beq .d2
 lda kx
 bne .ee
 ldy #143
 jmp MudaTela
.ee dec kx
 lda #0
 sta kdir
.d2 lda joy
 and #3
 bne .tr
 sta trava       ; soltou
.tr lda trava
 beq .livre0
 jmp .anim
.livre0
 lda fire
 beq .cima
; botao: porta?
 lda krua
 asl
 ldy tela
 beq .p0
 adc #6
.p0 tax
 lda kx
 cmp #72
 bcc .pe
 inx
.pe cpx #4
 bne .pp
 lda kx         ; praca: qualquer lugar do gramado
 cmp #14
 bcc .naoha
 cmp #64
 bcs .naoha
 jmp Entra
.pp lda kx
 sec
 sbc PortaX,x
 clc
 adc #28           ; vale a frente toda do predio
 cmp #57
 bcs .naoha
 jmp Entra
.naoha jmp .anim
; cima: sobe pela travessa
.cima
 lda joy
 lsr
 bcc .baixo
 lda krua
 beq .baixo
 jsr Travessa
 bcc .baixo
 lda #1
 sta kd
.baixo
 lda joy
 and #2
 beq .anim
 lda krua
 cmp #2
 bcs .anim
 jsr Travessa
 bcc .anim
 inc krua
 lda #PASSO-1
 sta kd
 jmp .anim
.atrav
 lda joy
 and #3
 bne .vert
; so para o lado: termina de sair do corredor pela rua mais perto e vira
 lda joy
 and #12
 beq .anim
 ldx #1
 and #8
 bne .vd
 dex
.vd stx kdir
 lda kd
 cmp #PASSO/2
 bcs .sobe
 bcc .desce
.vert lsr
 bcc .desce
.sobe inc kd
 lda kd
 cmp #PASSO
 bcc .anim
 lda #0
 sta kd
 dec krua
 inc trava       ; chegou: para nesta rua ate soltar
 jmp .anim
.desce dec kd
 bne .anim
 inc trava
.anim
; quadro de animacao
 lda #0
 sta kref
 lda joy
 bne .an1
 lda #<KP
 ldx #>KP
 jmp .an9
.an1
 lda kd
 beq .an2
 lda frame
 and #8
 beq .an3
 lda #<KC
 ldx #>KC
 bne .an9
.an3 lda #<KD
 ldx #>KD
 bne .an9
.an2 lda kdir
 bne .an4
 lda #8
 sta kref
.an4 lda frame
 and #8
 beq .an5
 lda #<KA
 ldx #>KA
 bne .an9
.an5 lda #<KB
 ldx #>KB
.an9 sta p0p
 stx p0p+1
; ---- ruas
 ldx #2
.ru
 jsr RuaIA
 dex
 bpl .ru
; ---- ponteiros do menino em cada rua
 ldx #2
.q lda #<ZEROS
 sta skl,x
 lda #>ZEROS
 sta skh,x
 lda #<KCor
 sta skc,x
 dex
 bpl .q
 ldx krua
 lda kd
 bne .q0
; parado na beirada: se um carro passa na frente, some com as pernas
 ldy akind,x
 beq .q0
 cpy #2
 beq .q0
 cpy #4
 beq .q0
 lda kx
 sec
 sbc ax,x
 clc
 adc #6
 cmp #20
 bcs .q0
 lda p0p
 cmp #<KP
 beq .xp
 cmp #<KA
 beq .xa
 lda #<KBx
 bne .xx
.xa lda #<KAx
 bne .xx
.xp lda #<KPx
.xx sta p0p
.q0
 lda kd
 cmp #16-BEIRA
 bcs .q1
 adc #BEIRA
 jsr PoeRua
.q1 lda kd
 cmp #PASSO-BEIRA-11
 bcc .q2
 sbc #PASSO-BEIRA
 dex
 jsr PoeRua
.q2
; ---- menino dentro do quarteirao (quadros alternados)
 lda #0
 sta kkid
 lda kd
 beq .fim
 lda frame
 lsr
 bcc .fim
 lda krua
 sta kkid
 CHAMA EncheK,3
.fim
; ---- pego?
 ldx krua
 lda kd
 beq .toca
; atravessando a rua de cima: carro e onibus nao freiam
 cmp #PASSO-BEIRA-9
 bcc .livre
 dex
.toca
 lda akind,x
 beq .livre
 cmp #7           ; gatinho: so enfeite
 beq .livre
 cmp #4
 bne .ncao
 ldy dif         ; na segunda-feira da 1a semana o cachorro e manso
 beq .livre
 bne .perto
.ncao
 ldy kd
 bne .perto
 cmp #3          ; na beirada, carro e onibus nao pegam
 bcs .livre
.perto
 lda ax,x
 sec
 sbc kx
 clc
 adc #13
 cmp #18
 bcs .livre
 lda akind,x
 cmp #3
 bcc .gente
 cmp #4
 beq .mord
 lda #3
.mord jmp Castigo
.gente
 sec
 sbc #1
 beq .cc
 clc
 adc tela        ; na tela 2 quem ronda e o comissario do juizado
.cc jmp Castigo
.livre rts
PoeRua        ; menino na rua X com os pes na altura A (com sinal)
 sta tmp
 eor #$FF
 sec
 adc #<KCor
 sta skc,x
 ldy #>KP
 sty skh,x      ; todos os quadros moram na mesma pagina
 lda p0p
 sec
 sbc tmp
 sta skl,x
 rts
; vai para a travessa mais perto: a 8 pontos ja encaixa (C=1);
; mais longe, o Zezinho caminha sozinho ate la enquanto se segura a direcao
Travessa
 lda #0
 ldy kx
 cpy #36
 bcc .g
 lda #72
 cpy #108
 bcc .g
 lda #144
.g sta tmp
 tya
 sec
 sbc tmp
 clc
 adc #8
 cmp #17
 bcs .longe
 lda tmp
 sta kx
 sec
 rts
.longe
Caminha = .
 lda joy
 and #12
 bne .nao
 lda kx
 cmp tmp
 bcc .dir
 dec kx
 lda #0
 sta kdir
 clc
 rts
.dir inc kx
 lda #1
 sta kdir
.nao clc
 rts
; ---- entrar no predio X / ser pego: so marca o pedido
Entra
 stx local
 lda #1
 sta acao
 rts
; A=0 pai  1 inspetor  2 comissario
Castigo
 clc
 adc #10
 sta acao
 rts
SALAX0=12
AcaoBairro
 lda #0
 sta avis
 lda acao
 cmp #10
 bcc .porta
 cmp #14
 beq .cao
 pha
 lda #0
 sta fita
 lda #5
 jsr Efeito
 pla
 sec
 sbc #10
 cmp #1
 beq .insp
; pai ou comissario: perde uma vida
 dec vidas
 cmp #0
 beq .pai
 cmp #3
 beq .atr
 lda #13
 jmp IrCena
.atr lda #16
 jmp IrCena
.pai lda #0
 jmp IrCena
.insp jmp IrCena
.cao
 lda #5
 jsr Efeito
 lda moedas
 beq .cv
 dec moedas
 bpl .cf
.cv dec vidas
.cf lda #18
 jmp IrCena
.porta
 lda #8            ; toc da porta
 jsr Efeito
 ldx local
 lda PorT,x
 bpl .cena
; sala
 lda #E_SALA
 sta estado
 lda #SALAX0
 sta mx
 lda #0
 sta mdir
 sta minv
 lda #200
 sta mt2          ; tempo da fala do atendente
 lda #M_flip
 cpx #3
 bne .mm
 lda #M_fita
.mm jmp Musica
.cena
 cpx #0
 beq .casa
 cpx #5
 beq .vovo
 cpx #6
 beq .amigo
 cpx #11
 beq .loja
 cpx #4
 bne .np
 ldy akind+2
 cpy #6
 bne .ic
 lda usou        ; ele empresta uma vez por dia
 and #$F7
 sta usou
 lda #19
 bne .ic
.np cpx #7
 bne .ic
 dec vidas
 lda #13
.ic jmp IrCena
.casa
 lda fita
 beq .casa0
 lda #2          ; quarto com videogame
 bne .ic
.casa0
 lda hora
 cmp #18
 bcs .dorme
 lda #3          ; mae manda para a escola
 bne .ic
.dorme
 lda #4          ; dia cumprido
 bne .ic
.vovo
 lda usou
 and #1
 bne .ja
 inc usou
 inc moedas
 inc moedas
 lda #9
 bne .ic
.ja lda #14
 bne .ic
.amigo
 lda usou
 and #2
 bne .ja
 lda fita
 bne .ja
 lda usou
 ora #2
 sta usou
 lda frame
 and #3
 tax
 lda FitaT,x
 sta fita
 lda #10
 bne .ic
.loja
 lda usou
 and #4
 bne .ja
 lda usou
 ora #4
 sta usou
 lda #15
 bne .ic
FitaT .byte 1,2,3,2
; bit7 = sala; senao numero da cena
PorT .byte 0,5,$80,$80,6,0,0,0,11,$80,12,0
; ---- cena A
IrCena
 tax
IrCenaX
 stx cena
 lda #E_CENA
 sta estado
 lda #0
 sta timer
 CHAMA PrepCena,7
 ldx cena
 lda CenaMus,x
 jmp Musica
CenaMus .byte M_bronca,M_bronca,M_fita,M_bronca,M_fim,M_j6,M_j4,M_fim,M_bronca,M_manha,M_fita,M_bronca,M_j4,M_bronca,M_bronca,M_flip,M_bronca,M_j9,M_bronca,M_fita,M_fim,M_fim,M_fita,M_bronca
; ================= quem passa em cada rua (X) =================
RuaIA
 lda akind,x
 bne .tem
 dec spawn,x
 bne .rts0
; nasce alguem
 jsr Aleat
 and #7
 tay
 lda KindT,y
 cmp #5
 beq .ok
 cmp #1
 bne .n1
 cmp akind      ; so um pai na tela
 beq .outro
 cmp akind+1
 beq .outro
 cmp akind+2
 beq .outro
 bne .ok
.n1 cmp #2
 bne .ok
 cmp akind
 beq .outro
 cmp akind+1
 beq .outro
 cmp akind+2
 beq .outro
 bne .ok
.outro lda frame
 and #2       ; onibus ou carro
 clc
 adc #3
.ok cpx #0            ; as vezes, na rua de cima, vem o gatinho
 bne .ng
 bit rnd
 bpl .ng
 bvc .ng
 lda #7
 sta akind
 lda #40
 sta adir
 bne .rts0
.ng sta akind,x
 lda rnd
 and #1
 sta adir,x
 beq .dd
 lda #0
 beq .sx
.dd lda #144
.sx sta ax,x
.rts0
 lda #<GNada
 sta sal,x
 lda #0
 sta anus,x
 lda #<CPai
 sta scl_,x
 rts
.tem
 tay
 cpy #6
 bne .anda0
 lda #<GMen     ; o menino do minigame nao sai do lugar
 sta sal,x
 lda #<CMen
 sta scl_,x
 lda #0
 sta anus,x
 rts
.anda0
 cpy #7            ; o gatinho atravessa a faixa de cima para baixo
 bne .anda1
 stx tmp3
 CHAMA Gato,3
 ldx tmp3
 rts
.anda1
; velocidade
 lda VelT-1,y
 sta tmp
; enxerga o menino?
 cpy #3
 bcc .olha
 cpy #4
 bne .veic
 lda dif
 beq .panda
 bne .olha
.veic
 lda dif         ; veiculos mais rapidos com o passar dos dias
 lsr
 clc
 adc tmp
 sta tmp
.panda jmp .anda
.olha
 cpx krua
 bne .perde
 lda kd
 bne .perde
 lda kx
 sec
 sbc ax,x
 bcs .dirp
; menino esta a esquerda
 eor #$FF
 cmp #64
 bcs .perde
 lda adir,x
 bne .perde
 beq .viu
.dirp cmp #64
 bcs .perde
 lda adir,x
 beq .perde
.viu
 txa
 clc
 adc #1
 cmp avis
 beq .jav
 sta avis
 lda #2
 jsr Efeito
.jav lda VelC-1,y
 clc
 adc nivel
 sta tmp
 bne .anda
.perde
 txa
 clc
 adc #1
 cmp avis
 bne .anda
 lda #0
 sta avis
.anda
; velocidade em 1/4 de ponto por quadro: tmp
 lda frame
 and #3
 clc
 adc tmp
 lsr
 lsr
 sta tmp
 lda adir,x
 beq .esq
 lda ax,x
 clc
 adc tmp
 cmp #147
 bcs .sai
 sta ax,x
 jmp .gfx
.esq lda ax,x
 sec
 sbc tmp
 bcc .sai
 sta ax,x
 jmp .gfx
.sai
 cpy #2
 bne .some
 jsr Aleat       ; inspetor: metade das vezes da meia-volta
 lsr
 bcs .some
 lda adir,x
 eor #1
 sta adir,x
 jmp .gfx
.some lda #0
 sta akind,x
 txa
 clc
 adc #1
 cmp avis
 bne .so2
 lda #0
 sta avis
.so2 lda rnd
 and #$3F
 ldy dif
 beq .calmo
 cpy #3
 bcc .med
 lsr
.med clc
 adc #20
 bne .sp
.calmo adc #60
.sp sta spawn,x
 jmp .rts0
.gfx
 lda GfxT-1,y
 sta sal,x
 lda frame
 and #8
 beq .g1
 lda GfxT2-1,y
 sta sal,x
.g1 lda CorT-1,y
 sta scl_,x
 lda NusT-1,y
 sta anus,x
 lda adir,x
 eor #1
 asl
 asl
 asl
 sta aref,x
 rts
KindT .byte 1,2,5,3,5,3,1,4
VelT .byte 4,2,4,3,6
VelC .byte 5,3,3,3,6
GfxT .byte <GPai,<GInA,<GOni,<GGaA,<GPai
GfxT2 .byte <GPai,<GInB,<GOni,<GGaB,<GPai
CorT .byte <CPai,<CInA,<COni,<CGaA,<CCar
NusT .byte 5,0,5,0,5
; ================= acoes vindas das salas, cenas e jogos =================
AcaoSala
 ldx acao
 dex
 bne .a2
 jmp IrBairro
.a2 dex
 bne .a3
 lda mjogo
 cmp #6
 bcs .gr
 dec moedas       ; joga fliperama: 1 ficha (no videoclube e de graca)
.gr
 lda #$60
 jmp IrJogo
.a3
                  ; levou a fita para casa
 lda mjogo
 sec
 sbc #5
 sta fita
 lda #1
 jsr Efeito
 jmp IrBairro
IrJogo            ; A = segundos (BCD)
 pha
 lda #E_JOGO
 sta estado
 inc hora
 inc hora
 lda #M_j0
 clc
 adc mjogo
 jsr Musica
 CHAMA JogoI,7
 pla
 sta mt
 rts
; ---- fim de cada cena: tabela de destinos
AcaoCena
 lda cena
 asl
 tax
 lda FimC+1,x
 pha
 lda FimC,x
 pha
 rts
FimC .word F_pai-1,F_aula-1,F_tv-1,F_casa-1,F_dia-1,F_merenda-1,F_volta-1,F_sexta-1,F_fim-1,F_volta-1,F_volta-1,F_vizinha-1,F_volta-1,F_pai-1,F_volta-1,F_loja-1,F_pai-1,F_bispo-1,F_pai-1,F_lcd-1,F_prox-1,F_mais-1,F_mais-1,F_novo-1
F_tv
 lda fita
 clc
 adc #5
 ldx #0
 stx fita
F_60 = .
 sta mjogo
 lda #$60
 jmp IrJogo
F_lcd
 lda #10
 sta mjogo
 lda #E_JOGO
 sta estado
 inc hora
 lda #0
 sta mus          ; so bipes
 CHAMA LcdI,2
 rts
F_sexta           ; sobreviveu a semana: o Bispo, e depois a segunda-feira
 lda #$80
 sta hora
 lda #17
 jmp IrCena
F_bispo
 lda #9
 bne F_60
F_loja
 lda frame
 and #1
 clc
 adc #6
 sta mjogo
 lda #$30
 jmp IrJogo
F_merenda
 lda moedas
 clc
 adc #2
 cmp #10
 bcc .m
 lda #9
.m sta moedas
F_aula
 lda hora
 clc
 adc #5
 sta hora
 lda #1
 sta local
 jmp IrBairro
F_casa
 lda #0
 sta local
F_volta
 jmp IrBairro
F_vizinha         ; ela telefona: o pai sai de carro na sua rua
 jsr IrBairro
 ldx krua
 lda #1
 sta akind,x
 sta adir,x
 lda #0
 sta ax,x
 rts
F_dia
 lda #$05
 jsr Pontos
F_prox
 inc dia
 lda dia
 cmp #5
 bcc F_novo
 lda #0
 sta dia
 lda nivel        ; teto: a velocidade dos bichos so vai ate 15
 cmp #7
 bcs .teto
 inc nivel
.teto
 lda #7
 jmp IrCena
F_novo
 jmp NovoDia
F_mais            ; o final tem tres quadros
 ldx cena
 inx
 jmp IrCenaX
F_fim
 jmp IniTitulo
F_pai
 lda vidas
 bne .viv
 lda #8
 jmp IrCena
.viv
 lda hora          ; de noite, o castigo vai ate o dia seguinte
 cmp #18
 bcs .noite
 inc hora
 inc hora
 bne F_casa
.noite lda #20       ; FIM DO DIA, sem bonus
 jmp IrCena
AcaoJogo
 ldx mjogo
 lda acao
 cmp #2
 bne .fim
 cpx #9
 beq .secreto
 lda moedas
 cmp #9
 bcs .p
 inc moedas        ; venceu: ganha ficha
.p
 CHAMA Marca,1
 ldx tmp
 cpx #META_SEC
 bcc .fim
                  ; 6 minijogos diferentes: abre o jogo secreto
 lda #17
 jmp IrCena
.secreto
 lda #9
 sta moedas
 lda vidas
 cmp #4
 bcs .v
 inc vidas
.v lda #$20
 jsr Pontos
 lda #21          ; venceu depois da sexta: final
 ldx hora
 bmi .cf
.fim lda hora
 bpl .vb
 jmp NovoDia
.vb lda acao
 cmp #3
 bne .vc
 lda #0           ; o pai pegou jogando na praca
 sta avis
 lda #10
 sta acao
 jmp AcaoBairro
.cf jmp IrCena
.vc jmp IrBairro
META_SEC=6
; ================= TEXTOS (um por quadro) =================
Pega              ; A = numero do texto -> tx
 sta p1p
 lda #0
 sta p1p+1
Pega2
 CHAMA CopiaTx,7
 rts
Textos
 lda estado
 beq .ti
 cmp #E_CENA
 beq .ce
 cmp #E_SALA
 beq .sa
 cmp #E_BAIRRO
 beq .b
 jmp TxJogo
.sa jmp TxSala
.ti
 lda frame         ; abertura: 3 pares de textos
 bne .t1
 inc mt
.t1 lda mt
 and #3
 tax
 lda TitPar,x
 bne .par
.ce
 lda cena
 asl
 clc
 adc #T_CenA0
.par sta tmp2
 lda frame
 lsr
 bcs .c2
 lda tmp2
 jsr Pega
 lda cena          ; 4 e 20: FIM DO DIA n
 and #15
 cmp #4
 bne Mon1
 ldy dia
 iny
 sty tx+11
Mon1 = .
 CHAMA MontaTx,3
 rts
.c2 lda tmp2
 clc
 adc #1
 jsr Pega
 jmp Mon2
.j2 jmp TxPlacar
.b lda frame
 lsr
 bcs .j2
 lda avis
 beq .hora
 lda frame
 and #16
 beq .hora
 ldx avis
 lda akind-1,x
 cmp #4
 bne .nc
 lda #T_Cao
 jsr Pega
 jmp Mon1
.nc cmp #1
 beq .ve
 lda tela
 adc #0
.ve sta tmp
 lda #T_Velho
 ldy tmp
 cpy #1
 bne .vv
 lda akind-1,x
 cmp #1
 beq .pai
 lda #T_Insp
 bne .vv
.pai lda #T_Velho
.vv cpy #2
 bne .v3
 lda #T_Juiz
.v3 jsr Pega
 jmp Mon1
.hora
 lda dia
 ora nivel
 bne .semd
 lda hora
 cmp #3
 bcs .semd
 lda frame
 and #$C0
 beq .semd
 asl
 lda #T_Dica1
 bcc .dd        ; 01: cima  10/11: baixo
 lda #T_Dica2
.dd jsr Pega
 jmp Mon1
.semd
 CHAMA TxHora,1
Moeda = .
 lda #C_MOEDA
 sta tx+10
 lda moedas
 sta tx+11
 jmp Mon1
TitPar .byte T_Tit0,T_Tit0,T_Tit2,T_Tit4
TxSala
 ldx #T_Fala1      ; videoclube: esta matando aula?
 lda local
 cmp #3
 beq .at
 ldx #T_Preco1     ; fliperama: preco da ficha
 lda moedas
 bne .at
 ldx #T_Fora1      ; sem dinheiro: rua!
.at lda mt2          ; o atendente fala ao entrar, ou perto dele
 beq .pt
 dec mt2
 bne .fala
 cpx #T_Fora1
 bne .fala
 lda #1            ; posto para fora
 sta acao
.pt lda mx
 cmp #120
 bcc .nor
.fala lda frame
 lsr
 txa
 bcc .p1
 adc #0            ; segunda linha da fala
 bne .p2
.nor lda local
 cmp #3
 bne .fl
 lda frame
 lsr
 lda #T_Vid
 bcc .p1
 lda frame
 asl
 bpl .n
 lda #T_Leva
.p2 jsr Pega
 jmp Mon2
.p1 jsr Pega
 jmp Mon1
.fl lda frame
 lsr
 bcs .n
 lda #T_Flip
 jsr Pega
 jmp Moeda
.n lda mjogo
 jsr PegaNome
Mon2 = .
 CHAMA MontaTx2,3
 rts
; nome do minijogo A (o de 14 letras rola no letreiro)
PegaNome
 cmp #9
 beq .b
 bcc .i
 lda #9         ; 10 = EBdT
.i clc
 adc #T_Nome0
 jmp Pega
.b lda #T_Nome9b
 sta p1p
 lda frame        ; o nome do secreto e comprido e rola: 0,2,4,2 letras
 asl
 rol
 rol
 rol
 and #3
 cmp #3
 bne .o
 lda #1
.o asl
 sta p1p+1
 jmp Pega2
TxJogo
 lda frame
 lsr
 bcs .b
 lda mjogo
 cmp #10
 bne .t
 ldx bx+5         ; no minigame da praca, o pai pode estar chegando
 beq .t
 lda #T_Velho
 jmp .n2
.t ldx mfim
 beq .n
 lda #T_Nome10
 ldx mvid
 beq .n2
 ldx mpts
 cpx meta
 bcc .n2
 lda #T_Nome11
.n2 jsr Pega
 jmp Mon1
.n jsr PegaNome
 jmp Mon1
.b
 CHAMA TxNum,1
 jmp Mon2
TxPlacar
 CHAMA TxPlac,1
 jmp Mon2
; ================= SOM =================
Musica          ; A = numero da musica. o baixo segue sem parar (truque do Lazy Jones)
 sta mus
 cmp #M_bronca
 bne .r
 lda #0
 sta mpos
 sta mtick
.r rts
; efeito A (1..): nao interrompe um mais importante
Efeito
 sty tmp3
 tay
 sty sfx
 lda SfxD,y
 sta sfxt
 ldy tmp3
 rts
SfxC .byte 0,4,4,8,15,12,8,4,8,12
SfxF .byte 0,12,6,2,20,8,16,20,6,24
SfxS .byte 0,$FF,1,1,$FF,$FF,0,$FF,1,1
SfxD .byte 0,16,24,20,28,8,14,10,10,20
Som
 lda SWCHB        ; chave COLOR/BW: em BW, so efeitos
 and #8
 beq .cala
 ldx mus
 bne .tem
.cala
 lda #0
 sta AUDV0
 lda sfxt
 bne .vaisf
 sta AUDV1
 rts
.vaisf jmp .sf
.tem
 inc mtick
 lda mtick
 cmp MusV-1,x
 bcc .env
 lda #0
 sta mtick
 inc mpos
.env
; ---- melodia: 4 voltas de 64 passos; a 3a volta deixa so baixo e bateria
 lda mpos
 and #$C0
 cmp #$80
 beq .pausa
 dex
 txa
 asl
 asl
 asl
 asl
 sta tmp         ; 16 bytes por musica
 lda mpos
 and #$1F
 lsr
 php
 ora tmp
 tay
 lda MusT,y
 plp
 bcs .imp
 lsr
 lsr
 lsr
 lsr
.imp and #15
 beq .pausa
 cmp #15
 beq .seg
 sta tmp
 lda mpos        ; acorde do compasso
 lsr
 and #$18
 ora tmp
 tax
 lda Escada,x
 tax
 lda NotaC,x
 sta AUDC0
 lda NotaF,x
 sta AUDF0
 ldy mtick
 lda EnvM,y
 bne .vm
.seg lda #3
.vm sta AUDV0
 jmp .bx
.pausa
 lda #0
 sta AUDV0
.bx
 lda sfxt
 bne .sf
; ---- bateria nos primeiros quadros do passo, baixo no resto
 lda mpos
 and #15
 tay
 ldx BatP,y
 lda mtick
 cmp BatD,x
 bcs .baixo
 lda BatC,x
 sta AUDC1
 lda mtick
 asl
 adc BatF,x
 sta AUDF1
 lda BatV,x
 sta AUDV1
 rts
.baixo
 ldx BaixoP,y
 beq .bz
 lda mpos
 lsr
 lsr
 lsr
 lsr
 and #3
 tay
 lda BaixoG,y
 dex
 beq .bg
 lda BaixoA,y
.bg sta AUDF1
 lda #1
 sta AUDC1
 ldy mtick
 lda EnvB,y
 sta AUDV1
 rts
.bz lda #0
 sta AUDV1
 rts
BatD .byte 0,2,3,1     ; duracao em quadros
BatC .byte 0,6,8,8
BatF .byte 0,6,6,0
BatV .byte 0,7,5,2
.sf
 lda sfxt
 beq .z
 dec sfxt
 ldy sfx
 lda SfxC,y
 sta AUDC1
 lda SfxS,y
 beq .rnd
 lda sfxt
 lsr
 ldx SfxS,y
 bpl .sobe
 clc
 adc SfxF,y
 sbc #7
 jmp .p
.sobe eor #$FF
 sec
 adc SfxF,y
 adc #16
.p and #31
 sta AUDF1
 jmp .vv
.rnd lda SfxF,y
 sta AUDF1
.vv lda sfxt
 cmp #8
 bcc .v8
 lda #8
.v8 sta AUDV1
 rts
.z sta AUDV1
 rts
EnvM .byte 5,6,5,4,3,2,2
EnvB .byte 6,6,5,5,4,3,2
 include "musica.inc"
 include "textos0.inc"
 FIMBANCO 0
 include "mapa.asm"
 include "cenas.asm"
 include "sala.asm"
 include "mini.asm"
 include "logica.asm"
