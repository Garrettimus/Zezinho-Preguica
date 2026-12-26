# arte do bairro: 3 quarteiroes de 31 linhas; predio A (colunas 4-17) e B (22-35); letreiros de 32 px
H=31
E0='.'*16
def bits(s): return int(''.join('1' if c=='x' else '0' for c in s),2)
def rev(b): return int('{:08b}'.format(b)[::-1],2)
L4={'E':'xxxx x... x... xxx. x... x... xxxx','S':'.xxx x... x... .xx. ...x ...x xxx.','C':'.xxx x... x... x... x... x... .xxx','O':'.xx. x..x x..x x..x x..x x..x .xx.','L':'x... x... x... x... x... x... xxxx','A':'.xx. x..x x..x xxxx x..x x..x x..x',
 'F':'xxxx x... x... xxx. x... x... x...','I':'x x x x x x x','P':'xxx. x..x x..x xxx. x... x... x...','R':'xxx. x..x x..x xxx. x.x. x..x x..x'}
L3={'L':'x.. x.. x.. x.. x.. x.. xxx','O':'xxx x.x x.x x.x x.x x.x xxx','C':'xxx x.. x.. x.. x.. x.. xxx','A':'.x. x.x x.x xxx x.x x.x x.x','D':'xx. x.x x.x x.x x.x x.x xx.','R':'xx. x.x x.x xx. x.x x.x x.x'}
def placa(w,f):
    r=['.'.join(f[c].split()[i] for c in w) for i in range(7)]
    return [x.center(32,'.') if len(x)<32 else x[:32] for x in r]
L4.update({'J':'...x ...x ...x ...x ...x x..x .xx.','U':'x..x x..x x..x x..x x..x x..x .xx.','Z':'xxxx ...x ..x. .x.. x... x... xxxx','D':'xxx. x..x x..x x..x x..x x..x xxx.'})
ESC=placa('ESCOLA',L4); FLI=placa('FLIPPER',L4); JUI=placa('JUIZADO',L4)
LV={'V':'x.x x.x x.x x.x x.x x.x .x.','I':'x x x x x x x','D':'xx. x.x x.x x.x x.x x.x xx.','E':'xx x. x. xx x. x. xx','O':'xxx x.x x.x x.x x.x x.x xxx','C':'xx x. x. x. x. x. xx','L':'x. x. x. x. x. x. xx','U':'x.x x.x x.x x.x x.x xxx ...','B':'xx. x.x x.x xx. x.x x.x xx.'}
def estreita(w):
    r=[]
    for i in range(7):
        t=''
        for k,c in enumerate(w): t+=LV[c].split()[i]+('' if c=='L' or k==len(w)-1 else '.')
        r.append(t.ljust(32,'.')); assert len(t)<=32,len(t)
    return r
LF={'F':'xxx x.. x.. xx. x.. x.. x..','L':'x.. x.. x.. x.. x.. x.. xxx','I':'x x x x x x x','P':'xx. x.x x.x xx. x.. x.. x..','E':'xx x. x. xx x. x. xx','R':'xx. x.x x.x xx. x.x x.x x.x','A':'.x. x.x x.x xxx x.x x.x x.x','M':'x.x xxx xxx x.x x.x x.x x.x'}
FLI=placa('FLIPERAMA',LF); assert all(len(x)==32 for x in FLI)
VID=estreita('VIDEOCLUBE')
P5={'E':'xxxx x... xxx. x... xxxx','L':'x... x... x... x... xxxx','T':'xxxxx ..x.. ..x.. ..x.. ..x..','R':'xxx. x..x xxx. x.x. x..x','O':'.xx. x..x x..x x..x .xx.','N':'x..x xx.x x.xx x..x x..x','I':'x x x x x','C':'.xxx x... x... x... .xxx','S':'.xxx x... .xx. ...x xxx.'}
ELE=['.'.join(P5[c].split()[i] for c in 'ELETRO').center(32,'.')[:32] for i in range(5)]+['.'*32]+[('..'.join(P5[c].split()[i] for c in 'NICOS')).center(32,'.') for i in range(5)]
_c=ELE[0].index('xxxx')
_w='.'.join(' '*len(P5[c].split()[0]) if c!='o' else '.xx.' for c in 'ELETRo')
_h1='.'.join('.'*len(P5[c].split()[0]) if c!='o' else '.xx.' for c in 'ELETRo'.replace('o','o')) if 0 else None
_n=sum(len(P5[c].split()[0])+1 for c in 'ELETR')
_b=(32-len('.'.join(P5[c].split()[0] for c in 'ELETRO')))//2+_n
ELE=['.'*_b+'.xx.'+'.'*(28-_b),'.'*_b+'x..x'+'.'*(28-_b),'.'*32]+ELE
assert all(len(x)==32 for x in ELE),[len(x) for x in ELE]
def linhas(t,ncol):
    """cada linha: (pf14, cor) com repeticao opcional"""
    o=[]
    for s in t:
        n=s[2] if len(s)>2 else 1
        o+=[(s[0],s[1])]*n
    if len(o)!=H: print('LINHAS',len(o),t[0])
    return (o+[o[-1]]*H)[:H]
