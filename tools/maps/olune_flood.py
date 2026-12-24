"""올루네 사원 — 물에 잠긴 장례 사원(2026-12-24). 맵 JSON을 직접 고치는 도구(원본 = data/maps/olune_sanctum.json). 다시 돌려도 결과가 같다.
종 셋을 바로 세울 때마다 물이 한 곳씩 빠진다: 서쪽 종 → 서쪽 정원(묘당 → 납골당), 북쪽 종 → 납골당 안쪽 방, 동쪽 종 → 동쪽 정원(잠긴 예배실 → 종탑 밑)."""
from base import *
from isles import Sky
F='data/maps/olune_sanctum.json'; d=json.load(open(F)); a=d['art']
def put(key,items,k='id'):
    ids=[i[k] for i in items]; d[key]=[o for o in d.get(key,[]) if o.get(k) not in ids]+items
s=Sky(80,80)
s.poly([(11,58.4),(17,56.8),(36.6,57.2),(37,64),(36.2,72.8),(22,73.6),(12,70)],'w',3,0.9)
s.poly([(45,58.6),(54,57.4),(67.6,58),(69.4,65),(64,72.6),(46,72.8)],'e',5,0.9)
for y in range(58,65):
    for x in range(17,24): s.put(x,y,' ')
B={"material":"earth","floor":"ground_mud","height":1}
def cells(ch): return [[x,y] for y in range(80) for x in range(80) if s.g[y][x]==ch]
st=[l for l in d['layers'] if '[물]' not in l.get('note_ko','')]
sc=[l for l in st if l['type']=='scatter']; rest=[l for l in st if l['type']!='scatter']
for l in sc:
    if 'avoid_floors' in l and "ground_mud" not in l['avoid_floors']: l['avoid_floors'].append("ground_mud")
d['layers']=rest+[{"type":"mask","note_ko":"[물] 물에 잠긴 정원 바닥","rows":s.rows(),"legend":{"w":B,"e":B}}]+sc
SAN=[h for h in d['houses'] if h['id']=='sanctum'][0]; TOW=[h for h in d['houses'] if h['id']=='bell_tower'][0]
# ── 잠긴 예배실(동쪽 정원 바닥 아래) ──
BL=[" "*17]*11
CH=["#"*17]+["#"+"."*15+"#" for _ in range(9)]+["#"*17]
CH[1]="#...#.......#...#"; CH[2]="#...#.......#...#"; CH[3]="##d##.......##d##"
chapel={"id":"drowned_chapel","note_ko":"잠긴 예배실 — 동쪽 정원 바닥의 계단으로 내려가고, 종탑 밑 사다리로 올라온다","at":[50,60],"base":1,"style":"abbey","material":"stone","open":True,
"storeys":[{"level":1,"wall_h":2.0,"rows":BL,"props":[]}],
"cellar":{"open":False,"level":2,"wall_h":3.4,"floor":"paver","name":T("잠긴 예배실","The Drowned Chapel"),"rows":CH,
 "zones":[{"id":"drowned_chapel","rect":[1,1,15,9]}],"flags":[{"rect":[0,0,17,11],"flags":["no_camp"]}],
 "mood":{"exposure":0.7,"tint":[0.76,1.0,1.02],"shadow":[0.6,0.86,1.0]},
 "light_sources":[L("chapel_altar",8,2,2,4),L("chapel_w",3,8,1,3),L("chapel_e2",13,6,2,3)],
 "props":[["statue_robed","weeping",8,1],["candles","lit",7,2,"walk"],["candles","stubs",9,2,"walk"],["offerings","flowers",8,3,"walk"],["pew","facing_n",6,5],["pew","facing_n",10,5],["pew","facing_n",6,7],["pew","books",10,7],["puddle","ripple",4,6,"walk"],["storage_jar","group",15,5],["weeds","tuft_dry",2,8,"walk"]],
 "objects":[chest("chapel_chest",[2,1],15,{"gold":160,"potion_of_superior_healing":1})],
 "movers":[{"kind":"lantern","cell":[8,6],"y":2.0,"n":5,"w":9,"h":0.8,"sz":0.5},{"kind":"shaft","cell":[3,8],"y":0,"top":4.0,"lean":0.3,"w0":0.5,"w1":1.6,"col":[0.6,0.9,1.0,0.2]}],
 "examines":[ex("chapel_names",[8,4],"int","religion",12,T("젖은 이름표들","The Wet Name Tags"),
  T("제단에 나무 이름표가 쌓여 있다. 해가 멎던 날 장례를 치르려던 이들이다. 물에 불어 글씨는 번졌는데 한 장만 말라 있다. 이름 자리가 비어 있고 뒤에 이렇게 적혔다. 「여신님 것. 끝나시면 쓸 것.」","Wooden name tags are heaped on the altar, for those who were to be buried the day the sun stopped. The ink has run on all but one, which is dry. The place for a name is blank. On the back: \"For the goddess. To be written when she ends.\""),
  T("제단에 나무 이름표가 쌓여 있다. 물에 불어 글씨가 번졌다.","Wooden name tags are heaped on the altar. The ink has run."))]}}
