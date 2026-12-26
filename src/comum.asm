; ===== Zezinho Preguica em: Gazeteando pelo Bairro! =====
 processor 6502
VSYNC=$00
VBLANK=$01
WSYNC=$02
NUSIZ0=$04
NUSIZ1=$05
COLUP0=$06
COLUP1=$07
COLUPF=$08
COLUBK=$09
CTRLPF=$0A
REFP0=$0B
REFP1=$0C
PF0=$0D
PF1=$0E
PF2=$0F
RESP0=$10
RESP1=$11
RESM0=$12
RESM1=$13
RESBL=$14
AUDC0=$15
AUDC1=$16
AUDF0=$17
AUDF1=$18
AUDV0=$19
AUDV1=$1A
GRP0=$1B
GRP1=$1C
ENAM0=$1D
ENAM1=$1E
ENABL=$1F
HMP0=$20
HMP1=$21
HMM0=$22
HMM1=$23
HMBL=$24
VDELP0=$25
VDELP1=$26
HMOVE=$2A
HMCLR=$2B
CXCLR=$2C
INPT4=$3C
SWCHA=$280
SWCHB=$282
INTIM=$284
TIM64T=$296
SCW=$F000   ; superchip: escrita
SCR=$F080   ; superchip: leitura
TB1=64
TB2=94
 include "ram.asm"
 MAC BANCO  ; numero
 ORG {1}*$1000
 RORG $F000
 ds 256,0
 ENDM
 MAC FIMBANCO ; numero
 IF . > $FFC0
 ECHO "ESTOURO no banco",{1},.
 ERR
 ENDIF
 ECHO "banco",{1},"livre",($FFC0-.)
 ds $FFC0-.,0
 RORG $FFC0
Chama{1}  ; X=banco, vec=rotina. volta sempre ao banco 0
 lda $FFF4,x
 jsr $FFCA
 lda $FFF4
 rts
Vai{1}    ; FFCA
 jmp (vec)
Pula{1}   ; FFCD: X=banco, salta para vec sem voltar
 lda $FFF4,x
 jmp (vec)
De4{1}     ; FFD3: X=banco, volta ao banco 4
 lda $FFF4,x
 jsr $FFCA
 lda $FFF8
 rts
Liga{1}
 lda $FFF4
 jmp $F100
 ds $FFF4-.,0
 .byte 0,0,0,0,0,0,0,0
 .word Liga{1},Liga{1}
 ENDM
Chama=$FFC0
Pula=$FFCD
De4=$FFD3
 MAC CHAMA ; rotina, banco
 lda #<{1}
 sta vec
 lda #>{1}
 sta vec+1
 ldx #{2}
 jsr Chama
 ENDM
 MAC PULA
 lda #<{1}
 sta vec
 lda #>{1}
 sta vec+1
 ldx #{2}
 jmp Pula
 ENDM
 MAC TXT48 ; base do buffer, rotina SetX
 lda #3
 sta NUSIZ0
 sta NUSIZ1
 sta VDELP0
 sta VDELP1
 ldx #0
 stx REFP0
 stx REFP1
 lda #52
 jsr {2}
 ldx #1
 lda #60
 jsr {2}
 sta WSYNC
 sta HMOVE
 lda #5
 sta tmp2
 tax
 tay
 lda SCR+{1}+24,x
 sta tmp
 lda (p0p),y
.l
 sta WSYNC
 sta COLUBK
 lda SCR+{1}-1,x
 sta GRP0
 lda SCR+{1}+4,x
 sta GRP1
 lda SCR+{1}+9,x
 sta GRP0
 ldy SCR+{1}+14,x
 lda SCR+{1}+19,x
 ldx tmp
 nop
 nop
 bit tmp
 sty GRP1
 sta GRP0
 stx GRP1
 sta GRP0
 dec tmp2
 ldy tmp2
 beq .z
 lda (p0p),y
.z sta tmp3
 sta WSYNC
 ldx tmp2
 lda SCR+{1},x
 sta GRP0
 lda SCR+{1}+5,x
 sta GRP1
 lda SCR+{1}+10,x
 sta GRP0
 ldy SCR+{1}+15,x
 lda SCR+{1}+20,x
 ldx tmp
 nop
 nop
 bit tmp
 sty GRP1
 sta GRP0
 stx GRP1
 sta GRP0
 ldx tmp2
 beq .fim
 lda SCR+{1}+24,x
 sta tmp
 lda tmp3
 jmp .l
.fim
 sta WSYNC
 lda #0
 sta GRP0
 sta GRP1
 sta GRP0
 sta VDELP0
 sta VDELP1
 rts
 ENDM
; posiciona em linha (A = x), 1 linha exata mesmo na borda direita
 MAC POSI
 sta WSYNC
 sec
.d sbc #15
 bcs .d
 eor #7
 asl
 asl
 asl
 asl
 sta.w {1}
 sta.w {2}
 ENDM
; ---- figura de 48 px, 2 linhas por ponto
FigE=loc
CorFig=loc+5         ; cores da figura 7
MeioD=loc+7          ; 40 bytes: metade direita do meio do rosto
 MAC FIG ; numero, linhas, tem fundo, rotina final
 ldy #{2}-1
 sty tmp2
 IF {1} == 7
 lda (CorFig),y
 ELSE
 lda C{1}_c,y
 ENDIF
 sta COLUP0
 sta COLUP1
 IF {3}
 lda C{1}_b,y
 ELSE
 lda fundoT
 ENDIF
.l sta WSYNC
 sta COLUBK        ;3
 lda C{1}_0,y
 sta GRP0
 lda C{1}_1,y
 sta GRP1
 IF {1} == 7
 lda SCR,y
 ELSE
 lda C{1}_2,y
 ENDIF
 sta GRP0          ;24
 IF {1} == 7
 lda MeioD,y
 ELSE
 lda C{1}_3,y
 ENDIF
 sta tmp           ;31
 ldx C{1}_4,y      ;35
 lda C{1}_5,y      ;39
 tay               ;41
 lda tmp           ;44
 sta GRP1          ;47
 stx GRP0
 sty GRP1
 sta GRP0          ;56
 ldy tmp2
 IF {1} == 7
 lda (CorFig),y    ; vovo, mae ou vizinha
 ELSE
 lda C{1}_c,y
 ENDIF
 sta COLUP0
 sta COLUP1        ;69/70
 sta WSYNC
 bit tmp           ;3
 lda C{1}_0,y
 sta GRP0
 lda C{1}_1,y
 sta GRP1
 IF {1} == 7
 lda SCR,y
 ELSE
 lda C{1}_2,y
 ENDIF
 sta GRP0
 IF {1} == 7
 lda MeioD,y
 ELSE
 lda C{1}_3,y
 ENDIF
 sta tmp
 ldx C{1}_4,y
 lda C{1}_5,y
 tay
 lda tmp
 sta GRP1
 stx GRP0
 sty GRP1
 sta GRP0          ;56
 dec tmp2
 ldy tmp2
 bmi .f
 IF {3}
 lda C{1}_b,y
 ELSE
 lda fundoT
 ENDIF
 jmp .l
.f jmp {4}
 ENDM
