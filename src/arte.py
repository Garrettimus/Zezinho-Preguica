# sprites: listas de linhas (topo->base); saida invertida (base primeiro)
def bits(s): return int(s.replace('x','1').replace('.','0'),2)
def flip(rows): return rows[::-1]
def tab(name,rows,pad=0):
    b=[0]*pad+[bits(r) for r in reversed(rows)]
    return '%s\n .byte %s\n'%(name,','.join('$%02X'%v for v in b))
def cor(name,cs): return '%s\n .byte %s\n'%(name,','.join('$%02X'%c for c in reversed(cs)))
MENINO={
'KP':['..xxxx..','.xxxxxx.','.xxxxxx.','.x.xx.x.','..xxxx..','.xxxxxx.','x.xxxx.x','x.xxxx.x','..xxxx..','..x..x..','..x..x..','.xx..xx.'],
'KA':['..xxxx..','..xxxxxx','..xxxx..','..xxx.x.','..xxxx..','..xxx...','..xxxx..','..xxxx..','..xxx...','..x.x...','.x...x..','.xx..xx.'],
'KB':['..xxxx..','..xxxxxx','..xxxx..','..xxx.x.','..xxxx..','..xxx...','.xxxx...','..xxx...','..xxx...','...xx...','...x....','...xx...'],
'KC':['..xxxx..','.xxxxxx.','.xxxxxx.','.xxxxxx.','..xxxx..','.xxxxxx.','x.xxxx.x','..xxxx.x','..xxxx..','..x..x..','..x..x..','.xx.....'],
'KD':['..xxxx..','.xxxxxx.','.xxxxxx.','.xxxxxx.','..xxxx..','.xxxxxx.','x.xxxx.x','x.xxxx..','..xxxx..','..x..x..','..x..x..','.....xx.'],
}
KCOR=[0x44,0x46,0x20,0x3C,0x3E,0x1E,0x1C,0x1A,0x88,0x86,0x3C,0x0E]
PAI=['........','..xxxx..','.xx.xxx.','xxx.xxxx','xxxxxxxx','xxxxxxxx','xxxxxxxx','.xx..xx.','.xx..xx.','........','........','........']
PAIC=[0,0x0E,0x9E,0x9C,0x46,0x44,0x42,0x0C,0x08,0,0,0]
ONI=['xxxxxxxx','xxxxxxxx','x.x.x.xx','x.x.x.xx','xxxxxxxx','xxxxxxxx','xxxxxxxx','xxxxxxxx','.xx..xx.','.xx..xx.','........','........']
ONIC=[0x0E,0x9A,0x9C,0x9A,0x0E,0x1C,0x1A,0x98,0x0A,0x08,0,0]
INA=['..xxxx..','.xxxxxx.','..xxx...','..xxxx..','..xxx...','.xxxxx..','.xxxxx..','.xxxxxx.','..xxxx..','..x.xx..','.x...x..','.xx..xx.']
INB=['..xxxx..','.xxxxxx.','..xxx...','..xxxx..','..xxx...','.xxxxx..','.xxxxxx.','.xxxxx..','..xxxx..','..xxx...','...xx...','...xxx..']
INC=[0x24,0x26,0x3C,0x3E,0x04,0xC8,0xC8,0xC6,0xC6,0x24,0x22,0x0A]
GTA=['........','........','........','........','........','........','x......x','x.....xx','.xxxxxxx','.xxxxxx.','.x.xx.x.','x..x...x']
GTB=['........','........','........','........','........','........','.x.....x','x.....xx','.xxxxxxx','.xxxxxx.','..xx.x..','..x..x..']
GTC=[0]*6+[0x26,0x28,0x28,0x26,0x24,0x24]
Z=' ds 16,0\n'
# gatinho de frente, com o rabo de lado; usa as 8 linhas vazias de cima das cores do cachorro
GATO=['x..x....','xxxx..x.','xxxx...x','.xx....x','.xxx..x.','.xxxxx..','.xxxx...','.x..x...']
GATOC=[0x26,0x28,0x2A,0x0E,0x28,0x2A,0x28,0x0E]
CARC=[0,0x0E,0x9E,0x9C,0x1E,0x1C,0x1A,0x08,0x06,0,0,0]
def gera():
    o='; gerado por arte.py\n align 256\nZEROS ds 16,0\n'
    for k,v in MENINO.items():
        o+=tab(k,v)+Z
    # sem pernas: quando um carro passa na frente
    for k in('KP','KA','KB'): o+=tab(k+'x',MENINO[k][:6]+['........']*6)+(Z if k=='KB' else ' ds 4,0\n')
    # quem passa: 16 linhas. carros embaixo, gente na beirada (4 acima)
    def p(n,v,c,sobe=0):
        v=['........']*(4-sobe)+v+['........']*sobe; c=[0]*(4-sobe)+c+[0]*sobe
        if n=='GaA': assert not any(c[:8]); c=GATOC+c[8:]
        return (tab('G'+n,v) if v else ''),cor('C'+n,c)
    def baixa(v,c):
        # tira linhas vazias de baixo para encostar na rua
        while v[-1]=='........': v=['........']+v[:-1]; c=[0]+c[:-1]
        return v,c
    gs='';cs=''
    for n,v,c,s in(('Pai',)+baixa(PAI,PAIC)+(0,),('Oni',)+baixa(ONI,ONIC)+(0,),('InA',INA,INC,4),('GaA',GTA,GTC,2)):
        g,k=p(n,v,c,s); gs+=g; cs+=k
    gs+=p('InB',INB,INC,4)[0]+p('GaB',GTB,GTC,2)[0]
    cs+=p('Car',*(baixa(PAI,CARC)+(0,)))[1]
    return o+' align 256\n'+gs+cs+cor('KCor',KCOR)+cor('CMen',[0]*4+[0x12,0x12,0x3C,0x3E,0x3C,0x5A,0x58,0x5A,0x58,0x84,0x82,0x0E])+tab('GMen',['........']*4+['..xxxx..','.xxxxxx.','.x.xx...','.xxxxx..','..xxx...','.xxxxxx.','xxxx.xxx','xxxxxxxx','.xxxxxx.','xxxxxxx.','xx...xxx','.xx...xx'])+'GNada=GMen+12\n ds 12,0\n'+tab('GCat',GATO)+' ds 16,0\n'
