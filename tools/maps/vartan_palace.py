"""바르탄 영지 — 빚으로 지은 저택과 빛의 벽(2026-12-24). 맵 JSON을 직접 고친다(원본 = data/maps/vartan_march.json). 다시 돌려도 결과가 같다."""
from base import *
F='data/maps/vartan_march.json'; d=json.load(open(F)); a=d['art']; TAG='[저택]'
L0=[l for l in d['layers'] if not l.get('note_ko','').startswith(TAG)]
# ── 앞날개 둘(ㄷ자) ──
WX,EX,WY=56,74,38
wing=lambda i,note,x,r0,r1,p0,p1,**k:{"id":i,"note_ko":note,"at":[x,WY],"base":3,"style":"manor","material":"stone","lit":k.pop('lit'),"zone":"manor","roof":{"type":"ns","key":"slate","rise":0.62,"chimneys":[[x+1.6,WY+2.0]]},
 "storeys":[{"level":4,"wall_h":4.0,"rows":r0,"props":p0,**k.pop('s0',{})},{"level":2,"wall_h":3.6,"name":k.pop('up'),"rows":r1,"props":p1,**k.pop('s1',{})}]}
R0=["#######","#....U#","#.....#","#.....#","#.....#","#.....#","###.###"]
R1=["#######","#....N#","#.....#","###d###","#.....#","#.....#","#######"]
west=wing('manor_west',"서쪽 날개 — 손님맞이 방. 앞에서 보이는 데만 꾸몄다",WX,R0,R1,
 [["round_table","candle",3,3],["armchair","e",1,3],["armchair","w",5,3],["potted_plant","tree",1,1],["painting","landscape",3,1],["candelabra","lit",1,5],["carpet","red",3,4]],
 [["dust","a",2,1,"walk"],["cobweb","corner_l",1,1,"walk"],["crate","broken",1,5],["dust","drift",3,5,"walk"]],lit=True,up=T("서쪽 날개 2층","West Wing, Upper Floor"),
 s0={"light_sources":[L("west_wing_lamp",3,3,2,3)]},
 s1={"examines":[ex("west_empty",[3,5],"int","investigation",10,T("빈 방","The Empty Room"),
  T("창가에만 휘장이 걸려 있고 방은 비었다. 벽지는 창에서 보이는 높이까지만 발랐다. 바닥에 가구를 끌고 나간 자국이 겹겹이 나 있다.","Curtains hang at the window, and nothing else is here. The paper on the walls stops just where it can no longer be seen from outside. Furniture has been dragged out over these boards again and again."),
  T("창가에만 휘장이 걸려 있고 방은 비었다.","Curtains hang at the window, and nothing else is here."))]})
east=wing('manor_east',"동쪽 날개 — 팔려고 덮어 둔 살림",EX,R0,R1,
 [["crate","stack",1,1],["statue","cloaked",2,1] if 'cloaked' in kit['statue']['variants'] else ["statue","intact",2,1],["display_cabinet","empty",1,3],["crate","intact",1,5],["dust","b",3,3,"walk"],["trunk","closed",5,5] if 'trunk' in kit else ["crate","intact",5,5]],
 [["dust","c",2,2,"walk"],["cobweb","corner_r",4,4,"walk"],["bed","messy",1,4]],lit=False,up=T("동쪽 날개 2층","East Wing, Upper Floor"),
 s0={"examines":[ex("east_tags",[1,3],"int","history",10,T("값이 매겨진 살림","Priced Furnishings"),
  T("물건마다 칼레단 전당포의 딱지가 붙어 있다. 은식기, 그림, 요람. 요람의 딱지만 누가 떼려다 만 흔적이 있다.","Every piece carries a tag from a Calledan pawnbroker: the silver, the paintings, a cradle. Someone began to peel the tag off the cradle, and stopped."),
  T("물건마다 칼레단 전당포의 딱지가 붙어 있다.","Every piece carries a tag from a Calledan pawnbroker."))]},
 s1={"objects":[chest("east_wing_chest",[5,5],15,{"gold":65,"potion_of_healing":1})]})
