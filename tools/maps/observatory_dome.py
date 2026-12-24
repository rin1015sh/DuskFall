"""옛 천문관 — 여덟모 탑·갈라지는 돔·세 겹 고리 길(2026-12-24). 맵 JSON을 직접 고치는 도구(원본 = data/maps/old_observatory.json). 다시 돌려도 결과가 같다."""
from base import *
import math
F='data/maps/old_observatory.json'; d=json.load(open(F)); a=d['art']
W0,H0,X0,Y0=27,23,27,7; C=(13.5,11.5)
H=next(h for h in d['houses'] if h['id']=='observatory')
OB={o['id']:o for s in H['storeys'] for o in s.get('objects',[])}; EX={e['id']:e for s in H['storeys'] for e in s.get('examines',[])}
SP={p['id']:p for s in H['storeys'] for p in s.get('spawns',[])}
def at(o,x,y,**k): o=dict(o); o['cell']=[x,y]; o.update(k); return o
dist=lambda x,y:math.hypot(x+.5-C[0],y+.5-C[1])
new=lambda: Plan.octagon(W0,H0)
# ── 1층 서고 ──
p0=new()
for y in(1,2): p0.line(1,y,25,y,'2')
for x in range(1,26):
    if p0.base[3][x]=='.' and (x<=6 or x>=20): p0.g[3][x]='1'
p0.put(18,1,'U')
p0.line(1,16,25,16); p0.line(10,17,10,21); p0.line(16,17,16,21)
for x in(12,13,14): p0.put(x,16,'.')
p0.put(10,19,'d').put(16,19,'d'); p0.g[22][13]='.'
p0.well(13.5,9.5,2.5)
BS=[]
for r,n,sk in((5.4,22,0),(8.6,34,1)):
    for k in range(n):
        t=2*math.pi*(k+.5)/n; x=int(13.5+r*math.cos(t)); y=int(9.5+r*.86*math.sin(t))
        if not(4<=y<=14) or abs(x-13)<=1 or abs(y-9)<=1 or [x,y] in BS or p0.g[y][x]!='.' or (sk and x in(4,5,21,22) and y in(5,13)): continue
        BS.append([x,y])
vs=['full','full_b','half','full','ladder','full','empty','full_b']
s0={"level":4,"wall_h":4.0,"floor":"floorboard","heights":{"U":2},"rows":p0.rows(),"mood":{"exposure":0.94,"tint":[1.12,0.98,0.8],"shadow":[0.86,0.8,0.98]},
"well":{"at":[13.5,9.5],"r":2.6,"depth":1.6,"glow":[0.5,0.42,0.3]},
"zones":[{"id":"stacks","rect":[1,1,25,21]}],
"light_sources":[L("stacks_lamp_w",2,9,2,3),L("stacks_lamp_e",24,9,2,3),L("stacks_door_lamp",13,18,1,4),L("stacks_script",6,18,1,4),L("stacks_orrery",13,8,2,4)],
"objects":[at(OB['stacks_oil_a'],18,5),at(OB['stacks_oil_b'],21,20),at(OB['stacks_chest'],6,20),at(OB['stacks_larder'],24,17)],
"examines":[at(EX['anchor_roster'],13,4),at(EX['anchor_roster_isern'],13,4)],
"spawns":[at(SP['stacks_mage_0'],9,5),at(SP['stacks_mage_1'],22,9,patrol=[[22,9],[4,9]]),at(SP['stacks_mage_2'],9,2)],
"movers":[{"kind":"orrery","cell":[13,9],"y":3.2,"r":3.1,"rpm":1.6},{"kind":"shaft","cell":[8,9],"top":7.0,"lean":-3.0,"lean_z":-2.0,"w0":0.8,"w1":2.2,"col":[1.0,0.8,0.5,0.2]},{"kind":"shaft","cell":[20,13],"top":7.0,"lean":-3.0,"lean_z":-2.0,"w0":0.8,"w1":2.2,"col":[1.0,0.8,0.5,0.18]}],
"props":[["bookshelf_tall",vs[i%8],x,y] for i,(x,y) in enumerate(BS)]+[["bookshelf","full",9,1],["bookshelf","full",11,1],["bookshelf","half",15,1],["books","tall",13,1],["scrolls","case",17,1,"walk"],["lectern","open",13,4],
 ["books","scattered",11,6,"walk"],["papers","a",17,12,"walk"],["papers","b",4,8,"walk"],["candelabra","lit",2,9],["candelabra","lit",24,9],
 ["desk","cluttered",5,18],["chair","n",5,19],["desk","intact",8,18],["chair","n",8,19],["scrolls","pile",9,21],["wall_shelf","books",4,17],["wall_shelf","books",7,17],["candles","stubs",6,18,"walk"],["papers","stack",3,17,"walk"],
 ["goods_shelf","hardware",18,17],["goods_shelf","sparse",20,17],["lantern","unlit",19,19,"walk"],["workbench","tools",18,21],["crate","stack",22,19],["lantern","lit",12,18,"walk"],["coat_pegs","cloaks",11,17],["carpet","worn",13,14]]}
