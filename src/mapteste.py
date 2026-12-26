import cmap,bairro as B,sys
for i in range(6):
    o,t,b=cmap.strip(i,0); open('strip%d0.inc'%i,'w').write('\n'.join(o)+'\n'); print(i,t,[x[:3] for x in b])
o=' align 256\n'; nt=0
for i in(1,2,4,5):
    L=[B.line(i,n) for n in range(B.H)][::-1]
    for k in('CPL','PF1L','PF2L','CPR','PF2R','PF1R'):
        o+='K%d_%s\n'%(i,k)
        v=[l[k] for l in L]
        nt+=1
        for j in range(0,len(v),16): o+=' .byte '+','.join('$%02X'%x for x in v[j:j+16])+'\n'
        if nt%8==0: o+=' ds 24,0\n'
open('stripk.inc','w').write(o)