# ── 무너진 갱도 ──
MX,MY_,MW,MH=206,2,42,28
ROOMS=[[[29,7],[38,5],[40,11],[37,18],[29,17]],[[19,9],[31,10],[31,14],[19,13]],[[10,6],[15,3],[22,5],[23,14],[17,17],[11,14]],[[10,12],[15,14],[10,21],[6,19]],[[2,17],[8,15],[13,19],[11,26],[3,26]]]
CAVE=cave(d,TAG,'mine_gallery',T("바르탄 갱도","The Vartan Galleries"),[MX,MY_,MW,MH],ROOMS,160,140)
m_=lambda x,y:[MX+x,MY_+y]
MP=[P("mine_support","intact",*m_(30,12)),P("mine_support","sagging",*m_(19,9)),P("mine_cart","rubble",*m_(35,14)),P("mine_track","straight_h",*m_(33,14),flip=False),P("ore_vein","mined",*m_(14,5)),P("ore_vein","mined",*m_(20,6)),P("rubble","large",*m_(21,13)),P("wine_rack","half",*m_(5,17)),P("barrel","intact",*m_(4,24)),P("barrel","intact",*m_(5,24)),P("ore_vein","green",*m_(35,7)),P("crate","broken",*m_(10,24))]
MO=[crate("gallery_crate",m_(12,7),{"gold":18,"oil_flask":2}),chest("gallery_chest",m_(12,12),15,{"gold":90,"potion_of_healing":2})]
ML=[L("gallery_lamp_a",*m_(35,10),2,4),L("gallery_lamp_b",*m_(17,9),1,4),L("gallery_lamp_c",*m_(7,21),1,4)]
ME=[ex("gallery_wall",m_(12,14),"int","investigation",10,T("캐다 만 벽","The Abandoned Face"),
  T("은맥은 스무 해 전에 끊겼다. 그 뒤로도 곡괭이 자국이 서쪽으로 이어진다. 은을 찾은 것이 아니다. 저택 포도주 방까지, 채권자 몰래 드나들 길을 판 것이다.","The silver ran out twenty years ago, but the pick marks go on, heading west. They weren't looking for silver any more. They were digging a way to the manor's wine cellar, where the creditors wouldn't see."),
  T("은맥은 스무 해 전에 끊겼다. 그 뒤로도 곡괭이 자국이 서쪽으로 이어진다.","The silver ran out twenty years ago, but the pick marks go on, heading west."))]
MID={o['id'] for o in MO+ME}|{l['id'] for l in ML}
H=[h for h in d['houses'] if h['id']=='vartan_manor']
man=H[0]; man['links']=[{"a":[-1,5,6],"b":[0,2,1],"kind":"hatch","name":T("천장 뚜껑문으로 올라가기","Up through the hatch"),"name_b":T("바닥 뚜껑문으로 내려가기","Down through the hatch"),
 "bar":{"flag":"vm_vault_hatch","end":"a","text":T("뚜껑문이 위에서 걸려 있다. 틈으로 촛불 빛이 샌다.","The hatch is bolted from above. Candlelight leaks through the crack.")}}]
d['houses']=H+[west,east]
Z=zones_of(d['houses'],160,140,d['floors']); at=lambda h,k,c:[Z[(h,k)][0]+c[0],Z[(h,k)][1]+c[1]]
GX,GY,GW,GH=39,20,9,12   # 온실
d['links']=[{"a":[103,17],"b":m_(37,9),"kind":"cave","name":T("갱도로 들어가기","Into the galleries"),"name_b":T("갱도 밖으로 나가기","Out of the mine"),"art_a":"mine_support.intact","art_b":"stairs_up.worn"},
 {"a":m_(4,20),"b":at('vartan_manor',-1,[2,5]),"kind":"stairs","name":T("포도주 선반 뒤로 나가기","Out behind the wine racks"),"name_b":T("포도주 선반 뒤 갱도로","Into the tunnel behind the wine racks")},
 {"a":[GX+4,GY+2],"b":at('vartan_manor',-1,[22,13]),"kind":"hatch","name":T("온실 난로 굴로 내려가기","Down the greenhouse stoke-hole"),"name_b":T("온실로 올라가기","Up to the greenhouse")}]
