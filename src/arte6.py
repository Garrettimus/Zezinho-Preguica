from arte import bits
def spr(rows):
    r=rows.split(); assert all(len(x)==8 for x in r),(r); assert len(r)<=15,len(r)
    top=(15-len(r)) if len(r)<15 else 0
    top=min(top,(15-len(r)+1)//2)
    r=['........']*top+r; r+=['........']*(16-len(r))
    return [bits(x) for x in r], top, len(rows.split())
def flat(cs,top,n):
    cs=list(cs)
    c=[cs[0]]*top+[cs[min(len(cs)-1,i*len(cs)//n)] for i in range(n)]
    return c+[c[-1]]*(16-len(c))
Z='........'
E={} # id:(frameA,frameB,cores)
E[1]=('..x..x.. ...xx... ..xxxx.. .x.xx.x. xxxxxxxx x.xxxx.x x.x..x.x ...xx...','x.x..x.x x..xx..x x.xxxx.x xx.xx.xx .xxxxxx. ..xxxx.. ..x..x.. .x....x.',[0x5E,0x5C,0x5C,0x6E,0x5A,0x58,0x56,0x54])
E[2]=('...xx... ..xxxx.. .xxxxxx. xx.xx.xx xxxxxxxx ..x..x.. .x.xx.x. x.x..x.x','...xx... ..xxxx.. .xxxxxx. xx.xx.xx xxxxxxxx .x.xx.x. x......x .x....x.',[0xDE,0xCC,0xCA,0xCE,0xC8,0xC6,0xC6,0xC4])
E[3]=('..xxxx.. .xx.xxx. .xx.xxx. xxxxxxxx xxxxxxxx xxxxxxxx .xx..xx. .xx..xx.',None,[0x9E,0x9C,0x9C,0x46,0x44,0x42,0x0C,0x06])
E[4]=('xxxxx... xxxxx.xx xxxxx.xx xxxxxxxx xxxxxxxx xxxxxxxx xxxxxxxx .xx..xx. .xx..xx.',None,[0x0E,0x0C,0x0C,0x1C,0x1A,0x18,0x16,0x0A,0x06])
E[5]=('...xx... ..xxx... ..xxxx.. .xxxx.xx xxxxxxx. x.xx.x.x .x...xx.',None,[0x2A,0x3C,0x9A,0x98,0x46,0x0C,0x08])
E[6]=('..xxxx.. .xxxxxx. .x.xxxx. .x.xxxx. .xxxxxx. ..xxxx.. ...xx... ...x.... ....x... ...x....','..xxxx.. .xxxxxx. .x.xxxx. .x.xxxx. .xxxxxx. ..xxxx.. ...xx... ....x... ...x.... ....x...',[0x4C,0x48,0x46,0x46,0x44,0x42,0x40,0x0E,0x0E,0x0E])
E[7]=('..xxxx.. .xxxxxx. .x.xxxx. .x.xxxx. .xxxxxx. ..xxxx.. ...xx... ...x.... ....x... ...x....','..xxxx.. .xxxxxx. .x.xxxx. .x.xxxx. .xxxxxx. ..xxxx.. ...xx... ....x... ...x.... ....x...',[0x1E,0x1E,0x1C,0x1C,0x1A,0x18,0x16,0x0E,0x0E,0x0E])
E[8]=('x....... xx....x. xxx..xx. .xxxxxxx ..xxxx.. ...x....','.......  ......x. x....xx. xxxxxxxx .xxxxx.. .xx..... xx......'.replace('.......  ','........ '),[0x0C,0x0E,0x0E,0x0E,0x0C,0x0A])
E[9]=('x....... xx..xx.. xxxxxxx. xxxxxxxx .xxxxxx. ...xx... ..xx....',None,[0x00,0x02,0x02,0x00,0x00,0x02,0x04])
E[10]=('...xx... ..xxxx.. .xxxxxx. xxxxxxxx x.x.x.xx .xxxxxx. ..x..x..','...xx... ..xxxx.. .xxxxxx. xxxxxxxx xx.x.x.x .xxxxxx. .x....x.',[0x9E,0x9C,0x0E,0x0A,0x1E,0x08,0x46])
E[11]=('..xxx... .xxxx... ..xx.... ..xxx... ..xx.... .xxxx... .xxxxxx. .xxxx... .xxxx... ..xxx... ..x.x... .xx.xx..','..xxx... .xxxx... ..xx.... ..xxx... ..xx.... .xxxxxx. .xxxx... .xxxx... .xxxx... ..xx.... ..xx.... ..xxx...',[0x20,0x20,0x3C,0x3E,0x3C,0x88,0x8A,0x88,0x86,0x04,0x04,0x0C])
E[12]=('...x.... ...xx... ..xxx... .xxxxxx. xxxxxxxx xx.x.x.x xxxxxxxx .xxxxxx.',None,[0x0C,0x0E,0x0C,0x1C,0x1A,0x18,0x16,0x14])
E[13]=('x..x..x. .x...x.. ..x.x..x .xxxxxx. ..x.xxx. xxxxxx.x .xx.xxx. ..xxxxx. .x.xxx.x x..x..x. ..x...x.','..x...x. x...x..x .x.xx.x. ..xxxx.. x.x..xxx .xxx.xx. ..xx.x.x .xxxx.x. x..x.x.. .x....x. x..x...x',[0x1E,0x2C,0x1E,0x2E,0x46,0x44,0x48,0x2E,0x1E,0x2C,0x1E])
E[14]=('x......x xx....xx xxx..xxx xxxxxxxx .xx..xx. ...xx... ...xx...','........ ........ ..x..x.. .xxxxxx. xxxxxxxx xx.xx.xx x..xx..x',[0x62,0x64,0x66,0x64,0x46,0x62,0x60])
E[15]=('..xxxx.. .xxxxxx. xx.xx.xx xxxxxxxx .xxxxxx. ..xxxx.. ...xx...','..xxxx.. .xxxxxx. x.xx.xxx xxxxxxxx .xxxxxx. ..xxxx.. ...xx...',[0xAE,0x9E,0xAC,0x9C,0xAA,0x98,0x96])
# o jogo espelha quem vai para a direita: todos tem de ser desenhados olhando para a ESQUERDA
vira=lambda t: t and ' '.join(r[::-1] for r in t.split())
for _k in(4,5,8,9,11): E[_k]=(vira(E[_k][0]),vira(E[_k][1]),E[_k][2])
KID='..xxxx.. .xxxxxx. .xxxxxx. .x.xx.x. ..xxxx.. .xxxxxx. x.xxxx.x x.xxxx.x ..xxxx.. ..x..x.. ..x..x.. .xx..xx.'
KC=[0x44,0x46,0x20,0x3C,0x3E,0x1E,0x1C,0x1A,0x88,0x86,0x3C,0x0E]
P={}
P[0]=('........',[0x1E,0x0E,0x2E,0x1E,0x0E,0x9E,0x1E,0x0E,0x2E,0x1E,0x0E,0x9E,0x1E,0x0E,0x2E,0x1E])
P[1]=('...xx... ...xx... ..xxxx.. ..xxxx.. .xxxxxx. xxxxxxxx xxxxxxxx xx.xx.xx',[0x9E,0x9E,0x9C,0x0E,0x0C,0x0A,0x08,0x06])
P[2]=(KID,KC)
P[3]=('x..xx..x xxx..xxx ..xxxx.. .xxxxxx. .xxxxxx. .x.xx.x. ..xxxx.. .xxxxxx. ..xxxx.. ..xxxx.. ..xxxx.. ..x..x.. .xx..xx.',[0x24,0x24]+KC[:5]+KC[5:8]+[0x88,0x86,0x0E])
P[4]=('xxxxxxxx ....x... .xxxxx.. .xx..xx. .xxxxxxx x.xxxxxx xxxxxxx. x..xxx.. ..xxxxxx',[0x0E,0x0C,0x1E,0x9E,0x1C,0x1A,0x18,0x16,0x08])
P[5]=('x......x xxxxxxxx xxxxxxxx .xxxxxx. .xxxxxx. .x.xx.x. ..xxxx.. xxxxxxxx xxxxxxxx ..xxxx.. ..xxxx.. ..x..x.. .xx..xx.',[0x28,0x26,0x24,0x44,0x46,0x3C,0x3E,0x1E,0x1C,0x88,0x86,0x3C,0x0E])
P[6]=('...xxx.. ...xxxx. ....xx.. ...xxx.. ....xx.. ...xxxx. .xxxxxx. x..xxxx. ...xxxx. ...xxx.. ...x.x.. ..xx.xx.',[0x0E,0x0E,0x3C,0x3E,0x3C,0x0E,0x0C,0x0E,0x46,0x0C,0x88,0x04])
P[7]=('....x... ...xx... ...xxx.. ..xxxx.. x.xxxxx. xxxxxxxx xxxxxxxx .xxxxxx.',[0x46,0x0E,0x0E,0x0C,0x2C,0x44,0x42,0x40])
P[8]=('..xxxx.. xx.xx.xx xxxxxxxx xx.xx.xx ..x..x.. ..xxxx.. ..xxxx.. ..xxxx.. xxxxxxxx xxxxxxxx xxxxxxxx .xxxxxx.',[0x1E,0x1C,0x1E,0x1C,0x9C,0x9A,0x1E,0x1C,0x1A,0x18,0x16,0x46])
P[9]=('..xxxx.. ..xxxxxx ..xxxx.. ..xxx.x. ..xxxx.. ..xxx... ..xxxx.. ..xxxx.. ..xxx... ..x.x... .x...x.. .xx..xx.',KC)
P[10]=('..xxxx.. ..xxxxxx ..xxxx.. ..xxx.x. ..xxxx.. ..xxx... .xxxx... ..xxx... ..xxx... ...xx... ...x.... ...xx...',KC)
P[11]=('x.x..x.x .x.xx.x. ..xxxx.. xxx.xxx. .xxxxx.x ..xx.xx. .xxxxxx. x..xx..x ..x..x.. .x....x.',[0x1E,0x2E,0x1E,0x2C,0x46,0x48,0x44,0x2E,0x1E,0x2C])
P[12]=(KID.replace('.xx..xx.','.xx.....'),KC)
P[13]=(KID.replace('.xx..xx.','.....xx.'),KC)
# caindo: ovo, ovo de ouro, ovo podre | carro rival, moeda
OVO='...xx... ..xxxx.. ..xxxx.. .xxxxxx. .xxxxxx. .xxxxxx. ..xxxx..'
F=[(OVO,[0x0E,0x0E,0x0C,0x0E,0x0C,0x0A,0x08]),
 ('...xx... ....x... ..xxxx.. .xxxxxx. .xxxxxx. .xxxxxx. ..xxxx..',[0x1E,0x46,0x02,0x00,0x02,0x00,0x00]),
 ('.xxxxxx. xxxxxxxx xxxxxxxx xxxxxxxx ..xxxx.. ..x..x.. xx.xx.xx xxxxxxxx xx.xx.xx ..xxxx..',[0x46,0x44,0x42,0x48,0x9C,0x9A,0x44,0x46,0x42,0x40]),
 ('..xxxx.. .xxxxxx. xxx..xxx xxx.xxxx xxx..xxx .xxxxxx. ..xxxx..',[0x1E,0x1E,0x1C,0x1C,0x1A,0x18,0x16])]
P[14]=('..xxxx.. .xxxxxx. .xx....x .xxxxxx. ..xxxx.. .xxx..xx .xxxxxxx .xxxxx.. ..xxx... ..x.x... .x...x.. .xx..xx.',[0x9E,0xAE,0x5E,0x9E,0xAC,0xDE,0xCE,0xDC,0xAA,0x9C,0x9A,0x0E])
P[15]=('..xxxx.. .xxxxxx. .xx....x .xxxxxx. ..xxxx.. .xxx..xx .xxxxxxx .xxxxx.. ..xxx... ...xx... ...x.... ...xx...',[0x9E,0xAE,0x5E,0x9E,0xAC,0xDE,0xCE,0xDC,0xAA,0x9C,0x9A,0x0E])
# jogo secreto: bispo (peca de xadrez de neon), sentinela, estouro, disco
HERO=[('..xxxx.. ..xxxxxx ..xxx... ...xx.x. .xxxxx.. x.xxx... ..xxx... ..xxx... ..x.x... .x...x.. .xx..xx.',[0]),('..xxxx.. x.xxxxxx .xxxx..x ..xxxxx. ..xxx... ..xxx... .xxxxxx. xx...x.. x....xx. .......x',[0])]
SEC=[('...xx... ..xxxx.. ..xx.x.. .xx.xxx. .xxxxxx. .x.xx.x. .xxxxxx. ..x..x.. ...xx... ..xxxx.. ..xxxx.. .xxxxxx. xxxxxxxx',[0x1E,0xDE,0xDE,0xDC,0xDC,0x46,0xDA,0x46,0xD8,0xC8,0xC8,0xC6,0xC6]),
 ('...xx... ..x..x.. .x.xx.x. x.x..x.x x.x..x.x .x.xx.x. ..x..x.. ...xx...',[0x2E,0x2C,0x3C,0x3A,0x3A,0x38,0x2A,0x2C]),
 None,('........ ..xxxx.. .x....x. xxxxxxxx x.x..x.x .xxxxxx. ...xx...',[0x9E,0x5E,0x5C,0x6E,0x5E,0x5A,0x58])]
def byt(b): return ''.join(' .byte '+','.join('$%02X'%x for x in b[i:i+16])+'\n' for i in range(0,len(b),16))
def gera():
    o=''
    A=[];B=[];C=[]
    for i in range(16):
        if i==0: A+=[0]*16;B+=[0]*16;C+=[0x0E]*16;continue
        a,b,c=E[i]; ga,t,n=spr(a); gb=spr(b)[0] if b else ga
        if b: 
            x=b.split(); gb=[0]*t+[bits(q) for q in x]; gb=(gb+[0]*16)[:16]
        A+=ga[::-1];B+=gb[::-1];C+=flat(c,t,n)[::-1]
    o+=' align 256\nEnemA\n'+byt(A)+'EnemB\n'+byt(B)+'EnemC\n'+byt(C)
    G=[];C=[]
    for i in range(16):
        a,c=P[i]; ga,t,n=spr(a)
        if i==0: C+=c[::-1]; G+=[0]*16; continue
        G+=ga[::-1]; C+=flat(c,t,n)[::-1]
    # tabela dos tiros cabe no fim da pagina
    o+='JogG\n'+byt(G)+'JogC\n'+byt(C)
    G=[0]*18;C=[0]*18
    L=[]
    for a,c in F:
        r=a.split(); n=len(r); L.append(len(G))
        rows=[bits(x) for x in r]+[0]*(16-n); cc=(c+[c[-1]]*16)[:16]
        G+=rows[::-1]+[0]*18; C+=cc[::-1]+[cc[0]]*18
    G+=[0]*2;C+=[0]*2; SO=[]
    for t in SEC:
        a,c=t or (E[13][0],E[13][2]); ga,tp,n=spr(a); SO.append(len(G)); G+=ga[::-1]; C+=flat(c,tp,n)[::-1]
    HO=[]
    for t in HERO:
        ga,tp,n=spr(t[0]); HO.append(len(G)); G+=ga[::-1]; C+=[0]*16
    assert len(G)<=256,len(G)
    G=(G+[0]*256)[:256];C=(C+[0]*256)[:256]
    o+='CaiG\n'+byt(G)+'CaiC\n'+byt(C)
    # segmentos de fundo (topo->base)
    def grad(*cs):
        # transicao granulada entre cores
        out=[];n=len(cs)
        for i in range(16):
            f=i*(n)/16; k=min(n-1,int(f)); fr=f-k
            nx=min(n-1,k+1)
            out.append(cs[nx] if (fr>0.55 and i%2 and nx!=k) else cs[k])
        return out
    def longo(cs,n):
        # degrade continuo em n faixas de 15 linhas, com granulado na passagem
        tot=n*15; out=[]; m=len(cs)
        for i in range(tot):
            f=i*m/tot; k=int(f); fr=f-k; nx=min(m-1,k+1)
            q=(fr-0.45)/0.55
            c=cs[k]
            if q>0:
                p=i%4
                if (q<0.35 and p==1) or (0.35<=q<0.75 and p%2==1) or (q>=0.75 and p!=2): c=cs[nx]
            out.append(c)
        return [out[i*15:(i+1)*15]+[out[(i+1)*15-1]] for i in range(n)]
    noite=longo([0x80,0x80,0x70,0x72,0x62,0x64,0x54,0x46,0x48,0x38,0x3A,0x2C],6)
    dia=longo([0x82,0x84,0x86,0x88,0x8A,0x9C,0x9E,0xAE,0x2E,0x3E],6)
    gra=[0xC8,0xC6,0xC8,0xC6,0xC6,0xC4,0xC6,0xC4,0xC4,0xC6,0xC4,0xC4,0xC2,0xC4,0xC2,0xC2]
    ver=longo([0x46,0x44,0x44,0x42],1)[0]
    asf=[0x08]+[0x04]*13+[0x06]*2
    balc=[0x9C]+longo([0x2A,0x28,0x26,0x24],1)[0][1:]
    S1=noite+dia+[gra,ver,asf,balc]
    mar=longo([0x8A,0x9C,0x9E,0xAE,0x2E],1)+longo([0x9E,0x9C,0x9A,0x98,0x96,0x94,0x92,0x90,0x80,0x80],7)
    cav=longo([0x20,0xF0,0x22,0x20,0x00],2)
    neon=[0xCE,0xC8,0xC2]+[0]*11+[0xC2,0xC2]; neob=[0]*11+[0x50,0x54,0x5A,0x5E,0x5E]
    S2=mar+[asf]+cav+[neon,neob]+[[0]*16]*3
    o+='BkSeg\n'+byt([x for s in S1 for x in s[:15][::-1]+[s[0]]])
    o+='BkSeh\n'+byt([x for s in S2 for x in s[:15][::-1]+[s[0]]])
    # segmentos de playfield (PF2 espelhado; bit0 = esquerda, bit7 = centro)
    def pf(rows):
        r=rows.split(); r=['........']*(16-len(r))+r
        return [int(''.join('1' if c=='x' else '0' for c in x)[::-1],2) for x in r][::-1]
    Q=['........',
       'x....... x....... x..x.... x..x..x. xx.x..x. xx.x.xx. xxxx.xx. xxxx.xxx xxxxxxxx',  #1 predios
       '......xx .....xxx ....xxxx ..xxxxxx .xxxxxxx xxxxxxxx',                         #2 serra
       ' '.join(['xxxxxxxx']*3),                                                     #3 chao
       '........ '*0+' '.join(['x.......']*16),                                       #4 beira da estrada
       ' '.join(['xxxxxxxx']*2+['x.x.x.x.']+['........']*0),                         #5 balcao
       ' '.join(['xxxxxxxx','xxx.xxxx','xx..xx.x','.x...x..','.....x..']+['........']*11), #6 estalactites
       '..x..... ..x...x. .xx..xx. xxxx.xxx xxxxxxxx',                                  #7 estalagmites
       ' '.join(['........']*14+['x.x.x.x.','xxxxxxxx']),                             #8 ondas
       ' '.join(['........']*12+['xxxxxxxx','.x...x..']+['........']*2),              #9 poleiro
       '..x..... .xxx.... xxxxx..x .xxx..xx xxxxxxxx xxxxxxxx',                        #10 mato
    ]
    o+='PfSeg\n'+byt([x for s in Q for x in pf(s)])
    o+='FALL_OVO=%d\nFALL_PODRE=%d\nFALL_CARRO=%d\nFALL_MOEDA=%d\n'%tuple(L)
    o+='SEC_BISPO=%d\nSEC_SENT=%d\nSEC_BUM=%d\nSEC_DISCO=%d\n'%tuple(SO)+'LCD_HER=%d\nLCD_PUL=%d\n'%tuple(HO)
    # tiros: 18 zeros, 4 acesos, 18 zeros
    o+=' align 256\n' if 0 else ''
    o+='TiroT\n'+byt([0]*18+[2]*4+[0]*18)
    # visor de cristal liquido: 3 figuras depois dos tiros (mesma pagina), sprite de 8 linhas
    TES='.xxxxxx. x.x..x.x xxxxxxxx x..xx..x x..xx..x xxxxxxxx'; ESC='xx...... x..x.... x....... .x.xxx.. ..xxxxx. x.x.x.xx .x.x.x.x'; JAC='x.x.x... xxxxxx.. .....xxx x.x..xxx .xxxxxxx xxxxxxxx x.x..x.x'
    def oito(t):
        r=[bits(x) for x in t.split()]; return ([0]*(8-len(r))+r)[::-1]
    o+='LCD_TES=<TiroT+33\n'+byt(oito(TES)+oito(JAC)+[0]*7+oito(ESC)+[0]*7)+'LCD_JAC=<TiroT+48\nLCD_ESC=<TiroT+63\n'
    # cenarios por jogo
    BK=[[0,1,2,3,4,5,5,5],[12,14,14,14,14,14,14,12],[6,7,8,9,10,11,11,12],[2,3,5,13,13,13,13,13],[6,7,8,9,10,11,11,12],[15]*8,[0,1,2,3,4,5,6,7],[8]*8,[9,10,9,10,9,10,9,10],[12,11,11,11,11,11,11,11],[0]*8]
    PF=[[0,0,0,0,0,0,2,1],[10,0,0,0,0,0,0,0],[0,0,0,0,0,0,2,0],[0,0,2,0,0,0,0,2],[9,0,0,0,0,0,2,0],[5]*8,[0,8,0,0,0,0,0,7],[4]*8,[6,0,0,0,0,0,0,7],[0,4,0,4,0,4,0,4],[6,0,0,0,0,0,0,10]]
    o+='CenBk\n'+''.join(byt([x*16 for x in r]) for r in BK[:10])+' .byte <LcdBk,<LcdBk,<LcdBk,<LcdBk,<LcdBk,<LcdBk,<LcdBk+15,<LcdBk\n'+'CenPf\n'+''.join(byt([x*16 for x in r]) for r in PF)
    o+='LcdBk\n'+byt([0xEC]*15+[0xEC]*13+[0x00,0x00])
    return o
if __name__=='__main__': open('arte6.inc','w').write(gera())
