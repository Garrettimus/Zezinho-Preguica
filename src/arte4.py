from PIL import Image,ImageDraw
from pal import PAL
W,H=48,40
def novo(): 
    i=Image.new('1',(W,H),0); return i,ImageDraw.Draw(i)
def kid(d,x,y,s=1,face=1):
    # Zezinho grande (24x~38): bone, rosto, camisa
    pass
def grad(cs,n=H):
    m=len(cs); o=[]
    for i in range(n):
        f=i*m/n; k=int(f); fr=f-k; nx=min(m-1,k+1)
        o.append(cs[nx] if fr>0.55 and i%2 else cs[k])
    return o
def ascii_(rows,x,y,d):
    for j,r in enumerate(rows):
        for i,c in enumerate(r):
            if c=='x': d.point((x+i,y+j),1)
KIDC=['......xxxxxxxx......','....xxxxxxxxxxxx....','...xxxxxxxxxxxxxx...','...xxxxxxxxxxxxxx...','..xxxxxxxxxxxxxxxx..','.xxxxxxxxxxxxxxxxxx.','xxxxxxxxxxxxxxxxxxxx',
'....................','...xxxxxxxxxxxxxx...','..xxxxxxxxxxxxxxxx..','..xxx...xxxx...xxx..','.xxxx.x.xxxx.x.xxxx.','.xxxx...xxxx...xxxx.','.xxxxxxxx..xxxxxxxx.','..xxxxxxxxxxxxxxxx..','..xxxx.xxxxxx.xxxx..','...xxxx......xxxx...','....xxxxxxxxxxxx....','......xxxxxxxx......']
def cena_chinelo():
    i,d=novo()
    # chinelo voando
    d.rounded_rectangle((5,1,24,15),7,fill=1); d.rounded_rectangle((16,0,38,16),8,fill=1); d.rectangle((14,2,22,14),fill=1)
    for k in(0,1):
        d.line((13,3+k,28,7+k),fill=0); d.line((13,12+k,28,8+k),fill=0)
    d.line((28,7,32,7),fill=0); d.line((28,8,32,8),fill=0)
    for y in(4,8,12): d.line((0,y,3,y),fill=1)
    # menino correndo (perfil) embaixo a direita
    K=['....xxxxxxx.....','...xxxxxxxxxxxx.','...xxxxxxxxxxxxx','...xxxxxxxx.....','...xxxxxx.x.....','..xxxxxxxxxx....','...xxxxxxxx.....','...xxxxx.x......','.....xxxx.......','...xxxxxxxx.....','x.xxxxxxxxxx.xx.','xxxxxxxxxx.xxxx.','.xx.xxxxxx......','....xxxxxx......','....xxxxxxx.....','...xxxxxxxxx....','..xxxx...xxxx...','.xxx.......xxx..','xxx.........xx..','xx..........xxx.']
    ascii_(K,30,19,d)
    for x in(4,14,22): d.line((x,38,x+4,38),fill=1)
    d.line((22,28,27,28),fill=1);d.line((19,32,26,32),fill=1);d.line((23,36,28,36),fill=1)
    c=[0x4E,0x4C,0x4C,0x4A,0x4A,0x48,0x48,0x46,0x46,0x44,0x44,0x42,0x42,0x42]+[0x0E]*4+[0x0E]+[0x44]*4+[0x3C]*4+[0x3E]+[0x1E]*2+[0x1C]*3+[0x1A]+[0x9A]*2+[0x3C]*3+[0x0E]*2
    return i,c,grad([0x50,0x52,0x62,0x54,0x36,0x28,0x18,0x22])
