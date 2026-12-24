import json
T=lambda ko,en:{"ko":ko,"en":en}
W="walk"
f1=["#####################",
"#222222222222222222U#",
"#2222222222222222222#",
"#11...............11#",
"#...................#",
"#..BBBB..BBB..BBBB..#",
"#...................#",
"#..BBBB..BBB..BBBB..#",
"#...................#",
"#...................#",
"####d####...####d####",
"#.......#...#.......#",
"#.......d...d.......#",
"#.......#...#.......#",
"##########.##########"]
f2=["#####################",
"#.............#.U..N#",
"#...................#",
"#...................#",
"#...................#",
"#.............###d###",
"#.............#.....#",
"#...................#",
"#...................#",
"#.............#.....#",
"####d############d###",
"#...................#",
"#...................#",
"#...................#",
"#####################"]
f3=["#####################",
"#...............N...#",
"#...................#",
"#...................#",
"#.....aaaaaaaaa.....#",
"#.....aaaaaaaaa.....#",
"#.....aaaaaaaaa.....#",
"#.....aaaaaaaaa.....#",
"#.....aaaaaaaaa.....#",
"#...................#",
"#...................#",
"#...................#",
"#...................#",
"#...................#",
"#####################"]
for f in(f1,f2,f3): assert len(f)==15 and all(len(r)==21 for r in f),[len(r) for r in f]
sh=[]
vs=["full","full_b","half","full","ladder","full_b","full","half","empty","full"]
k=0
for y in(5,7):
    for x in range(21):
        if f1[y][x]=='B': sh.append(["bookshelf_tall",vs[k%10],x,y]); k+=1
