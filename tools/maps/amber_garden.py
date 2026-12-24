import json
def T(k,e): return {"ko":k,"en":e}
def reg(note,pts,**k): return {"type":"region","note_ko":note,"points":pts,"wobble":k.pop("wobble",0),**k}
W=dict(material="stone",floor="floor_cobble")
L=[
 {"type":"fill","material":"grass","floor":"ground_meadow","height":1},
 {"type":"scatter","note_ko":"정원 밖 숲(북)","points":[[0,0],[40,0],[40,3],[0,3]],"props":[["tree_broadleaf",3,"autumn"],["tree_pine",3,"a"],["tree_broadleaf",1,"bare"]],"density":0.34,"min_gap":2,"block":True},
 {"type":"scatter","note_ko":"정원 밖 숲(동)","points":[[36,2],[40,2],[40,40],[24,40],[24,36],[36,35]],"props":[["tree_broadleaf",3,"autumn"],["tree_pine",3,"a"],["tree_broadleaf",1,"bare"]],"density":0.26,"min_gap":3,"block":True},
 {"type":"scatter","note_ko":"정원 밖 숲(서)","points":[[0,2],[1,2],[1,40],[0,40]],"props":[["tree_broadleaf",3,"autumn"],["tree_pine",3,"a"]],"density":0.34,"min_gap":3,"block":True},
 reg("정원 안 잔디",[[5,4],[36,4],[36,34],[5,34]],material="grass",floor="ground_grass",edge="none"),
 {"type":"wall","note_ko":"정원 담 — 남쪽 문과 서쪽 무너진 자리만 트였다","points":[[5,33],[5,4],[35,4],[35,33],[5,33]],"thick":1,"material":"stone"},
 reg("덩굴 시렁 단(높이 3 — 정원 바닥보다 2단계 위)",[[11,5],[30,5],[30,11],[11,11]],height=3,edge="cliff",**W),
 reg("시렁 단 서쪽 계단",[[13,11],[15,11],[15,12],[13,12]],height=2,edge="cliff",**W),
 reg("시렁 단 동쪽 계단",[[26,11],[28,11],[28,12],[26,12]],height=2,edge="cliff",**W),
 {"type":"path","note_ko":"정원 문 → 돌 의자 → 시렁 단 앞","points":[[20.5,40],[20.5,30],[20.5,22],[20.5,13]],"width":2.6,"grade":False,"wobble":0,**W},
 {"type":"path","note_ko":"돌 의자 → 서쪽 석상 길","points":[[20.5,20.5],[13.5,20.5]],"width":1.6,"grade":False,**W},
 {"type":"path","note_ko":"돌 의자 → 동쪽 석상 길","points":[[20.5,20.5],[27.5,20.5]],"width":1.6,"grade":False,**W},
 {"type":"path","note_ko":"무너진 서쪽 담 — 담 밖으로 돌아 정원 문까지","points":[[19,37],[10,37],[3.2,34],[2.8,27],[3.5,21.5],[8.5,20.8],[13,20.5]],"width":2,"grade":False,"material":"earth","floor":"floor_dirt"},
 reg("돌 의자 단(높이 2)",[[18.6,17.4],[22.4,17.4],[23.6,18.6],[23.6,21.4],[22.4,22.6],[18.6,22.6],[17.4,21.4],[17.4,18.6]],height=2,edge="none",**W),
 reg("물결째 굳은 연못",[[30.2,27],[32.6,26.9],[34,28.2],[33.9,30],[32.5,31],[30.3,30.9],[29.2,29.7],[29.2,28.2]],wobble=0,surface="water",edge="none"),
 {"type":"flags","note_ko":"굳은 연못은 못 건넌다","points":[[30.2,27],[32.6,26.9],[34,28.2],[33.9,30],[32.5,31],[30.3,30.9],[29.2,29.7],[29.2,28.2]],"flags":["impassable"]},
 reg("꽃잎이 멈춘 자리(느린 시간) — 서쪽 계단 앞",[[12,12.2],[17,12.2],[17.4,15],[14,16.2],[11.6,14.6]],wobble=0.5,surface="slow_time",edge="none"),
 reg("꽃잎이 멈춘 자리 — 동쪽 계단 앞",[[24,12.2],[29.2,12.2],[29.6,14.6],[27,16.2],[23.6,15]],wobble=0.5,surface="slow_time",edge="none"),
 reg("꽃잎이 멈춘 자리 — 남서",[[13.6,23.4],[17.6,23],[18.6,25.6],[16.2,27.8],[13.2,26.4]],wobble=0.5,surface="slow_time",edge="none"),
 reg("꽃잎이 멈춘 자리 — 남동",[[23.2,23],[26.8,22.8],[27,25.6],[24.4,27.4],[22.6,25.8]],wobble=0.5,surface="slow_time",edge="none"),
 {"type":"flags","note_ko":"쉴 곳이 아니다","points":[[5,4],[36,4],[36,34],[5,34]],"flags":["no_camp"]},
 {"type":"flags","note_ko":"남쪽 테두리(이동 칸 너머)·동쪽·북쪽 숲","points":[[0,39],[40,39],[40,40],[0,40]],"flags":["impassable"]},
 {"type":"flags","note_ko":"북쪽 숲","points":[[0,0],[40,0],[40,4],[0,4]],"flags":["impassable"]},
 {"type":"flags","note_ko":"동쪽 숲","points":[[36,4],[40,4],[40,40],[36,40]],"flags":["impassable"]},
 {"type":"scatter","note_ko":"정원 꽃","points":[[6,12],[35,12],[35,33],[6,33]],"props":[["flowers",5,"white"],["flowers",3,"violet"],["flowers",3,"mixed_a"],["flowers",2,"red"],["grass_tall",2,"dry"]],"density":0.2,"min_gap":1,"block":False,"avoid_floors":["floor_dirt","floor_cobble"]},
 {"type":"scatter","note_ko":"담 밖 풀·낙엽","props":[["grass_tall",4,"dry"],["weeds",3,"tuft_dry"],["fallen_leaves",3,"autumn"]],"density":0.07,"min_gap":1,"block":False,"avoid_floors":["floor_dirt","floor_cobble"]},
]
base={"skin":"#918b78","skin_kind":"stone","carved":True,"hair":"#807a69","eye_color":"#5c5749","eye_doll":{"white":False},"tunic":"#89836f","accent":"#9c9682","accent2":"#6f6a5a","mood":"calm"}
ST=[("lisea",(12,17),T("왕비의 석상","The Queen's Statue"),{"hair_style":"hair_bun","body_type":"body_f","beard":"beard_none","outfit_parts":["shawl","stole"]},
   T("받침돌에 한 줄이 새겨져 있다. 「리세아.」 다른 석상에는 다 한마디씩 붙어 있는데 여기만 이름뿐이다. 쓸 말이 없어서가 아니라, 어떤 말도 모자라서일 것이다.","One word is cut into the base: \"Lisea.\" Every other statue has a line beneath the name. This one has nothing more. Not because there was nothing to say, but because nothing would have been enough.")),
  ("first",(12,22),T("첫째의 석상","The Eldest's Statue"),{"hair_style":"hair_short","body_type":"body_m","beard":"beard_none","outfit_parts":["stole"]},
   T("「첫째. 걸음이 빨랐다.」 석상은 한 발을 내디딘 채다. 발치의 풀이 눌려 있지 않다. 한 번도 그 발을 디딘 적이 없으니까.","\"My first. A quick walker.\" The statue is caught with one foot forward. The grass beneath it isn't pressed. That step was never finished.")),
  ("second",(12,27),T("둘째의 석상","The Second Child's Statue"),{"hair_style":"hair_braid","body_type":"body_f","beard":"beard_none","outfit_parts":["stole"]},
   T("「둘째. 지는 것을 싫어했다.」 글자 끝이 다른 줄보다 깊이 파였다. 새긴 사람이 여기서 끌을 오래 누르고 있었다.","\"My second. Hated to lose.\" The last letters are cut deeper than the rest. Whoever carved this leaned on the chisel for a long time.")),
  ("third",(28,17),T("셋째의 석상","The Third Child's Statue"),{"hair_style":"hair_wavy","body_type":"body_m","beard":"beard_none","outfit_parts":["stole"]},
   T("「셋째. 늘 늦었다. 그날만 빨랐다.」","\"My third. Always late. Early only that once.\"")),
  ("grandson",(28,22),T("손자의 석상","The Grandson's Statue"),{"hair_style":"hair_messy","body_type":"body_m","beard":"beard_none","outfit_parts":["scarf"]},
   T("「손자. 열아홉.」 석상의 어깨만 반들반들하다. 누가 지나갈 때마다 거기 손을 얹은 것이다. 백 년도 넘게.","\"My grandson. Nineteen.\" Only the statue's shoulder is polished smooth. Someone has laid a hand there every time he passed, for more than a hundred years.")),
  ("teacher",(28,27),T("스승의 석상","The Teacher's Statue"),{"hair_style":"hair_long","body_type":"body_m","beard":"beard_sage","outfit_parts":["stole"]},
   T("「스승. 끝이 있어야 배운다고 하셨다.」 누가 그 줄을 끌로 긁어내려 한 자국이 있다. 반쯤 하다가 그만두었다.","\"My teacher, who said we only learn because things end.\" Someone tried to chisel the line away. They stopped halfway."))]
