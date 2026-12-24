"""칼레단 — 물길로 갈린 층층 도시(2026-12-24). 맵 JSON을 직접 고치는 도구(원본 = data/maps/calledan.json). 다시 돌려도 결과가 같다.
서쪽 축제 거리 | 운하 | 광장 섬 | 운하 | 해시계 광장(높이 4), 북쪽 천문원 단(높이 6), 남쪽 물가 동네. 지붕 길·거룻배·수레 속."""
from base import *
from isles import Sky
F='data/maps/calledan.json'; d=json.load(open(F)); a=d['art']; TAG='[도시]'
W2,E2=2,4
def tag(l): return l.get('note_ko','').startswith(TAG)
L0=[l for l in d['layers'] if not tag(l)]
def lay(n): return next(l for l in L0 if l.get('note_ko')==n)
# ── 북쪽 단(높이 6) ──
UP=6
for n in ("천문원 마당","천문원 잔디(서)","천문원 잔디(동)","북쪽 관청 1 터","북쪽 관청 2 터","천문원 탑 터","북동 관청 터"): lay(n)['height']=UP
for b in a['buildings']:
    if b['house'] in('closed_13','closed_14','closed_15','closed_16') and b['base']!=UP:
        k=UP-b['base']; b['base']=UP; b['outer']=[[o[0]+k,o[1]] for o in b['outer']]
next(h for h in d['houses'] if h['id']=='royal_archive')['base']=UP
lay("광장 → 천문원")['points']=[[92.5,53],[93,48],[93,37],[95,33],[103,32],[112,32]]
north={"type":"region","note_ko":TAG+" 북쪽 단","points":[[59,8],[154,8],[154,43],[91,43],[91,31.5],[59,31.5]],"height":UP,"wobble":0,"material":"stone","floor":"floor_flag","edge":"none"}
east_st={"type":"path","note_ko":TAG+" 북쪽 단 → 해시계 광장 계단","points":[[115,36],[115,42],[115,50]],"width":4,"material":"stone","floor":"floor_flag"}
# ── 운하 ──
s=Sky(160,140)
def band(pts):
    for (x0,y0),(x1,y1) in zip(pts,pts[1:]):
        n=max(1,int(max(abs(x1-x0),abs(y1-y0))*4))
        for i in range(n+1):
            cx=x0+(x1-x0)*i/n; cy=y0+(y1-y0)*i/n
            for yy in range(int(cy-1),int(cy-1)+3):
                for xx in range(int(cx-1),int(cx-1)+3): s.put(xx,yy,'c')
band([(57.5,36.5),(57.5,57.5),(54.5,67),(54.5,108),(54.5,129.5)])
band([(97.5,44.5),(97.5,108.5),(54.5,108.5)])
for y in range(91,98):
    for x in range(93,99): s.put(x,y,'c')
BR={"king":(50,53,61,57),"alley":(52,75,57,77),"south":(52,122,57,125),"gate":(95,63,99,69),"garden":(95,103,99,105),"ferry":(71,106,73,110)}
for x0,y0,x1,y1 in BR.values():
    for y in range(y0,y1+1):
        for x in range(x0,x1+1): s.put(x,y,' ')
C={(x,y) for y in range(140) for x in range(160) if s.g[y][x]=='c'}
canal={"type":"mask","note_ko":TAG+" 운하","rows":s.rows(),"legend":{"c":{"material":"stone","floor":"ground_mud","height":0,"surface":"deep_water","flags":["impassable"]}}}
ST={"material":"stone","floor":"floor_flag","edge":"none","wobble":0}
quays=[{"type":"path","note_ko":TAG+" 남쪽 물가 길","points":[[52,123.5],[60,124],[72,124.5],[92,124],[95,118],[102,118]],"width":3,"material":"stone","floor":"floor_cobble"},
 {"type":"path","note_ko":TAG+" 남쪽 물가 골목","points":[[72,124],[72,104]],"width":3,"material":"stone","floor":"floor_cobble"}]
