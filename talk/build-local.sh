#!/bin/sh
# Assemble project/ into present.html: local player with slide sidebar, full / windowed modes.
cd "$(dirname "$0")"
python3 tools/gen_brain.py >/dev/null
ORDER=$(python3 -c "import json;print(' '.join(json.load(open('project/deck.json'))['order']))")
{
echo '<!doctype html><html><head><meta charset="utf-8"><title>How to build an agentic GTM system</title>'
echo '<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@300..700&family=Geist+Mono:wght@400;500&family=Instrument+Serif:ital@0;1&display=swap">'
cat <<'CSS'
<style>
*{margin:0}
html,body{height:100%;overflow:hidden}
body{font:32px/1.2 sans-serif;background:#E6E6E2}
body.full{background:#F7F7F5}
body>section{position:absolute!important;left:0;top:0;width:1920px!important;height:1080px!important;overflow:hidden;box-sizing:border-box;transform-origin:0 0;display:none!important}
body:not(.full)>section{box-shadow:0 1px 2px rgba(0,0,0,.06),0 8px 32px rgba(0,0,0,.08)}
body>section.cur{display:flex!important}
aside{display:none!important}
#brain .row{cursor:pointer}#brain .row:hover{background:#F2F2EF}#brain .row.sel{background:#EEEEEB}#brain .doc,#brain .tree{overflow:auto!important}
h1{font-size:96px;font-weight:600}h2{font-size:64px;font-weight:600}h3{font-size:44px;font-weight:600}

/* player chrome */
#nav{position:fixed;left:0;top:0;bottom:0;z-index:10;background:#F7F7F5;border-right:1px solid #DEDEDA;font-family:'Geist',Arial,sans-serif;display:flex;flex-direction:column;overflow:hidden;transition:width .2s ease,transform .2s ease}
#nav .head{font-family:'Geist Mono',monospace;font-size:11px;color:#76767E;padding:20px 20px 12px;white-space:nowrap;letter-spacing:.5px}
#nav ol{list-style:none;padding:0 8px;overflow-y:auto;flex:1}
#nav li{display:flex;gap:12px;align-items:baseline;padding:8px 12px;cursor:pointer;color:#1C1C21;font-size:13px;white-space:nowrap}
#nav li .n{font-family:'Geist Mono',monospace;font-size:11px;color:#76767E;width:20px;flex:none}
#nav li .t{overflow:hidden;text-overflow:ellipsis}
#nav li:hover{background:#EEEEEB}
#nav li.detour .t{color:#76767E}#nav li.detour .t::before{content:'↳ '}
[data-goto]{cursor:pointer}.back a:hover{background:#1C1C21!important;color:#FCFCFB!important}
#nav li.cur{background:#1C1C21;color:#FCFCFB}
#nav li.cur .n{color:#A3A3AA}
/* windowed: collapsed rail, expands on hover */
body:not(.full) #nav{width:52px}
body:not(.full) #nav.wide{width:280px}
body:not(.full) #nav:not(.wide) .t,body:not(.full) #nav:not(.wide) .head{opacity:0}
/* full: hidden, opened by button */
body.full #nav{width:280px;transform:translateX(-100%)}
body.full #nav.wide{transform:none}
body>section{transition:transform .2s ease}
#ctrl{position:fixed;left:12px;bottom:12px;z-index:11;display:flex;gap:4px;opacity:.35;transition:opacity .2s}
#ctrl:hover{opacity:1}
#ctrl button{width:28px;height:28px;border:1px solid #1C1C21;background:#FCFCFB;color:#1C1C21;font:13px 'Geist Mono',monospace;cursor:pointer;display:flex;align-items:center;justify-content:center;padding:0}
#ctrl button:hover{background:#1C1C21;color:#FCFCFB}
#count{position:fixed;right:16px;bottom:14px;font:11px 'Geist Mono',monospace;color:#76767E;z-index:11}
body.full #count{opacity:0}
</style>
CSS
echo '<style>'; cat project/deck.css; echo '</style></head><body>'
for s in $ORDER; do [ -f "project/slides/$s.html" ] && sed -e "s#/_blob/e5aba3ebd9a31c8c094ee564e5d79fc2#project/images/lemlist-logo.svg#g" -e "s#/_blob/6040ae0d78a4c1e45d5ac4eaea450155#project/images/claude.svg#g" -e "s#/_blob/9af052a50213d8c47b1ede97b8e09e4d#project/images/lemlist-plugin-full.png#g" -e "s#/_blob/640ae938524fdec86d4952e710de67dd#project/images/scheduled-tasks.png#g" -e "s#/_blob/1c87302f7d8ef07aac5e8dc23820eda7#project/images/qr-template.svg#g" "project/slides/$s.html"; done
cat <<'JS'
<nav id="nav"><p class="head">SLIDES</p><ol id="list"></ol></nav>
<div id="ctrl"><button id="bSide" title="Slides (S)">☰</button><button id="bMode" title="Fullscreen / windowed (W)">⤢</button></div>
<p id="count"></p>
<script>
const S=[...document.querySelectorAll('body>section')],nav=document.getElementById('nav'),list=document.getElementById('list');
let i=Math.max(0,(+location.hash.slice(1)||1)-1);
S.forEach((s,j)=>{const h=s.querySelector('h1,h2');const li=document.createElement('li');
li.innerHTML='<span class="n">'+String(j+1).padStart(2,'0')+'</span><span class="t"></span>';
if(s.hidden)li.classList.add('detour');li.querySelector('.t').textContent=h?h.innerHTML.replace(/<br\s*\/?>/g,' ').replace(/<[^>]+>/g,'').replace(/\s+/g,' ').trim():s.id;li.onclick=()=>show(j);list.appendChild(li)});
function fit(){const full=document.body.classList.contains('full');
const wide=nav.classList.contains('wide'),M=full?0:40,L=(wide?280:(full?0:52))+(full&&!wide?0:40),W=innerWidth-L-M,H=innerHeight-2*M,k=Math.min(W/1920,H/1080);
const x=L+(W-1920*k)/2,y=M+(H-1080*k)/2;S.forEach(s=>s.style.transform=`translate(${x}px,${y}px) scale(${k})`)}
function groups(s){const F=[...s.querySelectorAll('.fragment')],k=[...new Set(F.map(f=>+(f.dataset.fragmentIndex||0)))].sort((a,b)=>a-b);return k.map(x=>F.filter(f=>+(f.dataset.fragmentIndex||0)===x))}
function setFrags(s,all){s.querySelectorAll('.fragment').forEach(f=>f.classList.toggle('visible',all))}
function step(d){let j=i+d;while(S[j]&&S[j].hidden)j+=d;return S[j]?j:-1}
function next(){const g=groups(S[i]).find(g=>!g[0].classList.contains('visible'));if(g)g.forEach(f=>f.classList.add('visible'));else{const j=step(1);if(j>=0)show(j)}}
function prev(){const g=groups(S[i]).reverse().find(g=>g[0].classList.contains('visible'));if(g)g.forEach(f=>f.classList.remove('visible'));else{const j=step(-1);if(j>=0)show(j,true)}}
function show(n,end){i=Math.max(0,Math.min(S.length-1,n));setFrags(S[i],!!end);S.forEach((s,j)=>s.classList.toggle('cur',j===i));
[...list.children].forEach((li,j)=>li.classList.toggle('cur',j===i));history.replaceState(null,'','#'+(i+1));
document.getElementById('count').textContent=(i+1)+' / '+S.length}
function setMode(full){document.body.classList.toggle('full',full);pinned=false;nav.classList.remove('wide');
document.getElementById('bMode').textContent=full?'⤡':'⤢';localStorage.setItem('deckFull',full?'1':'0');fit()}
let pinned=false;function setWide(w){nav.classList.toggle('wide',w);fit()}
function togglePin(){pinned=!pinned;setWide(pinned)}
nav.addEventListener('mouseenter',()=>{if(!document.body.classList.contains('full'))setWide(true)});
nav.addEventListener('mouseleave',()=>{if(!pinned)setWide(false)});
document.getElementById('bSide').onclick=togglePin;
document.getElementById('bMode').onclick=()=>setMode(!document.body.classList.contains('full'));
addEventListener('resize',fit);
S.forEach(s=>s.addEventListener('click',e=>{const g=e.target.closest('[data-goto]');if(g){e.preventDefault();const j=S.findIndex(x=>x.id===g.dataset.goto);if(j>=0)show(j,true);return}if(!e.target.closest('a,button,[data-interactive]'))next()}));
addEventListener('keydown',e=>{if(e.target.closest&&e.target.closest('input,textarea'))return;
if(['ArrowRight','ArrowDown',' ','PageDown','Enter'].includes(e.key)){e.preventDefault();next()}
if(['ArrowLeft','ArrowUp','PageUp','Backspace'].includes(e.key)){e.preventDefault();prev()}
if(e.key==='s')togglePin();if(e.key==='w')setMode(!document.body.classList.contains('full'));
if(e.key==='f')document.documentElement.requestFullscreen();if(e.key==='Escape'){pinned=false;setWide(false)}});
setMode(localStorage.getItem('deckFull')!=='0');show(i);
</script>
JS
echo '<script>window.BRAIN='; cat brain.json; echo ';</script><script>'; cat tools/explorer.js; echo '</script>'
cat <<'ZOOM'
<div id="zoom" style="display:none;position:fixed;inset:0;z-index:99;align-items:center;justify-content:center;cursor:zoom-out"><div class="zbg"></div><img></div>
<style>[data-zoom]{cursor:zoom-in}
#zoom .zbg{position:absolute;inset:0;background:rgba(28,28,33,.82);opacity:0;transition:opacity 450ms ease}
#zoom.on .zbg{opacity:1}
#zoom img{position:relative;max-width:92vw;max-height:92vh;box-shadow:0 24px 70px rgba(0,0,0,.35);transform-origin:0 0;transition:transform 550ms cubic-bezier(.2,.75,.2,1)}</style>
<script>(()=>{const z=document.getElementById('zoom'),im=z.querySelector('img');let src=null,busy=false;
function delta(){const t=src.getBoundingClientRect(),f=im.getBoundingClientRect();return `translate(${t.left-f.left}px,${t.top-f.top}px) scale(${t.width/f.width},${t.height/f.height})`}
function open(a){src=a.querySelector('img')||a;im.src=a.getAttribute('href');z.style.display='flex';im.style.transition='none';
 const go=()=>{im.style.transform=delta();im.getBoundingClientRect();im.style.transition='';requestAnimationFrame(()=>{z.classList.add('on');im.style.transform='none'})};
 im.complete?go():im.onload=go}
function close(){if(busy)return;busy=true;z.classList.remove('on');im.style.transform=delta();
 setTimeout(()=>{z.style.display='none';im.style.transform='';busy=false},560)}
document.addEventListener('click',e=>{const a=e.target.closest('[data-zoom]');if(a){e.preventDefault();e.stopPropagation();open(a)}},true);
z.addEventListener('click',e=>{e.stopPropagation();close()});
document.addEventListener('keydown',e=>{if(z.style.display==='flex'){e.stopImmediatePropagation();e.preventDefault();close()}},true)})()</script>
ZOOM
echo '</body></html>'
} > present.html
echo "present.html built"