# 돌 색을 조금씩 다르게
spawns=[{"id":"fighter","cell":[20,36]},{"id":"rogue","cell":[21,36]},{"id":"cleric","cell":[20,37]},{"id":"wizard","cell":[21,37]},{"id":"amber_entry","cell":[20,36]}]
figs=[{"id":"vesperon","cell":[21,20],"look":{"skin":"#d8b59a","hair":"#e8e4da","hair_style":"hair_long","beard":"beard_full","body_type":"body_m","eye_style":"eye_sleepy","eye_color":"#c88a3a","tunic":"#7a4636","outfit_parts":["stole","shawl"],"accent":"#c89a4a","accent2":"#8a5a2a","cloak":"cloak_of_protection","cloak_color":"#5a3040","head":{"shape":"circlet","color":"#d8b050"},"mood":"calm"},"facing":[0,1],"pose":["idle",0.0],"amber":False,"when":["!vesperon_defied"]}]
ex=[]; flagged=[]
for i,(k,(x,y),name,lk,txt) in enumerate(ST):
    look={**base,**lk}; tint=["#918b78","#8c8674","#968f7c","#8e8976","#948c79","#87816f"][i]; look["skin"]=tint
    f=[1,1] if x<20 else [-1,1]
    figs.append({"id":"statue_"+k,"cell":[x,y],"look":look,"size":1.12,"facing":f,"pose":["walk",0.12] if k=="first" else ["idle",0.0],"amber":False,"when":["!garden_awake","!dead_keeper_"+k]})
    spawns.append({"id":"keeper_"+k,"cell":[x,y],"monster":"garden_keeper","faction":"garden_keepers","facing":f,"name":name,"story_id":"keeper_"+k,"look":{**look,"eye_color":"#ffb84a"},"when":["garden_awake|dead_keeper_"+k]})
    ex.append({"id":"base_"+k,"cell":[x,y+1],"ability":"wis","skill":"insight","dc":5,"requires":["!garden_awake"],"name":name,"success":{"text":txt},"fail":{"text":txt}})
