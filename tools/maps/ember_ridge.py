"""언덕길 — 아직 타고 있는 산(2026-12-24). 맵 JSON을 직접 고친다(원본 = data/maps/ember_road.json). 다시 돌려도 결과가 같다."""
from base import *
from math import hypot
F='data/maps/ember_road.json'; d=json.load(open(F)); a=d['art']; TAG='[불씨]'; W=80
L0=[l for l in d['layers'] if not l.get('note_ko','').startswith(TAG)]
if L0[0]['height']==1:   # 협곡을 깊이 파려고 땅을 통째로 두 단 올린다(한 번만)
    for l in L0:
        if 'height' in l: l['height']+=2
    d['note_ko']=d['note_ko'].replace('높이 1(길)·2(마차 터)·3(바위 턱·언덕·능선)·4(사이라 바위)','높이 3(길)·4(마차 터)·5(바위 턱·언덕·능선)·6(사이라 바위)·0(협곡 바닥)')
# ── 협곡 ──
GORGE=[[24,75],[40,78],[62,78],[72,72],[77,58],[78,34],[58,34],[63,42],[62,56],[54,68],[42,73.5],[24,74]]
new=[{"type":"region","note_ko":TAG+" 협곡 바닥(높이 0 절벽)","points":GORGE,"height":0,"wobble":1.0,"material":"earth","floor":"ground_ash","edge":"cliff"},
 {"type":"path","note_ko":TAG+" 협곡으로 내려가는 길","points":[[8,73],[14,75],[20,76],[27,76],[34,76.4]],"width":2.4,"material":"earth","floor":"ground_hardpan"},
 {"type":"light","note_ko":TAG+" 협곡 그늘","points":GORGE,"light":"dim"}]
GS=[{"type":"scatter","note_ko":TAG+" 협곡 잔해","props":[["debris_wood",3,"splinters"],["debris_wood",2,"planks"],["bones",2,"scatter_a"],["ash_pile",3,"ash"],["rubble",2,"scatter"],["glow_crack",2,"red"],["drift",3,"ash"]],"density":0.06,"min_gap":1,"block":False,"points":GORGE},
 {"type":"scatter","note_ko":TAG+" 협곡 바위","props":[["rock_basalt",2,"scorched"],["boulder_mossy",1,"b"],["stump",2,"burnt"],["tree_burning",2,"charred"]],"density":0.02,"min_gap":4,"block":True,"points":GORGE}]
# ── 늑대 굴 뒷굴 ──
MX,MY_,MW,MH=126,2,34,22
CAVE=cave(d,TAG,'wolf_tunnel',T("재가 스민 굴","The Ash-Choked Burrow"),[MX,MY_,MW,MH],[[[2,12],[9,10],[12,15],[8,19],[2,18]],[[9,12],[15,8],[18,11],[12,16]],[[14,3],[23,2],[25,9],[20,13],[14,11]],[[22,7],[29,9],[32,14],[28,18],[22,15]]],W,80)
m_=lambda x,y:[MX+x,MY_+y]
MP=[P("bones","pile",*m_(5,13)),P("bones","ribcage",*m_(20,5)),P("roots","a",*m_(16,5)),P("glow_crack","red",*m_(18,8)),P("glow_crack","red",*m_(27,12)),P("nest","base",*m_(23,7)),P("rubble","large",*m_(24,14)),P("skeleton","sitting",*m_(29,16)),P("ash_pile","ash",*m_(11,13)),P("ash_pile","pyre",*m_(26,16))]
MO=[crate("burrow_pack",m_(30,16),{"gold":22,"potion_of_healing":1})]
ML=[L("ember_burrow_%d"%k,*m_(x,y),1,4) for k,(x,y) in enumerate([(6,15),(18,8),(27,12)])]
ME=[ex("burrow_marks",m_(21,9),"wis","survival",12,T("한 방향으로 난 발자국","Tracks Running One Way"),
  T("늑대 발자국이 모두 서쪽으로 나 있다. 사냥하러 다닌 길이 아니라 달아난 길이다. 불이 산을 탄 밤, 짐승들은 새끼를 물고 이 굴로 빠져나왔다.","Every wolf track points west. This isn't a hunting trail. It's the way they fled. The night the fire climbed the mountain, they carried their pups out through here."),
  T("늑대 발자국이 모두 서쪽으로 나 있다.","Every wolf track points west.")),
 ex("hanging_wagon",[68,32],"int","investigation",10,T("벼랑에 걸린 마차","The Wagon on the Edge"),
  T("밧줄 두 가닥이 마차를 붙들고 있다. 십오 년을 버텼다. 짐칸에 이름표가 달린 신발이 가지런히 놓여 있다. 아이 것 넷, 어른 것 하나.","Two ropes hold the wagon. They have held it for fifteen years. In the bed, shoes with name tags are set out in a neat row. Four are a child's size. One is not."),
  T("밧줄 두 가닥이 마차를 붙들고 있다. 십오 년을 버텼다.","Two ropes hold the wagon. They have held it for fifteen years."))]
