"""자연 지형 길 공용 도구(2026-12-27): 구운 옛 높이를 읽어 그 위에 산·협곡·좁은 길을 깎고 mask 층 하나로 내놓는다.
싸움터(keep)는 칸 단위로 옛 높이를 지킨다 — 높이 한 단이 명중 +2를 바꿔 승률이 크게 흔들린다(언덕길에서 확인).
쓰는 순서: s=Sculpt(맵 dict) → s.keep(...) → s.raise_/bands/way/bridge → s.layer(이름) → s.report(지점들).
본보기: ashbrook_pass.py(골짜기), ember_pass.py(허공 낭떠러지 — 이 도구 이전 방식)."""
import json, math, os, subprocess, tempfile

def h01(x,y,s):
    n=(x*374761393+y*668265263+s*1274126177)&0xffffffff; n=((n^(n>>13))*1103515245)&0xffffffff
    return ((n^(n>>16))&0xffff)/65535
def noise(x,y,s):
    i,j=math.floor(x),math.floor(y); f,g=x-i,y-j; f=f*f*(3-2*f); g=g*g*(3-2*g)
    return (h01(i,j,s)*(1-f)+h01(i+1,j,s)*f)*(1-g)+(h01(i,j+1,s)*(1-f)+h01(i+1,j+1,s)*f)*g
def fb(x,y,s): return noise(x*.17,y*.17,s)*.6+noise(x*.43,y*.43,s+7)*.4-.5
def inpoly(pts,x,y):
    r=False
    for (x0,y0),(x1,y1) in zip(pts,pts[1:]+pts[:1]):
        if (y0>y)!=(y1>y) and x<(x1-x0)*(y-y0)/(y1-y0)+x0: r=not r
    return r
def poly(pts,x,y,s=0,w=0.0): return inpoly(pts,x+2*w*fb(x,y,s),y+2*w*fb(x+90,y,s))
def spline(pts,n=10):
    P=[pts[0]]+pts+[pts[-1]]; o=[]
    for i in range(1,len(P)-2):
        for k in range(n):
            t=k/n; o.append([.5*(2*b+(c-a)*t+(2*a-5*b+4*c-e)*t*t+(-a+3*b-3*c+e)*t**3) for a,b,c,e in zip(P[i-1],P[i],P[i+1],P[i+2])])
    return o+[pts[-1]]
def near(sp,x,y): return min(((math.hypot(q[0]-x,q[1]-y),q[2] if len(q)>2 else 0) for q in sp),key=lambda t:t[0])

def bake(d):
    """맵 dict를 구워 칸 표로(tools/map_heights.gd)"""
    with tempfile.TemporaryDirectory() as td:
        f,o=os.path.join(td,'m.json'),os.path.join(td,'o.json'); json.dump(d,open(f,'w'))
        subprocess.run(['godot','--headless','--path','.','-s','res://tools/map_heights.gd','--',f'--file={f}',f'--out={o}'],check=True,capture_output=True)
        t=json.load(open(o))
    t['height']=[int(v) for v in t['height']]; t['w']=int(t['w']); t['h']=int(t['h']); t['block']=[int(v) for v in t['block']]
    t['surface']={int(k):v for k,v in t['surface'].items()}; t['climb']={int(v) for v in t['climb']}
    return t