d['zones']=[z for z in d['zones'] if z['id'] not in('greenhouse','mine_gallery')]+[{"id":"mine_gallery","points":R(MX,MY_,MX+MW-1,MY_+MH-1)},{"id":"greenhouse","points":R(GX,GY,GX+GW-1,GY+GH-1)}]
d['discoveries']=[x for x in d['discoveries'] if x['zone'] not in('greenhouse','mine_gallery')]+[{"zone":"greenhouse","size":"small","name":T("유리 온실","The Glasshouse")},{"zone":"mine_gallery","size":"small","name":T("무너진 갱도","The Ruined Galleries")}]
d['examines']=[e for e in d['examines'] if e['id'] not in('glass_bill',)+tuple(MID)]+ME+[ex("glass_bill",[GX+4,GY+7],"int","investigation",10,T("유리 값 청구서","The Glazier's Bill"),
 T("못에 꽂힌 청구서가 열두 장이다. 유리 값이 저택 값과 맞먹는다. 화분에는 이름표만 있고, 이름표의 꽃은 하나도 피어 있지 않다.","Twelve bills hang on a nail. The glass cost as much as the house. The pots have labels, and not one of the flowers on the labels is growing."),
 T("못에 꽂힌 청구서가 열두 장이다.","Twelve bills hang on a nail."))]
# ── 지형 ──
lay=lambda n:next(l for l in L0 if l.get('note_ko','').startswith(n))
new=[{"type":"region","note_ko":TAG+" 온실 바닥","points":R(GX,GY,GX+GW-1,GY+GH-1),"height":3,"wobble":0,"material":"stone","floor":"floor_flag","edge":"none"},
 {"type":"path","note_ko":TAG+" 온실 앞길","points":[[GX+4.5,GY+GH],[43.5,34],[49,34.5]],"width":2,"material":"earth","floor":"ground_hardpan","grade":False},
 {"type":"region","note_ko":TAG+" 앞뜰 판석","points":R(63,38,73,45),"height":3,"wobble":0,"material":"stone","floor":"floor_flag","edge":"none"}]
i=next(k for k,l in enumerate(L0) if l.get('note_ko','').startswith('문·틈'))
for l in L0:
    if l['type']=='scatter': l['avoid_floors']=sorted(set(l.get('avoid_floors',[]))|{'floor_flag','street_gravel'})
d['layers']=L0[:i]+new+[l for l in L0[i:] if l['type']!='scatter']+CAVE+[l for l in L0[i:] if l['type']=='scatter']
d['objects']=[o for o in d['objects'] if o['id'] not in MID]+MO
d['light_sources']=[o for o in d['light_sources'] if o['id'] not in MID]+ML
# ── 볼거리 ──
CX=(63+74)/2
gm=lambda i,fn,x,z,**k:{"id":i,"kind":"custom","file":"march_mesh","fn":fn,"cell":[x,z],"y":0.0,**k}
d['movers']=[gm("glasshouse","glasshouse",GX+GW/2-.5,GY+GH/2-.5,w=GW-1,d=GH-1,h=2.1,broken=0.22,seed=5)]+[gm("border_%d"%k,"curtain",156.5,6.5+14*k,len=14,h=13.0,fold=1.5,streak=0.35) for k in range(10)]
a['moods']=[m for m in a.get('moods',[]) if 'rect' not in m]+[{"rect":[144,1,16,138],"exposure":0.98,"tint":[1.15,1.0,0.8],"shadow":[1.0,0.84,0.84]},{"rect":[130,1,14,138],"exposure":0.98,"tint":[1.1,1.0,0.86],"shadow":[0.96,0.88,0.94]}]
# ── 소품 ──
wall={(x,y) for x in range(GX,GX+GW) for y in range(GY,GY+GH) if x in(GX,GX+GW-1) or y in(GY,GY+GH-1)}-{(GX+3,GY+GH-1),(GX+4,GY+GH-1),(GX+5,GY+GH-1)}
NEW=[P("fountain","dry",68,40),P("planter","shrub",64,39),P("planter","shrub",72,39),P("planter","shrub",64,44),P("planter","shrub",72,44),P("flag_pole","quartered",63,45),P("flag_pole","quartered",73,45)]
BED=[]
for r,y in enumerate((GY+2,GY+4,GY+6,GY+8)):
    for x in(GX+1,GX+2,GX+6,GX+7): BED.append(P("planter",("dead","herb","dead","empty","shrub","dead","broken")[(x*3+y)%7],x,y))