i=next(k for k,l in enumerate(L0) if l.get('note_ko')=="성문 앞 마당")
L1=L0[:i]+[north]+L0[i:]
i=next(k for k,l in enumerate(L1) if l.get('note_ko','').startswith("해시계탑 그림자"))
d['layers']=L1[:i]+[east_st]+quays+[canal]+L1[i:]
# ── 지붕 길 ── 여관 다락 → 서쪽 지붕들 → 행렬 위 널다리 → 동쪽 지붕 → 운하 건너
for b in a['buildings']:
    o={'closed_4':[[2,4],[6,4.6]],'closed_5':[[2,4],[6,2]],'closed_6':[[2,4],[6,2]],'closed_7':[[2,4],[6,4.6]],'closed_8':[[2,4],[6,2]]}.get(b['house'])
    if o: b['outer']=o
    if b['house'] in('closed_4','closed_7'): b['roof']={"type":"flat","key":"slate"}
RX,RY=9,62; Rw,Rh=52,42
g=[[' ']*Rw for _ in range(Rh)]
def deck(x0,y0,x1,y1):
    for y in range(y0,y1+1):
        for x in range(x0,x1+1): g[y-RY][x-RX]='.'
deck(14,64,15,101); deck(12,67,18,70); deck(13,82,17,85); deck(13,96,16,98); deck(13,101,16,102)
deck(18,83,43,83); deck(44,81,48,85); deck(46,71,47,80); deck(42,67,48,70); deck(49,83,59,83); deck(58,83,60,86)
rows=[''.join(r) for r in g]
at_r=lambda x,y:[x-RX,y-RY]
roof={"id":"roof_walk","note_ko":"지붕 길 — 여관 다락 창(위층) → 서쪽 지붕들 → 멈춘 행렬 위 널다리 → 동쪽 지붕 → 운하를 건너 광장 남쪽으로 내려온다","at":[RX,RY],"base":2,"style":"shed","material":"wood","open":True,
"storeys":[{"level":9,"wall_h":2.0,"rows":[" "*Rw]*Rh,"props":[]},
{"level":3,"wall_h":2.0,"name":T("지붕 길","The Rooftop Way"),"rows":rows,"deck":{"kind":"planks","tone":0.62,"legs":0.8,"roof_of":["slow_sun_inn"]},"flags":[{"rect":[0,0,Rw,Rh],"flags":["no_camp"]}],"zones":[{"id":"rooftops","rect":[0,0,Rw,Rh]}],
 "props":[["crate","intact",*at_r(12,67)],["street_tree","trimmed",*at_r(18,68)],["barrel","water",*at_r(13,84)],["clothesline","sheets",*at_r(44,67)],["bedroll","used",*at_r(48,68),"walk"]],
 "objects":[chest("roof_chest",at_r(42,70),20,{"gold":220,"potion_of_superior_healing":1,"spell_scroll_misty_step":1})],
 "movers":[{"kind":"lantern","cell":at_r(30,82),"y":1.4,"n":6,"w":22,"h":1.2,"sz":0.7,"still":True},{"kind":"lantern","cell":at_r(30,86),"y":-0.6,"n":6,"w":22,"h":1.4,"sz":0.7,"still":True}],
 "examines":[ex("roof_view",at_r(30,83),"wis","perception",10,T("행렬을 내려다보기","Above the Parade"),
  T("발밑에 축제가 통째로 멈춰 있다. 위에서 보니 모두가 같은 곳을 보고 있다. 해시계탑이 아니다. 거리 끝의 금빛 수레다. 종이 해가 감은 눈으로 그들을 마주 본다.","The whole festival lies stopped beneath you. From up here you can see that everyone is looking the same way. Not at the Gnomon. At the gilded float at the end of the street, where a paper sun looks back at them with its eyes shut."),
  T("발밑에 축제가 통째로 멈춰 있다.","The whole festival lies stopped beneath you."))]}]}
