import re,glob,os
os.makedirs('build',exist_ok=True)
for f in glob.glob('*.asm')+glob.glob('*.inc'):
    o=[]
    for l in open(f):
        if re.match(r'^[A-Za-z]\w*\s*(;.*)?$',l) and f!='comum.asm' and not f.startswith('strip') and f!='ram.asm': o.append(' SUBROUTINE\n')
        o.append(l)
    open('build/'+f,'w').writelines(o)