def E(i,c,sk,dc,n,ok,no,ab="wis",**k): ex.append({"id":i,"cell":c,"ability":ab,"skill":sk,"dc":dc,**k,"name":n,"success":{"text":ok},"fail":{"text":no}})
E("still_petal",[16,14],"perception",8,T("멈춘 꽃잎","Hanging Petals"),
  T("꽃잎이 떨어지다 말았다. 손을 넣으면 손까지 느려진다. 발을 들이면 한 걸음이 두 걸음만큼 걸린다. 누구에게나 그럴 것이다. 돌에게도.","The petals stopped halfway down. Put a hand among them and the hand slows too. A step here takes as long as two. It would do that to anyone. Even to stone."),
  T("꽃잎이 떨어지다 말고 공중에 떠 있다. 가까이 가면 몸이 무거워진다.","Petals hang in the air, halfway through their fall. Near them, your limbs grow heavy."))
E("still_pond",[27,30],"investigation",10,T("굳은 연못","The Stopped Pond"),
  T("둥근 물결이 새겨진 채 굳어 있다. 한가운데가 움푹하다. 돌 하나가 떨어진 바로 그 순간이다. 던진 사람은 물결이 물가에 닿는 것을 못 보았다.","Round ripples stand carved in the surface around a hollow at the center. This is the instant a stone went in. Whoever threw it never saw the ripples reach the bank."),
  T("물결이 둥글게 굳어 있다. 두드리면 단단하다.","The ripples have set in rings. Knock on them and they're hard."),ab="int")