# ── 수레 속 ──
fr=["#########","#...#...#","#...d...#","#...#...#","#########"]
flt={"id":"parade_float","note_ko":"축제 수레 속 — 치마 천 밑으로 기어 들어간다","at":[27,54],"base":2,"style":"cottage","material":"wood","open":True,
"storeys":[{"level":1,"wall_h":2.0,"rows":[" "*9]*5,"props":[]}],
"cellar":{"open":False,"level":2,"wall_h":2.2,"floor":"floorboard","name":T("수레 속","Inside the Float"),"rows":fr,"mood":{"exposure":0.9,"tint":[1.2,1.0,0.76],"shadow":[0.9,0.8,0.8]},
 "zones":[{"id":"float_inside","rect":[1,1,7,3]}],"flags":[{"rect":[0,0,9,5],"flags":["no_camp"]}],"light_sources":[L("float_candle",3,1,1,3)],
 "props":[["bedroll","used",1,1,"walk"],["candles","stubs",3,1,"walk"],["barrel","intact",7,1],["crate","intact",5,1]],
 "objects":[chest("float_chest",[7,3],15,{"gold":130,"potion_of_greater_healing":2})],
 "examines":[ex("float_bed",[1,2],"int","investigation",10,T("수레 속 잠자리","A Bed Inside the Float"),
  T("종이 해를 만든 이가 여기서 먹고 잤다. 벽에 밑그림이 붙어 있다. 처음 그림의 해는 눈을 뜨고 웃는다. 마지막 그림에서는 눈을 감았다. 귀퉁이에 이렇게 적혀 있다. 「졸린 해가 더 예쁘다고 함. 왕비님이.」","Whoever made the paper sun ate and slept here. Sketches are pinned to the wall. In the first the sun is smiling with its eyes open. In the last they are shut. A note in the corner reads: \"Says a sleepy sun is prettier. The Queen does.\""),
  T("종이 해를 만든 이의 잠자리다. 벽에 밑그림이 붙어 있다.","The bed of whoever made the paper sun. Sketches are pinned to the wall."))]}}
d['houses']=[h for h in d['houses'] if h['id'] not in('roof_walk','parade_float')]+[flt,roof]
Z=zones_of(d['houses'],160,140); at=lambda h,k,c:[Z[(h,k)][0]+c[0],Z[(h,k)][1]+c[1]]
rp=lambda x,y:at('roof_walk',1,at_r(x,y))
BOAT=T("거룻배를 밀어 건너기","Pole the barge across")
d['links']=[{"a":[30,61],"b":at('parade_float',-1,[2,3]),"kind":"hatch","name":T("수레 밑으로 기어 들어가기","Crawl under the float"),"name_b":T("수레 밖으로 나가기","Crawl back out"),"art_a":"","art_b":""},
 {"a":at('slow_sun_inn',1,[7,1]),"b":rp(15,102),"kind":"ladder","name":T("다락 창으로 지붕에 나가기","Out the attic window onto the roofs"),"name_b":T("창으로 들어가기","In through the window"),"art_a":"","art_b":""},
 {"a":[17,62],"b":rp(14,64),"kind":"ladder","name":T("사다리로 지붕에 오르기","Climb the ladder to the roofs"),"name_b":T("왕의 길로 내려가기","Climb down to the King's Way")},
 {"a":[51,79],"b":rp(47,81),"kind":"rope","name":T("밧줄 타고 지붕에 오르기","Climb the rope to the roofs"),"name_b":T("밧줄 타고 뒷골목으로 내려가기","Slide down the rope to the alley"),"bar":{"flag":"ca_roof_rope","end":"a","text":T("밧줄이 지붕 위에 감겨 있다. 위에서 풀어야 내려온다.","The rope is coiled up on the roof. Someone has to let it down from above.")}},
 {"a":[60,87],"b":rp(59,86),"kind":"ladder","name":T("사다리로 지붕에 오르기","Climb the ladder to the roofs"),"name_b":T("물가 길로 내려가기","Climb down to the quay")},
 {"a":[52,99],"b":[92,95],"kind":"stairs","name":BOAT,"name_b":BOAT,"art_a":"","art_b":""},
 {"a":[94,99],"b":[100,73],"kind":"stairs","name":BOAT,"name_b":BOAT,"art_a":"","art_b":""}]
# ── 치우고 옮기기 ──
FL={(x,y) for x in range(27,36) for y in range(58,61)}
mv={"alley_crate":[52,83],"alley_chest":[52,70]}
for o in d['objects']:
    if o['id'] in mv: o['cell']=mv[o['id']]
