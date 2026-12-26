 SEG.U vars
 ORG $80
vec ds 2
tmp ds 1
tmp2 ds 1
tmp3 ds 1
p0p ds 2      ; ponteiros gerais
p1p ds 2
p2p ds 2
p3p ds 2
p4p ds 2
p5p ds 2
frame ds 1
estado ds 1
rnd ds 1
joy ds 1      ; SWCHA invertido
fire ds 1     ; 1 = apertou agora
fire0 ds 1
timer ds 1
; persistentes
score ds 3
moedas ds 1
vidas ds 1
dia ds 1
hora ds 1     ; 0..  (meia hora por unidade)
minu ds 1     ; subcontador
fita ds 1     ; 0 = nada, 1..3 = fita alugada
nivel ds 1
mjogo ds 1
jogados ds 2  ; bits dos minijogos vencidos
acao ds 1     ; pedido de um estado para o principal
local ds 1    ; predio onde esta (0..11)
tela ds 1
usou ds 1
cena ds 1
dif ds 1      ; dificuldade
fundoT ds 1
passo ds 1
; som
mus ds 1
mpos ds 1
mtick ds 1
sfx ds 1
sfxt ds 1
; texto
tx ds 12
; area por estado
loc ds 0
 ORG loc
; --- bairro
kx ds 1
krua ds 1     ; rua 0..2 (ou rua de baixo ao atravessar)
kd ds 1       ; 0 = na rua ; 1..52 atravessando para cima
kdir ds 1
kfr ds 1
kkid ds 1     ; quadro usa versao com menino? (rua+1) ou 0
akind ds 3    ; o que ha em cada rua: 0 nada 1 pai 2 inspetor 3 onibus 4 gato
ax ds 3
adir ds 3
avis ds 1     ; alerta visto (rua+1)
skl ds 3
skh ds 3
sal ds 3
scl_ ds 3
ceu ds 1
anus ds 3
aref ds 3
kref ds 1
stri ds 1
spawn ds 3
skc ds 3
zeb ds 1
trava ds 1     ; 1 = precisa soltar cima/baixo
FIMRAM_BAIRRO ds 0
 ORG loc
; --- salas e minijogos
mx ds 1
my ds 1
mdir ds 1
mt ds 1       ; segundos (BCD)
mt2 ds 1
mpts ds 1     ; BCD
meta ds 1
mvid ds 1
minv ds 1     ; invulneravel
sx ds 1
sy ds 1
son ds 1
ox ds 1
oy ds 1
oon ds 1
fase ds 1
mfim ds 1
faixa ds 1
fundo ds 2
bx ds 8       ; x por faixa
bt ds 8       ; tipo (0 vazio)
bv ds 8       ; velocidade: bit7 = para a esquerda, 0..15 em 1/4 de ponto
bn ds 8       ; copias (invasores) / explosao
FIMRAM ds 0
 SEG code
