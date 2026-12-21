"""Offline proof index. Links are relative to the checkpoint, never sent to a server."""
import csv,json,os,sys,re,html
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
import gzip
base=Path('../data')
def read(name):
 with (base/(name+'.csv')).open(encoding='utf-8-sig') as f:return list(csv.DictReader(f))
rows=read('coverage')
groups={x['chapter']:dict(k=x['chapter'],g=x['group'],n=int(x['records']),c=int(x['linked']),e=[]) for x in rows}
modules={}
for r in read('evidence'):
 assert re.fullmatch(r'[a-zA-Z0-9_]+/[a-zA-Z0-9_]+\.lean',r['file'])
 f=r['file']
 if f not in modules:modules[f]=Path(f).read_text().splitlines()
 assert r['theorem'].split('.')[-1] in modules[f][int(r['line'])-1]
 groups[r['chapter']]['e'].append([r[k] for k in ['id','cite','claim','limit','theorem','file','line','url','groups_sharing_proof']])
wanted={r['id'] for r in read('evidence')}
with gzip.open('../sources.jsonl.gz','rt',encoding='utf-8') as inp:
 texts={str(i):t for i,k,c,t,h in map(json.loads,inp) if str(i) in wanted}
assert set(texts)=={x[0] for v in groups.values() for x in v['e']}
body=r"""<!doctype html><html lang="zh"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>麻州法律 · 专题证明检索</title>
<style>
*{box-sizing:border-box}body{margin:auto;max-width:1480px;background:#f3f5f2;color:#183733;font:16px/1.65 -apple-system,BlinkMacSystemFont,"PingFang SC",sans-serif}header{background:#103b39;color:#fff;padding:24px 4%}header p,h1{margin:0}header p{color:#d0e4dd}h1{font:600 26px/1.8 Georgia,serif}nav{padding:15px 4%;display:flex;gap:10px;flex-wrap:wrap;align-items:center}nav>*{font:inherit;border:1px solid #aac4bb;background:white;color:#143733;padding:6px 10px;border-radius:5px}input{flex:1;min-width:220px}main{display:grid;grid-template-columns:34% 1fr;gap:18px;padding:0 4% 22px}aside,article{overflow:auto;height:69vh;background:white;border:1px solid #d9e5de;border-radius:8px}article{padding:16px 24px;overflow-wrap:anywhere}button{display:block;width:100%;cursor:pointer;font:inherit;text-align:left;border:none;color:#243833;background:white;padding:10px 14px;border-bottom:1px solid #dee6e0;overflow-wrap:anywhere}button:hover,button[aria-current=true]{background:#dceee8}button b{float:right;color:#326b59}button.wait b{color:#976027}small{display:block;color:#54726a}a{color:#006d64}h2,h3{line-height:1.45;margin:8px 0}h3{font-size:17px}section{border-top:1px solid #b6cbc2;padding:14px 0}summary{cursor:pointer;color:#176457}pre{white-space:pre-wrap;overflow-wrap:anywhere;background:#f2f5f1;font:14px/1.6 Georgia,serif;padding:12px}footer{padding:0 4% 20px}.lean{position:relative;overflow:auto;max-height:322px;background:#0d302f;color:#edf9f4;font:13px/1.6 ui-monospace,monospace}.lean mark{background:#ffe9a6;color:#251c03}details{margin-top:5px}nav select{max-width:100%}p{margin:8px 0}@media(max-width:760px){main{grid-template-columns:1fr}aside{height:28vh}article{height:auto}nav{gap:4px}}
</style>
<header><h1>麻州法律 · Lean 专题证明</h1><p id="summary"></p><p>同一定理可以涉及多组。已登记内容含历史文本、条件命题和算例。整条语义验收为 0。</p></header>
<nav><select id="kind" aria-label="法源"><option value="">全部法源</option><option value="gl">成文法</option><option value="cmr">行政法规</option><option value="const">州宪法</option></select><select id="status" aria-label="状态"><option value="">所有分组</option><option value="yes">有专题</option><option value="solo">有单组定理</option><option value="shared">仅跨组定理</option><option value="no">待登记</option></select><input id="search" type="search" placeholder="条号、定理名、关键词或章路径" aria-label="检索"><select id="examples" aria-label="快速定位"><option value="">快速定位</option><option value="weekendChanges">周末顺延与决定期限</option><option value="MA.Witnesses.boundary">照护授权见证人年龄</option><option value="inconsistentUnits">坡度单位换算</option><option value="434.409">复议期限</option><option value="*">清空筛选</option></select><span id="count"></span></nav>
<main><aside id="list"></aside><article id="panel"></article></main>
<footer><a href="coverage.csv">逐组核对表</a>　<a href="evidence.csv">逐命题证据</a>　<a href="inventory.csv">全库台账</a></footer>
<script>
'use strict';
const [data,txt,src]=DATA_HERE;
const el=id=>document.getElementById(id),label={gl:'成文法',cmr:'行政法规',const:'州宪法'};
function put(parent,tag,text){let e=document.createElement(tag);e.textContent=text;parent.append(e);return e}
function short(r){return r.k.replace('us-ma/','').replace('cmr/title-','').replace('/chapter-',' CMR ').replace(/^gl.* CMR /,'M.G.L. c. ').replace('const/','宪法 ')}
function profile(r){return !r.e.length?'no':r.e.some(x=>Number(x[8])===1)?'solo':'shared'}
function show(r,b){
 let a=el('panel');a.replaceChildren();a.scrollTop=0;
 let old=document.querySelector('[aria-current=true]');if(old)old.removeAttribute('aria-current');
 if(!r){put(a,'p','没有匹配项目。');return}b.setAttribute('aria-current','true');
 put(a,'h2',short(r));put(a,'small',r.k+' · '+r.c+' / '+r.n+' 个非空来源单元有关联命题');
 if(!r.e.length)put(a,'p','尚无通过专题登记的命题。详见全库台账。');
 let word=el('search').value.trim().toLowerCase();
 let hit=e=>!!word && e.slice(0,6).join(' ').toLowerCase().includes(word);
 let sorted=[...r.e].sort((a,b)=>Number(hit(b))-Number(hit(a)));
 for(let [id,c,claim,lim,t,f,line,url,shared] of sorted){
 let s=put(a,'section','');put(s,'small',c+' · #'+id);put(s,'h3',claim);put(s,'p','范围与限制　'+lim);
 put(s,'a',t).href='../v5/'+f+'#L'+line;
 put(s,'small',f+' 第 '+line+' 行 · 共涉及 '+shared+' 组');
 if(/^https?:/.test(url)){let u=put(s,'a','法源链接');u.href=url;u.target='_blank';u.rel='noopener noreferrer'}
 let code=put(s,'details','');put(code,'summary','在此查看 Lean 源码');
 code.ontoggle=()=>{
  if(!code.open||code.querySelector('pre'))return;
  let lines=src[f],at=Number(line)-1,box=put(code,'pre','');
  box.className='lean';
  put(box,'span',lines.slice(0,at).join('\n')+'\n');
  let mark=put(box,'mark',lines[at]);
  put(box,'span','\n'+lines.slice(at+1).join('\n'));
  box.scrollTop=Math.max(0,mark.offsetTop-24);
 };
 let detail=put(s,'details','');put(detail,'summary','查阅项目原文快照');detail.ontoggle=()=>{if(detail.open&&!detail.querySelector('pre'))put(detail,'pre',txt[id])};
 }}
let items=data.map(r=>[r,(r.k+' '+short(r)+' '+r.e.map(t=>t.slice(0,6).join(' ')).join(' ')).toLowerCase()]);
function refresh(){
 let key=el('search').value.toLowerCase().trim(),g=el('kind').value,h=el('status').value;
 let matched=items.filter(([r,s])=>(!g||g===r.g)&&(!h||(h==='yes'?r.c>0:profile(r)===h))&&s.includes(key));
 let l=el('list');l.replaceChildren();l.scrollTop=0;el('count').textContent=matched.length+' 组';
 for(let [r] of matched){let b=put(l,'button','');put(b,'b',({no:'待登记',solo:'有单组定理',shared:'仅跨组定理'})[profile(r)]);if(!r.c)b.className='wait';put(b,'span',short(r));put(b,'small',label[r.g]+' · '+r.c+'/'+r.n+' 来源单元');b.onclick=()=>show(r,b)}
 show(matched[0]?.[0],l.firstChild)}
el('summary').textContent=data.filter(r=>r.c).length+' / '+data.length+' 组 · '+Object.keys(txt).length+' 个关联来源单元 · '+new Set(data.flatMap(r=>r.e.map(x=>x[4]))).size+' 项登记定理 · '+data.filter(r=>profile(r)==='solo').length+' 组有单组定理 · '+data.filter(r=>profile(r)==='shared').length+' 组仅有跨组定理';
for(let k of ['kind','status','search'])el(k).addEventListener('input',refresh);
el('examples').addEventListener('change',function(){
 if(!this.value)return;
 el('search').value=this.value==='*'?'':this.value;
 el('status').value='';el('kind').value='';this.value='';refresh()
});
el('search').value='weekendChanges';refresh();
</script></html>"""
payload=json.dumps([list(groups.values()),texts,modules],ensure_ascii=False,separators=(',',':')).replace('<',r'\u003c')
(base/'index.html').write_text(body.replace('DATA_HERE',payload))
print(len(rows),len(texts),len(body),len(payload))