L=lambda i,x,y,b=1,d=4:{"id":i,"cell":[x,y],"bright":b,"dim":d}
chest=lambda i,c,dc,loot:{"cell":c,"id":i,"material":"wood","hp":12,"ac":15,"blocks_movement":True,"art":"chest.locked","art_open":"chest.open","lock":{"dc":dc,"key":"","locked":True},"loot":loot}
oil=lambda i,c:{"cell":c,"id":i,"material":"wood","hp":4,"ac":15,"weight_kg":60,"art":"barrel.intact","contents":{"surface":"oil","radius":1}}
mage=lambda i,c,fa,face,**k:{"id":i,"cell":c,"monster":"dusk_mage","faction":fa,"facing":face,**k}
ex=lambda i,c,ab,sk,dc,name,ok,no,**k:{"id":i,"cell":c,"ability":ab,"skill":sk,"dc":dc,"name":name,**k,"success":ok,"fail":no}
ROSTER=T("「왕명에 의한 일곱 닻. 해의 길 일곱 점에 각 한 사람. / 첫째 — 궁정 마법사 테반 루크(서쪽 망루) / 둘째 — 기사 카스 엘스(일곱째 관문 탑) / 셋째 — 음유시인 마렌(해시계탑 중층) ※ 수석 천문학자의 반려. 왕께서 직접 지명. / 넷째~일곱째 — (칼레단 안. 이름 지워짐) / 닻은 깨어 있으되 늙지 않는다. 해가 지는 날까지.」",
"\"The seven anchors by royal command. One person at each of the seven points on the sun's path. / First — court mage Teven Luk (western watchtower) / Second — Sir Kas Els (Seventh Gate tower) / Third — Maren the minstrel (Gnomon, middle floors) ※ Companion of the chief astronomer. Named by the King himself. / Fourth to seventh — (within Calledan; names erased) / The anchors remain awake but do not age. Until the day the sun sets.\"")
CALC=T("「자연 해넘이 시 멈춘 자의 예후. 15년 치 끝이 한 번에 도달. / 1년째 계산: 생존 0.52. 2년째: 0.51. … 15년째: 0.50. / 틀렸다. 틀렸어야 한다. 다시 한다. / (같은 식이 벽 전체에 수백 번. 답은 언제나 절반.) / 여백: 천천히 지게 할 손이 있다면 — 그 손은 이미 죽어 가고 있다.」",
"\"Prognosis for the stopped upon a natural sunset. Fifteen years of endings arriving at once. / Year 1: survival 0.52. Year 2: 0.51. ... Year 15: 0.50. / Wrong. It must be wrong. Again. / (The same equation, hundreds of times across the wall. Always half.) / Margin: If there were a hand to set it slowly — that hand is already dying.\"")
rok={"text":ROSTER,"unlock":["knows_seven_anchors"]}; cok={"text":CALC,"unlock":["knows_sunset_cost"]}
NR=T("일곱 닻 명부","Roster of the Seven Anchors"); NC=T("오스렐의 계산","Osrel's Calculation")
s1={"level":4,"wall_h":4.0,"floor":"floorboard","heights":{"U":2},"rows":f1,
"zones":[{"id":"stacks","rect":[1,1,19,13]}],
"props":sh+[["bookshelf","full",3,1],["bookshelf","full",5,1],["bookshelf","half",7,1],["bookshelf","full",12,1],["bookshelf","full",14,1],["carpet","worn",10,2],["books","tall",9,1],["scrolls","case",16,1,W],["lectern","open",10,3],
["books","scattered",8,6,W],["papers","a",13,8,W],["papers","b",2,6,W],["books","open",12,4,W],["magic_circle","c_chalk",10,9],["candelabra","lit",1,9],["candelabra","lit",19,9],["collapsed_shelf","books",16,9],
["desk","cluttered",2,12],["chair","n",2,13],["desk","intact",5,12],["chair","n",5,13],["scrolls","pile",7,13],["wall_shelf","books",2,11],["wall_shelf","books",6,11],["candles","stubs",3,11,W],["papers","stack",1,11,W],
["goods_shelf","hardware",13,11],["goods_shelf","sparse",18,11],["lantern","unlit",15,11,W],["crate","stack",19,13],["workbench","tools",14,13],["lantern","lit",10,11,W],["coat_pegs","cloaks",9,11]],
"light_sources":[L("stacks_lamp_w",1,9,2,3),L("stacks_lamp_e",19,9,2,3),L("stacks_door_lamp",10,11),L("stacks_script",3,11)],
"objects":[oil("stacks_oil_a",[13,5]),oil("stacks_oil_b",[17,13]),
 chest("stacks_chest",[7,11],15,{"gold":120,"spell_scroll_magic_missile":1}),
 {"cell":[19,11],"id":"stacks_larder","material":"wood","hp":8,"ac":15,"blocks_movement":True,"art":"crate.intact","loot":{"hard_cheese_wheel":2,"white_bread":3,"oil_flask":1}}],
"examines":[ex("anchor_roster",[10,3],"int","history",13,NR,rok,{"text":T("왕의 인장이 찍힌 명부. 별자리 이름과 사람 이름이 뒤섞여 있어 무엇의 명단인지 읽어 낼 수 없다.","A roster under the royal seal. Star names and people's names run together; you can't tell what it is a list of.")},requires=["!isern_in_party"]),
 ex("anchor_roster_isern",[10,3],"int","history",5,NR,rok,rok,requires=["isern_in_party"])],
"spawns":[mage("stacks_mage_0",[8,4],"ob_stacks",[0,-1]),mage("stacks_mage_1",[17,6],"ob_stacks",[-1,0],patrol=[[17,6],[2,6]]),mage("stacks_mage_2",[5,2],"ob_stacks",[0,-1])]}
s2={"level":4,"wall_h":3.8,"floor":"floorboard","name":T("계산실","Calculation Room"),"rows":f2,
"zones":[{"id":"calc_room","rect":[1,1,13,9]},{"id":"calc_landing","rect":[15,1,5,9]},{"id":"calc_office","rect":[1,11,19,3]}],
"props":[["wall_tablet","a",2,1],["wall_tablet","b",4,1],["wall_tablet","c",6,1],["wall_tablet","a",8,1],["wall_tablet","b",10,1],["wall_tablet","c",12,1],["magic_circle","b_chalk",7,5],["magic_circle","c_chalk",3,8],
["round_table","candle",9,6],["desk","cluttered",2,5],["chair","toppled",3,6,W],["desk","cluttered",7,8],["papers","a",5,4,W],["papers","b",6,3,W],["papers","a",10,7,W],["papers","stack",4,7,W],["books","scattered",12,8,W],["books","tall",13,1],["lectern","open",1,2],["bookshelf","broken",1,9],["bookshelf","half",13,9],["ancient_machine","dormant",11,8],["candelabra","lit",1,7],["candelabra","lit",13,6],
["bench","base",15,3],["candelabra","lit",18,1],["crate","stack",15,6],["bookshelf","empty",19,6],["scrolls","case",16,6],["storage_jar","group",15,9],["bed","messy",18,9],["lantern","lit",16,8,W],
["desk","intact",9,12],["armchair","s",9,11],["bookshelf_tall","full",6,11],["bookshelf_tall","half",12,11],["display_cabinet","curios",14,11],["trinket","hourglass",8,12],["painting","empty_frame",10,11],["carpet","blue",9,13],["armchair","w",16,13],["candelabra","lit",19,13],["bookshelf","full",1,13],["books","stack",2,13],["scrolls","open",11,13,W],["potted_plant","tree",1,11]],
"light_sources":[L("calc_lamp_w",1,7,2,4),L("calc_lamp_e",13,6,2,4),L("calc_landing_lamp",18,1),L("calc_store_lamp",16,8),L("calc_office_lamp",19,13,2,4),{"id":"calc_sunbeam","cell":[10,3],"bright":4,"dim":3,"off":True}],
"objects":[chest("calc_office_chest",[19,11],20,{"gold":220,"potion_of_greater_healing":2})],
"examines":[ex("osrel_calc",[4,1],"int","arcana",13,NC,cok,{"text":T("같은 식이 벽 전체에 수백 번 적혀 있다. 어디서 시작해 어디서 끝나는지조차 알 수 없다.","The same equation fills the wall, hundreds of times over. You can't even tell where it begins or ends.")},requires=["!isern_memory_restored"]),
 ex("osrel_calc_isern",[4,1],"int","arcana",5,NC,cok,cok,requires=["isern_memory_restored"])],
"spawns":[{"id":"osrel","cell":[10,3],"monster":"osrel","faction":"ob_calc","story_id":"osrel","facing":[0,-1]},mage("calc_mage_0",[8,3],"ob_calc",[0,-1]),mage("calc_mage_1",[12,2],"ob_calc",[0,-1]),mage("calc_mage_2",[11,6],"ob_calc",[-1,0])]}
s3={"level":4,"wall_h":3.6,"floor":"paver","heights":{"a":1},"name":T("관측대","Observation Deck"),"rows":f3,
"zones":[{"id":"observatory_top","rect":[1,1,19,13]}],
"props":[["magic_circle","a_blue",10,6],["rune_stone","dormant",6,4],["rune_stone","dormant_b",14,4],["rune_stone","dormant_c",6,8],["rune_stone","dormant",14,8],
["desk","cluttered",3,3],["chair","n",3,4],["bookshelf","half",2,1],["bookshelf","full",5,1],["ancient_machine","dormant",11,1],["wall_tablet","c",8,1],["wall_tablet","a",13,1],["scrolls","pile",5,3],["papers","b",4,5,W],["books","stack",2,6],["display_cabinet","empty",19,4],["telescope_stand","x",0,0] if False else ["workbench","tools",18,7],["crate","broken",17,12],["carpet","round",3,10],["armchair","e",2,10],["trinket","hourglass",5,10],["candelabra","unlit",1,13],["candelabra","unlit",19,13],["statue","intact",1,8],["statue","headless",19,10],["rubble","small",15,11,W],["bench","base",10,12]],
"light_sources":[],
"objects":[{"id":"sun_lens","cell":[10,7],"material":"glass","hp":30,"ac":15,"blocks_movement":True,"art":"great_mirror.dormant","lever":{"on":False,"once":True,"check":{"ability":"dex","skill":"sleight_of_hand","dc":14},"verb":T("렌즈 맞추기","Align the lens"),"art_off":"great_mirror.dormant","art_on":"great_mirror.active","links":[{"light":"calc_sunbeam"},{"surface":"fire","cell":[10,3],"radius":2,"storey":1}]}}],
"examines":[ex("observatory_sun",[10,12],"wis","insight",5,T("멈춘 해","The Stopped Sun"),*[{"text":T("난간 너머, 렌즈가 향한 곳에 해가 걸려 있다. 15년 동안 한 치도 움직이지 않은 해. 렌즈 받침에는 아래층 계산실로 빛을 떨어뜨리는 거울 통로가 나 있다.","Beyond the rail, where the lens points, hangs the sun. It hasn't moved a hair in fifteen years. Beneath the lens a mirrored shaft drops its light into the calculation room below.")}]*2)]}
house={"id":"observatory","note_ko":"옛 천문관 — 1층 서고(복층 회랑·필사실·등유 창고), 2층 계산실(층계참·창고·부원장실), 꼭대기 관측대. 층을 잇는 계단은 한 줄","at":[30,15],"base":6,"style":"manor","material":"stone","lit":True,
"roof":{"type":"ew","key":"slate","rise":0.3,"dome":[40.5,22.5,5.2,1.2]},"storeys":[s1,s2,s3]}
R=lambda x0,y0,x1,y1:[[x0,y0],[x1+1,y0],[x1+1,y1+1],[x0,y1+1]]
GR=dict(material="grass",floor="ground_grass"); ROADF=["floor_dirt","floor_cobble","ground_hardpan"]
top=[[18,5],[64,5],[67,22],[64,38],[54,44],[30,44],[17,36]]
mid=[[8,6],[72,6],[77,26],[72,50],[58,60],[36,62],[16,56],[7,38]]
pine=[["tree_pine",4,"a"],["tree_pine",2,"b"],["tree_broadleaf",2,"autumn"],["tree_broadleaf",1,"bare"]]
layers=[
{"type":"fill","material":"grass","floor":"ground_grass","height":1},
{"type":"region","note_ko":"언덕 아랫단(높이 3)","points":mid,"height":3,"wobble":2.0,**GR,"edge":"cliff","climb":[[12,50],[70,52]]},
{"type":"region","note_ko":"천문관 언덕마루(높이 6, 둘레 절벽 — 길만 비탈)","points":top,"height":6,"wobble":1.2,"material":"grass","floor":"ground_meadow","edge":"cliff","climb":[[17,30],[65,30]]},
{"type":"region","note_ko":"북쪽 바위 등성이(높이 9)","points":[[14,0],[70,0],[68,8],[56,11],[44,9],[32,11],[20,9]],"height":9,"wobble":1.0,"material":"stone","floor":"ground_rock","edge":"cliff"},
{"type":"region","note_ko":"서쪽 해 돌 터(높이 7 — 옛 관측 돌 일곱)","points":[[19,14],[27,14],[28,25],[20,26]],"height":7,"wobble":0.8,"material":"grass","floor":"ground_meadow","edge":"slope","run":2},
{"type":"river","note_ko":"동쪽 골짜기 물(언덕 밑을 돌아 남쪽으로)","points":[[79,30],[74,46],[66,58],[60,68],[58,79]],"width":[2,4],"material":"earth","floor":"ground_mud","bank":"earth","bank_floor":"ground_mud","bank_width":1},
{"type":"wall","note_ko":"맵 테두리","points":[[0,0],[79,0],[79,79],[0,79],[0,0]]},
{"type":"scatter","note_ko":"남서 숲","points":[[0,54],[18,58],[32,64],[34,79],[0,79]],"props":pine,"density":0.32,"min_gap":3,"block":True},
{"type":"scatter","note_ko":"남동 숲","points":[[46,64],[79,54],[79,79],[46,79]],"props":pine,"density":0.3,"min_gap":3,"block":True},
{"type":"scatter","note_ko":"언덕 옆 숲","points":[[8,8],[17,8],[16,36],[28,46],[34,60],[16,55],[7,38]],"props":pine,"density":0.26,"min_gap":3,"block":True},
{"type":"scatter","note_ko":"언덕 동쪽 숲","points":[[68,8],[76,26],[71,48],[58,58],[52,48],[66,38]],"props":pine,"density":0.24,"min_gap":3,"block":True},
{"type":"scatter","note_ko":"언덕마루 마른 나무","points":[[54,12],[63,12],[63,36],[54,40]],"props":[["tree_broadleaf",3,"bare"],["tree_pine",1,"a"],["boulder_mossy",1,"a"]],"density":0.12,"min_gap":4,"block":True},
{"type":"path","note_ko":"숲길: 협곡(남) → 언덕 → 앞마당","points":[[40,79],[39,71],[34,67],[31,63],[31,55],[29,51],[34,48],[43,49],[46,46],[46,40],[41,37],[40,34]],"width":3,"material":"earth","floor":"floor_dirt"},
{"type":"path","note_ko":"해 돌 터로 가는 샛길","points":[[36,37],[28,35],[23,29],[23,20]],"width":2,"material":"earth","floor":"ground_hardpan"},
{"type":"region","note_ko":"앞마당 돌바닥","points":R(33,30,47,37),"height":6,"wobble":0.7,"material":"stone","floor":"floor_cobble","edge":"none"},
{"type":"flags","note_ko":"북쪽 등성이는 오르지 못한다","points":[[0,0],[80,0],[80,11],[0,11]],"flags":["impassable"]},
{"type":"scatter","note_ko":"숲 바닥","props":[["fallen_leaves",4,"autumn"],["mushroom",2,"cluster_a"],["moss_patch",2,"a"],["weeds",3,"fern"],["roots",1,"a"]],"density":0.07,"min_gap":1,"block":False,"avoid_floors":ROADF},
{"type":"scatter","note_ko":"풀·들꽃·돌","props":[["grass_tall",4,"dry"],["weeds",3,"tuft_dry"],["flowers",2,"yellow"],["gravel",2,"sparse"],["rock",1,"small_a"]],"density":0.06,"min_gap":1,"block":False,"avoid_floors":ROADF},
{"type":"scatter","note_ko":"쓰러진 나무·바위","props":[["log",2,"mossy"],["boulder_mossy",2,"a"],["stump",1,"mossy"]],"density":0.012,"min_gap":4,"block":True,"avoid_floors":ROADF}]
stones=[(20,17),(22,15),(25,16),(26,19),(25,22),(22,23),(20,21)]
P=lambda i,v,x,y,**k:{"id":i,"v":v,"at":[x,y],**k}
props=[P("statue_robed","intact",36,31),P("statue_robed","weeping",44,31),P("bench","base",35,35),P("bench","broken",45,35),P("street_lamp","unlit",37,37),P("street_lamp","unlit",43,37),P("stone_tablet","mossy",47,33),
P("signpost","one",42,74),P("cart","broken",37,54),P("crate","broken",39,55),P("tent","collapsed",50,34),P("crate","open",52,35),P("books","scattered",49,36),P("papers","a",46,38),P("bedroll","used",51,37)]
props+= [P("rune_stone",["dormant","dormant_b","dormant_c"][i%3],x,y) for i,(x,y) in enumerate(stones)]
props+=[P("magic_circle","a_chalk",23,19)]
solid=[(36,31),(44,31),(35,35),(34,35),(45,35),(46,35),(37,37),(43,37),(47,33),(42,74),(37,54),(38,54),(36,54),(39,55),(50,34),(49,34),(51,34),(52,35)]+stones
exs=[ex("sun_stones",[23,19],"int","history",12,T("해 돌","The Sun Stones"),
 {"text":T("돌 일곱이 둥글게 섰다. 돌마다 해가 지나는 자리가 새겨져 있고, 일곱 자리 모두 같은 날 같은 시각으로 맞춰져 있다. 한 해의 해넘이. 큰 해넘이제 날이다.","Seven stones stand in a ring. Each is carved with a point on the sun's path, and all seven are set to the same hour of the same day: one sunset, the day of the Great Sunset Festival.")},
 {"text":T("돌 일곱이 둥글게 섰다. 해가 지나는 길을 재던 돌 같지만, 눈금이 닳아 읽을 수 없다.","Seven stones stand in a ring. They seem to have measured the sun's path, but the marks are too worn to read.")}),
 ex("student_camp",[51,37],"wis","insight",10,T("버려진 천막","The Abandoned Tent"),
 {"text":T("천문원 학생의 것. 공책 마지막 장: 「부원장님이 문을 잠갔다. 안에서 다들 같은 식을 쓰고 있다. 나는 셈이 느려서 살았다.」","A student's tent. The last page of the notebook reads: \"The Vice-Director locked the door. Inside, everyone is writing the same equation. I was slow at sums. That's what saved me.\"")},
 {"text":T("천문원 학생이 쓰던 천막. 급히 떠난 흔적뿐이다.","A student of the observatory slept here. All that's left are signs of a hurried exit.")})]