d['houses']=[h for h in d['houses'] if h['id']!='drowned_chapel']+[chapel]
Z=zones_of(d['houses'],80,80); at=lambda h,k,c:[Z[(h,k)][0]+c[0],Z[(h,k)][1]+c[1]]
STAIR=[58,66]; HATCH=[60,27]
for l in d['links']:   # 앞 집들의 층 자리는 그대로여야 한다
    pass
d['links']=[l for l in d['links'] if l['a'] not in(STAIR,HATCH)]+[
 {"a":STAIR,"b":at('drowned_chapel',-1,[3,8]),"kind":"stairs","name":T("물 빠진 계단으로 내려가기","Down the drained stair"),"name_b":T("동쪽 정원으로 올라가기","Up to the east garden")},
 {"a":HATCH,"b":at('drowned_chapel',-1,[14,1]),"kind":"ladder","name":T("바닥 뚜껑을 열고 내려가기","Down through the floor hatch"),"name_b":T("사다리로 종탑에 오르기","Up the ladder to the bell tower"),
  "bar":{"flag":"os_tower_hatch","end":"a","text":T("뚜껑 아래에 빗장이 걸려 있다. 틈으로 물 냄새가 올라온다.","The hatch is bolted from below. A smell of standing water rises through the gap.")}}]
# ── 물 ──
cr=at('sanctum',-1,[0,0])
d['floods']=[{"id":"west_garden","note_ko":"서쪽 정원 — 서쪽 종","dry":["os_bell_w"],"cells":cells('w')},{"id":"east_garden","note_ko":"동쪽 정원 — 동쪽 종","dry":["os_bell_e"],"cells":cells('e')},
 {"id":"crypt_room","note_ko":"납골당 안쪽 방 — 북쪽 종","dry":["os_bell_n"],"cells":[[cr[0]+x,cr[1]+y] for y in range(12,16) for x in range(15,20)]}]
for o in d['objects']:
    if o['id'].startswith('court_bell_'):
        f='os_bell_'+o['id'][-1]; o['lever']['links']=[k for k in o['lever']['links'] if 'flag' not in k]+[{"flag":f,"do":"on"}]
for h in d['houses']:
    if h['id']=='sanctum':
        for o in h['cellar']['objects']:
            if o['id']=='crypt_chest': o['loot']={"gold":140,"spell_scroll_lesser_restoration":1,"potion_of_healing":2}
# ── 여신 ── 뒷벽에 얼굴, 신자석 양옆에 두 팔
G=SAN['storeys'][0]
DROP=[("rose_window",10,1),("temple_font",2,14),("statue_robed",18,14),("banner_hanging",3,7),("banner_hanging",17,7),("pew",4,8),("pew",16,8),("pew",4,10),("pew",16,10),("pew",4,12),("pew",16,12),("candelabra",6,1),("candelabra",14,1)]
G['props']=[p for p in G['props'] if (p[0],p[2],p[3]) not in DROP and p[0]!='votive_rack']+[["candelabra","lit",6,3],["candelabra","lit",14,3]]
G['props']=[p for i,p in enumerate(G['props']) if p not in G['props'][:i]]
END=["bruna_goddess_released|bruna_mantle_taken|bruna_voice_embraced|olune_released|olune_given_to_king"]
face=lambda i,o,w:{"id":i,"kind":"custom","file":"goddess_mesh","fn":"face","cell":[10,1.6],"y":3.9,"r":1.75,"open":o,"when":w}
G['movers']=[face("olune_closed",False,["!olune_watching"]),face("olune_open",True,["olune_watching","!"+END[0]]),face("olune_after",False,["olune_watching"]+END),
 {"kind":"custom","file":"goddess_mesh","fn":"arm","side":-1,"len":5.0,"cell":[1.9,6.6]},{"kind":"custom","file":"goddess_mesh","fn":"arm","side":1,"len":5.0,"cell":[17.1,6.6]},
 {"id":"palm_w","kind":"lantern","cell":[1.9,12.4],"y":1.0,"n":1,"sz":0.6},{"id":"palm_e","kind":"lantern","cell":[17.1,12.4],"y":1.0,"n":1,"sz":0.6}]
