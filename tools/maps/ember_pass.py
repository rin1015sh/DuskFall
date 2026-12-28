"""언덕길 — 자연 지형 길(2026-12-27): 깊은 곳을 먼저 파고 남은 땅을 길로. 땅을 네 단 올리고, 남쪽을 안개 낀 낭떠러지로 비우고,
동쪽을 32칸 넓혀 벼랑길·천연 돌다리·칼날 능선·바위 비탈을 잇는다. 옛 좌표(인물·전투 구역)는 그대로.
원본은 BASE 커밋의 맵이다 — 다시 돌리면 같은 결과가 나오고, 그 뒤 JSON에 손댄 것은 사라진다(손질은 여기서).
python3 tools/maps/ember_pass.py"""
import json, math, subprocess, sys
sys.path.insert(0,__file__.rsplit("/",1)[0])
from mapdump import dump
BASE='f78414b4'; F='data/maps/ember_road.json'; TAG='[벼랑]'
d=json.loads(subprocess.check_output(['git','show',f'{BASE}:{F}'])); a=d['art']
W,H,UP=112,80,4
T=lambda ko,en:{"ko":ko,"en":en}

# ── 잡음·도형(칸 가운데 기준) ──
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
def poly(pts,x,y,s,w): return inpoly(pts,x+2*w*fb(x,y,s),y+2*w*fb(x+90,y,s))
def spline(pts,n=10):
    P=[pts[0]]+pts+[pts[-1]]; o=[]
    for i in range(1,len(P)-2):
        for k in range(n):
            t=k/n; o.append([.5*(2*b+(c-a_)*t+(2*a_-5*b+4*c-e)*t*t+(-a_+3*b-3*c+e)*t**3) for a_,b,c,e in zip(P[i-1],P[i],P[i+1],P[i+2])])
    return o+[pts[-1]]
def near(sp,x,y): return min(((math.hypot(q[0]-x,q[1]-y),q[2]) for q in sp),key=lambda t:t[0])

# ── 지형 ── 점마다 [x, y, 높이]
LEDGE=spline([[13,74.6,3],[21,76,3],[29,75.6,3],[37,76.4,2],[45,74.4,2],[52,70.8,1],[57,66,1],[60,61,0],[62.5,56,0],[65,51,0]])      # 능선 남쪽 벼랑길
EAST=spline([[74,9.2,8],[80,9.4,8],[86,11.4,8],[90,14.4,8],[91.6,16,8]])                                                           # 고갯마루 → 돌다리
KNIFE=spline([[104.5,20.5,8],[100,26,9],[95,30.5,9],[90.5,35.5,8],[92.5,42,8],[89.5,48,9],[85,53,8],[81.5,57,8]])                       # 칼날 능선
SCREE=spline([[74,47,0],[78,46.6,0],[80.5,44.6,2],[82.4,42,4],[84.8,39.4,6],[88,37.2,8],[90.5,36.5,8]])                               # 바위 비탈
ABYSS=[[25,90],[25,77.2],[30,74],[60,62],[62,56],[80,34],[85,30],[85,11],[86,4],[93,4],[101.5,4],[102,10],[112,24],[130,24],[130,90]]
SHELF=[[58,33.6],[78.8,33.6],[78.6,50],[74,57.4],[66,58.4],[61,58.6],[62.6,50],[62.4,44],[58,45.4],[55.2,42.6],[55.6,38.4],[58.4,37.6]]
MASS=[[103.4,-9],[130,-9],[130,23],[108,24.4],[104,23.6],[103,19.4],[103.4,13]]                                                      # 다리 건너 고원
ISLE=[[76,57],[81,54.4],[86.4,56.4],[88,61],[85.6,66],[80,67.6],[75.4,64.6],[74.4,60.6]]                                             # 바위 섬
CRAG=[[80.4,62.6],[84,61.4],[85.2,64],[82.4,66],[80,65.4]]                                                                          # 섬 위 바위(탑)
N1=[[63,-9],[92,-9],[92.4,4.4],[88,7.2],[82,5.6],[75,3.6],[66,3.4]]                                                                 # 북쪽 산줄기
N2=[[72,-9],[91,-9],[91,2.6],[85,3.6],[77,1.8]]
M1=[[103,-9],[130,-9],[130,10.4],[107,10.6],[103.4,6]]
M2=[[105.6,-9],[130,-9],[130,6.4],[108,6.6]]
B1=dict(x=(91,105),y=(15,17),deck=8); B2=dict(x=(56,78),y=(60,61),deck=8)
hm={}; fl={}; V=set()
for y in range(H):
    for x in range(W):
        p=(x+.5,y+.5); c=(x,y)
        def put(h,f): hm[c]=h; fl[c]=f; V.discard(c)
        if x>=84 or x>=77 and x+9*fb(x*1.6,y*1.6,21)>=80.5 or poly(ABYSS,*p,1,1.6): V.add(c)
        if poly(SHELF,*p,2,1.5): put(0,'ground_ash')
        if x>58 and poly(N1,*p,3,5): put(12,'ground_rock')
        if x>58 and poly(N2,*p,4,.7): put(14,'peak')
        if poly(MASS,*p,5,4.5): put(8,'ground_grass')
        if poly(M1,*p,6,1.0): put(12,'ground_rock')
        if poly(M2,*p,7,.8): put(14,'peak')
        if poly(ISLE,*p,8,1.0): put(8,'ground_grass')
        if poly(CRAG,*p,9,.4): put(10,'ground_rock')
        for sp,hw,f in ((LEDGE,1.35,'ground_hardpan'),(SCREE,1.35,'ground_rock'),(KNIFE,1.3,'ground_rock'),(EAST,1.75,'floor_dirt')):
            r,h=near(sp,*p)
            if r<hw+.75*fb(x*1.7,y*1.7,11+int(hw*10)) and not (sp is LEDGE and x<17) and not (sp is LEDGE and hm.get(c)==0): put(int(h+.5),f)