FONTE={'0':'xxx x.x x.x x.x xxx','1':'.x. xx. .x. .x. xxx','2':'xxx ..x xxx x.. xxx','3':'xxx ..x .xx ..x xxx','4':'x.x x.x xxx ..x ..x','5':'xxx x.. xxx ..x xxx','6':'xxx x.. xxx x.x xxx','7':'xxx ..x ..x .x. .x.','8':'xxx x.x xxx x.x xxx','9':'xxx x.x xxx ..x xxx',
' ':'... ... ... ... ...','A':'.x. x.x xxx x.x x.x','B':'xx. x.x xx. x.x xx.','C':'xxx x.. x.. x.. xxx','D':'xx. x.x x.x x.x xx.','E':'xxx x.. xx. x.. xxx','F':'xxx x.. xx. x.. x..','G':'xxx x.. x.x x.x xxx','H':'x.x x.x xxx x.x x.x','I':'xxx .x. .x. .x. xxx','J':'..x ..x ..x x.x xxx','L':'x.. x.. x.. x.. xxx','M':'x.x xxx xxx x.x x.x','N':'xxx x.x x.x x.x x.x','O':'xxx x.x x.x x.x xxx','P':'xxx x.x xxx x.. x..','Q':'xxx x.x x.x xxx ..x','R':'xxx x.x xx. x.x x.x','S':'xxx x.. xxx ..x xxx','T':'xxx .x. .x. .x. .x.','U':'x.x x.x x.x x.x xxx','V':'x.x x.x x.x x.x .x.','X':'x.x x.x .x. x.x x.x','Z':'xxx ..x .x. x.. xxx','Y':'x.x x.x xxx .x. .x.',
'!':'.x. .x. .x. ... .x.','$':'.xx xx. .xx xx. .x.',':':'... .x. ... .x. ...','*':'x.x xxx xxx .x. ...','-':'... ... xxx ... ...','?':'xxx ..x .x. ... .x.','c':'.xx xxx xxx xxx .xx','á':'..x .x. x.x xxx x.x','d':'..x ..x xxx x.x xxx','k':'xxx x.x x.x xxx x.x','#':'xxx xxx xxx xxx xxx','.':'... ... ... ... .x.',',':'... ... ... .x. x..'}
CH={c:i for i,c in enumerate(FONTE)}
def fonte():
    o=''
    for r in range(5):
        v=[bits(FONTE[c].split()[4-r])<<1 for c in FONTE]
        for n,m in(('FE',16),('FD',1)):
            o+='%s%d\n'%(n,r)
            for k in range(0,len(v),16): o+=' .byte %s\n'%','.join('$%02X'%(x*m) for x in v[k:k+16])
    return o
def texto(s):
    s=s.center(12); assert len(s)==12,s
    return ' .byte '+','.join(str(CH[c]) for c in s)
if __name__=='__main__':
    open('arte.inc','w').write(gera()); open('fonte.inc','w').write(fonte())