G['mood']={"exposure":0.92,"tint":[1.1,1.02,0.9],"shadow":[0.76,0.88,1.1]}
SAN['cellar']['mood']={"exposure":0.8,"tint":[0.84,0.98,1.12],"shadow":[0.62,0.8,1.08]}
G['flags']=[f for f in G['flags'] if f['flags']==["no_camp"]]+[{"rect":[1,7,3,8],"flags":["impassable"]},{"rect":[16,7,3,8],"flags":["impassable"]},{"rect":[6,1,9,1],"flags":["impassable"]}]
G['light_sources']=[l for l in G['light_sources'] if not l['id'].startswith('palm_')]+[L("palm_w",3,13,2,4),L("palm_e",17,13,2,4)]
# ── 정원 소품 ── 계단 칸 비우기, 물에 선 마른 나무
def near(p): return abs(p['at'][0]-STAIR[0])<=1 and abs(p['at'][1]-STAIR[1])<=2
gone=[p['at'] for p in a['props'] if near(p)]
TREES=[P("tree_broadleaf","bare",14,63),P("tree_broadleaf","bare",30,69),P("tree_broadleaf","bare",64,62),P("tree_broadleaf","bare",50,71),P("tree_broadleaf","bare",26,67)]
a['props']=[p for p in a['props'] if not near(p) and not(p['id']=='tree_broadleaf' and p['v']=='bare')]+TREES
d['flags']=[f for f in d['flags'] if f['cell'] not in gone and f['cell'] not in[t['at'] for t in TREES]]+[{"cell":t['at'],"flags":["impassable"]} for t in TREES]
a['ruin_block']=[c for c in a['ruin_block'] if c not in gone]
put('discoveries',[{"zone":"drowned_chapel","size":"small","name":T("잠긴 예배실","The Drowned Chapel")}],'zone')
put('examines',[ex("still_water",[38,62],"wis","perception",10,T("잠긴 무덤","The Drowned Graves"),
 T("물은 발목이 아니라 허리 깊이다. 비석 끝만 줄지어 나와 있고, 장례 등이 그 사이를 떠다닌다. 물은 고여 있는데 아주 작게, 규칙적으로 떨린다. 종이 울려야 할 시각마다. 종을 바로 세우면 이 물도 갈 곳을 찾을지 모른다.","The water is waist-deep, not ankle-deep. Only the tips of the headstones show, and funeral lanterns drift between them. It doesn't flow, but it trembles, very faintly, at regular times: whenever a bell ought to ring. Set the bells upright and this water might remember where to go."),
 T("비석 끝만 물 위로 나와 있다. 장례 등이 그 사이를 떠다닌다.","Only the tips of the headstones show above the water. Funeral lanterns drift between them."))])
# ── 빛·움직임 ──
a['water']={"col":"#6f9a9a","deep":"#1f3a44","k":0.85,"lift":0.72}
a['air']={"motes":[["amber",1],["petal",2]],"density":1.0,"haze":0.12,"mist_col":[0.72,0.86,0.9],"mist":[0.9,1.0,0.2,0.004]}
a['moods']=[{"exposure":0.98,"tint":[0.94,1.0,1.06],"shadow":[0.78,0.94,1.12]},{"when":["bruna_goddess_released|olune_released"],"exposure":0.94,"sfx":"far_bell"}]
SP={"w":[(15,61,3,4),(28,62,5,7),(31,69,5,7),(19,69,4,6),(34,60,2,3)],"e":[(48,62,5,6),(56,61,4,5),(64,65,5,6),(52,69,5,6),(61,70,3,4)]}
d['movers']=[{"kind":"lantern","cell":[x,y],"y":0.98,"n":n,"w":w,"h":0.0,"sz":0.42,"col":"#f2d9a0","when":["!os_bell_"+k]} for k,v in SP.items() for x,y,n,w in v]+[
 {"kind":"lantern","cell":[x,y],"y":0.16,"n":n,"w":w,"h":0.0,"sz":0.42,"col":"#f2d9a0","still":True,"when":["os_bell_"+k]} for k,v in SP.items() for x,y,n,w in v]