# 벼랑길 위쪽 능선 남쪽 끝: 길에 닿기까지 남은 허공은 바위로 메운다(북쪽은 암벽)
for x in range(22,63):
    ys=[y for y in range(50,H) if (x,y) in hm and hm[(x,y)]<=3 and fl[(x,y)]=='ground_hardpan']
    if ys:
        for y in range(min(ys)-9,min(ys)):
            if (x,y) in V: hm[(x,y)]=8; fl[(x,y)]='ground_rock'; V.discard((x,y))
# 능선(9단)이 협곡(0)과 맞닿는 턱은 한 단 낮춘다 — 싸움터 낙차 8단까지
for (x,y) in [c for c,h in hm.items() if h<=1 and c[0]<=64 and 44<=c[1]<=70]:
    for i in(-2,-1,0,1):
        for j in(-1,0,1):
            c=(x+i,y+j)
            if c not in hm and c not in V: hm[c]=8; fl[c]='ground_rock'
under={}
for B in (B1,B2):
    for y in range(B['y'][0],B['y'][1]+1):
        for x in range(*B['x']):
            c=(x,y)
            if c not in V and hm.get(c,8)>=8: continue  # 이미 다리 높이인 땅은 그대로
            if c in hm and hm[c]<8: under[c]=hm[c]
            hm[c]=8; fl[c]='void' if c not in under else 'ground_rock'; V.discard(c)
# 외톨이 칸(이웃 넷이 허공) 지우기
for c in [c for c in hm if fl[c]!='void' and sum((c[0]+i,c[1]+j) in hm or not(0<=c[0]+i<W) or c[0]+i<80 and (c[0]+i,c[1]+j) not in V for i,j in((1,0),(-1,0),(0,1),(0,-1)))<=1]: 
    if c[0]>=62: del hm[c]; V.add(c)
MAT={'peak':'earth','ground_ash':'earth','ground_grass':'grass','ground_rock':'stone','ground_hardpan':'earth','floor_dirt':'earth','void':'stone'}
keys={}; rows=[[' ']*W for _ in range(H)]; A='ABCDEFGHIJKLMNOPQRSTUWXYZabcdefghijklmnopqrstu'
for (x,y) in V: rows[y][x]='v'
for (x,y),h in hm.items():
    k=(h,fl[(x,y)]); keys.setdefault(k,A[len(keys)]); rows[y][x]=keys[k]
