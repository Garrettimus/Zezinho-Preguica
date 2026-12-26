# Trilha original em do menor. Notas escolhidas entre as que o TIA afina bem.
# escada de notas por acorde (0 = pausa, 15 = sustenta); motivos usam 1..7
NOTAS=[('.',0,0),('f',12,29),('g',12,26),('h',12,24),('c',12,19),('d',12,17),('e',12,16),('i',12,14),('C',12,9),('D',12,8),('E',4,24),('G',4,19),('H',4,18),('B',4,16),('S',4,14)]
N={n:i for i,(n,_,_) in enumerate(NOTAS)}
ACORDES={'Cm':'gceCEGS','Ab':'hceCEHS','Fm':'fhciCHS','Bb':'fdiDDBB'}
PROG=['Cm','Ab','Fm','Bb']
# baixo AUDC=1: divisores com oitava exata (grave, agudo)
BX={'Cm':(31,15),'Ab':(19,9),'Fm':(23,11),'Bb':(17,8)}
# passos do baixo num compasso: g=grave a=agudo .=pausa
BPAT='g.ag.ga.g.ag.gaa'
# bateria: b=bumbo c=caixa h=chimbal
DPAT='b.h.c.h.b.hbc.hh'
T={ # (compassos 1 e 3, compassos 2 e 4, quadros por passo)
'titulo':('4--.4.5.6--5.4.2','4--.5.4.3-.4.5.6',7),
'manha' :('4..3..4.5..4.3..','4..5..6.5.4.3...',7),
'fuga'  :('55.55.66.55.44.3','55.55.66.77.66.5',5),
'flip'  :('4.64.64.5.75.75.','4.64.64.3.53.53.',6),
'fita'  :('2-3-4--.5-4-3--.','2-3-4--.3-2-1--.',7),
'j0'    :('4.4.45..4.4.43..','6.6.65..5.4.3.4.',6),
'j1'    :('345.345.456.543.','345.456.567.654.',5),
'j2'    :('6--.5.4.6--.4.5.','5--.4.3.4-5-6--.',6),
'j3'    :('1.114.1.1.115.4.','1.114.1.6.5.4.3.',6),
'j4'    :('3.4.5.4.3.4.6...','5.4.3.4.2.3.4...',7),
'j5'    :('4.5.46.54.5.43.2','4.5.46.57.6.5.4.',6),
'j6'    :('2--4--5-4--2--..','2--4--6-5--4--..',7),
'j7'    :('44.4.55.44.4.66.','77.6.55.44.5.66.',5),
'j8'    :('1...4...3...5.4.','1...4...6..5..4.',7),
'j9'    :('1.1.7.1.1.6.1.5.','1.1.7.1.5.6.7.7.',5),
'bronca':('7.6.5.4.3.2.1...','................',5),
'fim'   :('4-4-6---5-5-7---','6-5-4-5-4-------',7),
}
ID={k:i for i,k in enumerate(T)}
def nib(m):
    v=[0 if c=='.' else 15 if c=='-' else int(c) for c in m]; assert len(v)==16,(m,len(v))
    return ','.join('$%X%X'%(v[i],v[i+1]) for i in range(0,16,2))
def gera():
    o='; gerado por musica.py\n'
    for k,i in ID.items(): o+='M_%s=%d\n'%(k,i+1)
    o+='MusT\n'+''.join(' .byte %s\n .byte %s\n'%(nib(a),nib(b)) for a,b,_ in T.values())
    o+='MusV .byte '+','.join(str(t) for _,_,t in T.values())+'\n'
    o+='Escada\n'+''.join(' .byte 0,'+','.join(str(N[c]) for c in ACORDES[p])+'\n' for p in PROG)
    o+='BaixoG .byte '+','.join(str(BX[p][0]) for p in PROG)+'\nBaixoA .byte '+','.join(str(BX[p][1]) for p in PROG)+'\n'
    o+='BaixoP .byte '+','.join({'g':'1','a':'2','.':'0'}[c] for c in BPAT)+'\n'
    o+='BatP .byte '+','.join({'b':'1','c':'2','h':'3','.':'0'}[c] for c in DPAT)+'\n'
    o+='NotaC .byte '+','.join(str(c) for _,c,_ in NOTAS)+'\nNotaF .byte '+','.join(str(f) for _,_,f in NOTAS)+'\n'
    return o
if __name__=='__main__': open('musica.inc','w').write(gera())