E("stone_chair",[19,19],"history",12,T("돌 의자","The Stone Chair"),
  T("팔걸이가 한쪽만 닳았다. 앉은 사람은 늘 왼손으로 짚고 일어났다. 등받이 뒤에 잔금이 줄지어 있다. 다섯 개씩 묶어 세면 백마흔이다.","Only one arm is worn. Whoever sits here always rose leaning on the left hand. Fine scratches run down the back of the chair in groups of five. They come to a hundred and forty."),
  T("등받이 뒤에 잔금이 빼곡하다. 무언가를 센 자국이다.","The back of the chair is crowded with fine scratches. Someone was counting something."),ab="int")
E("fallen_wall",[7,21],"investigation",10,T("무너진 담","The Broken Wall"),
  T("돌이 안쪽에서 바깥으로 밀려 나갔다. 문을 두고 담을 뚫은 사람이 있다. 무너진 지 오래인데 먼지 하나 가라앉지 않았다. 이 틈으로도 담 밖으로 나갈 수 있다.","The stones were pushed out from the inside. Someone went through the wall rather than use the gate. It fell long ago, yet the dust still hasn't settled. You could leave the garden this way too."),
  T("담이 무너져 바깥 오솔길과 이어진다.","The wall has fallen here, opening onto a path outside."),ab="int")
E("arbor_vines",[20,7],"nature",10,T("덩굴 시렁","The Arbor"),
  T("잎은 푸른데 새순이 하나도 없다. 자라지도 시들지도 않는다. 이 단 위에서는 정원이 한눈에 내려다보인다.","The leaves are green, but there isn't one new shoot. Nothing here grows, and nothing wilts. From this terrace you can see the whole garden."),
  T("덩굴이 시렁을 덮었다. 이 단 위에서는 정원이 한눈에 보인다.","Vines cover the arbor. From this terrace you can see the whole garden."),ab="int")
props=[["chair_stone",20,19]]
P=[]; blk=[]
def pr(i,v,x,y,b=True,**k):
    P.append({"id":i,"v":v,"at":[x,y],**k})
    if b: blk.append([int(x),int(y)])
exmap=json.load(open('data/maps/olune_sanctum.json'))['art']['props'][0]; print(exmap)
blk.append([20,19])
for x in (7,8,9): pr("hedge","straight",x,32)
for x in (15,16,17): pr("hedge","straight",x,32)
for x in (24,25): pr("hedge","straight",x,32)
pr("hedge","overgrown",10,32); pr("hedge","end",23,32); pr("hedge","end",14,32); 
for y in (13,24): pr("bush","flowering",7,y)
for y in (13,24): pr("bush","flowering",33,y)
pr("tree_broadleaf","autumn",8,16); pr("tree_broadleaf","autumn",32,19); pr("bush","flowering",9,28)
pr("bench","base",15,19); pr("bench","base",25,19)
pr("flower_box","flowers",18,12,False); pr("flower_box","flowers",22,12,False)
pr("temple_font","dry",17,30); pr("statue","broken",32,14)
pr("potted_plant","fern" if 0 else "",12,6) if 0 else None
builds=[{"kind":"column","x":18.6,"z":34.25,"y":1.0,"h":3.7,"r":0.26},{"kind":"column","x":22.4,"z":34.25,"y":1.0,"h":3.7,"r":0.26},{"kind":"arch","cx":20.5,"spring":4.6,"z":34.25,"r":1.68,"depth":0.24},
 {"kind":"pergola","x0":12.5,"x1":28.5,"z0":6.4,"z1":9.4,"h":2.5,"n":5},{"kind":"seat","x":20.5,"z":19.5},
 {"kind":"rubble","x":4.2,"z":20.0,"n":8,"spread":0.7},{"kind":"rubble","x":4.4,"z":23.2,"n":7,"spread":0.6},{"kind":"wall_low","x":5.6,"z":19.3,"len":1.5}]