# 북동 용암 골의 양쪽 턱: 곧은 변을 바위 코로 깨뜨린다(2026-12-28)
def juts(rows):
    for y,(w,e) in enumerate([(0,0),(0,1),(1,2),(2,3),(2,3),(1,2),(0,1),(1,0),(2,0),(3,1),(2,2),(1,3),(1,2),(0,1),(0,0)]):
        r=list(rows[y]); xs=[x for x in range(82,110) if r[x]=='v']
        if not xs: continue
        a,b=min(x for x in xs if x>=84),max(xs)
        for k in range(w): r[a+k]=r[a-1]
        for k in range(e): r[b-k]=r[b+1]
        rows[y]=r if isinstance(rows[y],list) else ''.join(r)
juts(rows)
leg={"v":{"material":"stone","floor":"void","height":0,"clear":True,"flags":["impassable"]}}
for (h,f),k in keys.items(): leg[k]={"material":MAT[f],"floor":f,"height":h,"clear":True,**({"flags":["wall"],"floor":"ground_rock"} if f=='peak' else {})}
mask={"type":"mask","note_ko":TAG+" 낭떠러지·벼랑길·돌다리·칼날 능선·바위 비탈(tools/maps/ember_pass.py가 만든다)","rows":[''.join(r) for r in rows],"legend":leg}

# ── 옛 층 손보기 ──
L=d['layers']
for i,l in enumerate(L):
    l['salt']=i  # 옛 층의 흔들림·나무 자리 그대로(층을 끼워도 싸움터가 안 바뀜)
    cave='굴' in l.get('note_ko','') and l['note_ko'].startswith('[불씨]') and i>=25
    if 'height' in l and l['type'] in('fill','region') and not cave: l['height']+=UP
by=lambda n:next(l for l in L if l.get('note_ko','').startswith(n))
# 싸움터를 낀 두 언덕은 옛 모양 그대로 두고(비탈이 곧 접근로다 — 절벽으로 바꾸니 매복 승률이 10%쯤 내려갔다) 남쪽만 새 층으로 늘린다
by('맵 테두리')['points']=[[0,0],[W-1,0],[W-1,H-1],[0,H-1],[0,0]]
by('언덕길: ')['points']=[[3,78],[10,71],[18,64],[26,56],[33,48],[39,41],[45,34],[52,27],[60,20],[68,13],[75,9.4],[79,9.4]]
by('남동 능선 몰래 길')['points']=[[14,72],[23,70.5],[30,68],[38,63],[46,59],[50,54],[50,49]]
by('남쪽 들 숲')['density']=0.2
by('[불씨] 층 구역 띠')['points']=[[W,0],[162,0],[162,80],[W,80]]
for n in('늑대 굴로 내려가는','남동 능선 몰래 길'): by(n)['ease']=4
by('[천 계단]').update(ease=4,points=[[60.5,17],[58.5,14],[57,9],[57,0.5]])
by('늑대 굴로 내려가는')['points'][0]=[13,69]
low=[{"type":"region","note_ko":TAG+" 들머리 골짜기(낮은 땅 — 길이 여기서부터 오른다)","points":[[0,64],[12,63],[19,65],[27,69],[29,80],[0,80]],"height":3,"wobble":1.0,"material":"grass","floor":"ground_grass","edge":"slope","run":2},
     {"type":"region","note_ko":TAG+" 숯쟁이 야영 턱","points":[[22,61.5],[28,60],[30,64],[27,68],[20,67]],"height":5,"wobble":0.4,"material":"grass","floor":"ground_grass","edge":"none"},
     {"type":"region","note_ko":TAG+" 서쪽 산줄기 윗단","points":[[0,0],[24,0],[23,8],[16,12],[8,12],[4,17],[0,20]],"height":12,"wobble":1.5,"material":"earth","floor":"ground_rock","edge":"cliff"},
     {"type":"region","note_ko":TAG+" 협로 북쪽 산줄기","points":[[32,0],[53,0],[54,8],[49,11.4],[45,11.4],[41,14],[34,12]],"height":11,"wobble":1.5,"material":"earth","floor":"ground_rock","edge":"cliff"}]
