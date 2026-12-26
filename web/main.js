import * as M from '6502.ts/lib/web/embedded/stellerator/Stellerator';
const Stellerator=M.Stellerator||(M.default&&M.default.Stellerator)||M.default;
import rom from './jogo.bin';
import worker from './worker.out.txt';
const $=id=>document.getElementById(id);
const url=URL.createObjectURL(new Blob([worker],{type:'text/javascript'}));
const cv=$('tela');
const S=new Stellerator(cv,url,{enableTouch:false,enableGamepad:true,phosphorLevel:.55,scanlineLevel:.12,gamma:1,volume:.6,tvEmulation:Stellerator.TvEmulation.none,scalingMode:Stellerator.ScalingMode.qis,paddleViaMouse:false,fullscreenViaKeyboard:true,pauseViaKeyboard:true,resetViaKeyboard:false});
window._S=S;
let ligado=false;
async function liga(){ if(ligado)return; ligado=true; $('capa').hidden=true; await S.run(rom,Stellerator.TvMode.ntsc,{cartridgeType:'bankswitch_32k_F4'}); if(!$('musica').checked) $('musica').onchange({target:$('musica')}); }
$('capa').onclick=liga;
addEventListener('keydown',e=>{ if(!ligado&&(e.key===' '||e.key==='Enter')){e.preventDefault();liga();} if([' ','ArrowUp','ArrowDown'].includes(e.key)) e.preventDefault(); },{passive:false});
$('tubo').onchange=e=>{ S.setTvEmulation(e.target.checked?Stellerator.TvEmulation.composite:Stellerator.TvEmulation.none); e.target.blur(); };
$('som').onchange=e=>{ S.setVolume(e.target.checked?.6:0); e.target.blur(); };
// musica: chave COLOR/BW do Atari (B/W = so efeitos)
$('musica').onchange=e=>{ e.target.blur(); if(ligado) S.getControlPanel().color().toggle(!e.target.checked); };
$('reset').onclick=e=>{ S.reset(); e.target.blur(); };
$('cheia').onclick=e=>{ S.toggleFullscreen(); e.target.blur(); };
// botoes na tela (celular): viram teclas
const K={u:['ArrowUp',38],d:['ArrowDown',40],l:['ArrowLeft',37],r:['ArrowRight',39],b:[' ',32]}, C={u:'ArrowUp',d:'ArrowDown',l:'ArrowLeft',r:'ArrowRight',b:'Space'};
const tecla=(k,on)=>{const ev=new KeyboardEvent(on?'keydown':'keyup',{key:K[k][0],code:C[k],keyCode:K[k][1],which:K[k][1],bubbles:true}); document.dispatchEvent(ev);};
document.querySelectorAll('[data-k]').forEach(b=>{const k=b.dataset.k; const f=on=>e=>{e.preventDefault(); if(!ligado)liga(); tecla(k,on);}; b.addEventListener('pointerdown',f(true)); ['pointerup','pointerleave','pointercancel'].forEach(t=>b.addEventListener(t,f(false)));});