MO.append(chest("gorge_strongbox",[70,40],15,{"gold":70,"potion_of_healing":1}))
MID={o['id'] for o in MO+ME}|{l['id'] for l in ML}
ROPE=([64,32],[64,35]); CREV=([75,12],[74,37]); DEN=([18,19],m_(4,15)); OUT=([47,12],m_(30,12))
d['links']=[{"a":ROPE[0],"b":ROPE[1],"kind":"rope","name":T("마차 밧줄을 타고 협곡으로","Down the wagon rope into the gorge"),"name_b":T("마차 밧줄을 타고 오르기","Up the wagon rope")},
 {"a":CREV[0],"b":CREV[1],"kind":"stairs","name":T("바위 틈으로 내려가기","Down through the cleft"),"name_b":T("바위 틈으로 고갯마루에","Up the cleft to the crest"),"art_a":"pit_trap.empty","art_b":"stairs_up.worn"},
 {"a":DEN[0],"b":DEN[1],"kind":"cave","name":T("굴 안쪽 틈으로","Into the crack behind the den"),"name_b":T("늑대 굴로","To the wolf den"),"art_a":"wall_hole.a","art_b":"stairs_up.worn"},
 {"a":OUT[0],"b":OUT[1],"kind":"cave","name":T("재 덮인 굴로 들어가기","Into the ash-choked burrow"),"name_b":T("협로 북쪽으로 나가기","Out north of the pass"),"art_a":"pit_trap.empty","art_b":"stairs_up.worn"}]
d['zones']=[z for z in d['zones'] if z['id'] not in('gorge','wolf_tunnel')]+[{"id":"gorge","points":GORGE},{"id":"wolf_tunnel","points":R(MX,MY_,MX+MW-1,MY_+MH-1)}]
d['discoveries']=[x for x in d['discoveries'] if x['zone'] not in('gorge','wolf_tunnel')]+[{"zone":"gorge","size":"medium","name":T("마차 떨어진 골","Wagonfall Gorge")},{"zone":"wolf_tunnel","size":"small","name":T("재가 스민 굴","The Ash-Choked Burrow")}]
d['objects']=[o for o in d['objects'] if o['id'] not in MID]+MO; d['light_sources']=[o for o in d['light_sources'] if o['id'] not in MID]+ML
d['examines']=[e for e in d['examines'] if e['id'] not in MID]+ME
# ── 숲을 숯나무로 ──
BURN={'tree_pine':[["tree_pine",3,"dead"],["tree_burning",4,"charred"]],'tree_broadleaf':[["tree_burning",3,"charred"],["tree_broadleaf",1,"bare"]],'bush':[["stump",2,"burnt"]],'log':[["log",2,"burnt"]],'boulder_mossy':[["rock_basalt",2,"scorched"]]}
for l in L0:
    if l['type']!='scatter': continue
    pr=[]
    for p in l['props']:
        for q in BURN.get(p[0],[p]):
            if [q[0],q[2]] not in [[r[0],r[2]] for r in pr]: pr.append(q)
    l['props']=[p for p in pr if p[0] not in('mushroom','toadstool','moss_patch','flowers') and p[2]!='fern' or p[0]=='weeds' and p[2]!='fern'] or pr
    if '동쪽 들 숲' in l['note_ko']: l['avoid_floors']=sorted(set(l.get('avoid_floors',[]))|{'ground_ash'})
    l['avoid_floors']=sorted(set(l.get('avoid_floors',[]))|{'street_gravel'})
