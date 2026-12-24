"""일곱째 관문 — 성벽에 매달려 사는 마을(2026-12-24). 위 마을(높이 8)과 관문 광장(높이 2) 사이에 큰 성벽, 벽에 매달린 집, 쇠사슬과 추.
맵 JSON을 직접 고친다(원본 = data/maps/seventh_gate.json). 다시 돌려도 결과가 같다."""
from base import *
F='data/maps/seventh_gate.json'; d=json.load(open(F)); a=d['art']; TAG='[성벽]'; NOTE='wall_town'
EDGE=38          # 이 줄부터 아래 마을
TOP,LOW=8,2
L0=[l for l in d['layers'] if not l.get('note_ko','').startswith(TAG)]
def lay(n): return next(l for l in L0 if l.get('note_ko','').startswith(n))
R2=lambda x0,y0,x1,y1:[[x0,y0],[x1+1,y0],[x1+1,y1+1],[x0,y1+1]]
for n in('북서 언덕','북동 언덕'): lay(n)['height']=11
lay('북서 언덕')['points']=[[0,0],[30,0],[27,8],[16,13],[12,22],[6,28],[0,30]]
earth=lay('마을 흙바닥'); earth['points']=[[22,38.4],[60,38.4],[56,45],[52,62],[30,63],[24,56],[22,40]]
road=lay('큰길'); road.update(points=[[40.5,40],[40.5,54],[40.5,72]],note_ko='큰길: 큰 계단 밑 → 관문')
lay('골목(서)').update(points=[[27,45],[24.5,48],[24,54],[23,62],[30,62]],note_ko='골목(서) — 매달린 집 밑 → 하르크네·벨네')
lay('골목(동)').update(points=[[41,29.5],[53,29.5],[60,28.2],[66,27.4]],note_ko='골목(동) — 야경꾼네 → 베 짜는 집')
lay('탑 뒤 뜰')['points']=[[57,42],[68,42],[68,46],[57,46]]
up=[{"type":"region","note_ko":TAG+" 위 마을 단(높이 8)","points":[[0,0],[80,0],[80,EDGE],[0,EDGE]],"height":TOP,"wobble":0,"edge":"none"},]
mid=[{"type":"region","note_ko":TAG+" 위 마을 흙바닥","points":[[20,18],[60,18],[72,26],[73,38],[18,38],[18,26]],"height":TOP,"wobble":1.4,"material":"earth","floor":"ground_hardpan","edge":"none"}]
low=[{"type":"path","note_ko":TAG+" 들머리 큰길","points":[[40,0],[40.5,10],[39,20],[41,28],[41,33]],"width":3,"material":"stone","floor":"floor_cobble","grade":False},
 {"type":"path","note_ko":TAG+" 빵집 앞 골목","points":[[40,29.5],[33,30],[29,33],[28,37]],"width":2,"material":"earth","floor":"ground_path","grade":False},
 {"type":"region","note_ko":TAG+" 성벽 윗길","points":R2(1,35,78,EDGE-1),"height":TOP,"wobble":0,"material":"stone","floor":"floor_flag","edge":"none"},
 {"type":"region","note_ko":TAG+" 벽 밑 돌길","points":R2(16,EDGE,53,42),"height":LOW,"wobble":0,"material":"stone","floor":"floor_cobble","edge":"none"}]
# 큰 계단: x 38~43, 줄 31~42, 두 줄마다 한 단
SX=(38,43); ST_=[]
for i in range(6):
    y=31+2*i; low.append({"type":"region","note_ko":TAG+" 큰 계단 %d단"%(i+1),"points":R2(SX[0],y,SX[1],y+1),"height":TOP-i,"wobble":0,"material":"stone","floor":"floor_flag","edge":"none"})
    ST_+=[[x,y+1,"^"] for x in range(SX[0],SX[1]+1)]
