// Local player only: makes the Second Brain explorer on the "brain" slide clickable.
(function(){
const B=window.BRAIN;if(!B)return;
const ex=document.querySelector('#brain .explorer');if(!ex)return;
const open=new Set(B.open);let sel=B.sel;
const FOLDER=ex.querySelector('.row.dir .ico').outerHTML, FILE=(ex.querySelector('.row:not(.dir) .ico')||{}).outerHTML;
const esc=t=>t.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;');
const inline=t=>esc(t).replace(/\*\*(.+?)\*\*/g,'<b>$1</b>').replace(/\*(.+?)\*/g,'<i>$1</i>');
function md(src){let out='',lst=[];const flush=()=>{if(lst.length){out+='<ul class="md-ul">'+lst.map(x=>'<li>'+x+'</li>').join('')+'</ul>';lst=[]}};
for(const line of src.split('\n')){if(line.startsWith('- ')){lst.push(inline(line.slice(2)));continue}flush();
if(line.startsWith('# '))out+='<h3 class="md-h1">'+inline(line.slice(2))+'</h3>';
else if(line.startsWith('## '))out+='<p class="md-h2">'+inline(line.slice(3))+'</p>';
else if(line.trim())out+='<p class="md-p">'+inline(line)+'</p>'}flush();return out}
const order=Object.keys(B.hints);
function children(prefix){const dirs=new Set(),fs=[];for(const p in B.files){if(!p.startsWith(prefix))continue;const r=p.slice(prefix.length);
if(r.includes('/'))dirs.add(r.split('/')[0]);else fs.push(r)}
fs.sort((a,b)=>(a!=='index.md')-(b!=='index.md')||a.localeCompare(b));
return[[...dirs].sort((a,b)=>(order.indexOf(a)+1||99)-(order.indexOf(b)+1||99)),fs]}
function rows(prefix,depth){let out='';const[dirs,fs]=children(prefix);const pad=12+depth*28;
for(const f of fs){const p=prefix+f;out+=`<div class="row${p===sel?' sel':''}" data-file="${p}" style="padding-left:${pad}px">${FILE}<p class="nm">${f}</p></div>`}
for(const d of dirs){const p=prefix+d;const o=open.has(p);
out+=`<div class="row dir" data-dir="${p}" style="padding-left:${pad}px">${FOLDER}<p class="nm">${d}/</p><p class="hint">${B.hints[d]||''}</p></div>`;
if(o)out+=rows(p+'/',depth+1)}return out}
function render(){ex.querySelector('.tree').innerHTML=`<div class="row dir root" style="padding-left:12px">${FOLDER}<p class="nm">second-brain/</p></div>`+rows('',1);
ex.querySelector('.crumb').textContent=['second-brain',...sel.split('/')].join(' / ');
const doc=ex.querySelector('.doc');doc.innerHTML=md(B.files[sel]);doc.scrollTop=0}
ex.addEventListener('click',e=>{e.stopPropagation();const r=e.target.closest('.row');if(!r)return;
if(r.dataset.dir){open.has(r.dataset.dir)?open.delete(r.dataset.dir):open.add(r.dataset.dir);render()}
else if(r.dataset.file){sel=r.dataset.file;render()}});
render();
})();