stash={"cell":[53,37],"id":"student_pack","material":"wood","hp":8,"ac":15,"blocks_movement":True,"art":"crate.intact","loot":{"gold":35,"potion_of_healing":2,"honeyed_ham":1}}
m={"schema":"map_v2","id":"old_observatory","name":T("옛 천문관","The Old Observatory"),
"note_ko":"황혼낙하 2막 5절(80×80) — 호박 평원 협곡 길 끝. 숲길을 올라 앞마당, 문은 자물쇠 DC 20·오드릭의 열쇠·이세른의 인장. 1층 서고(ob_stacks)·2층 계산실(ob_calc, 오스렐)·꼭대기 관측대(렌즈). 층을 잇는 계단은 한 줄. 건물은 houses 도면.",
"area_level":7,"size":[80,80],"seed":2209,"light":"bright","layers":layers,
"houses":[house],
"zones":[{"id":"observatory_path","points":R(20,46,48,77)},{"id":"forecourt","points":R(33,31,53,39)},{"id":"observatory_door","points":R(38,30,42,31)},{"id":"sun_stones","points":R(19,14,27,25)}],
"spawns":[{"id":i,"cell":c} for i,c in(("fighter",[39,75]),("rogue",[40,75]),("cleric",[39,76]),("wizard",[40,76]),("amber_entry",[39,75]))],
"waypoints":[{"id":"observatory_road","cell":[40,72],"name":T("협곡 숲길","Gorge Trail")},{"id":"observatory_forecourt","cell":[40,35],"name":T("천문관 앞마당","Observatory Forecourt")}],
"transitions":[{"cell":[x,78],"to":"amber_fields","spawn":"observatory_entry","name":T("호박 평원으로","To the Amber Fields")} for x in(39,40,41)],
"objects":[{"cell":[40,29],"id":"observatory_door","material":"wood","hp":40,"ac":15,"lock":{"dc":20,"key":"","locked":True},"door":{"open":False,"art_closed":"locked_door.wood_unlocked","art_open":"locked_door.open","art_locked":"locked_door.wood_chained"}},stash],
"flag_effects":[{"flag":"act1_odric_blackmailed","effects":[{"type":"unlock","object":"observatory_door"},{"type":"mark","object":"observatory_door","text":T("오드릭의 서고 열쇠가 맞는다","Odric's archive key fits")}]},{"flag":"observatory_sealed_open","effects":[{"type":"unlock","object":"observatory_door"}]}],
"examines":exs,"light_sources":[],
"flags":[{"cell":list(c),"flags":["impassable"]} for c in solid],
"discoveries":[{"zone":"forecourt","size":"medium","name":T("옛 천문관","The Old Observatory")},{"zone":"sun_stones","size":"small","name":T("해 돌","The Sun Stones")},{"zone":"observatory_top","size":"medium","name":T("관측대","The Observation Deck")}],
"zone_rewards":[{"zone":"stacks","step":"combat_close_major"},{"zone":"calc_room","step":"combat_close_major"}],
"art":{"look":"ink","terrain":"ruin","ruin_walls":"rock","ruin_walls_built":["stone","wood"],"wall":"stone","wall_top":"a","cliff":"cave","cliff_rock":"cave","climb_art":"ladder","buildings":[],
"water":{"col":"#5f8069","deep":"#2a4540","k":0.8,"lift":0.7},
"air":{"motes":[["amber",2],["leaf",1]],"density":0.9,"haze":0.08,"mist_col":[0.9,0.68,0.38],"mist":[0.8,1.0,0.1,0.004]},
"stories":[{"scene":"wayside_grave","at":[37,59]}],
"ruin_build":[{"kind":"column","x":34.5,"z":38.5,"h":1.5,"r":0.24,"broken":True},{"kind":"column","x":46.5,"z":39.5,"h":1.0,"r":0.24,"broken":True},{"kind":"stele","x":34.5,"z":70.5,"s":0.9,"tilt":0.06},{"kind":"stele","x":20.5,"z":52.5,"s":0.8,"tilt":0.06},{"kind":"tree","x":56.5,"z":30.5,"s":1.1,"leaf":"leaves_red"},{"kind":"tree","x":28.5,"z":40.5,"s":1.0,"leaf":"leaves_red"}],
"ruin_block":[[34,38],[46,39],[34,70],[20,52],[56,30],[28,40]],"ruin_prop_gain":0.72,"props":props},
"source":"original"}
def dump(o,ind=0,depth=0):
    # 짧은 것은 한 줄로
    s=json.dumps(o,ensure_ascii=False)
    if len(s)<200 or not isinstance(o,(dict,list)): return s
    pad=' '*(ind+1)
    if isinstance(o,dict): b=',\n'.join(pad+json.dumps(k)+': '+dump(v,ind+1) for k,v in o.items()); return '{\n'+b+'\n'+' '*ind+'}'
    return '[\n'+',\n'.join(pad+dump(v,ind+1) for v in o)+'\n'+' '*ind+']'
open('/home/user/DuskFall/data/maps/old_observatory.json','w').write(dump(m)+'\n')