low.append({"type":"region","note_ko":TAG+" 큰 계단 밑","points":R2(SX[0],43,SX[1],43),"height":LOW,"wobble":0,"material":"stone","floor":"floor_cobble","edge":"none"})
old=[l for l in L0 if l['type']!='scatter']; sc=[l for l in L0 if l['type']=='scatter']
k=next(i for i,l in enumerate(old) if l['type']=='fill')+1; w=next(i for i,l in enumerate(old) if l['type']=='wall')
fl=next(i for i,l in enumerate(old) if l['type']=='flags')
for l in sc: l['avoid_floors']=sorted(set(l.get('avoid_floors',[]))|{'floor_flag'})
d['layers']=old[:k]+up+old[k:w]+mid+old[w:fl]+low+old[fl:]+sc
a['ruin_stairs']=ST_
# ── 집 ──
H=[h for h in d['houses'] if h['id'] not in('chain_house','nest_walk')]
for h in H:
    if h['id'] in('bakery','watch_house','weaver_house'): h['base']=TOP
chain={"id":"chain_house","note_ko":"사슬지기네 — 성벽 위 권양기 집. 지하가 벽 속 통로로 이어진다","at":[46,31],"base":TOP,"style":"cottage","material":"stone","lit":False,"roof":{"type":"ew","key":"slate","rise":0.5,"chimneys":[[56.4,32.4]]},
"storeys":[{"level":4,"wall_h":3.6,"zones":[{"id":"chain_house","rect":[1,1,10,3]}],"rows":["############","#N...#.....#","#....d.....#","#....#.....#","########.###"],
 "props":[["winch","idle",3,1],["storage_jar","crock",4,1],["bed","messy",6,1],["bookshelf","half",8,1],["fireplace","dead",10,1],["table","round",10,3],["papers","a",7,3,"walk"]],"light_sources":[L("chain_house_lamp",9,2,2,3)],
 "examines":[ex("chain_ledger",[10,3],"int","history",10,T("사슬지기의 장부","The Chain-Keeper's Ledger"),
  T("추 두 개, 사슬 넷. 날마다 해 질 녘에 한 번씩 감았다고 적혀 있다. 마지막 줄은 열다섯 해 전 가을이다. \"탑 쪽 사슬이 저절로 당겨진다. 추를 더 달았다. 위에서 뭔가가 끌어올리는 것 같다.\"","Two weights, four chains, wound once each day at sundown. The last line is from an autumn fifteen years ago. \"The tower chain is pulling itself tight. Hung more weight. It feels as if something up there is hauling.\""),
  T("추 두 개, 사슬 넷. 날마다 해 질 녘에 한 번씩 감았다고 적혀 있다.","Two weights, four chains, wound once each day at sundown."))]}],
"cellar":{"level":4,"wall_h":3.4,"floor":"paver","name":T("벽 속 통로","The Passage in the Wall"),"zones":[{"id":"wall_passage","rect":[1,1,10,3]}],"rows":["############","#U...#.....#","#....d.....#","#....#.....#","############"],
 "props":[["sack","pile",3,1],["barrel","intact",4,1],["rubble","small",3,3,"walk"],["crate","stack",10,1],["ancient_machine","dormant",9,1]],
 "light_sources":[L("wall_passage_lamp",7,1,1,4)],
 "objects":[{"id":"chain_brake","cell":[7,2],"material":"metal","hp":40,"ac":19,"blocks_movement":True,"art":"winch.idle","lever":{"on":False,"once":True,"verb":T("탑 쪽 사슬 풀기","Let out the tower chain"),"art_off":"winch.idle","art_on":"winch.turned","links":[{"flag":"sg_chain_down","do":"on"}]}},
  chest("wall_chest",[10,3],15,{"gold":120,"potion_of_greater_healing":1,"oil_flask":1})],
 "examines":[ex("wall_marks",[2,1],"int","investigation",10,T("벽 속의 키 눈금","Marks Inside the Wall"),
  T("통로 벽에 숯으로 그은 금이 줄지어 있다. 아이들 이름이 여럿이다. 매달린 집에는 문설주가 없어서 여기에 그었나 보다.","Charcoal lines run along the passage wall, with the names of many children. The hanging houses have no doorposts to mark, so they must have done it here."),
  T("통로 벽에 숯으로 그은 금이 줄지어 있다.","Charcoal lines run along the passage wall."))]}}
