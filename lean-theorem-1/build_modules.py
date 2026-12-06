from pathlib import Path
import concurrent.futures as cf
import os, re, subprocess, sys
deps={}
def visit(m):
    if m in deps or Path('olean/'+m+'.olean').exists() or not Path(m+'.lean').exists(): return
    deps[m]=set(n for l in Path(m+'.lean').read_text().splitlines() if l.startswith('import ') for raw in l.split()[1:] if Path((n:=raw.replace('.','/'))+'.lean').exists())
    for n in deps[m]: visit(n)
for m in sys.argv[1:]: visit(m)
done=set(n for ds in deps.values() for n in ds if Path('olean/'+n+'.olean').exists())
with cf.ThreadPoolExecutor(max_workers=4) as ex:
    while deps:
        ready=[m for m,d in deps.items() if d<=done]
        if not ready: raise RuntimeError(deps)
        futures={ex.submit(subprocess.run,['bash','check.sh',m],capture_output=True,text=True):m for m in ready}
        for f in cf.as_completed(futures):
            m=futures[f]; p=f.result()
            print(m,p.returncode,flush=True)
            if p.returncode: print(p.stdout+p.stderr,flush=True); raise SystemExit(p.returncode)
            done.add(m); del deps[m]