def det(ini,t):
    o=[(E0,0,0)]*ini
    for s in t: o+=[(s[0],s[1],s[2])]*(s[3] if len(s)>3 else 1)
    assert len(o)<=H,len(o); return o+[(E0,0,0)]*(H-len(o))
T='x'*14
# ---- casa / escola -------------------------------------------------
casa=linhas([('.xx...........',0x34),('.xx.xxxxxxx...',0x46),('.xxxxxxxxxxx..',0x44),('.xxxxxxxxxxxx.',0x48),('.xxxxxxxxxxxx.',0x46),('.xxxxxxxxxxxx.',0x44),(T,0x48),(T,0x44),(T,0x46),(T,0x42),(T,0x40),
 ('.xxxxxxxxxxxx.',0x26),('.xxxxxxxxxxxx.',0x2C),('.xxxxxxxxxxxx.',0x2E),('.x..xx.xxxxxx.',0x2E,2),('.xxxxxxxxxxxx.',0x2C),('.x..xx.xxxxxx.',0x2E,3),('.xxxxxxxxxxxx.',0x2E),('.xxxxxxxxxxxx.',0x2C,3),('.xxxxxxxxxxxx.',0x2A),
 (T,0xC4),(T,0xC6),(T,0xC8),(T,0xC4),(T,0x06),(T,0x0C)],14)
casa_d=det(14,[('xxxxxx....xxxxx.',0x82,0x36),('x.xx.x....xxxxx.',0x9C,0x36,2),('xxxxxx....xxxxx.',0x9C,0x36),('x.xx.x....x.xxx.',0x9A,0x36),('x.xx.x....xxxxx.',0x9A,0x36,2),('xxxxxx....xxxxx.',0x82,0x36),('..........xxxxx.',0,0x34,3),('.x..x..x..xxxxx.',0x4A,0x0A),('x.xx.xx..xxxxxxx',0x46,0x0C),('.x..x..x..xxxxx.',0x1C,0x0A)])
esc=linhas([('......xx......',0x82),('....xxxxxx....',0x84),('..xxxxxxxxxx..',0x88),(T,0x9A),(T,0x84),(T,0x82,7),(T,0x9A),
 (T,0x0C),(T,0x0E),('x..x.xxxx.x..x',0x0E,3),(T,0x9C),('x..x.xxxx.x..x',0x0E,3),(T,0x0C),(T,0x0C),(T,0x0A),
 (T,0xC4),(T,0xC6),(T,0xD8),(T,0xC4),(T,0x06),(T,0x0C)],14)
