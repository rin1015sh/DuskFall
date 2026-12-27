"""빠지면 못 나오던 자리(2026-12-27, tests/test_no_trap.gd가 찾은 것): 오를 만한 곳엔 오르기 지점(사다리), 한두 칸 자투리는 막는다.
맵 층 맨 끝에 [나올 길] 층을 붙인다(다시 돌려도 하나만). region.py write()도 부른다. `python3 tools/maps/way_out.py`"""
import json, os, re
TAG='[나올 길]'
CLIMB={'lightless_gaol':[[58,5],[59,5],[58,15],[57,18],[57,34]],'house_of_evening':[[123,53],[128,62],[128,90]],'tithe_cells':[[44,16]]}
SHUT={'noonhold':[[70,18],[74,18],*[[78,y] for y in range(18,45)],[22,47]],'charcoal_wood':[[53,3]],'frozen_ford':[[7,2]],'giant_stair':[[16,55]]}
def layers(id):
    f=lambda k,note,cs:[{'type':'flags','note_ko':'%s %s'%(TAG,note),'points':[[x,y],[x+1,y],[x+1,y+1],[x,y+1]],'flags':[k]} for x,y in cs]
    return f('climb','오르기 지점',CLIMB.get(id,[]))+f('impassable','자투리 막음',SHUT.get(id,[]))
def apply(id):
    if id not in CLIMB and id not in SHUT: return
    p='data/maps/%s.json'%id; t=open(p).read()
    m=re.search(r'\n ?"layers": \[|"layers": \[',t); i=m.end()-1; v,n=json.JSONDecoder().raw_decode(t[i:]); body=t[i:i+n]
    body=re.sub(r',\s*\{[^{}]*?%s[^{}]*\}'%re.escape(TAG),'',body)
    new=body.rstrip()[:-1].rstrip()+',\n  '+',\n  '.join(json.dumps(l,ensure_ascii=False) for l in layers(id))+'\n ]'
    t=t[:i]+new+t[i+n:]; json.loads(t); open(p,'w').write(t)
if __name__=='__main__':
    for k in sorted({*CLIMB,*SHUT}): apply(k); print(k)
