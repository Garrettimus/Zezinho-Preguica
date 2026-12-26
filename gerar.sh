#!/bin/bash
# Compila o cartucho; com "web", monta tambem a pagina com o emulador.
set -e
R="$(cd "$(dirname "$0")" && pwd)"; DASM="${DASM:-dasm}"
cd "$R/src"
for f in arte arte4 arte5 arte6 musica textos pre; do python3 $f.py; done
cd build
"$DASM" jogo.asm -f3 -v0 -ojogo.bin
cp jogo.bin "$R/cartucho/Zezinho-Preguica.bin"
[ "$1" = web ] || exit 0
cd "$R/web"; cp ../src/build/jogo.bin .
[ -d node_modules ] || npm install
O="--bundle --minify --format=iife --platform=browser --define:global=globalThis --define:process.env.NODE_ENV=\"production\" --external:fs --log-level=error"
npx esbuild worker.js $O --outfile=worker.out.txt
npx esbuild main.js $O --loader:.bin=binary --loader:.txt=text --outfile=out.js
python3 - <<'P'
h=open('modelo.html').read(); js=open('out.js').read().replace('</script','<\\/script')
h=h.replace('@LIC@',open('node_modules/6502.ts/LICENSE.md').read().replace('--','- -')).replace('@JS@',js)
open('../index.html','w').write(h)
P
