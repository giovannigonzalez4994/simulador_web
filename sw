<!DOCTYPE html>
<html lang="es"><head><meta charset="utf-8"><title>Simulador MIPS multiciclo</title>
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Schibsted+Grotesk:wght@400;600;800&family=IBM+Plex+Mono:wght@400;600&display=swap">
<style>
:root{--bg:#e9eef2;--pn:#fff;--ink:#10222e;--mut:#506777;--ln:#b9c6d0;--ac:#0a7c6a;--hot:#d9480f;--hl:#fff1d6;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px);color-scheme:light}
@media(prefers-color-scheme:dark){:root:not([data-theme="light"]){--bg:#0d1a22;--pn:#14262f;--ink:#dbe7ee;--mut:#8fa6b4;--ln:#2c4452;--ac:#3ddbb7;--hot:#ff9a5c;--hl:#3a2f1c;color-scheme:dark}}
:root[data-theme="dark"]{--bg:#0d1a22;--pn:#14262f;--ink:#dbe7ee;--mut:#8fa6b4;--ln:#2c4452;--ac:#3ddbb7;--hot:#ff9a5c;--hl:#3a2f1c;color-scheme:dark}
*{box-sizing:border-box}html{scroll-padding-top:56px}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.55 "Schibsted Grotesk",system-ui,sans-serif}
.m,code,pre,textarea,td.v{font-family:"IBM Plex Mono",ui-monospace,monospace;font-size:13px}
nav{position:sticky;top:0;z-index:5;background:var(--pn);border-bottom:1px solid var(--ln);display:flex;gap:4px;overflow-x:auto;padding:8px 14px;white-space:nowrap}
nav a{color:var(--ink);text-decoration:none;padding:4px 10px;border-radius:6px;font-weight:600;font-size:14px}nav a:hover{background:var(--bg)}
main{max-width:1180px;margin:0 auto;padding:20px 16px 60px}
section{margin:34px 0}h1{font-size:clamp(30px,5vw,52px);line-height:1.05;margin:20px 0 10px;font-weight:800;letter-spacing:-.02em}
h2{font-size:26px;margin:0 0 10px;font-weight:800}h3{font-size:15px;margin:0 0 8px;color:var(--mut)}
p,li{max-width:74ch}.pn{background:var(--pn);border:1px solid var(--ln);border-radius:8px;padding:14px}
.g{display:grid;grid-template-columns:repeat(auto-fit,minmax(310px,1fr));gap:14px}
button,select{font:inherit;font-weight:600;border:1px solid var(--ac);background:var(--pn);color:var(--ink);padding:7px 12px;border-radius:6px;cursor:pointer}
button.p{background:var(--ac);color:var(--bg)}button:focus-visible,textarea:focus-visible,a:focus-visible{outline:3px solid var(--hot);outline-offset:2px}
.bar{display:flex;flex-wrap:wrap;gap:8px;align-items:center;margin:12px 0}
textarea{width:100%;height:250px;background:var(--bg);color:var(--ink);border:1px solid var(--ln);border-radius:6px;padding:8px;resize:vertical}
table{border-collapse:collapse;width:100%}th,td{border-bottom:1px solid var(--ln);padding:5px 8px;text-align:left;font-size:14px;vertical-align:top}th{color:var(--mut);font-weight:600}
.st{display:flex;gap:6px}.st span{flex:1;text-align:center;padding:6px;border:1px solid var(--ln);border-radius:6px;font-weight:800}
.st .on{background:var(--hot);color:#fff;border-color:var(--hot)}.st .nx{border-color:var(--ac);color:var(--ac)}
.big{font-size:22px;font-weight:600}.err{color:var(--hot);font-weight:600}.ok{color:var(--ac);font-weight:600}
.cells{display:grid;grid-template-columns:repeat(4,1fr);gap:4px}.cells div{border:1px solid var(--ln);border-radius:4px;padding:2px 5px;font-size:12px;font-family:"IBM Plex Mono",monospace;display:flex;justify-content:space-between;gap:4px}
.cells .ch{background:var(--hl);border-color:var(--hot)}.sc{max-height:230px;overflow:auto}
.fl{display:flex;gap:3px;flex-wrap:wrap}.fl div{border:1px solid var(--ac);border-radius:4px;padding:3px 6px;text-align:center;font-size:12px}.fl b{display:block;color:var(--mut);font-weight:600}
svg{width:100%;min-width:760px;height:auto;display:block}.dg{overflow-x:auto}
.bk{fill:var(--bg);stroke:var(--ink);stroke-width:1.3}.bk.on{stroke:var(--hot);stroke-width:2.5;fill:var(--hl)}
.ed{fill:none;stroke:var(--ln);stroke-width:1.4}.ed.on{stroke:var(--hot);stroke-width:3.2}
svg text{fill:var(--ink);font-size:11px;font-family:"IBM Plex Mono",monospace}svg .lb{font-weight:600;font-size:12px}svg .ev{fill:var(--hot);font-weight:600;paint-order:stroke;stroke:var(--pn);stroke-width:4px}
.sig{display:flex;flex-wrap:wrap;gap:4px}.sig span{border:1px solid var(--ln);border-radius:4px;padding:1px 6px;font-size:12px;font-family:"IBM Plex Mono",monospace}.sig .a{background:var(--ac);color:var(--bg);border-color:var(--ac)}
pre{background:var(--pn);border:1px solid var(--ln);border-radius:6px;padding:12px;overflow:auto}.tbw{overflow-x:auto}
.lg{max-height:190px;overflow:auto;font-size:12.5px}.lg div{border-bottom:1px solid var(--ln);padding:2px 0}tr.cur td{background:var(--hl)}
</style></head><body>
<nav><a href="#intro">Introducción</a><a href="#sim">Simulador</a><a href="#diagrama">Diagrama y módulos</a><a href="#isa">Instrucciones</a><a href="#algo">Algoritmo</a><a href="#pruebas">Pruebas</a><a href="#repro">Reproducción</a><a href="#refs">Referencias</a></nav>
<main>
<section id="intro"><h1>Simulador MIPS multiciclo en el navegador</h1>
<p>Una ruta de datos MIPS de 32 bits que se ejecuta etapa por etapa: busca la instrucción, la decodifica, calcula, accede a memoria y escribe el resultado. Todo el estado vive en JavaScript y no necesita servidor.</p>
<h3>Objetivos</h3><ul><li>Entender cómo viaja cada instrucción por la ruta de datos y qué señales de control activa en cada ciclo.</li><li>Ensamblar y ejecutar programas completos, viendo PC, bytes leídos, campos, buffers y cambios en registros y memoria.</li><li>Verificar el simulador con pruebas automáticas reproducibles.</li></ul></section>

<section id="sim"><h2>Simulador</h2>
<div class="bar"><button class="p" id="bAsm">Ensamblar</button><button id="bRst">Reiniciar</button><button id="bStg">Avanzar etapa</button><button id="bIns">Avanzar instrucción</button><button class="p" id="bRun">Ejecutar</button>
<label>Velocidad <input type="range" id="spd" min="40" max="900" value="350"></label><select id="ex"></select><label class="m">.asm <input type="file" id="fl" accept=".asm,.s,.txt"></label></div>
<div id="msg" class="m" role="status"></div>
<div class="pn dg"><div class="st" id="stg"></div><br><svg id="dg" viewBox="0 0 900 380" role="img" aria-label="Ruta de datos multiciclo"></svg></div>
<br><div class="g">
<div class="pn"><h3>Programa en ensamblador</h3><textarea id="src" spellcheck="false"></textarea><div class="sc"><table id="im"></table></div></div>
<div class="pn"><h3>Ciclo actual</h3><div class="m">Ciclo <b id="cy">0</b> · instrucciones <b id="ni">0</b></div>
<div>PC <span class="big" id="pc"></span></div><div class="m" id="by"></div><br><h3>Campos de la instrucción</h3><div id="fd" class="fl"></div><div class="m" id="dsm"></div><br><h3>Señales de control</h3><div class="sig" id="sg"></div></div>
<div class="pn"><h3>Rutas activas y valores</h3><table id="pa"></table><br><h3>Buffers</h3><table id="bf"></table></div>
<div class="pn"><h3>Registros (resaltado = cambió)</h3><div class="cells" id="rg"></div></div>
<div class="pn"><h3>Memoria de datos, 64 palabras</h3><div class="cells sc" id="mm"></div></div>
<div class="pn"><h3>Cambios del paso y bitácora</h3><div id="chg" class="m ok"></div><div class="lg m" id="lg"></div></div>
</div></section>

<section id="diagrama"><h2>Diagrama y módulos</h2><p>El diagrama de arriba es el diagrama del diseño: los bloques se iluminan y las flechas muestran su valor cuando participan en la etapa en curso.</p>
<div class="tbw"><table><tr><th>Módulo</th><th>Función</th></tr>
<tr><td>PC</td><td>Dirección de la siguiente instrucción. Se incrementa en IF y se sobrescribe en beq y j.</td></tr>
<tr><td>Memoria de instrucciones</td><td>Entrega 4 bytes (big-endian) en la dirección del PC.</td></tr>
<tr><td>IR</td><td>Retiene la instrucción durante todo el recorrido.</td></tr>
<tr><td>Unidad de control</td><td>Máquina de estados IF→ID→EX→MEM→WB que genera las señales según el opcode.</td></tr>
<tr><td>Banco de registros</td><td>32 registros; $zero siempre vale 0. Lectura en ID, escritura en WB.</td></tr>
<tr><td>Extensión de signo</td><td>Convierte el inmediato de 16 bits a 32 bits.</td></tr>
<tr><td>A, B, ALUOut, MDR</td><td>Buffers entre etapas: operandos, resultado de la ALU y dato leído de memoria.</td></tr>
<tr><td>ALU</td><td>add, sub, and, or, slt; calcula PC+4, destinos de salto y direcciones.</td></tr>
<tr><td>Memoria de datos</td><td>64 palabras alineadas (256 bytes).</td></tr></table></div></section>

<section id="isa"><h2>Tabla de instrucciones</h2><div class="tbw"><table><tr><th>Instrucción</th><th>Formato</th><th>Opcode / funct</th><th>Operación</th><th>Etapas (ciclos)</th></tr>
<tr><td>add rd, rs, rt</td><td>R</td><td>0 / 0x20</td><td>rd = rs + rt</td><td>IF ID EX WB (4)</td></tr>
<tr><td>sub rd, rs, rt</td><td>R</td><td>0 / 0x22</td><td>rd = rs − rt</td><td>IF ID EX WB (4)</td></tr>
<tr><td>and rd, rs, rt</td><td>R</td><td>0 / 0x24</td><td>rd = rs &amp; rt</td><td>IF ID EX WB (4)</td></tr>
<tr><td>or rd, rs, rt</td><td>R</td><td>0 / 0x25</td><td>rd = rs | rt</td><td>IF ID EX WB (4)</td></tr>
<tr><td>slt rd, rs, rt</td><td>R</td><td>0 / 0x2A</td><td>rd = (rs &lt; rt) ? 1 : 0</td><td>IF ID EX WB (4)</td></tr>
<tr><td>addi rt, rs, imm</td><td>I</td><td>0x08</td><td>rt = rs + imm</td><td>IF ID EX WB (4)</td></tr>
<tr><td>lw rt, off(rs)</td><td>I</td><td>0x23</td><td>rt = Mem[rs + off]</td><td>IF ID EX MEM WB (5)</td></tr>
<tr><td>sw rt, off(rs)</td><td>I</td><td>0x2B</td><td>Mem[rs + off] = rt</td><td>IF ID EX MEM (4)</td></tr>
<tr><td>beq rs, rt, etiqueta</td><td>I</td><td>0x04</td><td>si rs = rt, PC = PC+4 + off·4</td><td>IF ID EX (3)</td></tr>
<tr><td>j etiqueta</td><td>J</td><td>0x02</td><td>PC = PC[31:28] | addr·4</td><td>IF ID EX (3)</td></tr></table></div></section>

<section id="algo"><h2>Algoritmo</h2>
<pre>repetir mientras PC &lt; tamaño del programa:
  IF : IR ← MemInstr[PC]; PC ← PC + 4
  ID : A ← R[rs]; B ← R[rt]; ALUOut ← PC + (imm &lt;&lt; 2)
  EX : tipo R   → ALUOut ← A op B
       addi/lw/sw → ALUOut ← A + imm
       beq      → si A = B entonces PC ← ALUOut
       j        → PC ← (PC &amp; 0xF0000000) | (addr &lt;&lt; 2)
  MEM: lw → MDR ← Mem[ALUOut];  sw → Mem[ALUOut] ← B
  WB : R → R[rd] ← ALUOut;  addi → R[rt] ← ALUOut;  lw → R[rt] ← MDR</pre>
<p>El ensamblador hace dos pasadas: la primera asigna direcciones a las etiquetas y la segunda codifica cada instrucción en 32 bits.</p></section>

<section id="pruebas"><h2>Pruebas</h2><p>Cada prueba ensambla un programa, lo ejecuta completo y compara registros, memoria o número de ciclos con el valor esperado.</p>
<div class="bar"><button class="p" id="bTest">Ejecutar pruebas</button></div><div id="tr" class="pn m"></div></section>

<section id="repro"><h2>Guía de reproducción</h2><ol>
<li>Guarden este archivo como <code>index.html</code> en un repositorio nuevo (no requiere dependencias ni compilación).</li>
<li><b>GitHub Pages:</b> Settings → Pages → Deploy from a branch → <code>main</code> / raíz. <b>Netlify o Vercel:</b> importen el repositorio como sitio estático sin comando de build.</li>
<li>Abran el enlace público en una ventana privada y comprueben que carga, ensambla el ejemplo y que las pruebas pasan.</li>
<li>Para reproducir: elijan el ejemplo «Suma 1..5», pulsen Ensamblar y avancen por etapa; al terminar, <code>$t1</code> y la palabra 0 de memoria valen 15.</li></ol></section>

<section id="refs"><h2>Referencias</h2><ul>
<li>Patterson, D. y Hennessy, J. <i>Computer Organization and Design: The Hardware/Software Interface</i>, MIPS Edition. Morgan Kaufmann. Capítulo 4, ruta de datos multiciclo.</li>
<li>MIPS Technologies. <i>MIPS32 Architecture For Programmers</i>, Vol. II: The MIPS32 Instruction Set.</li>
<li>Sweetman, D. <i>See MIPS Run</i>. Morgan Kaufmann.</li></ul></section>
</main>
<script>
const $=id=>document.getElementById(id),hx=x=>'0x'+(x>>>0).toString(16).padStart(8,'0'),h2=x=>(x&255).toString(16).padStart(2,'0');
const RG={zero:0,gp:28,sp:29,fp:30,ra:31,v0:2,v1:3,a0:4,a1:5,a2:6,a3:7,at:1};for(let i=0;i<8;i++){RG['t'+i]=8+i;RG['s'+i]=16+i}RG.t8=24;RG.t9=25;
const nm=[];for(const k in RG)nm[RG[k]]=nm[RG[k]]||k;
const reg=s=>{s=s.trim().replace('$','');if(/^\d+$/.test(s)&&+s<32)return+s;if(s in RG)return RG[s];throw Error('Registro inválido: '+s)};
const imm=s=>{const v=Number(s);if(!Number.isInteger(v)||v<-32768||v>32767)throw Error('Inmediato inválido: '+s);return v&0xffff};
const need=(a,n)=>{if(a.length!=n||a.some(x=>!x))throw Error('Se esperaban '+n+' operandos')};
const FN={add:32,sub:34,and:36,or:37,slt:42},FNR={32:'add',34:'sub',36:'and',37:'or',42:'slt'};
function enc({l,pc},lab){const m=l.match(/^(\w+)\s*(.*)$/),op=m[1].toLowerCase(),a=m[2].split(',').map(s=>s.trim());
 if(op in FN){need(a,3);return(reg(a[1])<<21|reg(a[2])<<16|reg(a[0])<<11|FN[op])>>>0}
 if(op=='addi'){need(a,3);return(8<<26|reg(a[1])<<21|reg(a[0])<<16|imm(a[2]))>>>0}
 if(op=='lw'||op=='sw'){need(a,2);const q=a[1].match(/^(-?\w+)\((.+)\)$/);if(!q)throw Error('Use el formato desplazamiento(base)');return(((op=='lw'?35:43)<<26)|reg(q[2])<<21|reg(a[0])<<16|imm(q[1]))>>>0}
 if(op=='beq'){need(a,3);if(!(a[2] in lab))throw Error('Etiqueta no definida: '+a[2]);return(4<<26|reg(a[0])<<21|reg(a[1])<<16|(((lab[a[2]]-(pc+4))/4)&0xffff))>>>0}
 if(op=='j'){need(a,1);if(!(a[0] in lab))throw Error('Etiqueta no definida: '+a[0]);return(2<<26|(lab[a[0]]>>2))>>>0}
 throw Error('Instrucción no soportada: '+op)}
function asm(src){const items=[],lab={};let pc=0;
 src.split('\n').forEach((l,i)=>{l=l.replace(/#.*/,'').trim();let m;while((m=l.match(/^(\w+):\s*(.*)$/))){lab[m[1]]=pc;l=m[2]}if(l){items.push({l,i:i+1,pc});pc+=4}});
 return items.map(it=>{try{return enc(it,lab)}catch(e){throw Error('Línea '+it.i+': '+e.message)}})}
const fields=w=>({op:w>>>26,rs:w>>>21&31,rt:w>>>16&31,rd:w>>>11&31,sh:w>>>6&31,fn:w&63,im:(w<<16)>>16,ad:w&0x3ffffff});
function dis(w){const f=fields(w),n=i=>'$'+nm[i];if(w==0)return'nop';
 if(f.op==0)return FNR[f.fn]?`${FNR[f.fn]} ${n(f.rd)}, ${n(f.rs)}, ${n(f.rt)}`:'?';
 if(f.op==8)return`addi ${n(f.rt)}, ${n(f.rs)}, ${f.im}`;
 if(f.op==35||f.op==43)return`${f.op==35?'lw':'sw'} ${n(f.rt)}, ${f.im}(${n(f.rs)})`;
 if(f.op==4)return`beq ${n(f.rs)}, ${n(f.rt)}, ${f.im}`;if(f.op==2)return`j ${hx(f.ad<<2)}`;return'?'}
const EX={'Suma 1..5':`# Suma 1..5 y guarda el resultado en memoria[0]
      addi $t0, $zero, 5    # contador
      addi $t1, $zero, 0    # acumulador
loop: add  $t1, $t1, $t0
      addi $t0, $t0, -1
      beq  $t0, $zero, fin
      j    loop
fin:  sw   $t1, 0($zero)
      lw   $t2, 0($zero)`,
'Lógica y slt':`addi $t0, $zero, 12
addi $t1, $zero, 10
and  $t2, $t0, $t1
or   $t3, $t0, $t1
slt  $t4, $t1, $t0
sub  $t5, $t1, $t0`,
'Arreglo en memoria':`# Guarda 1,2,3,4 en memoria[0..3]
      addi $t0, $zero, 1
      addi $t1, $zero, 0
      addi $t2, $zero, 5
loop: sw   $t0, 0($t1)
      addi $t0, $t0, 1
      addi $t1, $t1, 4
      beq  $t0, $t2, fin
      j    loop
fin:  lw   $s0, 12($zero)`};
let prog=[],S,log=[],timer=null;
const SIGS=['RegDst','RegWrite','ALUSrcA','ALUSrcB','ALUOp','MemRead','MemWrite','MemtoReg','IorD','IRWrite','PCWrite','PCWriteCond','PCSource'];
function reset(){S={pc:0,r:Array(32).fill(0),m:Array(64).fill(0),ir:0,A:0,B:0,out:0,mdr:0,tgt:0,st:0,cyc:0,ins:0,halt:false,v:null,cr:[],cm:[]};log=[]}
function say(t){log.unshift(t);if(log.length>300)log.pop()}
function step(){if(S.halt)return;
 if(S.st==0&&S.pc>=prog.length*4){S.halt=true;S.v=null;say('Fin: el PC salió del código');return}
 const st=S.st,sg={},P=[],C=[];let f,by=null,bl='',ms='',nx=0;S.cr=[];S.cm=[];
 const wr=(i,v)=>{if(i){C.push(`$${nm[i]}: ${S.r[i]} → ${v}`);S.cr.push(i);S.r[i]=v}};
 if(st==0){const w=prog[S.pc/4],o=S.pc;by=[w>>>24,w>>>16,w>>>8,w].map(h2);bl='Bytes leídos @'+hx(o);S.ir=w;S.pc=o+4;f=fields(w);
  Object.assign(sg,{IorD:0,MemRead:1,IRWrite:1,ALUSrcA:0,ALUSrcB:'01',ALUOp:'add',PCWrite:1,PCSource:'00'});
  P.push(['pc_im',hx(o)],['im_ir',hx(w)],['pc_alu',hx(o)+' + 4'],['alu_pc',hx(S.pc)]);ms=`IR ← ${hx(w)} (${dis(w)}); PC ← ${hx(S.pc)}`;nx=1}
 else{f=fields(S.ir);const op=f.op;
  if(st==1){S.A=S.r[f.rs];S.B=S.r[f.rt];S.tgt=S.out=(S.pc+(f.im<<2))>>>0;
   Object.assign(sg,{ALUSrcA:0,ALUSrcB:'11',ALUOp:'add'});
   P.push(['ir_rf',`$${nm[f.rs]},$${nm[f.rt]}`],['ir_se',f.im],['rf_a',S.A],['rf_b',S.B],['pc_alu',hx(S.pc)],['se_alu',f.im<<2],['alu_out',hx(S.tgt)]);ms=`A ← ${S.A}; B ← ${S.B}; ALUOut ← destino de salto ${hx(S.tgt)}`;nx=2}
  else if(st==2){
   if(op==0){const{A,B}=S,fn=f.fn;S.out=fn==32?(A+B)|0:fn==34?(A-B)|0:fn==36?A&B:fn==37?A|B:A<B?1:0;
    Object.assign(sg,{ALUSrcA:1,ALUSrcB:'00',ALUOp:'10'});P.push(['a_alu',A],['b_alu',B],['alu_out',S.out]);ms=`ALUOut ← ${A} ${FNR[fn]} ${B} = ${S.out}`;nx=4}
   else if(op==8||op==35||op==43){S.out=(S.A+f.im)|0;Object.assign(sg,{ALUSrcA:1,ALUSrcB:'10',ALUOp:'add'});P.push(['a_alu',S.A],['se_alu',f.im],['alu_out',S.out]);ms=`ALUOut ← ${S.A} + ${f.im} = ${S.out}`;nx=op==8?4:3}
   else if(op==4){const z=S.A==S.B;Object.assign(sg,{ALUSrcA:1,ALUSrcB:'00',ALUOp:'sub',PCWriteCond:1,PCSource:'01'});P.push(['a_alu',S.A],['b_alu',S.B]);
    if(z){S.pc=S.tgt;P.push(['alu_pc',hx(S.pc)])}ms=z?`A = B: salto tomado, PC ← ${hx(S.pc)}`:'A ≠ B: salto no tomado';S.ins++}
   else if(op==2){S.pc=((S.pc&0xf0000000)|(f.ad<<2))>>>0;Object.assign(sg,{PCWrite:1,PCSource:'10'});P.push(['alu_pc',hx(S.pc)]);ms=`PC ← ${hx(S.pc)}`;S.ins++}
   else{S.halt=true;ms='Opcode no soportado'}}
  else if(st==3){const ad=S.out;if(ad<0||ad%4||ad>=256){S.halt=true;ms='Dirección de memoria inválida: '+ad}
   else if(op==35){S.mdr=S.m[ad/4];const w=S.mdr;by=[w>>>24,w>>>16,w>>>8,w].map(h2);bl='Bytes leídos @'+hx(ad);Object.assign(sg,{IorD:1,MemRead:1});P.push(['out_dm','dir '+hx(ad)],['dm_mdr',S.mdr]);ms=`MDR ← Mem[${hx(ad)}] = ${S.mdr}`;nx=4}
   else{C.push(`mem[${hx(ad)}]: ${S.m[ad/4]} → ${S.B}`);S.cm.push(ad/4);S.m[ad/4]=S.B;Object.assign(sg,{IorD:1,MemWrite:1});P.push(['out_dm',`dir ${hx(ad)} dato ${S.B}`]);ms=`Mem[${hx(ad)}] ← ${S.B}`;S.ins++}}
  else{if(op==0){wr(f.rd,S.out);Object.assign(sg,{RegDst:1,RegWrite:1,MemtoReg:0});P.push(['out_rf',S.out]);ms=`$${nm[f.rd]} ← ${S.out}`}
   else if(op==8){wr(f.rt,S.out);Object.assign(sg,{RegDst:0,RegWrite:1,MemtoReg:0});P.push(['out_rf',S.out]);ms=`$${nm[f.rt]} ← ${S.out}`}
   else{wr(f.rt,S.mdr);Object.assign(sg,{RegDst:0,RegWrite:1,MemtoReg:1});P.push(['mdr_rf',S.mdr]);ms=`$${nm[f.rt]} ← ${S.mdr}`}S.ins++}}
 S.cyc++;S.v={st,by,bl,f,sg,P,C,ms,w:S.ir};say(`#${S.cyc} ${['IF','ID','EX','MEM','WB'][st]} · ${ms}`);
 if(!S.halt)S.st=nx}
const BK={PC:[20,150,56,44,'PC'],IM:[110,130,92,84,'Mem. instr.'],IR:[240,150,52,44,'IR'],CU:[240,40,110,44,'Control'],RF:[340,130,96,84,'Registros'],SE:[340,246,96,40,'Ext. signo'],A:[480,130,46,30,'A'],B:[480,184,46,30,'B'],ALU:[570,136,70,76,'ALU'],OUT:[690,136,64,40,'ALUOut'],DM:[690,230,100,70,'Mem. datos'],MDR:[820,236,60,40,'MDR']};
const ED=[['pc_im','PC','IM',0],['im_ir','IM','IR',0],['ir_rf','IR','RF',0],['ir_se','IR','SE',0],['rf_a','RF','A',0],['rf_b','RF','B',0],['a_alu','A','ALU',0],['b_alu','B','ALU',0],['se_alu','SE','ALU',0],['pc_alu','PC','ALU',-150],['alu_out','ALU','OUT',0],['out_dm','OUT','DM',0],['dm_mdr','DM','MDR',0],['alu_pc','ALU','PC',-330],['out_rf','OUT','RF',90],['mdr_rf','MDR','RF',-190]];
const ctr=k=>{const b=BK[k];return[b[0]+b[2]/2,b[1]+b[3]/2]};
function drawDg(){const act={};(S.v?S.v.P:[]).forEach(([k,v])=>act[k]=v);const on=new Set();let e='',t='';
 ED.forEach(([id,a,b,c])=>{const[x1,y1]=ctr(a),[x2,y2]=ctr(b),dx=x2-x1,dy=y2-y1,L=Math.hypot(dx,dy),mx=(x1+x2)/2-dy/L*c,my=(y1+y2)/2+dx/L*c,a1=id in act;
  if(a1){on.add(a);on.add(b)}const p=`M${x1} ${y1}Q${mx} ${my} ${x2} ${y2}`;e+=`<path class="ed${a1?' on':''}" d="${p}"/>`;
  if(a1)t+=`<text class="ev" x="${(x1+2*mx+x2)/4}" y="${(y1+2*my+y2)/4-5}" text-anchor="middle">${act[id]}</text>`});
 const vals={PC:hx(S.pc),IR:hx(S.ir),A:S.A,B:S.B,OUT:S.out,MDR:S.mdr};
 let bs='';for(const k in BK){const[x,y,w,h,l]=BK[k];bs+=`<rect class="bk${on.has(k)?' on':''}" x="${x}" y="${y}" width="${w}" height="${h}" rx="5"/><text class="lb" x="${x+w/2}" y="${y+16}" text-anchor="middle">${l}</text>`;
  if(k in vals)bs+=`<text x="${x+w/2}" y="${y+h-6}" text-anchor="middle" font-size="${String(vals[k]).length>8?8:10}">${vals[k]}</text>`}
 $('dg').innerHTML=e+bs+t+'<path class="ed" stroke-dasharray="4" d="M295 150L295 84"/>'}
function render(){const v=S.v;drawDg();
 $('stg').innerHTML=['IF','ID','EX','MEM','WB'].map((n,i)=>`<span class="${v&&v.st==i?'on':!S.halt&&S.st==i?'nx':''}">${n}</span>`).join('');
 $('cy').textContent=S.cyc;$('ni').textContent=S.ins;$('pc').textContent=hx(S.pc);
 $('by').textContent=v&&v.by?v.bl+': '+v.by.join(' '):'Bytes leídos: —';
 if(v&&v.f){const f=v.f,b=(n,l)=>((n>>>0).toString(2).padStart(l,'0')),t=f.op==0?[['op',f.op,6],['rs',f.rs,5],['rt',f.rt,5],['rd',f.rd,5],['shamt',f.sh,5],['funct',f.fn,6]]:f.op==2?[['op',f.op,6],['addr',f.ad,26]]:[['op',f.op,6],['rs',f.rs,5],['rt',f.rt,5],['imm',f.im&0xffff,16]];
  $('fd').innerHTML=t.map(([n,x,l])=>`<div><b>${n}</b>${b(x,l)}<br>${n=='imm'?f.im:x}</div>`).join('');$('dsm').textContent=`${f.op==0?'Tipo R':f.op==2?'Tipo J':'Tipo I'} · ${hx(v.w)} · ${dis(v.w)}`}
 else{$('fd').innerHTML='';$('dsm').textContent='Avance una etapa para ver la instrucción.'}
 $('sg').innerHTML=SIGS.map(n=>{const x=v?v.sg[n]:undefined;return`<span class="${x!==undefined&&x!==0?'a':''}">${n}=${x===undefined?0:x}</span>`}).join('');
 $('pa').innerHTML=v?v.P.map(([k,x])=>{const e=ED.find(q=>q[0]==k);return`<tr><td>${e[1]} → ${e[2]}</td><td class="v">${x}</td></tr>`}).join(''):'<tr><td>Sin actividad</td></tr>';
 $('bf').innerHTML=[['PC',hx(S.pc)],['IR',hx(S.ir)],['A',S.A],['B',S.B],['ALUOut',S.out],['MDR',S.mdr]].map(([a,b])=>`<tr><td>${a}</td><td class="v">${b}</td></tr>`).join('');
 $('rg').innerHTML=S.r.map((x,i)=>`<div class="${S.cr.includes(i)?'ch':''}"><span>$${nm[i]}</span><span>${x}</span></div>`).join('');
 $('mm').innerHTML=S.m.map((x,i)=>`<div class="${S.cm.includes(i)?'ch':''}"><span>${i*4}</span><span>${x}</span></div>`).join('');
 $('chg').textContent=v&&v.C.length?v.C.join('  |  '):'';$('lg').innerHTML=log.map(x=>`<div>${x}</div>`).join('');
 $('im').innerHTML='<tr><th>Dir.</th><th>Hex</th><th>Instrucción</th></tr>'+prog.map((w,i)=>`<tr class="${i*4==S.pc&&!S.halt?'cur':''}"><td class="v">${i*4}</td><td class="v">${hx(w)}</td><td class="v">${dis(w)}</td></tr>`).join('');
 if(S.halt&&!timer)$('msg').innerHTML='<span class="ok">Ejecución terminada.</span>'}
function stop(){clearInterval(timer);timer=null;$('bRun').textContent='Ejecutar'}
function doAsm(){stop();try{prog=asm($('src').value);reset();$('msg').innerHTML=`<span class="ok">Ensamblado: ${prog.length} instrucciones.</span>`}catch(e){$('msg').innerHTML=`<span class="err">${e.message}</span>`}render()}
$('bAsm').onclick=doAsm;$('bRst').onclick=()=>{stop();reset();$('msg').textContent='Estado reiniciado.';render()};
$('bStg').onclick=()=>{stop();step();render()};
$('bIns').onclick=()=>{stop();do step();while(!S.halt&&S.st!=0);render()};
$('bRun').onclick=()=>{if(timer)return stop();if(S.halt)reset();$('bRun').textContent='Pausa';timer=setInterval(()=>{if(S.halt||S.cyc>20000){stop();render();return}step();render()},+$('spd').value)};
$('spd').oninput=()=>{if(timer){clearInterval(timer);timer=null;$('bRun').click()}};
$('ex').innerHTML=Object.keys(EX).map(k=>`<option>${k}</option>`).join('');$('ex').onchange=()=>{$('src').value=EX[$('ex').value];doAsm()};
$('fl').onchange=e=>{const f=e.target.files[0];if(f)f.text().then(t=>{$('src').value=t;doAsm()})};
function exec(src){const p=prog,s=S,l=log;try{prog=asm(src);reset();while(!S.halt&&S.cyc<20000)step();return S}finally{const r=S;prog=p;S=s;log=l;}}
const TESTS=[['Suma 1..5: $t1, $t2 y mem[0] valen 15',EX['Suma 1..5'],s=>s.r[9]==15&&s.r[10]==15&&s.m[0]==15],
['Lógica y slt: and=8, or=14, slt=1, sub=−2',EX['Lógica y slt'],s=>s.r[10]==8&&s.r[11]==14&&s.r[12]==1&&s.r[13]==-2],
['Arreglo: mem[0..3]=1,2,3,4 y $s0=4',EX['Arreglo en memoria'],s=>s.m.slice(0,4).join()=='1,2,3,4'&&s.r[16]==4],
['beq tomado salta la instrucción siguiente',`addi $t0,$zero,7
sw $t0,8($zero)
lw $t1,8($zero)
beq $t0,$t1,ok
addi $t2,$zero,99
ok: addi $t3,$zero,1`,s=>s.m[2]==7&&s.r[9]==7&&s.r[10]==0&&s.r[11]==1],
['$zero no se modifica','addi $zero,$zero,5',s=>s.r[0]==0],
['Ciclos: R=4, lw=5, sw=4, beq=3, j=3 (total 23)',`add $t0,$t0,$t0
lw $t1,0($zero)
sw $t1,4($zero)
beq $zero,$zero,a
a: j b
b: add $t0,$t0,$t0`,s=>s.cyc==23],
['Error: etiqueta inexistente se reporta','j nada',null]];
$('bTest').onclick=()=>{$('tr').innerHTML=TESTS.map(([n,src,fn])=>{let ok;try{const s=exec(src);ok=fn?fn(s):false}catch(e){ok=!fn}return`<div class="${ok?'ok':'err'}">${ok?'✔':'✘'} ${n}</div>`}).join('')};
$('src').value=EX['Suma 1..5'];doAsm();
</script></body></html>