def cena_aula():
    """Zezinho bocejando na carteira; lousa menor em cima, para o rosto caber grande"""
    i,d=novo()
    d.rectangle((0,0,39,10),fill=1); d.rectangle((2,1,37,9),fill=0)
    G={'2':['xxx','..x','xxx','x..','xxx'],'+':['...','.x.','xxx','.x.','...'],'=':['...','xxx','...','xxx','...'],'5':['xxx','x..','xxx','..x','xxx'],'?':['xxx','..x','.xx','...','.x.']}
    for n,ch in enumerate('2+2=5?'): ascii_(G[ch],4+n*5+(n>0),3,d)
    ascii_(['xxxx','..x.','.x..','xxxx'],44,2,d); ascii_(['xxx','.x.','xxx'],41,6,d)
    # bone, rosto e bracos cruzados na carteira
    ascii_(['','......xxxxxxxxxxxx......','...xxxxxxxxxxxxxxxxxx...','.xxxxxxxxxxxxxxxxxxxxxx.','xxxxxxxxxxxxxxxxxxxxxxxx'],12,11,d)
    d.rectangle((11,16,36,16),fill=1)
    ascii_(['xxxxxxxxxxxxxxxxxxxxxxxx','xx......xxxxxxxx......xx','xxx....xxxxxxxxxx....xxx','xxxxxxxxxxxxxxxxxxxxxxxx','xxxxxxxxx.xxxx.xxxxxxxxx','xxxxxxxx.xxxxxx.xxxxxxxx','.x.xxxxx.xxxxxx.xxxxx.x.','.xxx.xxxx......xxxx.xxx.','.xxxxxxxxxxxxxxxxxxxxxx.','..xxxxxxxx....xxxxxxxx..','..xxxxxxx......xxxxxxx..','...xxxxxx......xxxxxx...','...xxxxxxx....xxxxxxx...','.....xxxxxxxxxxxxxx.....'],12,17,d)
    d.rounded_rectangle((5,31,42,36),3,fill=1); d.line((15,33,32,33),fill=0)
    d.rectangle((0,35,47,37),fill=1)
    for x in(3,41): d.rectangle((x,38,x+3,39),fill=1)
    c=[0x26]+[0x0E]*9+[0x26]+[0x46,0x46,0x44,0x44,0x42,0x40]+[0x3E]*9+[0x3C]*5+[0x1E,0x1E,0x1C,0x1A]+[0x2C,0x2A,0x28,0x26,0x26]
    assert len(c)==40,len(c)
    return i,c,[0x08]+[0xD0]*9+[0x08]*2+grad([0x94,0x92,0x90,0x90],22)+[0x20]*6
def cena_tv():
    i,d=novo()
    # antena
    d.line((18,0,23,6),fill=1); d.line((30,0,25,6),fill=1)
    d.rounded_rectangle((4,6,43,29),3,fill=1); d.rounded_rectangle((7,8,33,27),3,fill=0)
    for y in(10,14): d.ellipse((36,y,40,y+2),fill=0)
    for y in(20,22,24): d.line((36,y,41,y),fill=0)
    # joguinho na tela
    ascii_(['..xx..','.xxxx.','xx..xx','xxxxxx','.x..x.'],11,10,d); ascii_(['..xx..','.xxxx.','xx..xx','xxxxxx','.x..x.'],22,10,d)
    d.line((20,17,20,20),fill=1); ascii_(['...x...','.xxxxx.','xxxxxxx'],17,23,d)
    # console com frisos
    d.polygon([(8,33),(40,33),(43,39),(5,39)],fill=1)
    d.line((10,35,38,35),fill=0); 
    d.rectangle((19,32,28,34),fill=1); d.line((8,37,41,37),fill=0)
    for x in(12,16,31,35): d.point((x,34),0)
    d.rectangle((13,30,34,30),fill=1)
    c=[0x0A]*6+[0x28,0x26,0x26,0x28]+[0x28]*2+[0x26]*8+[0x24]*6+[0x22]*4+[0x20,0x06,0x44,0x0A,0x08,0x24,0x26,0x24,0x26,0x22]
    return i,c,grad([0x72,0x70,0x80,0x82,0x84,0x62,0x54,0x46],30)+grad([0x02,0x04],10)
