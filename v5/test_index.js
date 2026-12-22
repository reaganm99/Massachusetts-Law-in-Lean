// Synthetic DOM regression checks. Run node test_index.js in the v5 directory.
'use strict'
const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict'),path=require('node:path')
const root=path.join(__dirname,'../data')
const html=fs.readFileSync(path.join(root,'index.html'),'utf8')
const scripts=Array.from(html.matchAll(/<script>([\s\S]*?)<\/script>/g))
assert.equal(scripts.length,1)
let active
class Elem {
 constructor(tag){this.tag=tag;this.value='';this.children=[];this.events={};this.offsetTop=70}
 append(child){this.children.push(child)}
 replaceChildren(){this.children=[]}
 get firstChild(){return this.children[0]}
 addEventListener(k,cb){this.events[k]=cb}
 setAttribute(k,v){if(k==='aria-current')active=this;this[k]=v}
 removeAttribute(k){delete this[k]}
 querySelector(q){return this.children.find(c=>c.tag===q)}
}
const parts=Object.fromEntries([...html.matchAll(/id="(\w+)"/g)].map(x=>[x[1],new Elem(x[1])]))
const document={getElementById:id=>parts[id],createElement:t=>new Elem(t),querySelector:q=>active}
vm.runInNewContext(scripts[0][1],{document},{timeout:20000})
const {panel,examples,kind,status,search,list,count,summary}=parts
assert.equal(list.children.length,1)
assert.equal(panel.querySelector('section').querySelector('a').textContent,'MA.Calendar.weekendChanges')
function pick(v,n){
 examples.value=v;examples.events.change.call(examples);assert.equal(list.children.length,n)
}
pick('MA.Witnesses.boundary',2)
pick('inconsistentUnits',1)
pick('434.409',1)
pick('*',2336)
let links=0
for(const b of list.children){
 b.onclick()
 for(const s of panel.children.filter(x=>x.tag==='section')){
  const [code,original]=s.children.filter(x=>x.tag==='details')
  for(const d of [code,original]){
   d.open=true;d.ontoggle();d.ontoggle()
   assert.equal(d.children.length,2)
  }
  const a=s.querySelector('a')
  const [folder,l]=a.href.split('#L')
  const file=path.resolve(root,folder)
  const source=fs.readFileSync(file,'utf8')
  assert.equal(code.querySelector('pre').querySelector('mark').textContent,source.split('\n')[Number(l)-1])
  assert.ok(original.querySelector('pre').textContent.length>0)
  ++links
 }
}
assert.equal(links,2368)
for(const [g,counts] of Object.entries({"": [2336, 1970, 1503, 467, 366], "gl": [615, 452, 283, 169, 163], "cmr": [1488, 1295, 1168, 127, 193], "const": [233, 223, 52, 171, 10]})){
 kind.value=g
 for(const [i,v] of ['','yes','solo','shared','no'].entries()){
  status.value=v;status.events.input()
  assert.equal(count.textContent,counts[i]+' 组')
 }
}
search.value='no such example whatsoever';search.events.input()
assert.equal(list.children.length,0)
for (const [,file] of html.matchAll(/<a href="([^"]+)"/g))assert.ok(fs.existsSync(path.resolve(root,file)),file)
console.log('Synthetic DOM tests passed. 20 filters, 4 quick selections, all '+links+' evidence links and literal Lean lines. '+summary.textContent)