esc_d=det(14,[('.....xxxxxx.....',0x36,0x36),('....xxxxxxxx....',0x36,0x36),('...xxxxxxxxxx...',0x36,0x36,2),('...x..x.x..xx...',0x36,0x36,3),('...xxxx.xxxxx...',0x34,0x34,4),('..xxxxxxxxxxxx..',0x0A,0x0A),('.xxxxxxxxxxxxxx.',0x0C,0x0C)])
# ---- flipper roxo / locadora ---------------------------------------
fl1=linhas([(T,0x5A),(T,0x54),(T,0x50,8),(T,0x54),('x.x.x.x.x.x.x.',0x1E),(T,0x1E),(T,0x5A),(T,0x48),(T,0x46),('x.x.x.x.x.x.x.',0x44),(T,0x52),
 (T,0x52),('x...xxxxxxx..x',0x54),('x...xxxxxxx..x',0x56),('x...xxxxxxx..x',0x54,2),(T,0x56),(T,0x54),(T,0x52,3),(T,0x06),(T,0x0A),(T,0x0C)],14)
fl1_d=det(20,[('xx.xx.xxxxxxxx..',0x9E,0x90),('xx.xx.xx....xx..',0x9C,0x90),('xx.xx.xx.xx.xx..',0x1E,0x9E,2),('x..x..xx.xx.xx..',0x1C,0x9E),('xx.xx.xx....xx..',0x46,0x90),('xx.xx.xxxxxxxx..',0x44,0x90),('xx.xx.xxxxxxxx..',0x42,0x90)])
loc=linhas([('....xx........',0x0A),('....xx........',0x08),('.xxxxxxxxxxxx.',0x9E),('.xxxxxxxxxxxx.',0x9C),('.xxxxxxxxxxxx.',0x9A),(T,0x98),(T,0x96),(T,0x94),(T,0x92),(T,0x1C),(T,0x90,9),(T,0x1C),
 ('.x....xxxxxxx.',0x9C),('.x....xxxxxxx.',0x9A),('.x....xxxxxxx.',0x9C),('.x....xxxxxxx.',0x9A),('.xxxxxxxxxxxx.',0x98),('.xxxxxxxxxxxx.',0x96),('.xxxxxxxxxxxx.',0x94,2),(T,0x06),(T,0x0A),(T,0x0C)],14)
loc=loc[:H]
loc_d=det(20,[('.xx.xx...xxxxxx.',0x9E,0x90),('.xx.xx...x....x.',0x9C,0x90),('.xx.xx...x.xx.x.',0x1E,0x9E),('.........x.xx.x.',0x1E,0x9E),('.xx.xx...x....x.',0x1C,0x9E),('.xx.xx...xxxxxx.',0x46,0x90),('.........xxxxxx.',0x44,0x90),('........xxxxxxxx',0x42,0x42)])
# ---- praca / flipper laranja ---------------------------------------
pr=linhas([('..xx..........',0xC8),('.xxxx.......x.',0xC6),('.xxxxx.....xxx',0xC8),('.xxxxx.....xxx',0xCA),('xxxxxx.....xxx',0xC6),('xxxxxx.....xxx',0xC8),('xxxxxx.....xxx',0xC4),('xxxxxxx...xxxx',0xC6),('xxxxxxx...xxxx',0xC4),('xxxxxxx...xxxx',0xC2),('.xxxxx....xxxx',0xC4),('..xxx......xx.',0xC2),('..xxx......xx.',0xC0),
 ('...x........x.',0x24),('...x........x.',0x22),('...x........x.',0x24),('...x........x.',0x22),('...x........x.',0x20),
 (T,0xC8),(T,0xC6),(T,0xD8),(T,0xC8),(T,0xD6),(T,0xC8),(T,0xC6),(T,0xD8),(T,0xC8),(T,0xC4),(T,0xC2),(T,0x06),(T,0x0C)],14)