def cena_cama():
    """Zezinho dormindo de frente: touca, rosto, lencol e cobertor empilhados (uma cor por linha)"""
    i,d=novo()
    # lua, estrelas e o ronco (linhas 0-4)
    ascii_(['..xxx','.xxx.','.xx..','.xxx.','..xxx'],2,0,d)
    for p in((11,1),(16,3),(22,0)): d.point(p,1)
    ascii_(['xxxxx','...x.','..x..','.x...','xxxxx'],42,0,d); ascii_(['xxx','.x.','xxx'],36,2,d)
    # touca, com a ponta caida para a direita e pompom
    ascii_(['','....xxxxxxxxxxxxxxxxx.......','...xxxxxxxxxxxxxxxxxxxxx....','..xxxxxxxxxxxxxxxxxxxxxxxx..','.xxxxxxxxxxxxxxxxxxxx.xxxxx.','xxxxxxxxxxxxxxxxxxxxxx.xxxx.'],13,5,d)
    d.rounded_rectangle((11,11,36,13),1,fill=1); d.rounded_rectangle((38,11,42,13),1,fill=1)
    # rosto: olhos fechados, narigao e boca de ronco
    ascii_(['.xxxxxxxxxxxxxxxxxxxxxx.','xxxxxxxxxxxxxxxxxxxxxxxx','xxxxxxxxxxxxxxxxxxxxxxxx','xx.xxxx.xxxxxxxx.xxxx.xx','xxx....xxxxxxxxxx....xxx','xxxxxxxxx.xxxx.xxxxxxxxx','xxxxxxxx.xxxxxx.xxxxxxxx','.x.xxxxx.xxxxxx.xxxxx.x.','.xxx.xxxx......xxxx.xxx.','..xxxxxxxxxxxxxxxxxxxx..','..xxxxxxxx....xxxxxxxx..','...xxxxxxx....xxxxxxx...','....xxxxxxx..xxxxxxx....','......xxxxxxxxxxxx......'],12,14,d)
    # lencol dobrado, cobertor de retalhos e pe da cama
    d.rounded_rectangle((3,28,44,33),2,fill=1); d.rectangle((2,31,45,37),fill=1)
    for x in range(7,45,8): d.line((x,31,x,33),fill=0); d.line((x+4 if x<43 else x,35,x+4 if x<43 else x,37),fill=0)
    d.line((2,34,45,34),fill=0); d.rectangle((0,38,47,39),fill=1)
    c=[0x1E]*5+[0x46,0x46,0x44,0x44,0x42,0x42]+[0x0E,0x0E,0x0C]+[0x3E]*10+[0x3C]*4+[0x0E,0x0E,0x0A]+[0x9C,0x9A,0x98,0x98,0x98,0x96,0x94]+[0x28,0x26]
    assert len(c)==40,len(c)
    return i,c,grad([0x80,0x80,0x70,0x72,0x62,0x64],34)+grad([0x20,0x22],6)
