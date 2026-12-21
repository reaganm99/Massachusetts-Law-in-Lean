import csv,sys,os,subprocess,concurrent.futures,json,re,hashlib
from pathlib import Path
os.chdir(Path(__file__).resolve().parent)
os.environ['LEAN_PATH']=str(Path.cwd())
L=os.getenv('LEAN','lean')
def call(file,*args):
 r=subprocess.run([L,'-j2','-DwarningAsError=true',*args,str(file)],text=True,capture_output=True)
 return r.returncode,r.stdout+r.stderr
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def one(p):
 s=p.read_text()
 s=s.split('\n-- Check artificial fact patterns')[0]
 names=re.findall(r'^def (art\d+) : Article',s,re.M)
 assert names
 s=s.replace('import Depth\n','import Bench\n',1)
 s+='\n-- Check artificial fact patterns against the actual declarations above.\n#eval Bench.checkAll #['+', '.join(names)+']\n'
 p.write_text(s)
 status,log=call(p)
 (Path('logs')/(p.stem+'.txt')).write_text(log)
 m=re.search(r'^PASS (\d+) (\d+) (\d+) (\d+)$',log,re.M)
 if status or not m or 'sorryAx' in log:return [str(p),sha(p),'fail',0,0,0,0]
 assert int(m[1])==len(names)
 return [str(p),sha(p),'pass',*map(int,m.groups())]
if __name__=='__main__':
 Path('logs').mkdir(exist_ok=True)
 for n in ['Depth','Bench']:
  rc,log=call(n+'.lean','-o',n+'.olean')
  assert not rc and 'sorryAx' not in log,log
  Path(n.lower()+'.log').write_text(log)
 modules=int(json.load(open('stats.json'))['modules'])
 files=[Path('Articles/MA%04d.lean'%i) for i in range(1,modules+1)]
 assert len(files)==len(list(Path('Articles').glob('*.lean')))
 cached={}
 if '--retry' in sys.argv:
  for r in list(csv.reader(open('checked.csv')))[1:]:
   if r[2]=='pass' and sha(Path(r[0]))==r[1]:cached[r[0]]=r[:3]+list(map(int,r[3:]))
 def run(p):return cached[str(p)] if str(p) in cached else one(p)
 with concurrent.futures.ThreadPoolExecutor(4) as pool,open('checked.csv','w',newline='') as out:
  w=csv.writer(out);w.writerow(['module','sha256','status','articles','entries','candidate','duty_or_ban'])
  counters=[0]*4;bad=[]
  for row in pool.map(run,files):
   if row[2]=='fail':bad.append(row[0])
   counters=[x+y for x,y in zip(counters,row[3:])]
   w.writerow(row);out.flush()
 print('totals',counters,'failed',len(bad),bad[:8])
 assert not bad and counters[:2]==[42986,500079]