pr_d=det(13,[('.......x........',0x9E,0x9E),('.....x.x.x......',0x9E,0x9E),('....x..x..x.....',0x9C,0x9C),('...x..xxx..x....',0x9E,0x9E),('...x...x...x....',0x9C,0x9C),('......xxx.......',0x0C,0x0C),('...xxxxxxxxxx...',0x9C,0x9C),('..xxxxxxxxxxxx..',0x9A,0x9A),('..xx.xxxxx.xxx..',0x0E,0x0E),('...xxxxxxxxxx...',0x0A,0x0A),('.....xxxxxx.....',0x06,0x06),('....xxxxxxxx....',0x08,0x08),(E0,0,0),('x..x........x..x',0x5A,0x1E),('.xx..........xx.',0x1E,0x46)])
f2=linhas([('......xx......',0x1E),('....xxxxxx....',0x1C),('..xxxxxxxxxx..',0x36),(T,0x34),(T,0x30,7),(T,0x32),(T,0x1E),(T,0x1C),('.x.x.x.x.x.x.x',0xDA),('.x.x.x.x.x.x.x',0xD8),('.xxxxxxxxxxxx.',0x36),('.xxxxxxxxxxxx.',0x38),
 ('.x...xxxxx..x.',0x36,2),('.x...xxxxx..x.',0x38),('.x...xxxxx..x.',0x36,2),('.x...xxxxx..x.',0x38),('.xxxxxxxxxxxx.',0x36),('.xxxxxxxxxxxx.',0x34),('.xxxxxxxxxxxx.',0x32),(T,0x06),(T,0x0A),(T,0x08),(T,0x0C)],14)
f2=f2[:H]
f2_d=det(18,[('...xxxxxxxxx....',0x0C,0x0C),('...x.......x....',0x9C,0x9C),('...x.x...x.x....',0x9A,0x9A),('...x..xxx..x....',0x0E,0x0E),('...x.x...x.x....',0x0A,0x0A),('...x.......x....',6,6),('...xxxxxxxxx....',0x08,0x08),('...xxxxxxxxx....',0x02,0x02,3)])
def casinha(tel,par,jar,esq=True,ch=True):
    """casa simples: telhado (3 tons), parede (3 tons)"""
    t0,t1,t2=tel; p0,p1,p2=par
    return linhas([('.........xx...' if ch else '..............',0x06),('....xxxxxxx...',t2),('...xxxxxxxxx..',t1),('..xxxxxxxxxxx.',t2),('..xxxxxxxxxxx.',t1),('.xxxxxxxxxxxxx',t2),('.xxxxxxxxxxxxx',t1),(T,t2),(T,t1),(T,t0),
     ('.xxxxxxxxxxxx.',p0),('.xxxxxxxxxxxx.',p1),('.xxxxxxxxxxxx.',p2),('.x...xxxxxxxx.',p2,3),('.xxxxxxxxxxxx.',p1),('.x...xxxxxxxx.',p2,3),('.xxxxxxxxxxxx.',p2),('.xxxxxxxxxxxx.',p1,3),
     (T,jar),(T,jar+2),(T,jar+4),(T,jar),(T,jar),(T,0x06),(T,0x0C)],14)
vo=casinha((0x32,0x44,0x46),(0x58,0x5C,0x5E),0xC4)
def porta(c,jc,ini=14):
    return det(ini,[('xxxxxx....xxxxx.',jc,c),('x.xx.x....xxxxx.',jc,c,2),('xxxxxx....xxxxx.',jc,c),('x.xx.x....x.xxx.',jc,c),('x.xx.x....xxxxx.',jc,c,2),('xxxxxx....xxxxx.',jc,c),('..........xxxxx.',0,c,3),('.........xxxxxxx',0,0x0A)])
def casinha2(*a,**k):
    o=casinha(*a,**k); return o[:25]+[(T,0xD2)]+[(T,0x06)]*3+[(T,0x0C)]*2