def cena_mato():
    i,d=novo()
    import random; random.seed(5)
    for x,y,r in((8,20,9),(20,13,12),(34,14,12),(42,22,8),(14,28,11),(30,28,13)): d.ellipse((x-r,y-r*3//4,x+r,y+r*3//4),fill=1)
    d.rectangle((0,28,47,34),fill=1); d.rectangle((20,34,27,39),fill=1)
    for _ in range(46):
        x,y=random.randrange(48),random.randrange(3,33); d.point((x,y),0); d.point((x+1,y),0)
    d.rounded_rectangle((13,15,34,23),3,fill=0)
    for x in(16,26):
        d.ellipse((x,16,x+6,22),fill=1); d.rectangle((x+3,18,x+4,20),fill=0)
    c=grad([0xCA,0xC8,0xC6],15)+[0x0E]*9+grad([0xC6,0xC4,0xC2],10)+[0x24]*6
    return i,c,grad([0x9C,0x9E,0xAE,0x2E],15)+[0xC0]*9+grad([0xB2,0xC0],10)+[0xC6]*6
def cena_vovo():
    i,d=novo()
    d.ellipse((9,4,38,31),fill=1)                      # o meio do rosto (colunas 2 e 3) vem de ROSTOS
    d.rounded_rectangle((4,30,43,44),6,fill=1)
    for y in range(32,40,3):
        for x in range(8+(y%2)*3,42,6): d.rectangle((x,y,x+1,y),fill=0)
    c=[0x0A,0x0C,0x0E,0x0C,0x0E,0x0C,0x0E,0x0C,0x0E,0x0C,0x0E]+[0x3E]*13+[0x3C]*6+[0x5C,0x5A]*5
    return i,c,grad([0x2A,0x28,0x24,0x22,0x20],30)+grad([0xC4,0xC2],10)
def cena_juiz():
    i,d=novo()
    d.rectangle((10,5,37,8),fill=1); d.rounded_rectangle((14,0,33,7),2,fill=1); d.line((14,4,33,4),fill=0)
    d.rounded_rectangle((13,9,34,26),4,fill=1)
    d.line((16,12,20,13),fill=0); d.line((27,13,31,12),fill=0)
    d.rectangle((17,15,19,16),fill=0); d.rectangle((28,15,30,16),fill=0)
    d.rectangle((23,15,24,19),fill=0); 
    d.rectangle((15,21,32,22),fill=0); d.rectangle((19,24,28,24),fill=0)
    d.rounded_rectangle((3,28,44,44),6,fill=1)
    d.polygon([(18,28),(29,28),(24,38)],fill=0); d.polygon([(22,29),(25,29),(26,37),(24,39),(21,37)],fill=1)
    d.rectangle((33,32,38,36),fill=0); d.rectangle((35,33,36,35),fill=1)
    c=[0x24]*4+[0x02]+[0x24,0x26,0x26,0x24]+[0x3C]*3+[0x3E]*14+[0x3C]*2+[0x08,0x0A,0x08,0x08,0x06,0x08,0x06,0x06,0x06,0x04,0x06,0x04]
    return i,c,grad([0x90,0x92,0x94,0x96,0x98],28)+grad([0x92,0x90],12)
def cena_batida():
    i,d=novo()
    for x,y in((5,9),(13,3),(23,1),(33,3),(41,9)):       # estrelas
        d.line((x-3,y,x+3,y),fill=1); d.line((x,y-3 if y>2 else 0,x,y+3),fill=1); d.rectangle((x-1,y-1,x+1,y+1),fill=1)
    ascii_(KIDC,14,13,d)
    d.rectangle((16,21,33,28),fill=1)
    for x in(18,27):                                    # olhos em X
        for k in range(5): d.point((x+k,23+k),0); d.point((x+4-k,23+k),0)
    d.line((21,31,23,29),fill=0); d.line((23,29,25,31),fill=0); d.line((25,31,27,29),fill=0)
    d.rectangle((21,32,26,33),fill=1); d.rounded_rectangle((8,34,39,44),4,fill=1)
    d.rectangle((14,36,17,37),fill=0); d.rectangle((30,36,33,37),fill=0)
    c=[0x1E]*13+[0x44]*3+[0x46]*2+[0x42]*2+[0x0E]*2+[0x3E]*10+[0x3C]*2+[0x1E,0x1E,0x1C,0x1C,0x1A,0x1A]
    return i,c,grad([0x80,0x70,0x72,0x62],20)+grad([0x02,0x04],20)
def cena_bispo():
    """mitra de neon (peca de xadrez) sobre um labirinto em perspectiva"""
    i,d=novo()
    d.ellipse((22,0,25,3),fill=1)
    d.ellipse((13,3,34,30),outline=1); d.ellipse((14,4,33,29),outline=1)
    d.line((27,4,20,13),fill=1); d.line((28,5,21,14),fill=1)      # corte da mitra
    d.polygon([(16,17),(22,19),(17,21)],fill=1); d.polygon([(31,17),(25,19),(30,21)],fill=1)
    d.line((19,25,28,25),fill=1); d.line((20,24,20,26),fill=1); d.line((24,24,24,26),fill=1); d.line((27,24,27,26),fill=1)
    d.rectangle((12,30,35,31),fill=1); d.rectangle((9,33,38,34),fill=1)
    for x0,x1 in((23,23),(17,10),(30,37),(11,0),(36,47)): d.line((x0,35,x1,39),fill=1)
    d.line((0,39,47,39),fill=1); d.line((6,37,41,37),fill=1)
    c=[0x5E,0x5E,0x5E,0x5C]+[0x9E,0x9E,0xAE,0xAC,0xAE,0xAC,0xBE,0xBC,0xBE,0xCE,0xCC,0xCE]+[0x1E]+[0x4E,0x48,0x46,0x48,0x4E]+[0xCE]*2+[0x1E]*3+[0xCC]*3+[0xDE,0xDC,0xDC,0xDA,0xD8,0xC8,0xCA,0xCC,0xCE,0xCE]
    return i,c,grad([0x00,0x50,0x00,0x60],30)+grad([0xC0,0x00],10)
def cena_cao():
    i,d=novo()
    d.polygon([(6,2),(13,9),(8,17),(4,12)],fill=1); d.polygon([(33,2),(26,9),(31,17),(35,12)],fill=1)   # orelhas
    d.rounded_rectangle((8,6,31,22),5,fill=1)
    d.rounded_rectangle((11,14,28,32),4,fill=1)
    d.polygon([(11,10),(17,12),(12,15)],fill=0); d.polygon([(28,10),(22,12),(27,15)],fill=0)
    d.point((14,12),1); d.point((25,12),1)
    d.rectangle((17,16,22,18),fill=0)
    d.rectangle((13,22,26,29),fill=0)
    for x in(13,17,21,25): d.polygon([(x,22),(x+2,22),(x+1,25)],fill=1); 
    for x in(15,19,23): d.polygon([(x,29),(x+2,29),(x+1,26)],fill=1)
    d.rounded_rectangle((7,33,32,44),4,fill=1); d.rectangle((9,33,30,34),fill=0)
    for y in(12,18,24): d.line((38,y,46,y-3 if y==12 else y+(y-18)//2),fill=1)
    c=[0x24]*8+[0x26]*8+[0x28]*6+[0x0E]*8+[0x28]*3+[0x46]*2+[0x26]*5
    return i,c,grad([0x9C,0x9E,0xAE,0x2E],33)+[0x04]*7
CENAS5=[cena_vovo(),cena_juiz(),cena_batida(),cena_bispo()]
CENAS7=[cena_cao()]
CENAS=[cena_chinelo(),cena_aula(),cena_tv(),cena_cama(),cena_mato()]
def byt(b): return ''.join(' .byte '+','.join('$%02X'%x for x in b[i:i+16])+'\n' for i in range(0,len(b),16))
def rosto():
    """Zezinho de tres quartos, a partir do desenho do Marcus: olho semicerrado, narigao e sorriso de quem apronta"""
    R=[
'..........xxxxxxxxxxxxx.........................',
'.......xxxxxxxxxxxxxxxxxxx......................',
'.....xxxxxxxxxxxx.....xxxxx.....................',
'....xxxxxxxxxxxxxxxx.xxxxxxx....................',
'....xxxxxxxxxxxxxxx.xxxxxxxx.xxxxxxxxxxxx.......',
'...xxxxxxxxxxxxxxx.xxxxxxxxx.xxxxxxxxxxxxxxx....',
'...xxxxxxxxxxxxxx.....xxxxxx.xxxxxxxxxxxxxxxxx..',
'...xxxxxxxxxxxxxxxxxxxxxxxxx....................',
'................................................',
'.xxxxxxxxxxxxxxxxxxxxxxxxxxxxx..................',
'................................................',
'....xxxxxxxxxx....xxxx....xx....................',
'.xxxx.xxxxxxx.xxxx.xx.xxxx.x....................',
'.x..x.xxxxxxx......xx......x....................',
'.x.xx.xxxxxxx.xx...xx.xx...x....................',
'.xx.x.xxxxxxxx....xxxx....xx....................',
'..xxx.xxxxxxxxxxxxxxxx..........................',
'....xxxxx.xx.xxxxxxxxxxxxxxxxxxxxx..............',
'.....xxxxxx.xxxxxx.xxxxxxxxxxxxxxxxxxx..........',
'......xxxxxxxxxxx.xxxxxxxxxxxxxxxxxxxxx.........',
'......xxxxxxxxxxx.xxxxxxxxxxxxxxxxxxxxx.........',
'.......xxxxxxxxxxx.xxxxxxxxxxxxxxxxxxx..........',
'.......xxxxxxxxxxxx..xxxxxxxxxxxxxxx............',
'........xxxxxxxxxxxxx...........................',
'........xx.xxxxxxxxxxxxxxxx.....................',
'.........xx............xxxx.....................',
'.........xxxx.xx.xx.xx.xxx......................',
'..........xxxx........xxxx......................',
'...........xxxxxxxxxxxxxx.......................',
'.............xxxxxxxxxx.........................',
'................................................',
'......xxxxxxxx.......xxxxxxxx...................',
'...xxxxxxxxxxxxx...xxxxxxxxxxxxx................',
'.xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx..............',
'.xxxxx.xxxxxxxxxxxxxxxxxxxx.xxxxxx..............']
    R=[r.ljust(48,'.')[:48] for r in R]; assert len(R)==35,len(R)
    i=Image.new('1',(48,35),0); d=ImageDraw.Draw(i); ascii_(R,0,0,d)
    c=[0x4A,0x48,0x48,0x46,0x46,0x46,0x44,0x44,0x44,0x42]+[0x3E]*13+[0x3C]*7+[0x1E,0x1E,0x1C,0x1C,0x1A]
    return i,c,None
LET={'Z':['xxxx','...x','..x.','.x..','x...','x...','xxxx'],'E':['xxxx','x...','x...','xxx.','x...','x...','xxxx'],'I':['.xx.','.xx.','.xx.','.xx.','.xx.','.xx.','.xx.'],'N':['x..x','xx.x','xx.x','x.xx','x.xx','x..x','x..x'],'H':['x..x','x..x','x..x','xxxx','x..x','x..x','x..x'],'O':['.xx.','x..x','x..x','x..x','x..x','x..x','.xx.'],
 'P':['xxx.','x..x','x..x','xxx.','x...','x...','x...'],'R':['xxx.','x..x','x..x','xxx.','x.x.','x..x','x..x'],'G':['.xxx','x...','x...','x.xx','x..x','x..x','.xxx'],'U':['x..x','x..x','x..x','x..x','x..x','x..x','.xx.'],'C':['.xxx','x...','x...','x...','x...','x...','.xxx'],'A':['.xx.','x..x','x..x','xxxx','x..x','x..x','x..x'],'Ç':['.xxx','x...','x...','x...','x...','.xxx','..x.']}
def logo(w):
    rows=['.'.join(LET[c][r] for c in w).center(40,'.') for r in range(7)]
    t=[]
    for r in rows:
        assert len(r)==40,(w,len(r))
        f=lambda s:int(s.replace('x','1').replace('.','0'),2)
        t.append((f(r[0:4][::-1])<<4,f(r[4:12]),f(r[12:20][::-1]),f(r[20:24][::-1])<<4,f(r[24:32]),f(r[32:40][::-1])))
    return t
PEQ={'Letr4':'0,0,0,0,0,0',
'Letr5':'0,$70,$70,$72,$70,$70','Letr6':'0,$62,$60,$62,$70,$70'}
def gera():
    # pagina a pagina, para nenhuma tabela critica cruzar pagina
    peq=[(n,' .byte '+v+'\n',v.count(',')+1) for n,v in PEQ.items()]
    for nome,w in(('L1','ZEZINHO'),('L2','PREGUIÇA')):
        t=logo(w)[::-1]
        for j in range(6): peq.append(('%s_%d'%(nome,j),byt([r[j] for r in t]),7))
    o=''; livre=[0]
    def poe(nome,b): 
        nonlocal o
        n=len(b)
        if livre[0]<n: enche()
        o+='%s\n'%nome+byt(b); livre[0]-=n
    def enche():
        nonlocal o
        while livre[0]>0:
            c=[p for p in peq if p[2]<=livre[0]]
            if not c: o+=' ds %d,0\n'%livre[0]; livre[0]=0; break
            p=max(c,key=lambda q:q[2]); peq.remove(p); o+=p[0]+'\n'+p[1]; livre[0]-=p[2]
        livre[0]=256
    cols=[];resto=[]
    for k,(im,c,bk) in enumerate(CENAS+[rosto()]):
        n=im.height; px=im.load(); c=(c+[c[-1]]*n)[:n]
        cs=[('C%d_%d'%(k,col),[sum((1<<(7-x)) if px[col*8+x,y] else 0 for x in range(8)) for y in range(n)][::-1]) for col in range(6)]
        cols.append(cs); resto.append(('C%d_c'%k,c[::-1]))
        if bk: resto.append(('C%d_b'%k,(bk+[bk[-1]]*n)[:n][::-1]))
    livre[0]=256
    for cs in cols[:5]:
        for x in cs: poe(*x)
    for x in cols[5]: poe(*x)
    for x in resto: poe(*x)
    for p in peq: o+=p[0]+'\n'+p[1]
    return o
def tela():
    O=Image.new('RGB',(9*48*5,40*6)); 
    for k,(im,c,bk) in enumerate([rosto()]):
        bk=bk or [0x62]*40; c=(c+[c[-1]]*40)[:40]
        q=Image.new('RGB',(48,im.height)); px=im.load()
        for y in range(im.height):
            for x in range(48):
                v=PAL[(c[y] if px[x,y] else bk[y])>>1]; q.putpixel((x,y),(v>>16,(v>>8)&255,v&255))
        O.paste(q.resize((48*4,im.height*6),0),(k*48*5,0))
    O.save('/tmp/c.png')
X8='xxxxxxxx'
# metade esquerda do meio do rosto (a direita e o espelho). linhas 0-10 cabelo, 11-29 rosto
ROSTOS={
'V':['.....xxx','...xxxxx','..xxxxxx','..xxxxxx','...xxxxx',X8,X8,X8,X8,X8,X8, X8,X8,X8,'x.....xx','.xxxxx..','.xx..x.x','.xxxxx.x','x.....xx',X8,'xxxxxxx.','xxxxxx..',X8,'x.xxxxxx','xx......','xxxx....',X8,X8,X8,X8],
'M':['........','........','........','........','..xxxxxx','xxxxxxx.','xxxxxxx.',X8,X8,X8,X8, X8,'..xxxxxx','xx..xxxx','xxxx..xx',X8,'xxx..xxx','xxx..xxx','xxx..xxx',X8,'xxxxxxx.','xxxxxx..',X8,'xxxx....','xxx.....','xxx.....','xxxx....',X8,X8,X8],
'F':['..xx..xx','.xxxxxxx','xxxxxxxx','.xxxxxxx',X8,X8,X8,X8,X8,X8,X8, X8,'xx...xxx','x.xxx.xx',X8,'.xxxxxxx','x.....xx','xx...xxx','xxx.xxxx',X8,'xxxxxxx.','xxxxxx..',X8,'xxxxxx..','xxxxx.xx','xxxxx.xx','xxxxxx..',X8,X8,X8]}
def meio(n,saia=[]):
    r=[int(x.replace('x','1').replace('.','0'),2) for x in ROSTOS[n]]; assert len(r)==30,(n,len(r))
    return byt((r+saia)[::-1])
def outras():
    # mae: castanha, vestido azul; vizinha: ruiva, vestido verde
    _,c,_=CENAS5[0]; o=''
    for nome,cab,ves in(('CMae',[0x20,0x22],[0x9A,0x98]),('CViz',[0x42,0x44],[0xCA,0xC8])):
        n=[cab[(k+1)%2] if k<11 else c[k] for k in range(30)]+[ves[k%2] for k in range(10)]
        o+=nome+'\n'+byt(n[::-1])
    return o+'RostoM=.-10\n'+meio('M')
def gera5(L,n0,furos=()):
    o=' align 256\n'; r=''
    for k,(im,c,bk) in enumerate(L):
        n=40; px=im.load(); c=(c+[c[-1]]*n)[:n]; bk=(bk+[bk[-1]]*n)[:n]
        for col in range(6):
            if k+n0==7 and col==2: o+='RostoV\n'+meio('V',[0xE7 if (9-y) in(1,4,7) else 0xFF for y in range(10)]); continue
            if k+n0==7 and col==3: o+='EspelhaB\n ldx #8\n.r lsr tmp\n rol\n dex\n bne .r\n rts\n .byte 0\nRostoF=.-10\n'+meio('F'); continue
            o+='C%d_%d\n'%(k+n0,col)+byt([sum((1<<(7-x)) if px[col*8+x,y] else 0 for x in range(8)) for y in range(n)][::-1])
        o+=furos[k] if k<len(furos) else ' ds 16,0\n'
        r+='C%d_c\n'%(k+n0)+byt(c[::-1])+'C%d_b\n'%(k+n0)+byt(bk[::-1])
    return o+r
import arte5; arte5.gera(); FUROS=arte5.FUROS
if __name__=='__main__': open('arte45.inc','w').write(gera5(CENAS5,7,FUROS)); open('arte5c.inc','w').write(outras()); open('arte47.inc','w').write(gera5(CENAS7,11))
if __name__=='__main__':
    open('arte4.inc','w').write(gera()); tela()