ext=[{"type":"region","note_ko":TAG+" 서쪽 언덕 남쪽 자락","points":[[0,46],[17,46],[18,52],[14,57],[9,63],[0,66]],"height":9,"wobble":1.0,"material":"grass","floor":"ground_grass","edge":"cliff"},
     {"type":"region","note_ko":TAG+" 남동 능선 남쪽 자락","points":[[28,68],[32,64],[44,58],[54,53],[59,53],[60,62],[52,69],[40,74],[29,74]],"height":9,"wobble":1.4,"material":"stone","floor":"ground_rock","edge":"cliff"}]
drop=('[불씨] 협곡 바닥','[불씨] 협곡으로 내려가는','동쪽 들 숲','남동 능선 듬성한')
L=[l for l in L if not l.get('note_ko','').startswith(drop)]
i=next(k for k,l in enumerate(L) if l['type']=='wall'); j=next(k for k,l in enumerate(L) if l['type']=='light')
ridge={"type":"path","note_ko":TAG+" 능선 → 높은 돌다리","points":[[46,59],[51,60.5],[58,61]],"width":2,"material":"earth","floor":"ground_hardpan"}
low+=[{"type":"flags","note_ko":TAG+" 산줄기 봉우리(못 오름)","points":q,"flags":["wall"]} for q in ([[0,0],[22,0],[21,6],[15,10],[7,10],[3,14],[0,16]],[[35,0],[51,0],[51,5],[47,8],[41,9],[37,8]])]
L=L[:1]+low[:1]+ext+L[1:3]+[low[1]]+L[3:i]+low[2:]+L[i:j]+[ridge,mask]+L[j:]
for l in L:
    if l['type']=='scatter':
        v=l.setdefault('avoid_floors',[]); v+= [f for f in ('void','ground_hardpan') if f not in v]
L+=[{"type":"scatter","note_ko":TAG+" 바위 섬·건너편 고원 나무","props":[["tree_burning",3,"charred"],["tree_pine",2,"dead"],["rock_basalt",2,"scorched"]],"density":0.07,"min_gap":3,"block":True,"points":[[102,8],[111,8],[111,24],[103,24]],"avoid_floors":["void","floor_dirt","ground_hardpan"]}]
for k,l in enumerate(L): l.setdefault('salt',300+k)
d['layers']=L

# ── 크기·이동 칸·구역·연결 ──
d['world_rect']=[0,0,W,H]
road=[{"type":"path","note_ko":TAG+" 다리 건너 바르탄 쪽 길","points":[[101,16.5],[105,16],[111.5,15]],"width":3,"material":"earth","floor":"floor_dirt"}]
k=L.index(mask); L[k+1:k+1]=road
for t in d['transitions']:
    if t['to']=='vartan_march': t['cell']=[110,t['cell'][1]+8]
next(s for s in d['spawns'] if s['id']=='vartan_entry')['cell']=[106,16]
d['flags']+= [{"cell":[110,y],"flags":["impassable"]} for y in ()]
z=next(z for z in d['zones'] if z['id']=='gorge'); z['points']=[[58,33.6],[79,33.6],[79,51],[74,58],[60,59],[62,50],[62,45],[55,45],[55,38],[58,38]]
next(l for l in L if l.get('note_ko','').startswith('[불씨] 협곡 그늘'))['points']=z['points']
for l in L:
    if l.get('note_ko','') in('[불씨] 협곡 잔해','[불씨] 협곡 바위'): l['points']=z['points']
d['zones']+=[{"id":"stone_span","points":[[76,53],[89,53],[89,69],[74,69],[74,58]]}]
d['discoveries']+=[{"zone":"stone_span","size":"small","name":T("외딴 바위 섬","The Lone Stack")}]
d['links']+=[{"a":[59,63],"b":[62,57],"kind":"cave","name":T("바위 다리 밑으로 지나가기","Pass under the stone arch"),"name_b":T("바위 다리 밑으로 지나가기","Pass under the stone arch"),"levels":0,"art_a":"gravel.sparse","art_b":"gravel.sparse"}]
d['waypoints']+=[{"id":"stone_arch","cell":[104,17],"name":T("바위 다리 건너","Past the Stone Arch")}]