amigo=casinha((0xD2,0xC6,0xD8),(0x0A,0x0C,0x0E),0xC2)
viz=casinha((0x22,0x24,0x26),(0x1A,0x1C,0x1E),0xC4)
vazia=casinha2((0x02,0x04,0x06),(0x84,0x86,0x88),0xD2,ch=False)
jui=linhas([('......xx......',0x0A),('....xxxxxx....',0x0C),('..xxxxxxxxxx..',0x0E),(T,0x0C),(T,0x04),(T,0x00,7),(T,0x04),(T,0x0A),('.x.x.x.x.x.x.x',0x0E,9),(T,0x0C),(T,0x0A),(T,0xC2),(T,0xC4),(T,0xC6),(T,0xC2),(T,0x06),(T,0x0C)],14)
jui_d=det(14,[('....xxxxxxxx....',0x24,0x24),('....x.x..x.x....',0x24,0x24,4),('....xxx..xxx....',0x22,0x22,4),('...xxxxxxxxxx...',0x0A,0x0A),('..xxxxxxxxxxxx..',0x0C,0x0C)])
ele=linhas([('..xxxxxxxxxx..',0x36),(T,0x32,14),(T,0x36),(T,0x1E),('.x..........x.',0x34),('.x..........x.',0x34,5),('.xxxxxxxxxxxx.',0x34),('.xxxxxxxxxxxx.',0x32),(T,0xD2),(T,0x06),(T,0x06),(T,0x06),(T,0x0C),(T,0x0C)],14)
ele_d=det(18,[('xxxxxxx..xxxxxxx',0x0A,0x0A),('x.....x..x.....x',0x9E,0x9E),('x..x..x..x.x.x.x',0x1E,0x1E),('x.xxx.x..x..x..x',0x5E,0x5E),('xxxxxxx..xxxxxxx',0x0A,0x0A),('..xxx......xxx..',0x06,0x06)])
STRIPS=[((casa,casa_d),(esc,esc_d)),((fl1,fl1_d),(loc,loc_d)),((pr,pr_d),(vo,porta(0x34,0x9E))),
        ((amigo,porta(0x82,0x84)),(jui,jui_d)),((viz,porta(0x46,0x92)),(f2,f2_d)),((vazia,porta(0x22,0x02)),(ele,ele_d))]
for _p in STRIPS:
    for _b in _p:
        _b[0][29]=(T,0x06); _b[0][30]=(T,0x0C)
for _p in STRIPS:
    for _b in _p:
        for _l in _b: del _l[27:29]
H=29
# modo por linha: 'A'/'B' letreiro, 'D' detalhes, 'r?' reposiciona para o modo; e placas (linha inicial, desenho, cor0, cor1)
def modos(ini,*tr):
    m=[ini]*H
    for lin,novo in tr:
        m[lin]='r'+novo
        for j in range(lin+1,H): m[j]=novo
    return m
MODO=[modos('B',(13,'D')),modos('A',(10,'B'),(19,'D')),modos('D'),modos('B',(13,'D')),modos('B',(12,'D')),modos('B',(16,'D'))]
PLACA=[{'B':(5,ESC,0x0E,0x0E)},{'A':(2,FLI,0x5E,0x5E),'B':(11,VID,0x1E,0x1E)},{},{'B':(5,JUI,0x1E,0x1E)},{'B':(4,FLI,0x1E,0x1E)},{'B':(1,ELE,0x1E,0x1E)}]
FECHA={0:25,3:25}
def line(i,n):
    A,B=STRIPS[i]
    a=A[0][n][0]; b=B[0][n][0]
    c='..'+b; m=MODO[i][n]
    L=dict(PF1L=bits(a[:8]),PF2L=rev(bits(a[8:14]+'..')),PF2R=bits(c[:8]),PF1R=rev(bits(c[8:16])),CPL=A[0][n][1],CPR=B[0][n][1],modo=m)
    if m=='D':
        da,db=A[1][n],B[1][n]
        L.update(G0L=bits(da[0][:8]),G1L=bits(da[0][8:]),G0R=bits(db[0][:8]),G1R=bits(db[0][8:]),C0L=da[1],C1L=da[2],C0R=db[1],C1R=db[2])
    else:
        L.update(G0L=0,G1L=0,G0R=0,G1R=0,C0L=0,C1L=0,C0R=0,C1R=0)
        if m[0]!='r' and m in PLACA[i]:
            r0,P,c0,c1=PLACA[i][m]
            L.update(C0L=c0,C0R=c0,C1L=c1,C1R=c1)
            if r0<=n<r0+len(P):
                p=P[n-r0]; L.update(G0L=bits(p[:8]),G1L=bits(p[8:16]),G0R=bits(p[16:24]),G1R=bits(p[24:]))
    # na fileira do alto nao ha passagem: cerca viva e calcada emendam os predios
    fecha=i in(0,3) and n>=FECHA[i]
    L['PF0']=0xF0 if fecha else 0
    if fecha: L['PF2L']|=0xC0; L['PF2R']|=0xC0
    return L