NW,NH=16,5
nrow=[" "*NW,"."*NW,"."*NW," "*NW," "*NW]
nest={"id":"nest_walk","note_ko":"매달린 집들의 널길 — 성벽 중간 높이 5. 위 마을과 벽 밑을 잇는다","at":[18,39],"base":LOW,"style":"cottage","material":"wood","open":True,
"storeys":[{"level":3,"wall_h":2.0,"rows":[" "*NW]*NH,"props":[]},{"level":3,"wall_h":2.0,"name":T("매달린 집들","The Hanging Houses"),"rows":nrow,"deck":{"kind":"planks","tone":0.8,"legs":3.0},
 "zones":[{"id":"nest_walk","rect":[0,0,NW,NH]}],"props":[["clothesline","sheets",6,1,"walk"],["bedroll","used",11,1,"walk"]],
 "objects":[crate("nest_crate",[14,1],{"gold":22,"white_bread":2,"potion_of_healing":1})],
 "examines":[ex("nest_tables",[9,1],"wis","insight",10,T("차려 둔 저녁","A Supper Laid Out"),
  T("집마다 문이 열려 있고 상이 차려져 있다. 수저가 하나씩 모자란다. 누가 아직 안 온 것이 아니라, 누가 먼저 뛰어나간 것이다.","Every door stands open, every table is laid, and each is one spoon short. It isn't that someone hadn't come home yet. Someone had run out first."),
  T("집마다 문이 열려 있고 상이 차려져 있다.","Every door stands open, and every table is laid."))]}]}
d['houses']=H+[chain,nest]
Z=zones_of(d['houses'],80,80); at=lambda h,k,c:[Z[(h,k)][0]+c[0],Z[(h,k)][1]+c[1]]
d['links']=[{"a":[30,37],"b":at('nest_walk',1,[12,1]),"kind":"ladder","name":T("매달린 집들로 내려가기","Climb down to the hanging houses"),"name_b":T("성벽 위로 올라가기","Climb up to the wall top")},
 {"a":at('nest_walk',1,[0,2]),"b":[17,41],"kind":"ladder","name":T("벽 밑으로 내려가기","Climb down to the foot of the wall"),"name_b":T("매달린 집들로 올라가기","Climb up to the hanging houses")},
 {"a":[50,38],"b":at('chain_house',-1,[4,3]),"kind":"cave","name":T("벽 속 통로로 들어가기","Into the passage in the wall"),"name_b":T("벽 밑으로 나가기","Out to the foot of the wall")},
 {"a":[60,37],"b":at('gate_tower',2,[1,6]),"kind":"rope","name":T("쇠사슬 타고 탑으로 건너기","Cross to the tower along the chain"),"name_b":T("쇠사슬 타고 성벽 위로 건너기","Cross to the wall top along the chain"),
  "bar":{"flag":"sg_chain_down","end":"a","text":T("탑으로 가는 쇠사슬이 팽팽하게 당겨져 손이 닿지 않는다. 어디선가 풀어 주어야 늘어진다.","The chain to the tower is drawn tight, far out of reach. It has to be let out from somewhere.")}}]
# ── 겉모습 ──
MY=('hanger','recess')
def hg(x,y,w,**k): return {"kind":"hanger","x":x,"z":38.0,"y":y,"w":w,**k}
a['ruin_build']=[r for r in a['ruin_build'] if r['kind'] not in MY]+[
 {"kind":"recess","x0":49.7,"x1":51.3,"y0":2.0,"spring":3.5,"z":38.18},
 hg(20.2,5.0,3.4,key="shingle",lit=True),hg(24.2,5.0,3.0,key="tile"),hg(28.0,5.0,2.6,key="slate",lit=True),hg(32.0,5.0,3.4,key="shingle"),
 hg(7.4,4.2,3.2,key="slate"),hg(12.2,5.4,3.6,key="tile",lit=True),hg(15.4,3.4,2.4,key="shingle"),
 hg(53.0,5.5,3.2,key="tile",lit=True),hg(69.6,4.6,3.6,key="slate",lit=True),hg(74.4,5.4,3.0,key="shingle")]