class Sculpt:
    def __init__(s,d,rect=None):
        s.d=d; s.t=bake(d); s.W=s.t['w']; s.rect=rect or d.get('world_rect') or [0,0,s.W,s.t['h']]
        s.H={}; s.f={}; s.flag={}; s.bare=set(); s.kept=set(); s.salt=0; s.wet={i for i in s.t['surface'] if 'water' in s.t['surface'][i]}
    def cells(s):
        x0,y0,w,h=s.rect
        for y in range(y0,y0+h):
            for x in range(x0,x0+w): yield x,y
    def old(s,x,y): return s.t['height'][y*s.W+x]
    def h(s,x,y): return s.H.get((x,y),s.old(x,y))
    def inside(s,x,y): return s.rect[0]<=x<s.rect[0]+s.rect[2] and s.rect[1]<=y<s.rect[1]+s.rect[3]
    def keep(s,*polys,grow=0.0):
        """그대로 둘 땅(싸움터). grow칸 바깥까지"""
        for p in polys:
            for x,y in s.cells():
                c=(x+.5,y+.5)
                if any(inpoly(p,c[0]+i*grow,c[1]+j*grow) for i in(-1,0,1) for j in(-1,0,1)): s.kept.add((x,y))
    def keep_way(s,pts,r):
        """옛 길은 그대로(곡선 둘레 r칸)"""
        sp=spline(pts)
        for x,y in s.cells():
            if near(sp,x+.5,y+.5)[0]<=r: s.kept.add((x,y))
    def put(s,c,h,floor=None,flag=None,bare=False,force=False):
        if not s.inside(*c) or (c in s.kept and not force) or (not force and c[1]*s.W+c[0] in s.wet): return
        s.H[c]=max(0,min(16,int(h)))
        if floor: s.f[c]=floor
        if flag: s.flag[c]=flag
        else: s.flag.pop(c,None)
        if bare: s.bare.add(c)
    def raise_(s,pts,height,wob=1.2,floor=None,only_up=True,flag=None,bare=False):
        """덩이 올리기(가장자리는 절벽)"""
        s.salt+=1
        for x,y in s.cells():
            if poly(pts,x+.5,y+.5,s.salt,wob) and (not only_up or s.h(x,y)<height): s.put((x,y),height,floor,flag,bare)
    def lower(s,pts,height,wob=1.0,floor=None):
        s.salt+=1
        for x,y in s.cells():
            if poly(pts,x+.5,y+.5,s.salt,wob) and s.h(x,y)>height: s.put((x,y),height,floor)
    def bands(s,pts,table,rock=11,wob=.8,peak=None):
        """매끈한 산비탈을 층진 절벽으로. table = [(이 높이까지, 새 높이)…] · peak 이상은 못 오르는 봉우리"""
        s.salt+=1; k=s.salt
        for x,y in s.cells():
            if not poly(pts,x+.5,y+.5,k,2.0): continue
            o=s.old(x,y)+2*wob*fb(x*1.3,y*1.3,k+40)
            for lim,nh in table:
                if o<=lim: break
            if nh is None: continue
            s.put((x,y),nh,'ground_rock' if nh>=rock else None,'wall' if peak and nh>=peak else None)
    def way(s,pts,width,floor='floor_dirt',rough=.6,force=True,dry=False):
        """좁은 길: 점마다 [x,y,높이]. 앞서 깎은 것을 덮고 장식을 걷는다. dry = 물 칸도 마른 땅으로"""
        s.salt+=1; sp=spline(pts,14); hs=[]
        for x,y in s.cells():
            r,h=near(sp,x+.5,y+.5)
            if r<width/2+rough*fb(x*1.7,y*1.7,s.salt):
                c=(x,y)
                if c in s.kept: continue
                s.put(c,math.floor(h+.5),floor,None,True,force and (dry and h>=1.6 or y*s.W+x not in s.wet))
    def fissure(s,pts,necks=(),rim=.35):
        """갈라진 틈(못 지나가는 허공). 점마다 [x,y,너비], necks = [(길 점들, 남길 반너비)] — 땅목이 남는다"""
        s.salt+=1; k=s.salt; sp=spline(pts,14); nk=[(spline(p),r) for p,r in necks]
        for x,y in s.cells():
            r,w=near(sp,x+.5,y+.5); e=r-w/2-1.5*fb(x*1.8,y*1.8,k)
            if e>1.6: continue
            if any(near(p,x+.5,y+.5)[0]<=q+.5*fb(x*2,y*2,k+3) for p,q in nk): continue
            if e<0: s.put((x,y),0,'void','impassable',True)
            elif s.f.get((x,y))!='void' and fb(x*.8+50,y*.8,k+9)>.5-rim: s.put((x,y),s.old(x,y)+1)
    def bridge(s,x0,x1,y0,y1,deck):
        """동서로 걸친 천연 돌다리의 규칙 칸(그림은 art.ruin_build rock_arch). 밑에 있던 땅 높이를 돌려준다"""
        under={}
        for y in range(y0,y1+1):
            for x in range(x0,x1):
                if s.h(x,y)<deck: under[f'{x},{y}']=[s.h(x,y),'dirt']
                s.put((x,y),deck,'ground_rock',None,True,True)
        return under
    def smooth_specks(s):
        """한 칸짜리 돌기·구멍을 둘레에 맞춘다(깎은 칸만)"""
        for c in list(s.H):
            if c in s.bare or c in s.kept: continue
            n=[s.h(c[0]+i,c[1]+j) for i,j in((1,0),(-1,0),(0,1),(0,-1)) if s.inside(c[0]+i,c[1]+j)]
            if len(n)==4 and sum(abs(v-s.H[c])<=0 for v in n)==0: s.H[c]=sorted(n)[1 if s.H[c]<min(n) else 2]
    def layer(s,note):
        s.smooth_specks(); keys={}; rows=[]
        A=[chr(c) for c in range(48,127) if chr(c) not in '"\\']+[chr(c) for c in range(0xac00,0xac00+400)]
        for y in range(s.rect[1]+s.rect[3]):
            r=''
            for x in range(s.rect[0]+s.rect[2]):
                c=(x,y)
                if c not in s.H or s.H[c]==s.old(x,y) and c not in s.f and c not in s.flag and c not in s.bare: r+=' '; continue
                k=(s.H[c],s.f.get(c),s.flag.get(c),c in s.bare)
                if k not in keys: keys[k]=A[len(keys)]
                r+=keys[k]
            rows.append(r)
        MAT={'ground_rock':'stone','floor_dirt':'earth','ground_hardpan':'earth','street_gravel':'stone','ground_mud':'earth','void':'stone'}
        leg={}
        for (h,f,fl,b),k in keys.items():
            l={'height':h}
            if f: l['floor']=f; l['material']='earth' if fl=='wall' else MAT.get(f,'grass')
            if fl: l['flags']=[fl]
            if b: l['clear']=True; l['bare']=True
            leg[k]=l
        return {'type':'mask','note_ko':note,'rows':rows,'legend':leg}

