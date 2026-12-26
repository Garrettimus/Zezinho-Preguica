import bairro as B, beam, itertools
from pal import PAL
def dist(a,b):
    a,b=PAL[a>>1],PAL[b>>1]
    return sum(abs(((a>>k)&255)-((b>>k)&255)) for k in(0,8,16))
MODS=[('C0R','C0L','G0R'),('C0L','C0R','G0L'),('C1R','C1L','G1R'),('C1L','C1R','G1L'),('C1L','C0L','G1L'),('C0L','C1L','G0L'),('C1R','C0R','G1R'),('C0R','C1R','G0R'),('CPL','@CPL',None),('CPR','@CPR',None),('CPL','C0L',None),('CPR','C0R',None),('C1R','CPL','G1R'),('C0R','CPL','G0R'),('PF1L','@PF1L',None),('PF2L','@PF2L',None)]
def variants(L,P):
    o=[]
    for r in(1,2,3):
        for c in itertools.combinations(MODS,r):
            M=dict(L); cost=0
            for d,s,g in c:
                if d[:2]=='PF' and L['modo'][0]!='r': cost+=10**7
                v=P.get(s[1:],M[d]) if s[0]=='@' else M[s]
                cost+=(3000 if d[:2]=='PF' else dist(L[d],v))*(bin(L[g]).count('1') if g else 40); M[d]=v
            o.append((cost,c,M))
    o.sort(key=lambda x:x[0]); return o
# janelas por modo: GRP0 esq, GRP0 dir, GRP1 esq, GRP1 dir
JAN={'D':((0,37),(42,59),(0,40),(44,62)),'A':((0,31),(35,37),(0,34),(38,40)),'B':((0,55),(59,61),(0,58),(62,64))}
# reposicionamento: ciclo do RESP0, RESP1, HMP0, HMP1, NUSIZ
REP={'A':(30,33,0xF0,0x00,1),'B':(54,57,0xF0,0x00,1),'D':(37,40,0x00,0x10,4)}
def strip(i,kid):
    out=[]; regs={'A':None,'X':None,'Y':None}; cur={'PF0':0}; P={}; tot=0; bad=[]
    out.append('Strip%d%s'%(i,'K' if kid else ''))
    hm=True
    for n in range(B.H):
        L0=B.line(i,n); m=L0['modo']; rep=m[0]=='r'
        def tasks(L):
            T=[]; c2=dict(cur)
            def two(reg,l,r,lw,rw,dl=True,dr=True):
                c=c2.get(reg)
                if dl and c!=l: T.append((reg,l)+lw); c=l
                if dr and c!=r: T.append((reg,r)+rw); c=r
                c2[reg]=c
            two('PF0',L['PF0'],L['PF0'],(0,27),(0,27))
            two('PF1',L['PF1L'],L['PF1R'],(0,27),(39,59))
            two('PF2',L['PF2L'],L['PF2R'],(0,37),(47,51))
            two('COLUPF',L['CPL'],L['CPR'],(0,27),(47,52),L['PF1L']|L['PF2L']>0,L['PF1R']|L['PF2R']>0)
            if kid: T.append(('GRP0','KBUF+%d'%n,0,23)); T.append(('COLUP0','KBUF+%d'%(n+31),0,24))
            if kid: return T,c2
            if rep:
                a,b,h0,h1,nu=REP[m[1]]
                if not kid:
                    two('GRP0',0,0,(0,20),(0,20)); T.append(('NUSIZ0',nu,0,a)); T.append(('RESP0','*',a,a))
                two('GRP1',0,0,(0,20),(0,20)); T.append(('NUSIZ1',nu,0,b)); T.append(('RESP1','*',b,b))
                return T,c2
            if n<B.H-1 and B.line(i,n+1)['modo'][0]=='r':
                r=REP[B.line(i,n+1)['modo'][1]]; T.append(('HMP0',0 if kid else r[2],4,73)); T.append(('HMP1',r[3],4,73))
            J=JAN[m]; g0l,g1l,g0r,g1r=(L[k] for k in('G0L','G1L','G0R','G1R'))
            if not kid:
                two('GRP0',g0l,g0r,J[0],J[1]); two('COLUP0',L['C0L'],L['C0R'],(0,J[0][1]+1),(J[1][0],J[1][1]+1),g0l>0,g0r>0)
            two('GRP1',g1l,g1r,J[2],J[3]); two('COLUP1',L['C1L'],L['C1R'],(0,J[2][1]+1),(J[3][0],J[3][1]),g1l>0,g1r>0)
            return T,c2
        t0=3 if hm else 0
        T,c2=tasks(L0); s=beam.sched(T,regs,t0=t0); L=L0
        if not s:
            for cost,c,M in variants(L0,P):
                T2,c2=tasks(M)
                if len(T2)>12: continue
                s=beam.sched(T2,regs,t0=t0)
                if s: L=M; bad.append((n,cost,[x[:2] for x in c])); T=T2; break
        if not s: bad.append((n,'FALHOU',T)); out.append(' sta WSYNC'); regs={'A':None,'X':None,'Y':None}; hm=False; continue
        cur=c2; P=L
        if n<B.H-1:
            N=B.line(i,n+1)
            for g,r,cl,cr in(() if kid else (('G0','COLUP0','C0L','C0R'),('G1','COLUP1','C1L','C1R'))):
                if kid and g=='G0': continue
                if L[g+'L'] or L[g+'R'] or not(N[g+'L'] or N[g+'R']): continue
                v=N[cl] if N[g+'L'] else N[cr]
                if cur.get(r)==v: continue
                s2=beam.sched(T+[(r,v,0,73)],regs,t0=t0)
                if s2: s=s2; cur[r]=v; T=T+[(r,v,0,73)]
        o,regs,t=s; tot+=beam.size(o)+2+(2 if hm else 0); out+=[' sta WSYNC']+([' sta HMOVE'] if hm else [])+beam.emit(o)+['; %d'%t]
        regs={k:(None if isinstance(v,str) else v) for k,v in regs.items()}
        hm=rep and not kid
    return out,tot,bad