# ── 2층 계산실 ──
p1=new()
p1.line(15,1,15,8); p1.line(15,11,15,14); p1.line(15,7,25,7); p1.line(1,14,25,14)
p1.put(18,1,'N').put(16,1,'U').put(20,7,'d').put(6,14,'d').put(20,14,'d')
s1={"level":4,"wall_h":3.8,"floor":"floorboard","name":T("계산실","Calculation Room"),"rows":p1.rows(),"mood":{"exposure":0.96,"tint":[0.94,0.98,1.1],"shadow":[0.8,0.84,1.12]},
"zones":[{"id":"calc_room","rect":[1,1,14,13]},{"id":"calc_landing","rect":[16,1,10,6]},{"id":"calc_landing","rect":[16,8,10,6]},{"id":"calc_office","rect":[1,15,25,7]}],
"light_sources":[L("calc_lamp_w",2,8,2,4),L("calc_lamp_e",14,6,2,4),L("calc_landing_lamp",20,3,1,4),L("calc_store_lamp",18,10,1,4),L("calc_office_lamp",21,18,2,4),L("calc_sunbeam",10,3,4,3,off=True)],
"objects":[at(OB['calc_office_chest'],19,20)],
"examines":[at(EX['osrel_calc'],7,2),at(EX['osrel_calc_isern'],7,2)],
"spawns":[at(SP['osrel'],10,3),at(SP['calc_mage_0'],8,3),at(SP['calc_mage_1'],12,2),at(SP['calc_mage_2'],11,6)],
"movers":[{"kind":"orrery","cell":[5,8],"y":2.6,"r":1.7,"rpm":3.0},{"kind":"numbers","cell":[7,6],"n":12,"w":9,"h":2.6}],
"props":[["wall_tablet",v,x,1] for v,x in(("a",8),("b",10),("c",12),("a",14))]+[["magic_circle","b_chalk",8,8],["magic_circle","c_chalk",5,8],["round_table","candle",10,8],["desk","cluttered",3,6],["chair","toppled",4,5,"walk"],["desk","cluttered",7,11],
 ["papers","a",6,5,"walk"],["papers","b",9,5,"walk"],["papers","a",11,9,"walk"],["papers","stack",3,10,"walk"],["books","scattered",12,10,"walk"],["books","tall",13,1],["lectern","open",5,3],["bookshelf","broken",4,13],["bookshelf","half",13,13],["bookshelf","full",9,13],
 ["ancient_machine","dormant",11,12],["candelabra","lit",2,8],["candelabra","lit",14,6],["bench","base",18,5],["candelabra","lit",20,3],["potted_plant","tree",22,6],
 ["crate","stack",25,8],["bookshelf","empty",23,8],["scrolls","case",17,8],["storage_jar","group",16,13],["bed","messy",24,11],["lantern","lit",18,10,"walk"],
 ["desk","intact",12,17],["armchair","s",12,16],["bookshelf_tall","full",9,15],["bookshelf_tall","half",16,15],["display_cabinet","curios",18,15],["trinket","hourglass",11,17],["painting","empty_frame",13,15],["carpet","blue",12,19],["armchair","w",17,18],
 ["candelabra","lit",21,18],["bookshelf","full",3,15],["books","stack",4,16],["scrolls","open",14,18,"walk"],["potted_plant","tree",7,20]]}