gm=lambda i,fn,x,z,y,**k:{"id":i,"kind":"custom","file":"gate_mesh","fn":fn,"cell":[x,z],"y":y,**k}
PW,PE=35.0,46.0
M=[]
for n,x in(("w",PW),("e",PE)):
    M+=[gm("post_"+n,"post",x,36.9,0,h=5.0,jib=2.6),gm("cradle_"+n,"cradle",x,39.5,0,r=1.25),
     gm("weight_"+n,"weight",x,39.5,2.3,r=1.1,h=2.5,when=["!seventh_anchor_cut"]),gm("weight_chain_"+n,"span",x,39.5,10.9,to=[0,-4.0,0],sag=0,sz=0.95,when=["!seventh_anchor_cut"]),
     gm("weight_down_"+n,"weight",x,39.5,0.05,r=1.1,h=2.5,when=["seventh_anchor_cut"])]
M+=[gm("chain_cross","span",PW,36.9,4.9,to=[PE-PW,0,0],sag=1.3,sz=1.1),
 gm("chain_tower","span",PE,36.9,4.9,to=[9.0,3.6,11.5],sag=1.0,sz=1.1),
 gm("chain_square","span",PW,36.9,4.9,to=[-6.5,-6.2,29.6],sag=1.6,sz=1.2,when=["!seventh_anchor_cut"]),
 gm("heap_a","heap",32.5,46.5,0,n=9,seed=3,when=["seventh_anchor_cut"]),gm("heap_b","heap",31.0,56.5,0,n=10,seed=8,when=["seventh_anchor_cut"])]
d['movers']=M
a['moods']=[{"when":["seventh_anchor_cut"],"exposure":0.78,"sfx":"far_bell"},{"rect":[0,38,80,30],"when":["!seventh_anchor_cut"],"exposure":0.96,"tint":[1.1,0.98,0.84],"shadow":[0.92,0.84,0.96]}]
# ── 소품·막힌 칸 ──
stair={(x,y) for x in range(SX[0],SX[1]+1) for y in range(31,44)}
block={(x,y) for c in(PW,PE) for x in(int(c)-1,int(c),int(c)+1) for y in(38,39,40)}|{(int(PW),36),(int(PE),36)}
houses=[(46,31,57,35)]
inh=lambda c:any(x0<=c[0]<=x1 and y0<=c[1]<=y1 for x0,y0,x1,y1 in houses)
lk={tuple(l[k]) for l in d['links'] for k in 'ab'}
bad=lambda c:tuple(c) in stair|block|lk or inh(c)
gone={tuple(p['at']) for p in a['props'] if bad(p['at'])}
a['props']=[p for p in a['props'] if not bad(p['at']) and p.get('note')!=NOTE]
NEW=[P("barrel","intact",33,39),P("crate","stack",26,39),P("sack","pile",24,38),P("bench","base",32,36),P("flower_box","dead",24,36),P("cart","broken",44,30)]
a['props']+=[dict(p,note=NOTE) for p in NEW]
nb={tuple(p['at']) for p in NEW}|block
d['flags']=[f for f in d['flags'] if tuple(f['cell']) not in gone|nb and not bad(f['cell'])]+[{"cell":list(c),"flags":["impassable"]} for c in sorted(nb)]
d['discoveries']=[x for x in d['discoveries'] if x['zone'] not in('nest_walk','wall_passage')]+[{"zone":"nest_walk","size":"small","name":T("매달린 집들","The Hanging Houses")},{"zone":"wall_passage","size":"small","name":T("벽 속 통로","The Passage in the Wall")}]
d['note_ko']='황혼낙하 2막 6절(80×80) — 호박 평원 남동 길 끝. 북쪽 들머리 → 위 마을(높이 8) → 큰 계단·매달린 집·벽 속 통로 → 관문 광장(높이 2 — 굳은 리네, sg_square 호박 망령 5, 등잔 셋) → 관문 탑 4층(sg_tower_stair 늘어진 그림자 4 — 덧문 셋, 꼭대기 닻 카스) 또는 쇠사슬 타고 권양기 방. 굳은 사람은 figures(생물 아님). seventh_anchor_cut이면 마을이 깨어난다. tools/maps/seventh_wall.py가 고친다.'
open(F,'w').write(dump(d)+'\n')
cut("seventh_arrive","seventh_gate",{"arrive":True},[
 {"cam":[40,8],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.4},
 {"fade":0,"fade_sec":1.2,"cam":[40,22],"sec":3.0,"text":T("아무 소리도 없다. 굴뚝 연기가 굴뚝 위에 그대로 서 있다.","There is no sound at all. The smoke stands still above the chimneys.")},
 {"cam":[40,42],"zoom":0.5,"sec":3.8,"text":T("길이 성벽 끝에서 끊기고, 벽 아래에 집들이 매달려 있다. 그 위로 쇠사슬이 마을을 가로지른다.","The road ends at the wall's edge, and houses hang from the face of it. Great chains cross the village overhead.")},
 {"cam":[42,54],"zoom":0.5,"sec":3.0,"title":T("일곱째 관문","The Seventh Gate"),"sub":T("열려 있었던 문","The Gate That Was Open")},
 {"cam":"party","zoom":1.0,"sec":1.6}])