# ── 볼거리 ──
a['ruin_build']=[r for r in a['ruin_build'] if r['kind']!='tree']
paths=[l['points'] for l in L0+new if l['type']=='path']
def far(x,y,r):
    for p in paths:
        for u,v in zip(p,p[1:]):
            for t in range(21):
                if hypot(u[0]+(v[0]-u[0])*t/20-x,u[1]+(v[1]-u[1])*t/20-y)<r: return False
    return True
taken={tuple(o['cell']) for k in('objects','spawns','examines','light_sources') for o in d[k]}|{tuple(p['at']) for p in a['props']}|{tuple(l[k]) for l in d['links'] for k in 'ab'}
r2=random.Random(31); groves=[]; tb=set()
for n,(x0,y0,x1,y1) in enumerate([(27,13,42,24),(2,46,22,56),(44,2,58,18),(27,55,44,71),(46,52,60,66),(2,58,16,70),(44,36,60,38)]):
    ts=[]
    for _ in range(400):
        x,y=r2.randint(x0,x1),r2.randint(y0,y1)
        if len(ts)>=7: break
        if not far(x,y,2.4) or any((x+u,y+v) in taken for u in(-1,0,1) for v in(-1,0,1)) or any(abs(x-t[0])+abs(y-t[1])<4 for t in tb) or (28<=x<=56 and 27<=y<=50): continue
        ts.append((x,y)); tb.add((x,y))
    if ts: groves.append((n,ts))