open(F,'w').write(dump(d)+'\n')
cut("olune_arrive","olune_sanctum",{"arrive":True},[
 {"cam":[40,74],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.6,"sfx":"far_bell"},
 {"fade":0,"fade_sec":1.4,"cam":[27,66],"zoom":0.5,"sec":4.2,"text":T("무덤이 물에 잠겨 있다. 띄워 보낸 장례 등이 아무 데도 가지 못하고 돈다.","The graves lie underwater. Funeral lanterns, set adrift long ago, circle with nowhere to go.")},
 {"cam":[52,62],"zoom":0.5,"sec":3.4},
 {"cam":[40,42],"zoom":0.5,"sec":4.0,"title":T("올루네 사원","The Temple of Olune"),"sub":T("하루를 닫는 종이 열다섯 해째 울리지 않는다","For fifteen years no bell has closed the day")},
 {"cam":[40,72],"zoom":1.0,"sec":2.2}])
cut("olune_water_w","olune_sanctum",{"flags":True},[
 {"cam":[31,45],"zoom":1.0,"sec":0.6,"sfx":"far_bell","shake":0.12},
 {"cam":[21,63],"zoom":0.5,"sec":3.4,"text":T("종소리가 물 위를 건너간다. 서쪽 정원의 물이 땅속으로 내려간다. 묘당으로 가는 길이 드러났다.","The bell carries over the water. In the west garden it sinks into the earth, and the way to the tomb lies bare.")}],["os_bell_w"])
cut("olune_water_e","olune_sanctum",{"flags":True},[
 {"cam":[48,51],"zoom":1.0,"sec":0.6,"sfx":"far_bell","shake":0.12},
 {"cam":[58,65],"zoom":0.5,"sec":3.4,"text":T("동쪽 정원의 물이 빠진다. 바닥에 계단이 하나 입을 벌리고 있다.","The east garden drains. In its floor a stair stands open.")}],["os_bell_e"])
cx=40
cut("olune_goddess","olune_sanctum",{"zone":"sanctum"},[
 {"cam":[cx,25],"zoom":1.0,"sec":0.8,"light":{"exposure":0.7,"tint":[0.9,0.96,1.1]},"text":T("돌로 된 두 팔이 신자석을 안고 있다.","Two arms of stone enclose the pews.")},
 {"cam":[cx,18],"zoom":0.5,"sec":3.2,"sfx":"amb_dread"},
 {"cam":[cx,11],"zoom":1.0,"sec":2.6,"text":T("그 끝에 여신이 잠들어 있다. 아니, 잠들지 못하고 있다.","At their end the goddess sleeps. Or rather, she cannot.")},
 {"mover":{"olune_closed":{"show":False},"olune_open":{"show":True}},"light":{"exposure":1.05,"tint":[1.2,1.05,0.8]},"light_sec":1.2,"sfx":"far_bell","shake":0.15,"cam":[cx,10],"zoom":1.5,"sec":1.6,"wait":2.4},
 {"cam":[cx,12],"zoom":1.0,"sec":1.6,"title":T("올루네","Olune"),"sub":T("하루를 닫는 손","The Hand That Closes the Day")}],["!"+END[0]],set=["olune_watching"])
cut("olune_rest","olune_sanctum",{"flags":True},[
 {"cam":[cx,11],"zoom":1.0,"sec":1.6,"light":{"exposure":1.25,"tint":[1.2,1.08,0.86]},"light_sec":0.6},
 {"cam":[cx,10],"zoom":1.5,"sec":2.0,"light":{"exposure":0.72,"tint":[0.86,0.96,1.14]},"light_sec":2.2,"sfx":"far_bell","wait":3.0,"text":T("돌로 된 눈꺼풀이 내려온다. 이번에는 정말로 잠든 얼굴이다.","The stone eyelids come down. This time the face is truly asleep.")}],["olune_watching","bruna_goddess_released|olune_released"])