# ── 꼭대기: 고리 길 ──  바깥 바닥 ≥7.4 · 틈 · 가운데 고리 3.4~5.9 · 틈 · 렌즈 자리 2.1
p2=new(); SPAN_A=[]; SPAN_B=[]
for y in range(H0):
    for x in range(W0):
        q=dist(x,y)
        if p2.base[y][x]!='.': continue
        if 5.9<=q<7.4:
            if x in(12,13,14) and y>11: SPAN_A.append([x,y])
            else: p2.g[y][x]='O'
        elif 2.1<=q<3.35:
            if y in(10,11,12) and x<13: SPAN_B.append([x,y])
            else: p2.g[y][x]='O'
p2.put(16,1,'N')
crank=lambda i,x,y,f,verb:{"id":i,"cell":[x,y],"material":"metal","hp":40,"ac":19,"blocks_movement":True,"art":"great_mirror.dormant","lever":{"on":False,"once":True,"verb":verb,"links":[{"flag":f,"do":"on"}]}}
art_off,art_on="winch.idle","winch.turned"
def ck(o): o['art']=art_off; o['lever'].update(art_off=art_off,art_on=art_on); return o
lens=at(OB['sun_lens'],13,11); lens['lever']=dict(lens['lever']); lens['lever']['links']=[{"light":"calc_sunbeam"},{"surface":"fire","cell":[10,3],"radius":2,"storey":1},{"flag":"ob_dome_open","do":"on"}]
s2={"level":4,"wall_h":3.6,"floor":"paver","name":T("관측대","Observation Deck"),"rows":p2.rows(),"mood":{"exposure":0.9,"tint":[1.1,0.9,0.86],"shadow":[0.72,0.68,1.1]},
"well":{"at":list(C),"r":7.3,"depth":3.8,"glow":[0.3,0.34,0.55],"span":True,"gaps":[[180,13]]},
"zones":[{"id":"observatory_top","rect":[1,1,25,21]}],"light_sources":[L("top_ring_lamp",13,20,2,4),L("top_stair_lamp",18,2,2,3),L("top_lens",13,9,1,3)],
"objects":[ck(crank("ring_crank_a",17,19,"ob_ring_a",T("바깥 고리 돌리기","Turn the outer ring"))),ck(crank("ring_crank_b",17,13,"ob_ring_b",T("안쪽 고리 돌리기","Turn the inner ring"))),lens,
 chest("ring_chest",[13,6],20,{"gold":180,"potion_of_greater_healing":1,"spell_scroll_misty_step":1})],
"examines":[at(EX['observatory_sun'],12,20),
 ex("ring_chart",[9,9],"int","arcana",13,T("고리 길의 별자리","Stars on the Ring Walk"),
  T("고리 바닥에 놋쇠 별을 박아 두었다. 한 바퀴가 하룻밤이다. 학생들은 밤마다 이 고리를 밀며 계절을 걸었다. 마지막 바퀴는 가을에 멈춰 있다.","Brass stars are set into the ring's floor. One full turn is one night. The students pushed it round every evening and walked through the seasons. The last turn stopped in autumn."),
  T("고리 바닥에 놋쇠 별을 박아 두었다.","Brass stars are set into the ring's floor."))],
"movers":[{"id":"ring_walk","kind":"custom","file":"observatory_mesh","fn":"ring_walk","cell":[13,11],"r0":3.4,"r1":5.95,"arm":7.6,"turn_when":{"when":["ob_ring_a"],"from":20,"to":-90,"sec":3.0}},
 {"id":"ring_heart","kind":"custom","file":"observatory_mesh","fn":"island","cell":[13,11],"r":2.15,"arm":3.55,"turn_when":{"when":["ob_ring_b"],"from":70,"to":180,"sec":2.6}},
 {"id":"top_beam","kind":"shaft","cell":[13,11],"top":14.0,"lean":-5.0,"lean_z":3.0,"w0":1.0,"w1":3.4,"col":[1.0,0.72,0.4,0.34],"when":["ob_dome_open"]}],
"props":[["rune_stone","dormant",5,6],["rune_stone","dormant_b",21,6],["rune_stone","dormant_c",4,15],["rune_stone","dormant",22,16],["desk","cluttered",9,2],["bookshelf","half",10,1],["bookshelf","full",12,1],["wall_tablet","c",13,1],["wall_tablet","a",14,1],
 ["scrolls","pile",8,3],["papers","b",7,4,"walk"],["books","stack",3,8],["display_cabinet","empty",24,8],["workbench","tools",24,12],["crate","broken",20,19],["trinket","hourglass",3,13],["armchair","e",2,12],["candelabra","unlit",7,19],["candelabra","unlit",20,20],["statue","intact",2,10],["statue","headless",24,15],["bench","base",14,21],["bench","base",12,21]]}