d['movers']=[{"id":"grove_%d_%d"%(n,k),"kind":"custom","file":"ember_mesh","fn":"grove","cell":[x,y],"y":0.0,"trees":[[0,0,round(r2.uniform(3.4,5.2),2)]],"seed":n*9+k} for n,ts in groves for k,(x,y) in enumerate(ts)]
d['movers']+=[{"id":"wagon_%d"%k,"kind":"custom","file":"ember_mesh","fn":"wagon","cell":[x,33],"y":0.0,"seed":k+2,"dip":dp} for k,(x,dp) in enumerate([(61,40),(68,52),(74,34)])]
HEAP=[s_['cell'] for s_ in d['spawns'] if s_['id'].startswith('ashcloak_')]
d['movers']+=[{"id":"ash_heap_%d"%k,"kind":"custom","file":"ember_mesh","fn":"heap","cell":c,"y":0.0,"seed":k+1,"when":["!cut_ember_ashcloaks"]} for k,c in enumerate(HEAP)]
wg={(x+u,33) for x in(61,68,74) for u in(-1,0,1)}
# ── 소품·막는 칸 ──
NEW=MP+[P("cart","broken",66,38),P("cart","broken",73,46),P("debris_wood","planks",68,37),P("skeleton","lying",65,41),P("cart","broken",60,70),P("burnt_furniture","bed",67,45),P("abandoned_things","bundle",63,38),P("tree_burning","charred",72,60)]
NK={(p['id'],p['v'],tuple(p['at'])) for p in NEW}
a['props']=[p for p in a['props'] if (p['id'],p['v'],tuple(p['at'])) not in NK and tuple(p['at']) not in {tuple(l[k]) for l in d['links'] for k in 'ab'}|wg and p['at'][0]<W]+NEW
nb={tuple(p['at']) for p in NEW if p['id'] not in('glow_crack','ash_pile','abandoned_things','debris_wood','roots','bones')}|tb|wg
OLD={tuple(c) for c in a.get('ember_block',[])}
a['ember_block']=[list(c) for c in sorted(nb)]
d['flags']=[f for f in d['flags'] if tuple(f['cell']) not in nb|OLD]+[{"cell":list(c),"flags":["impassable"]} for c in sorted(nb)]
lc=[l[k] for l in d['links'] for k in 'ab']
CLR=[{"type":"flags","note_ko":TAG+" 굴 입구 치움","points":R(c[0]-(c[0]<W),c[1],c[0]+(c[0]<W),c[1]+1),"flags":["impassable"],"remove":True} for c in lc if c!=[64,32]]
i=next(k for k,l in enumerate(L0) if l['type']=='path')
LI=[l for l in L0 if l['type']!='scatter']; SC=[l for l in L0 if l['type']=='scatter']
j=next(k for k,l in enumerate(LI) if l['type']=='light')
d['layers']=LI[:j]+new[:2]+LI[j:]+new[2:]+CAVE+SC+GS+CLR
# ── 빛깔 ──
a['meadow_look']='ash'; a['limewash']={"grass":[0.42,0.34,0.3,0.72],"grass_dry":[0.46,0.35,0.28,0.6],"moss":[0.36,0.31,0.29,0.72],"dirt":[0.5,0.42,0.38,0.3],"rock_top":[0.44,0.38,0.36,0.45]}
a['air']={"motes":[["ember",3],["ash",3]],"density":1.3,"haze":0.1,"mist_col":[0.72,0.42,0.3]}
a['surround']={"biome":"forest","floor":"ground_ash","patch":"ground_hardpan","wall":[["tree_burning",5,["charred"]],["tree_pine",3,["dead"]],["rock_basalt",2,["scorched"]]],"low":[["stump",3,["burnt"]],["log",2,["burnt"]],["rock_basalt",1,["scorched"]]],"far":[["tree_burning",4,["charred"]],["tree_pine",2,["dead"]],["stump",1,["burnt"]]]}
a['moods']=[{"exposure":0.96,"tint":[1.1,0.94,0.84],"shadow":[0.9,0.66,0.62]},{"rect":[56,34,23,45],"exposure":0.9,"tint":[1.12,0.84,0.7],"shadow":[0.74,0.5,0.56]},{"rect":[3,13,25,30],"exposure":0.9,"tint":[1.0,0.92,0.9],"shadow":[0.66,0.62,0.78]}]
open(F,'w').write(dump(d)+'\n')
cut("ember_arrive","ember_road",{"arrive":True},[
 {"cam":[8,74],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.4},
 {"fade":0,"fade_sec":1.0,"cam":[26,58],"zoom":0.5,"sec":4.0,"sfx":"fire","text":T("산이 아직 타고 있다. 불꽃은 없다. 나무 속에서만 탄다.","The mountain is still burning. There are no flames. It burns inside the trees.")},
 {"cam":[67,37],"zoom":0.5,"sec":4.6,"title":T("언덕길","The Ember Road"),"sub":T("피난 마차는 여기까지 왔다","This Is as Far as the Wagons Got")},
 {"cam":"party","zoom":1.0,"cut":True,"fade":0}])
cut("ember_ashcloaks","ember_road",{"zone":"ambush"},[
 {"cam":"party","zoom":1.0,"cut":True,"light":{"exposure":0.72,"tint":[1.0,0.86,0.82],"shadow":[0.7,0.6,0.66]},"light_sec":0.8,"sfx":"step_gravel","wait":0.6,"text":T("재가 내린다. 바람도 없는데.","Ash is falling. There is no wind.")},
 {"cam":[36,38],"zoom":1.0,"sec":2.2,"wait":0.4},
 {"mover":{"ash_heap_0":{"show":False},"ash_heap_1":{"show":False}},"sfx":"armor","cam":[36,38],"zoom":1.0,"sec":1.6,"text":T("바위 위의 재 더미가 일어선다. 망토다.","The heaps of ash on the rocks stand up. They are cloaks.")},
 {"cam":[50,43],"zoom":1.0,"sec":1.6},
 {"mover":{"ash_heap_2":{"show":False},"ash_heap_3":{"show":False}},"sfx":"bow_draw","wait":1.2},
 {"cam":[40,30],"zoom":1.5,"sec":2.0,"sfx":"combat_start","light":{"exposure":1.0,"tint":[1.16,0.92,0.78],"shadow":[0.9,0.62,0.6]},"light_sec":0.8,"title":T("재망토","The Ashcloaks")},
 {"cam":"party","zoom":1.0,"sec":1.2}])
print(len(d['movers']),sorted(tb)[:5])
