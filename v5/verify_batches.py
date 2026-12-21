"""Rebuild independent flat Lean modules in temporary directories, excluding stale oleans."""
import csv,sys,re,os,subprocess,hashlib,json,tempfile,shutil,collections
from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
os.chdir(Path(__file__).resolve().parent)
if not __debug__:raise SystemExit("Do not disable assertions")
lean=shutil.which(os.getenv('LEAN','lean'))
if not lean:raise SystemExit("Put Lean 4.24.0 on PATH")
folders=sorted([p for p in Path('.').iterdir() if p.is_dir() and any(p.glob('*.lean')) and not p.name.startswith('.')])
def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def process(src):
 rows=[];report=[];theorems=[]
 with tempfile.TemporaryDirectory() as tmp:
  root=Path(tmp);todo={}
  for path in sorted(src.glob('*.lean')):
   shutil.copyfile(path,root/path.name)
   t=path.read_text()
   todo[path.stem]=set(re.findall(r'^import\s+(\w+)',t,re.M))
  while todo:
   ready=[n for n,imports in todo.items() if not (imports & set(todo))]
   assert ready,'circular dependencies'
   for name in ready:
    path=root/(name+'.lean')
    t=path.read_text()
    result=subprocess.run([lean,'-j2','-DwarningAsError=true','-o',name+'.olean',name+'.lean'],cwd=tmp,env=dict(os.environ,LEAN_PATH=tmp),capture_output=True,text=True)
    log=result.stdout+result.stderr
    report.append('== '+path.name+' ==\n'+log)
    if result.returncode or 'sorryAx' in log:raise RuntimeError(str(src)+'/'+path.name+'\n'+log[:900])
    reports=re.findall(r"^'([^']+)' (?:depends on axioms|does not depend on any axioms)",log,re.M)
    decl=re.findall(r'^(?:theorem|lemma)\s+([^\s:(]+)',t,re.M)
    assert collections.Counter(x.split('.')[-1] for x in reports)==collections.Counter(decl),(src,name,decl,reports)
    assert not re.search(r'^\s*(?:axiom|sorry|admit)\b',t,re.M)
    theorems+=reports
    assert digest(path)==digest(src/path.name)
    rows.append([src.name,path.name,len(reports),digest(path)])
    del todo[name]
 return rows,''.join(report),theorems
if __name__=='__main__':
 if sys.argv[1:]:
  folders=[Path(x) for x in sys.argv[1:]]
  assert all(x.parent==Path('.') and any(x.glob('*.lean')) for x in folders)
 dest=Path('logs')/('partial' if sys.argv[1:] else 'all')
 dest.mkdir(parents=True,exist_ok=True)
 inventory=[];names=set();totals={}
 with ThreadPoolExecutor(max_workers=3) as executor:
  for folder,(rows,log,proofs) in zip(folders,executor.map(process,folders)):
   (dest/(folder.name+'.log')).write_text(log)
   assert not names.intersection(proofs) and len(proofs)==len(set(proofs))
   names.update(proofs);inventory+=rows;totals[folder.name]=len(proofs)
 with (dest/'modules.csv').open('w',newline='') as f:
  w=csv.writer(f);w.writerow(['folder','module','reports','sha256']);w.writerows(inventory)
 (dest/'theorems.txt').write_text('\n'.join(sorted(names))+'\n')
 stats=dict(modules=len(inventory),checked_theorem_names=len(names),by_folder=totals,lean=subprocess.check_output([lean,'--version'],text=True).strip())
 (dest/'stats.json').write_text(json.dumps(stats,indent=2))
 print(stats)