cut("seventh_rine","seventh_gate",{"zone":"rine_spot"},[
 {"cam":[40,53],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.3,"wait":0.3},
 {"fade":0,"fade_sec":1.0,"cam":[40,57],"sec":3.0,"text":T("모두 문을 향해 뛰고 있다. 열다섯 해째.","Everyone is running for the gate. They have been for fifteen years.")},
 {"cam":[40,59],"zoom":2.0,"sec":2.6,"light":{"exposure":0.8,"tint":[1.2,0.98,0.72]},"light_sec":1.6,"wait":1.2,"text":T("한 아이만 뒤를 돌아보고 있다. 손을 내민 채로.","One child is looking back, with a hand held out.")},
 {"cam":"party","zoom":1.0,"sec":1.6}],["!seventh_anchor_cut","!torvan_daughter_woken"])
DROP={}
for n in "we": DROP["weight_"+n]={"drop":2.25,"sec":0.7}; DROP["weight_chain_"+n]={"show":False}
cut("seventh_falls","seventh_gate",{"flags":True},[
 {"cam":[40,42],"zoom":0.5,"cut":True,"fade":1,"fade_sec":0.0,"mover":{**{"weight_"+n:{"show":True} for n in "we"},**{"weight_chain_"+n:{"show":True} for n in "we"},**{"weight_down_"+n:{"show":False} for n in "we"}},"light":{"exposure":0.98,"tint":[1.1,0.98,0.84]},"light_sec":0.0,"wait":0.2},
 {"fade":0,"fade_sec":0.8,"wait":1.2,"text":T("쇠사슬이 운다.","The chains begin to groan.")},
 {"mover":DROP,"sfx":"thunder","wait":1.0},
 {"cam":[40,46],"zoom":0.5,"sec":2.2,"light":{"exposure":0.62,"tint":[1.1,0.8,0.7]},"light_sec":2.2,"sfx":"far_bell","text":T("하늘이 손가락 한 마디만큼 내려앉는다. 멀리서 종이 한 번 운다.","The sky sinks by a finger's breadth. Far off, a bell tolls once.")},
 {"cam":[40,56],"zoom":1.0,"sec":2.4,"light":{"exposure":0.8},"light_sec":2.0,"text":T("광장에서 누군가 숨을 몰아쉰다. 그리고 또 누군가.","In the square, someone gasps for breath. Then someone else.")},
 {"cam":[40,58],"sec":2.0,"title":T("내려앉은 하늘","The Sky Sinks")},
 {"cam":"party","zoom":1.0,"sec":1.4}],["seventh_anchor_cut"])
print(Z)