LK={tuple(l[k]) for l in d['links'] for k in 'ab'}|{tuple(v) for v in mv.values()}
wet=lambda c:tuple(c) in C or tuple(c) in FL or tuple(c) in LK
br={(x,y) for n,(x0,y0,x1,y1) in BR.items() for y in range(y0,y1+1) for x in range(x0,x1+1)}
near=lambda c:wet(c) or tuple(c) in br or (91<=c[0]<=95 and 36<=c[1]<=52)
gone=[tuple(p['at']) for p in a['props'] if near(p['at'])]
a['props']=[p for p in a['props'] if not near(p['at']) and p.get('tag')!='city']
fcell={tuple(f['cell']) for f in d['figures']}|{tuple(x['cell']) for x in d['spawns']}
print('물에 빠진 이:',[c for c in fcell if c in C or c in FL])
d['flags']=[f for f in d['flags'] if tuple(f['cell']) not in gone and tuple(f['cell']) not in FL]+[{"cell":[x,y],"flags":["impassable"]} for x,y in sorted(FL)]
a['props']+=[P("boat","oars",54,97),P("boat","mast",95,94),P("boat","oars",97,74),P("boat","beached",54,84),P("boat","oars",80,108),P("boat","oars",54,67)]
# ── 그림 ──
KEEP=[r for r in a['ruin_build'] if r['kind'] not in('float','garland','balustrade','arches','hours','falls')]
B=[{"kind":"float","x":31.5,"z":59.4},{"kind":"hours","x":133.9,"z":57.2,"y":4,"r":19.4,"n":12}]
for n in("king","alley","south","gate","garden","ferry"):
    x0,y0,x1,y1=BR[n]
    xs=[x for x in range(x0,x1+1) if (x,y1+1) in C]
    if n=="ferry": xs=[x0,x1]
    if not xs: continue
    B.append({"kind":"arches","x0":min(xs),"x1":max(xs)+1,"z":y1+1,"top":2.0,"bot":0.0}) if n!="ferry" else None
    if n!="ferry": B+=[{"kind":"balustrade","x0":min(xs)-0.6,"x1":max(xs)+1.6,"z":y0+0.12},{"kind":"balustrade","x0":min(xs)-0.6,"x1":max(xs)+1.6,"z":y1+0.88}]
B+=[{"kind":"arches","x0":96,"x1":99,"z":43,"top":5.0,"bot":0.0},{"kind":"falls","x0":96.5,"x1":98.5,"top":3.7,"bot":0.7,"z":43.1},{"kind":"arches","x0":56,"x1":59,"z":36,"top":3.0,"bot":0.0}]
for y,h in((66,6.4),(74,7.0),(88,6.2),(96,6.0),(104,6.4)): B.append({"kind":"garland","x0":21.6,"z0":y,"x1":40.2,"z1":y+(1.5 if y%4 else -1.5),"y":h,"sag":1.3})
for z0,z1 in((50.5,57),(80.5,74)): B+=[{"kind":"garland","x0":60.5,"z0":z0,"x1":76,"z1":65,"y":4.6,"y1":5.6,"sag":1.2},{"kind":"garland","x0":91.5,"z0":z0,"x1":76,"z1":65,"y":4.6,"y1":5.6,"sag":1.2}]
a['ruin_build']=KEEP+B
a['ruin_stairs']=[q for q in a['ruin_stairs'] if q[0] in(111,112) and q[1]>60]
LN=lambda x,y,h,n,w,**k:{"kind":"lantern","cell":[x,y],"y":h,"n":n,"w":w,"h":2.0,"sz":0.75,"still":True,**k}
d['movers']=[LN(30,66,4.0,6,14),LN(30,78,4.2,7,15),LN(30,92,4.0,7,15),LN(30,106,4.2,5,14),LN(30,119,4.4,7,16),LN(68,56,4.4,7,14),LN(84,56,4.6,7,14),LN(68,72,4.4,6,14),LN(84,74,4.4,6,14),LN(76,64,6.0,5,12),LN(56,64,3.0,3,6),LN(97,84,2.6,4,5)]
a['water']={"col":"#5f8f9a","deep":"#1c3440","k":0.82,"lift":0.72}
lamps=[(o['id'],o['cell']) for o in d['objects'] if o['id'].startswith('gate_lamp_')]
for o in d['objects']:
    if o['id'].startswith('gate_lamp_'):
        f=o['id'].replace('gate_lamp_','ca_lit_'); o['lever']['links']=[k for k in o['lever']['links'] if k.get('flag')!=f or 'count' in k]+[{"flag":f,"do":"on"}]