for k,(x,y),*_ in ST: builds.append({"kind":"stepping","x":x+0.5,"z":y+0.62})
for q in ([18,33],[22,33],[18,34],[22,34]): blk.append(q)
m={"schema":"map_v2","id":"amber_garden","name":T("호박 정원","The Amber Garden"),
 "note_ko":"황혼낙하 2막 8절 [2-15](40×40) — 호박 평원 동쪽 끝, 셋째 꿈(dream3_seen) 뒤에만 열린다. 남쪽 정원 문 → 가운데 돌 의자의 베스페론(figures, garden_vesperon) → 북쪽 덩굴 시렁 단(높이 +2). 석상 여섯 = 왕이 이름을 부르는 죽은 이들(왕비·첫째·둘째·셋째·손자·스승). 끝까지 듣기·소원 거래는 싸움 없음, 거부하면 석상(garden_keeper)이 깨어난다: 정면 / 시렁 단 위 / 꽃잎이 멈춘 자리(표면 slow_time) / 정원 문·무너진 담으로 빠져나가기(escapes — 석상은 정원을 떠나지 않는다). JSON이 원본.",
 "area_level":8,"size":[40,40],"seed":2715,"light":"bright","layers":L,
 "zones":[{"id":"garden","points":[[6,5],[35,5],[35,33],[6,33]]},{"id":"chair","points":[[17,17],[24,17],[24,24],[17,24]]},{"id":"arbor","points":[[11,5],[30,5],[30,11],[11,11]]}],
 "spawns":spawns,"figures":figs,
 "escapes":[{"zone":"garden","faction":"garden_keepers","clear":["garden_awake"]}],
 "waypoints":[{"id":"garden_gate","cell":[20,35],"name":T("정원 문","The Garden Gate")}],
 "transitions":[{"cell":[x,38],"to":"amber_fields","spawn":"garden_entry","name":T("호박 평원으로","To the Amber Fields")} for x in(19,20,21)],
 "objects":[{"cell":[28,6],"id":"arbor_chest","material":"wood","hp":12,"ac":15,"blocks_movement":True,"art":"chest.closed","art_open":"chest.open","loot":{"gold":90,"potion_of_greater_healing":1,"supply_pack":1}}],
 "examines":ex,"flags":[{"cell":c,"flags":["impassable"]} for c in sorted({tuple(b) for b in blk})],
 "discoveries":[{"zone":"garden","size":"small","name":T("호박 정원","The Amber Garden")}],
 "zone_rewards":[{"zone":"garden","step":"combat_close_booster"}],
 "art":{"look":"ink","terrain":"ruin","ruin_walls":"rock","ruin_walls_built":["stone","wood"],"wall":"stone","wall_top":"a","cliff":"cave","cliff_rock":"cave","climb_art":"ladder","buildings":[],
  "water":{"col":"#8a7a4c","deep":"#4a3a22","k":0.8,"lift":0.7,"still":[31.4,29.0]},
  "air":{"motes":[["petal",3],["amber",3]],"density":1.2,"haze":0.12,"mist_col":[0.95,0.7,0.42],"mist":[0.8,1.0,0.12,0.0]},
  "clean_walls":[[5,4,36,34]],"ruin_prop_gain":0.85,"ruin_stairs":[[13,11,"^"],[14,11,"^"],[26,11,"^"],[27,11,"^"]],"ruin_build":builds,"ruin_block":[b for b in blk],"props":P},
 "source":"original"}
m["flags"]=[{"cell":list(f["cell"]),"flags":f["flags"]} for f in m["flags"]]
json.dump(m,open('data/maps/amber_garden.json','w'),ensure_ascii=False,indent=1); open('data/maps/amber_garden.json','a').write('\n')
