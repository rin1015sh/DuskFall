"""초상 부품 굽기: python3 tools/art/portrait_ink/bake.py → assets/portrait/parts.png(한 장에 모은 회색 그림) + parts.json(자리).
화소 값 = 색 자리 × 7 + 명암 단 + 1(0 = 빈 곳). 색 자리 차례는 ink.SLOTS — 게임(scenes/ui/portrait/ink.gd)의 자리 번호와 같아야 한다."""
import os,json,sys; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from ink import *; import ink,face as F,hair as Ha,dress as D,beasts as B,beasts_more as M,gear as E
OUT=os.path.join(os.path.dirname(os.path.abspath(__file__)),"../../../assets/portrait/"); os.makedirs(OUT,exist_ok=True)
L={}  # 이름 → (그림, 위로 올릴 도트)
def add(n,p,up=0): L[n]=(p,round(up*SC))
for k,b in F.BUILDS.items(): add('neck_'+k,F.neck(b)); add('head_'+k,F.head(b))
add('skull',F.skull()); add('ear_far',F.ear_far()); add('glow',F.glow_eyes()); add('tusks',F.tusks())
for k in ('round','point','big'): add('ear_'+k,F.ear(k))
for k in F.EYES:
    for s in F.STATES: add(f'{k}_{s}',F.eyes(k,s))
for i,(a,b) in enumerate(F.BROWS):
    for x in 'mf':
        for z in (0,1): add(f'brow_{a}_{b}_{x}{z}',F.brows(a,b,x=='f',z))
for k in F.MOUTHS:
    for x in 'mf': add(f'mouth_{k}_{x}',F.mouth(k,x=='f'))
    add(f'mouth_{k}_b',F.mouth(k,False,3.))
ink.OFF[1]=12
for k,f in Ha.STYLES.items():
    for n,p in f().items():
        if n!='over': add(f'{k}_{n}',p,12)
ink.OFF[1]=0
for k,f in Ha.STYLES.items(): add(f'{k}_over',f()['over'])
for k in Ha.BEARDS:
    for i,w in enumerate((0,3,-7)): p,q=Ha.beard(k,w); add(f'{k}_{i}',p); add(f'{k}_up_{i}',q)  # 보통 · 넓은 턱 · 갸름한 턱
for k,p in D.layers().items(): add(k,p,16 if k=='hat' or k.startswith('crest_') else 0)
for k,p in B.layers().items(): add(k,p)
for k,p in M.layers().items(): add(k,p)  # 2026-12-28 새 몸 종류
for k,p in E.layers().items(): add(k,p)  # 장비 디자인(몸통·어깨·깃·문장·목걸이)
items=[]
for n,(p,up) in L.items():
    v=np.where(p.a,p.slot.astype(int)*7+p.step+1,0).astype(np.uint8)
    if not v.any(): continue
    if not n.startswith('m_'):  # 이웃 없는 외톨이 점은 지운다(그림이 바깥에 뜬 점)
        q=np.pad(v>0,1).astype(int); k=sum(np.roll(np.roll(q,a,0),b,1) for a in (-1,0,1) for b in (-1,0,1))[1:-1,1:-1]; v[k<=1]=0
    y=np.nonzero(v.any(1))[0]; x=np.nonzero(v.any(0))[0]; c=v[y[0]:y[-1]+1,x[0]:x[-1]+1]; items.append((n,c,int(x[0]),int(y[0])-up))
items.sort(key=lambda t:(-t[1].shape[0],t[0])); AW=1024; x=y=h=0; pos={}
for n,c,ox,oy in items:
    if x+c.shape[1]>AW: x=0; y+=h; h=0
    pos[n]=[x,y,c.shape[1],c.shape[0],ox,oy]; h=max(h,c.shape[0]); x+=c.shape[1]
im=np.zeros((y+h,AW),np.uint8)
for n,c,_,_ in items: a=pos[n]; im[a[1]:a[1]+a[3],a[0]:a[0]+a[2]]=c
Image.fromarray(im,'L').save(OUT+'parts.png',optimize=True)
json.dump({'size':[W,H],'slots':SLOTS,'chin':{k:round(b['l']*SC) for k,b in F.BUILDS.items()},'parts':dict(sorted(pos.items()))},open(OUT+'parts.json','w'),separators=(',',':'))
print(len(items),'부품',im.shape,os.path.getsize(OUT+'parts.png')//1024,'KB')
