"""Compilador de feixe: transforma linhas de arte em codigo 6502 desenrolado com janelas de tempo."""
import itertools
# tarefa: (reg, valor, ini, fim)  ciclo em que o STA TERMINA precisa estar em [ini,fim]
def sched(tasks, regs, tmax=73,t0=0):
    """tasks: lista; regs: dict A/X/Y->valor conhecido. devolve (asm, regs, fim)"""
    best=None
    tasks=sorted(tasks,key=lambda t:(t[3],t[2]))
    n=len(tasks)
    cnt=[0]
    def sim(order,regs):
        t=t0; R=dict(regs); last={'A':0,'X':1,'Y':2}; out=[]; 
        vals=[k[1] for k in order]
        for i,(reg,val,a,b) in enumerate(order):
            # carrega
            def freeR(i):
                # registrador cujo valor nao sera usado antes / mais longe
                bestr=None;bd=-1
                for r in 'AXY':
                    d=99
                    for j in range(i,n):
                        if vals[j]==R[r] and R[r] is not None: d=j;break
                    if d>bd: bd=d;bestr=r
                return bestr,bd
            isbuf=isinstance(val,str)
            if val=='*': pass
            elif val not in R.values():
                r,_=freeR(i)
                if isbuf: r='A'
                out.append(('ld',r,val)); t+=4 if isbuf else 2; R[r]=val
            r='A' if val=='*' else [k for k in 'AXY' if R[k]==val][0]
            # espera janela, adiantando cargas
            while t+3<a:
                done=False
                for j in range(i+1,n):
                    if vals[j]!='*' and vals[j] not in R.values() and not isinstance(vals[j],str):
                        # registrador livre ate j
                        used={vals[k] for k in range(i,j)}
                        fr=[q for q in 'AXY' if R[q] not in used or R[q] is None]
                        if fr and t+2+3<=max(a,t+5) and t+5<=b:
                            q=fr[0]; out.append(('ld',q,vals[j])); t+=2; R[q]=vals[j]; done=True
                        break
                if not done:
                    d=a-(t+3)
                    if d==3 or (d==1 and t+6<=b and t+5>b): out.append(('bit',)); t+=3
                    elif d>=2 or t+5<=b: out.append(('nop',)); t+=2
                    else: return None
            if t+3>b: return None
            out.append(('st',r,reg)); t+=3
        return out,R,t
    res=[]
    # busca: permutacoes locais guiadas por prazo
    nos=[0]
    def dfs(order,rest):
        nos[0]+=1
        if nos[0]>8000: return
        if cnt[0]>1500 or (res and res[0][2]<=60): return
        if not rest:
            cnt[0]+=1
            s=sim(order,regs)
            if s and s[2]<=tmax and (not res or s[2]<res[0][2]): res[:]=[s]
            return
        seen=0
        for k in range(min(5,len(rest))):
            t=rest[k]
            if any(o[3]<t[2] for o in rest if o is not t): continue
            dfs(order+[t],rest[:k]+rest[k+1:])
    dfs([],tasks)
    return res[0] if res else None
def emit(o):
    s=[]
    for i in o:
        if i[0]=='nop': s.append(' nop')
        elif i[0]=='bit': s.append(' bit $80')
        elif i[0]=='ld':
            v=i[2]; s.append(' ld%s %s'%(i[1].lower(), v if isinstance(v,str) else '#$%02X'%v))
        else: s.append(' st%s %s'%(i[1].lower(),i[2]))
    return s
def size(o): return sum({'nop':1}.get(i[0],2) if not(i[0]=='ld' and isinstance(i[2],str)) else 3 for i in o)