BED+=[P("potted_plant","dead",GX+1,GY+9),P("potted_plant","fern",GX+7,GY+9),P("workbench","tools",GX+7,GY+1),P("vines","dead",GX+1,GY+1)]
NEW+=MP
NP={tuple(p['at']) for p in NEW+BED if p['id'] not in('mine_track',)}
wings={(x,y) for X in(WX,EX) for x in range(X,X+7) for y in range(WY,WY+7)}
lk={tuple(l[k]) for l in d['links'] for k in 'ab'}
glass={(x,y) for x in range(GX,GX+GW) for y in range(GY,GY+GH+1)}
court={(x,y) for x in range(63,74) for y in range(38,46)}
bad=lambda c:tuple(c) in wings|lk|glass|court or c[0]>=160
gone={tuple(p['at']) for p in a['props'] if bad(p['at'])}
a['props']=[p for p in a['props'] if not bad(p['at'])]+NEW+BED+[P("torch_wall","lit",66,38)]
a['ruin_build']=[r for r in a['ruin_build'] if not (int(r.get('x',0)),int(r.get('z',0))) in glass|court|wings]
nb=NP|wall
d['flags']=[f for f in d['flags'] if tuple(f['cell']) not in gone|nb and not bad(f['cell'])]+[{"cell":list(c),"flags":["impassable"]} for c in sorted(nb)]
open(F,'w').write(dump(d)+'\n')
cut("vartan_arrive","vartan_march",{"arrive":True},[
 {"cam":[20,126],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.4},
 {"fade":0,"fade_sec":1.2,"cam":[60,102],"zoom":0.5,"sec":3.6,"text":T("천막이 끝없이 서 있다. 동쪽으로 가던 사람들이 여기서 멈췄다.","Tents without end. The people who were heading east have stopped here.")},
 {"cam":[68,38],"zoom":0.5,"sec":3.6,"title":T("바르탄 영지","The Vartan March"),"sub":T("빚으로 지은 집","A House Built on Debt")},
 {"cam":[150,60],"zoom":0.5,"cut":True,"fade":1,"fade_sec":0.3,"wait":0.2},
 {"fade":0,"fade_sec":0.8,"cam":[150,78],"sec":3.2,"text":T("그 너머에 빛의 벽이 서 있다. 하늘까지.","Beyond it stands a wall of light, all the way to the sky.")},
 {"cam":"party","zoom":1.0,"fade":0,"cut":True}])
cut("vartan_tithe","vartan_march",{"zone":"tithe_gate"},[
 {"cam":[104,94],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.3,"wait":0.2},
 {"fade":0,"fade_sec":0.8,"cam":[120,88],"sec":3.0,"text":T("밧줄 하나에 열두 사람이 묶여 있다. 앞사람이 걸으면 뒷사람도 걷는다.","Twelve people on one rope. When the first one walks, so does the last.")},
 {"cam":[120,99],"sec":3.4,"text":T("아무도 울지 않는다. 저 너머에서는 아프지 않다고 들었기 때문이다.","No one is crying. They've been told that nothing hurts on the other side.")},
 {"cam":[109,95],"zoom":1.0,"sec":2.0,"title":T("헌납의 밤","The Night of the Tithe")},
 {"cam":"party","zoom":1.0,"sec":1.2}],["!act1_refugees_saved","!act1_refugees_given","!act1_odric_blackmailed"])
cut("vartan_border","vartan_march",{"zone":"border"},[
 {"cam":"party","zoom":1.0,"cut":True,"light":{"exposure":1.0,"tint":[1.2,1.0,0.74]},"light_sec":0.8,"wait":0.6},
 {"cam":[153,92],"zoom":0.5,"sec":3.0,"sfx":"arcane","text":T("가까이 오니 소리가 먼저 사라진다. 바람도, 발소리도.","Close up, the sound goes first. The wind. Your own footsteps.")},
 {"cam":[155,84],"zoom":0.5,"sec":3.0,"title":T("황혼 경계","The Dusk Border"),"sub":T("여기서부터 해가 지지 않는다","From Here the Sun Does Not Set")},
 {"cam":"party","zoom":1.0,"sec":1.4}])
print(Z)