H.update({"note_ko":"옛 천문관 — 여덟모 탑. 1층 서고(하늘 모형 둘레의 둥근 책장), 2층 계산실, 꼭대기 관측대(허공에 뜬 고리 길 셋). 바깥은 갈라지는 구리 돔","at":[X0,Y0],"shape":p0.shape,"storeys":[s0,s1,s2],"roof":{"type":"flat"},"style":"spire",
 "links":[{"a":[0,22,18],"b":[1,24,13],"kind":"ladder","name":T("천장 구멍으로 올라가기","Climb through the ceiling hatch"),"name_b":T("등유 창고로 내려가기","Climb down to the oil store")},
  {"a":[1,2,16],"b":[2,2,14],"kind":"ladder","name":T("부원장의 사다리 오르기","Climb the vice-director's ladder"),"name_b":T("부원장실로 내려가기","Climb down to the office")}]})
# ── 돔 둘레 바깥길 ──
pr=new(); rows=[]
for y in range(H0): rows.append(''.join('.' if pr.base[y][x]=='.' and 8.75<dist(x,y)<11.0 and y>=8 else ' ' for x in range(W0)))
walk={"id":"dome_walk","note_ko":"돔 둘레 바깥길 — 관측대 창에서 나와 동쪽 밧줄로 마당에 내린다","at":[X0,Y0],"base":6,"style":"cottage","material":"wood","open":True,
"storeys":[{"level":12,"wall_h":2.0,"rows":[" "*W0]*H0,"props":[]},{"level":3,"wall_h":2.0,"name":T("돔 바깥길","The Dome Walk"),"rows":rows,"deck":{"kind":"planks","tone":0.7,"legs":0.3,"roof_of":["observatory"]},"flags":[{"rect":[0,0,W0,H0],"flags":["no_camp"]}],
 "zones":[{"id":"dome_walk","rect":[0,0,W0,H0]}],"props":[["crate","intact",6,19],["bedroll","used",21,18,"walk"]],
 "objects":[chest("dome_chest",[20,19],15,{"gold":140,"potion_of_superior_healing":1})],
 "examines":[ex("dome_view",[13,21],"wis","perception",10,T("돔 위에서 보기","From the Dome"),
  T("여기서는 호박 평원이 다 보인다. 굳은 밀밭이 파도처럼 겹쳐 있고, 가운데 구덩이에서 빛이 한 줄기 솟는다. 멀리 칼레단의 바늘이 섰다. 그림자가 전부 같은 쪽으로 누워 있다.","You can see all of the Amber Fields from here. The stilled wheat lies in folds like waves, and a line of light rises from the pit at its center. Far off stands the needle of Calledan. Every shadow lies the same way."),
  T("여기서는 호박 평원이 다 보인다.","You can see all of the Amber Fields from here."))]}]}