# ── 외딴 섬·다리 앞 볼거리 ──
d['objects']+=[{"cell":[78,62],"id":"stack_crate","material":"wood","hp":8,"ac":15,"blocks_movement":True,"art":"crate.intact","loot":{"gold":28,"potion_of_healing":1}}]
d['examines']+=[
 {"id":"stack_tower_marks","cell":[82,61],"ability":"int","skill":"investigation","dc":10,"name":T("허물어진 망루","The Broken Watchtower"),
  "success":{"text":T("안벽에 날짜를 센 금이 칠십 줄 넘게 그어져 있습니다. 마지막 줄 옆에 「아직 아무도 안 옴」이라고 적혀 있습니다.","More than seventy tally marks are scratched on the inner wall. Beside the last one someone wrote, \"Still no one.\"")},
  "fail":{"text":T("안벽에 금이 빽빽하게 그어져 있습니다.","The inner wall is crowded with scratches.")}},
 {"id":"span_ruts","cell":[89,13],"ability":"wis","skill":"survival","dc":11,"name":T("다리 앞 바퀴 자국","Wheel Ruts Before the Bridge"),
  "success":{"text":T("깊은 바퀴 자국이 돌다리 앞에서 모두 되돌아섰습니다. 건너간 마차는 한 대도 없습니다.","Deep ruts all turn back at the foot of the stone bridge. Not one wagon crossed.")},
  "fail":{"text":T("바퀴 자국이 어지럽게 얽혀 있습니다.","The wheel ruts are a tangle.")}}]

# ── 물체·소품·그림 ──
gone=lambda c:tuple(c) in V or tuple(c) in under or fl.get(tuple(c))=='void'
low_=lambda c:tuple(c) in hm and (c[0]<62 and c[1]>55)
old=[[58,65],[58,66],[58,67],[59,65],[59,66],[59,67],[60,65],[60,66],[60,67],[60,63],[60,38]]
d['movers']=[m for m in d['movers'] if not(gone(m['cell']) or low_(m['cell']))]
a['props']=[p for p in a['props'] if not(gone(p['at']) or low_(p['at']))]
d['flags']=[f for f in d['flags'] if not(gone(f['cell']) or low_(f['cell']) or f['cell'] in old)]
a['ember_block']=[c for c in a.get('ember_block',[]) if not(gone(c) or low_(c))]
tw=[[x,y] for y in(62,63,64) for x in(81,82,83)]
a['ruin_block']=[c for c in a['ruin_block'] if c not in old and not gone(c)]+tw
d['flags']+=[{"cell":c,"flags":["impassable"]} for c in tw]
a['ruin_build']=[b for b in a['ruin_build'] if b['kind']!='tower' and not(b['kind']=='stele' and b['x']==60.5)]
a['ruin_build']+=[{"kind":"tower","x":82.5,"z":63.5,"h":2.8},
 {"kind":"rock_arch","x0":92.2,"x1":102.4,"z0":15,"z1":18,"deck":8,"ends":[6,6],"foot":-15},
 {"kind":"rock_arch","x0":56.8,"x1":75.6,"z0":60,"z1":62,"deck":8,"ends":[4,7],"legs":[67.6],"foot":-15}]
a['ruin_under']={**a.get('ruin_under',{}),**{f"{x},{y}":[h,"dirt"] for (x,y),h in under.items()}}
a['void']={"hi":"#6e2c1e","mid":"#3a1817","lo":"#140b0f","drift":0.12,"cliff":14,"mist":[-2.4,-5.2,-7.8,-9.8,-11.4],"mist_col":"#56261f","deep":"#3a1512"}
a['moods'][1]['rect']=[56,34,23,24]
d['note_ko']=d['note_ko'].replace('80×80','112×80').replace('높이 3(길)·4(마차 터)·5(바위 턱·언덕·능선)·6(사이라 바위)·0(협곡 바닥)','높이 3(들머리)·7(길)·8(마차 터·돌다리·섬)·9(바위 턱·언덕·능선)·10(사이라 바위)·12~14(산줄기)·0(협곡 바닥)·허공(남쪽 낭떠러지)')
open(F,'w').write(dump(d)+'\n')
print('허공',len(V),'새 칸',len(hm),'글자',len(keys),'다리 밑',len(under))
