import arte
T=[]; ID={}
def t(n,s):
    ID[n]=len(T); T.append(s.center(12)); assert len(T[-1])==12,s
for k,s in dict(Velho='O VELHO VEM!',Insp='O INSPETOR!',Juiz='O JUIZADO!',Flip='FLIPERAMA   ',Vid='VIDEOCLUBE  ',Tit0='GAZETEANDO',Tit1='PELO BAIRRO!',Tit2='GARRETTIMUS',Tit3='2026',Tit4='APERTE',Tit5='O BOTAO',Cao='CACHORRO!!!',Fala1='ESTá MATANDO',Fala2='AULA?',Preco1='FICHA CUSTA',Preco2='CR$ 500',Fora1='SEM DINHEIRO',Fora2='CAI FORA!',Leva='CIMA: LEVA',Dica1='BOTAO: ENTRA',Dica2='BAIXO: DESCE').items(): t(k,s)
CENAS=[('CHINELADA!','O PAI TE VIU'),('TE PEGARAM!','JA PRA AULA!'),('OBA, FITA!','BOTAO: JOGAR'),('MAE: A AULA!','VOLTA LA!'),('FIM DO DIA  ','BONUS: 500'),('QUE SONO...','MERENDA: 2c'),('ESCONDIDO!','BOTAO: SAI'),('SEXTA-FEIRA!','AGORA PIORA'),('DE CASTIGO!','FIM DE JOGO'),('OI, VOVO!','GANHOU 2c'),('FALA, ZE!','LEVA A FITA!'),('A VIZINHA!','LIGOU PRO PAI'[:0]+'CHAMOU O PAI'),('CASA VAZIA','BOTAO: SAI'),('JUIZADO!','VEIO SEU PAI'),('DE NOVO NAO!','SO AMANHA'),('ELETRONICOS','TESTE GRATIS'),('ATROPELADO!','OLHE A RUA!'),('JOGO SECRETO','O BISPO VEM!'),('AI! MORDIDA!','ERA BRAVO!'),('QUER JOGAR?','BAIXO: LARGA'),('FIM DO DIA  ','SEM BONUS!'),('BISPO CAIU!','VOCE VENCEU!'),('FERIAS!!!','SO JOGANDO!'),('ACABOU...','JA PRA AULA!')]
for i,(a,b) in enumerate(CENAS): t('CenA%d'%i,a); t('CenB%d'%i,b)
NOMES=['MATAMARCIANO','CORRREEEE!','ESTILINGUE','HELICAOS','OVO CAIPIRA','PINGAIADA','SUBMALUCOS','AVENIDOIDA','CAVERNOSO','EBdT','PERDEU...','GANHOU FICHA']
for i,x in enumerate(NOMES): t('Nome%d'%i,x)
ID['Nome9b']=len(T); T+=['BISPO DA BAT','ALHA        ']
o='TextoT\n'
for s in T: o+=' .byte '+','.join(str(arte.CH[c]) for c in s)+'\n'
open('textos3.inc','w').write(o)
o='TDias\n'
for d in('SEG','TER','QUA','QUI','SEX'): o+=' .byte '+','.join(str(arte.CH[c]) for c in d)+'\n'
open('dias.inc','w').write(o); o=''
o+=''.join('T_%s=%d\n'%(k,v) for k,v in ID.items())
o+=''.join('C_%s=%d\n'%(n,arte.CH[c]) for n,c in dict(ESP=' ',DOL='$',COR='*',FITA='k',H='H',MOEDA='c',TRACO='-').items())
open('textos0.inc','w').write(o)