a['moods']=[m for m in a['moods'] if 'rect' not in m]+[{"rect":[19,58,22,73],"exposure":1.02,"tint":[1.12,1.0,0.84],"shadow":[0.94,0.86,0.94]},
 {"rect":[92,8,62,35],"exposure":0.95,"tint":[1.0,0.94,1.12],"shadow":[0.86,0.8,1.12]},{"rect":[56,106,98,25],"exposure":0.94,"tint":[0.92,1.0,1.06],"shadow":[0.8,0.94,1.1]},
 {"rect":[113,57,41,37],"exposure":0.8,"tint":[0.82,0.92,1.14],"shadow":[0.66,0.78,1.16]}]+[
 {"rect":[max(113,c[0]-8),max(57,c[1]-8),17,17],"when":[i.replace('gate_lamp_','ca_lit_')],"exposure":1.04,"tint":[1.18,1.02,0.8],"shadow":[0.96,0.88,0.92]} for i,c in lamps]+[
 {"rect":[113,57,41,37],"when":["gate_open"],"exposure":1.06,"tint":[1.14,1.02,0.84],"shadow":[0.98,0.9,0.92]}]
def put(key,items,k='id'):
    ids=[i[k] for i in items]; d[key]=[o for o in d.get(key,[]) if o.get(k) not in ids]+items
put('discoveries',[{"zone":"rooftops","size":"small","name":T("지붕 길","The Rooftop Way")},{"zone":"float_inside","size":"small","name":T("축제 수레 속","Inside the Festival Float")}],'zone')
for t in d['transitions']+d['spawns']:   # 하수로 칸은 그대로(새 집은 뒤에 붙는다)
    pass
open(F,'w').write(dump(d)+'\n')
cut("calledan_arrive","calledan",{"arrive":True},[
 {"cam":[30,130],"zoom":1.0,"cut":True,"fade":1,"fade_sec":0.0,"wait":0.5},
 {"fade":0,"fade_sec":1.2,"cam":[30,129],"sec":1.6,"sfx":"door_open","shake":0.18,"text":T("성문이 등 뒤에서 닫힌다. 문을 닫은 사람은 없다.","The gate closes behind you. No one closed it.")},
 {"cam":[30,104],"zoom":0.5,"sec":3.6,"text":T("종이 등이 줄에서 떨어지다 말고 하늘에 걸려 있다.","Paper lanterns hang in the sky, stopped partway through their fall.")},
 {"cam":[31,64],"zoom":0.5,"sec":4.4,"title":T("칼레단","Calledan"),"sub":T("축제의 날, 열다섯 해째","Festival Day, the Fifteenth Year")},
 {"cam":[31,58],"zoom":1.0,"sec":1.4,"wait":2.4},
 {"cam":"party","zoom":1.0,"sec":1.6}])
cut("calledan_gate","calledan",{"zone":"gate_square"},[
 {"cam":[116,68],"zoom":1.0,"sec":0.8,"light":{"exposure":0.72,"tint":[0.82,0.92,1.16]},"text":T("광장 바닥이 통째로 해시계다. 바늘은 탑이고, 그림자는 움직이지 않는다.","The whole square is a sundial. The tower is its needle, and the shadow does not move.")},
 {"cam":[133,76],"zoom":0.5,"sec":3.4},
 {"cam":[133,65],"zoom":1.0,"sec":2.4,"sfx":"amb_dread","text":T("등지기 하나가 꺼진 등 앞에 서 있다. 그의 등에만 불이 있다.","A lamplighter stands before the dead lamps. His is the only one burning.")},
 {"cam":[133,54],"zoom":0.5,"sec":2.6,"title":T("해시계 광장","The Gnomon Square"),"sub":T("꺼진 등 일곱","Seven Dead Lamps")}],["!gate_open","!lamplighter_remembers"])