d['houses']=[H,walk]
Z=zones_of(d['houses'],80,80); aa=lambda h,k,c:[Z[(h,k)][0]+c[0],Z[(h,k)][1]+c[1]]
d['links']=[{"a":aa('observatory',2,[24,14]),"b":aa('dome_walk',1,[23,14]),"kind":"ladder","name":T("창으로 돔 바깥길에 나가기","Out the window onto the dome walk"),"name_b":T("창으로 관측대에 들어가기","In through the window"),"art_a":"","art_b":""},
 {"a":[56,24],"b":aa('dome_walk',1,[23,12]),"kind":"rope","name":T("밧줄 타고 돔에 오르기","Climb the rope to the dome"),"name_b":T("밧줄 타고 마당으로 내려가기","Slide down the rope to the yard"),
  "bar":{"flag":"ob_dome_rope","end":"a","text":T("밧줄이 돔 난간에 감겨 있다. 위에서 풀어야 내려온다.","The rope is coiled at the dome's rail. Someone has to let it down from above.")}}]
o=aa('observatory',2,[0,0])
d['floods']=[{"id":"ring_a","note_ko":"바깥 고리 다리","dry":["ob_ring_a"],"surface":"none","cells":[[o[0]+x,o[1]+y] for x,y in SPAN_A]},{"id":"ring_b","note_ko":"안쪽 고리 다리","dry":["ob_ring_b"],"surface":"none","cells":[[o[0]+x,o[1]+y] for x,y in SPAN_B]}]
# ── 지형 ──
lay=lambda n: next(l for l in d['layers'] if l.get('note_ko','').startswith(n))
lay('북쪽 바위 등성이')['points']=[[12,0],[72,0],[69,5],[56,6],[44,5],[32,6],[19,5]]
lay('북쪽 등성이는')['points']=[[0,0],[80,0],[80,6],[0,6]]
hit=lambda x,y:X0-1<=x<=X0+W0 and Y0-1<=y<=Y0+H0-1
a['props']=[p for p in a['props'] if not hit(*p['at'])]; d['flags']=[f for f in d['flags'] if not hit(*f['cell'])]
R0=7.7; dm=lambda i,fn,**k:{"id":i,"kind":"custom","file":"observatory_mesh","fn":fn,"cell":[40,18],"y":12.2 if fn=='dome_drum' else 13.2,"r":R0,"facade":"observatory",**k}
d['movers']=[dm("dome_drum","dome_drum")]
for i,s in(("w",-1),("e",1)):
    d['movers']+=[dm("dome_"+i,"dome_half",side=s,when=["!ob_dome_open"]),{**dm("dome_open_"+i,"dome_half",side=s,when=["ob_dome_open"]),"cell":[40+s*2.6,18]}]