def reach(t,start,links=()):
    """걸어서 닿는 칸(높이 차 1까지, 오르기 지점, 층 연결)"""
    w,h=t['w'],t['h']; H=t['height']; B=t['block']; seen={start}; q=[start]; L={}
    for a,b in links:
        for u,v in((a,b),(b,a)):
            for i in(-1,0,1):
                for j in(-1,0,1): L.setdefault((u[0]+i,u[1]+j),[]).append(v)
    while q:
        x,y=q.pop()
        for n in [(x+i,y+j) for i in(-1,0,1) for j in(-1,0,1) if i or j]+L.get((x,y),[]):
            if n in seen or not(0<=n[0]<w and 0<=n[1]<h): continue
            i=n[1]*w+n[0]; far=abs(n[0]-x)>1 or abs(n[1]-y)>1
            if B[i] and n not in L: continue
            if not far and abs(H[i]-H[y*w+x])>1 and i not in t['climb'] and y*w+x not in t['climb']: continue
            seen.add(n); q.append(n)
    return seen

def report(old_d,new_d,start,zones=()):
    """옛 맵과 견주어: 닿던 지점이 막혔나·싸움터 높이가 달라졌나"""
    a,b=bake(old_d),bake(new_d); lk=lambda d:[(tuple(l['a']),tuple(l['b'])) for l in d.get('links',[])]
    ra,rb=reach(a,start,lk(old_d)),reach(b,start,lk(new_d)); bad=0
    def pts(d):
        for k in('spawns','objects','examines','waypoints','transitions','links','traps'):
            for o in d.get(k,[]):
                for c in ([o['a'],o['b']] if 'a' in o else [o['cell']] if 'cell' in o else []): yield k,o.get('id') or o.get('to') or '',tuple(c)
    nb=lambda r,c: any((c[0]+i,c[1]+j) in r for i in(-1,0,1) for j in(-1,0,1))
    was={(k,i) for k,i,c in pts(old_d) if not nb(ra,c)}
    for k,i,c in pts(new_d):
        if not nb(rb,c) and (k,i) not in was: print('못 닿음',k,i,c); bad+=1
        if b['block'][c[1]*b['w']+c[0]]==2 and k!='objects': print('벽 속',k,i,c)
    for z in new_d['zones']:
        if zones and z['id'] not in zones: continue
        n=sum(a['height'][y*a['w']+x]!=b['height'][y*b['w']+x] for y in range(a['h']) for x in range(a['w']) if inpoly(z['points'],x+.5,y+.5))
        if n: print('구역 높이 달라짐',z['id'],n,'칸')
    print('닿는 칸',len(ra),'→',len(rb),'· 새로 막힌 지점',bad)
    return b,rb