d['movers'].append({"id":"dome_beam","kind":"shaft","cell":[40,18],"y":14.0,"top":22.0,"lean":-7.0,"w0":1.2,"w1":4.2,"col":[1.0,0.78,0.46,0.3],"when":["ob_dome_open"],"facade":"observatory"})
a['ruin_build']=[r for r in a['ruin_build'] if r['kind']!='constellation' and not hit(int(r.get('x',0)),int(r.get('z',0)))]+[{"kind":"constellation","x":40.5,"z":34.5,"rx":6.6,"rz":3.6,"seed":3}]
a['moods']=[{"rect":[19,13,9,14],"exposure":0.98,"tint":[1.12,0.96,0.82],"shadow":[0.92,0.84,0.98]},{"rect":[32,29,24,12],"exposure":0.96,"tint":[1.02,0.98,1.02],"shadow":[0.84,0.84,1.08]}]
d['discoveries']=[x for x in d['discoveries'] if x['zone']!='dome_walk']+[{"zone":"dome_walk","size":"small","name":T("돔 바깥길","The Dome Walk")}]
d['note_ko']="황혼낙하 2막 5절(80×80) — 호박 평원 협곡 길 끝. 숲길을 올라 앞마당, 문은 자물쇠 DC 20·오드릭의 열쇠·이세른의 인장. 여덟모 탑: 1층 서고(ob_stacks)·2층 계산실(ob_calc, 오스렐)·꼭대기 고리 길(렌즈). 층마다 길 둘(계단 / 사다리), 꼭대기에서 돔 바깥길로 나가 밧줄로 마당에 내린다."
open(F,'w').write(dump(d)+'\n')
cut("observatory_arrive","old_observatory",{"arrive":True},[
 {"cam":[39,72],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.4},
 {"fade":0,"fade_sec":1.2,"cam":[34,62],"sec":3.0,"text":T("숲이 조용하다. 나뭇잎들이 떨어지다 말고 허공에 떠 있다.","The forest is quiet. Leaves hang in the air, stopped partway down.")},
 {"cam":[40,40],"zoom":0.5,"sec":3.4,"text":T("나무 사이로 푸른 구리 돔이 솟는다. 틈은 닫혀 있다. 열다섯 해 동안 아무도 하늘을 보지 않았다.","A green copper dome rises through the trees. Its seam is shut. For fifteen years no one has looked at the sky.")},
 {"cam":[40,20],"zoom":0.5,"sec":3.4,"title":T("옛 천문관","The Old Observatory"),"sub":T("답은 언제나 절반","The Answer Is Always Half")},
 {"cam":"party","zoom":1.0,"sec":1.6}])
SH=lambda v:{"show":v}
cut("observatory_dome","old_observatory",{"flags":True},[
 {"cam":[40,16],"zoom":0.5,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.3,"mover":{"dome_w":SH(True),"dome_e":SH(True),"dome_open_w":SH(False),"dome_open_e":SH(False),"dome_beam":SH(False)}},
 {"cam":[40,16],"zoom":0.5,"fade":0,"fade_sec":0.8,"wait":1.0,"text":T("렌즈가 제자리에 맞물린다. 탑 전체가 떤다.","The lens locks into place. The whole tower shudders.")},
 {"cam":[40,15],"zoom":0.5,"sec":3.0,"mover":{"dome_w":{"slide":-2.6,"sec":3.0},"dome_e":{"slide":2.6,"sec":3.0}},"shake":0.35,"sfx":"door_open","wait":3.0,"light":{"exposure":0.82,"tint":[0.9,0.92,1.15]},"light_sec":2.0},
 {"cam":[40,14],"zoom":0.5,"sec":1.0,"mover":{"dome_beam":SH(True),"dome_w":SH(False),"dome_e":SH(False),"dome_open_w":SH(True),"dome_open_e":SH(True)},"sfx":"arcane","light":{"exposure":1.08,"tint":[1.14,1.0,0.82]},"light_sec":1.0,"wait":2.4,"text":T("열다섯 해 만에 돔이 갈라진다. 빛이 렌즈를 지나 아래층으로 떨어진다.","For the first time in fifteen years, the dome parts. Light falls through the lens to the floor below.")},
 {"cam":"party","zoom":1.0,"sec":1.6}],["ob_dome_open"])
if __name__=='__main__':
    p0.show('1층'); p1.show('2층'); p2.show('3층'); print('\n'.join(rows)); print(SPAN_A,SPAN_B,art_off,Z)
