from cl_houses import *
Wd,Hd=160,140
Z=zones_of(houses,Wd,Hd); sew=Z[('water_office',-1)]
tn=Town(); C=tn.closed
ew=lambda key="slate",rise=0.5,**k:{"type":"ew","key":key,"rise":rise,**k}
ns=lambda key="slate",rise=0.5,**k:{"type":"ns","key":key,"rise":rise,**k}
layers=[
{"type":"fill","material":"stone","floor":"floor_cobble","height":2},
{"type":"region","note_ko":"성 밖 남쪽 들","points":R(0,133,159,139),"height":2,"wobble":0,"material":"grass","floor":"ground_meadow","edge":"none"},
{"type":"region","note_ko":"성 밖 서쪽","points":R(0,0,3,139),"height":2,"wobble":0,"material":"grass","floor":"ground_meadow","edge":"none"},
{"type":"region","note_ko":"성 밖 동쪽","points":R(156,0,159,139),"height":2,"wobble":0,"material":"grass","floor":"ground_meadow","edge":"none"},
{"type":"region","note_ko":"성 밖 북서 언덕","points":R(0,0,56,32),"height":2,"wobble":0,"material":"grass","floor":"ground_grass","edge":"none"},
{"type":"region","note_ko":"성 밖 북쪽","points":R(0,0,159,5),"height":2,"wobble":0,"material":"grass","floor":"ground_grass","edge":"none"},
{"type":"wall","note_ko":"맵 테두리","points":[[0,0],[159,0],[159,139],[0,139],[0,0]]},
{"type":"scatter","note_ko":"북서 언덕 숲","points":R(2,2,54,30),"props":[["tree_broadleaf",3,"autumn"],["tree_broadleaf",2,"b"],["tree_pine",1,"a"]],"density":0.2,"min_gap":4,"block":True},
{"type":"path","note_ko":"성문 앞 길(지나온 길)","points":[[30.5,139],[30.5,133]],"width":4,"material":"stone","floor":"floor_cobble"},
# 성벽
{"type":"wall","note_ko":"남쪽 성벽(서)","out":1,"points":[[5,131],[29,131]],"thick":1,"material":"stone"},
{"type":"wall","note_ko":"남쪽 성벽(동)","out":1,"points":[[31,131],[154,131]],"thick":1,"material":"stone"},
{"type":"wall","note_ko":"서쪽·북쪽·동쪽 성벽","points":[[5,131],[5,34],[58,34],[58,7],[154,7],[154,131]],"thick":1,"material":"stone"},
{"type":"flags","note_ko":"성 밖(지나갈 수 없다)","points":R(0,133,159,139),"flags":["impassable"]},
{"type":"flags","note_ko":"성 밖","points":R(0,0,4,139),"flags":["impassable"]},
{"type":"flags","note_ko":"성 밖","points":R(155,0,159,139),"flags":["impassable"]},
{"type":"flags","note_ko":"성 밖","points":R(0,0,57,33),"flags":["impassable"]},
{"type":"flags","note_ko":"성 밖","points":R(0,0,159,6),"flags":["impassable"]},
{"type":"flags","note_ko":"닫힌 성문 칸","points":R(30,131,30,133),"flags":["impassable"]},
# 바닥
{"type":"region","note_ko":"성문 앞 마당","points":[[19,112],[37,112],[38,118],[37,129],[24,130],[20,126]],"height":2,"wobble":0.6,"material":"stone","floor":"floor_flag","edge":"none"},
{"type":"path","note_ko":"축제 거리","points":[[30.5,131],[30.5,112],[31,95],[30.5,78],[31,62],[31,56]],"width":6,"material":"stone","floor":"floor_flag"},
{"type":"path","note_ko":"왕의 길","points":[[8,55.5],[30,55.5],[60,56],[76,58]],"width":5,"material":"stone","floor":"floor_flag"},
{"type":"region","note_ko":"축제 광장","points":[[60,48],[92,48],[95,52],[95,78],[91,82],[61,82],[57,78],[57,52]],"height":2,"wobble":0.4,"material":"stone","floor":"floor_brick","edge":"none"},
{"type":"region","note_ko":"광장 가운데 둥근 돌바닥","points":[[70,58],[75.5,56],[81,58],[84,64.5],[81,71],[75.5,73],[70,71],[67,64.5]],"height":2,"wobble":0,"material":"stone","floor":"floor_flag","edge":"none"},
{"type":"path","note_ko":"광장 → 정문 광장","points":[[92,66],[104,67],[114,68]],"width":6,"material":"stone","floor":"floor_flag"},
{"type":"path","note_ko":"광장 → 천문원","points":[[93,54],[97,48],[98,38],[104,33],[112,32]],"width":4,"material":"stone","floor":"floor_flag"},
{"type":"region","note_ko":"천문원 마당","points":[[100,24],[123,24],[126,27],[126,39],[123,41],[102,41],[100,39]],"height":2,"wobble":0.4,"material":"stone","floor":"floor_flag","edge":"none"},
{"type":"region","note_ko":"천문원 잔디(서)","points":[[101,34],[108,34],[108,41],[102,41]],"height":2,"wobble":0.7,"material":"grass","floor":"ground_grass","edge":"none"},
{"type":"region","note_ko":"천문원 잔디(동)","points":[[117,34],[124,34],[124,41],[117,41]],"height":2,"wobble":0.7,"material":"grass","floor":"ground_grass","edge":"none"},
{"type":"path","note_ko":"광장 → 물 관리청 → 왕비의 뜰","points":[[59.5,80],[59.5,92],[60,104],[78,104.5],[98,104.5],[112,106],[124,110]],"width":4,"material":"stone","floor":"floor_flag"},
{"type":"path","note_ko":"성문 마당 → 남쪽 거리","points":[[36,114.5],[48,114],[54,108],[60,105]],"width":4,"material":"stone","floor":"floor_cobble"},
{"type":"region","note_ko":"왕비의 뜰","points":[[101,108],[148,108],[150,112],[150,125],[146,127],[104,127],[100,122]],"height":2,"wobble":0.8,"material":"grass","floor":"ground_grass","edge":"none"},
{"type":"path","note_ko":"뜰 길","points":[[124,107],[125,114],[125.5,119],[125.5,124]],"width":3,"material":"stone","floor":"floor_flag"},
{"type":"path","note_ko":"뜰 가로 길","points":[[105,118],[125,118.5],[146,118]],"width":2,"material":"stone","floor":"floor_flag"},
{"type":"region","note_ko":"이름의 발코니 단","points":R(66,46,84,48),"height":4,"wobble":0,"material":"stone","floor":"floor_brick","edge":"cliff","climb":[[67,48],[83,48]]},
{"type":"region","note_ko":"정문 광장(한 단 높다)","points":R(113,48,153,93),"height":4,"wobble":0,"material":"stone","floor":"floor_brick","edge":"none"},
{"type":"path","note_ko":"정문 광장 오르는 계단","points":[[105,68],[111,68],[116,68]],"width":7,"material":"stone","floor":"floor_flag"},
{"type":"path","note_ko":"정문 광장 가운데 길","points":[[115,68],[126,67],[133.5,65],[133.5,58]],"width":4,"material":"stone","floor":"floor_flag"},
]
# 닫힌 집들
C("성문 옆 옷감집",38,100,49,109,"manor",[4,3,2.2],ew("tile",0.55,chimneys=[[40.0,103.0]],dormers=[42.4,46.2]))
C("성문 남서 집",8,119,18,127,"cottage",[4,2.4],ew("shingle",0.62,chimneys=[[10.4,122.0]]))
C("성문 남동 집",40,118,52,127,"cottage",[4,3,2.2],ew("slate",0.6,chimneys=[[50.4,121.0]],dormers=[43.0,47.4]))
C("축제 거리 서 1",9,64,21,74,"manor",[4,4,2.2],ew("slate",0.5,chimneys=[[11.4,67.6],[19.6,67.6]],dormers=[13.6,17.4]))
C("축제 거리 서 2",9,79,21,88,"cottage",[4,3,2.4],ew("tile",0.6,chimneys=[[11.0,82.0]],cross=[[16.5,4.0]]))
C("축제 거리 서 3",9,93,21,100,"cottage",[4,3],ew("slate",0.6,dormers=[13.0,17.6]))
C("축제 거리 동 1",40,64,50,73,"cottage",[4,3,2.2],ns("tile",0.62,chimneys=[[48.8,67.0]]))
C("축제 거리 동 2",40,78,50,86,"manor",[4,4],ew("slate",0.5,chimneys=[[42.0,81.0]]))
C("축제 거리 동 3",40,90,50,96,"cottage",[4,2.4],ew("shingle",0.6,chimneys=[[48.4,92.6]]))
C("왕의 길 북 1",27,38,39,48,"manor",[4,4,2.2],ew("slate",0.5,chimneys=[[29.4,41.6]],dormers=[32.0,36.0]))
C("왕의 길 북 2",43,38,55,48,"manor",[4,3,2.2],ew("tile",0.5,cross=[[49.5,4.0]],chimneys=[[45.0,42.0]]))
C("옛 왕궁 앞채(이름의 발코니)",61,32,89,45,"abbey",[5,5,2.4],ew("slate",0.46,cross=[[75.5,6.0]],turret=[64.4,37.0,0.9,2.6]),door=75)
C("북쪽 관청 1",62,12,74,24,"manor",[4,4],ew("slate",0.5,chimneys=[[64.4,16.0]]))
C("북쪽 관청 2",79,12,92,25,"manor",[4,4,2.2],ew("slate",0.5,dormers=[83.0,88.0]))
C("천문원 탑",126,10,137,21,"manor",[4,4],ew("slate",0.3,dome=[132.0,15.5,4.4,1.4]))
C("천문원 기숙사",130,24,140,33,"manor",[4,4],ew("slate",0.5,chimneys=[[132.4,27.0]])) if False else None
C("북동 관청",142,11,151,22,"abbey",[5,3],ns("slate",0.6))
C("왕의 길 모퉁이",99,49,109,60,"manor",[4,4,2.2],ew("tile",0.52,chimneys=[[101.4,53.0]],cross=[[104.5,4.0]]))
C("광장 동남 집",99,76,109,88,"manor",[4,4,2.2],ew("slate",0.52,dormers=[102.4,106.4],chimneys=[[107.4,80.0]]))
C("해시계탑",120,43,147,56,"keep",[4,4,3],{"type":"flat","key":"slate","dome":[134.0,49.8,6.0,9.0]},base=4,door=133)
C("남쪽 거리 집 1",57,110,69,121,"cottage",[4,3,2.2],ew("tile",0.6,chimneys=[[59.4,114.0]],dormers=[62.4,66.2]))
C("남쪽 거리 집 2",74,110,88,121,"manor",[4,4],ew("slate",0.5,chimneys=[[76.4,114.0],[86.4,114.0]]))
C("뜰 옆 집 1",112,96,122,103,"cottage",[4,2.4],ew("slate",0.6,chimneys=[[114.4,99.0]]))
C("뜰 옆 집 2",128,96,140,103,"manor",[4,3],ew("tile",0.52,chimneys=[[138.4,99.0]]))
C("뜰 옆 집 3",144,96,152,103,"cottage",[4,2.4],ew("shingle",0.6))
layers+=tn.layers
SH=lambda note,*r:{"type":"flags","note_ko":note,"points":R(*r),"flags":["shadow"]}
layers+=[SH("해시계탑 그림자 — 축제 거리 서쪽(망령이 움직이는 곳)",22,61,30,101),
 SH("집 그늘 — 동쪽 뒷골목 입구",40,74,51,77),
 SH("정문 광장 가장자리 그늘",113,58,121,92),SH("정문 광장 가장자리 그늘",146,58,152,92),SH("정문 광장 남쪽 그늘",122,84,145,92),
 {"type":"scatter","note_ko":"뜰의 풀·꽃","points":R(101,108,149,126),"props":[["flowers",4,"white"],["grass_tall",3,"a"],["flowers",1,"violet"],["fallen_leaves",2,"autumn"]],"density":0.12,"min_gap":1,"block":False,"avoid_floors":["floor_flag"]},
 {"type":"scatter","note_ko":"뜰 나무","points":R(103,110,147,125),"props":[["tree_broadleaf",3,"autumn"],["tree_broadleaf",1,"b"],["bush",2,"flowering"]],"density":0.045,"min_gap":4,"block":True,"avoid_floors":["floor_flag"]},
 {"type":"scatter","note_ko":"거리의 꽃잎·종이","points":R(22,60,96,130),"props":[["flowers",3,"white"],["fallen_leaves",2,"scatter"],["papers",1,"a"]],"density":0.018,"min_gap":2,"block":False,"avoid_floors":[]}]
# ── 물체 ──
FT=T("축제 횃불 켜기","Light the festival torch"); LT=T("등 켜기","Light the lamp")
tor=[("fest_torch_a",[30,66]),("fest_torch_b",[27,75]),("fest_torch_c",[30,84]),("fest_torch_d",[27,93])]
glamp=[("gate_lamp_a",[118,63]),("gate_lamp_b",[117,74]),("gate_lamp_c",[119,85]),("gate_lamp_d",[128,88]),("gate_lamp_e",[139,88]),("gate_lamp_f",[148,82]),("gate_lamp_g",[148,66])]
objects=[torch(i,c,FT,"torch_stand.unlit","torch_stand.lit",10,[{"light":i}]) for i,c in tor]
objects+=[torch(i,c,LT,"street_lamp.unlit","street_lamp.lit",12,[{"light":i},{"vanish":"long_shadow"},{"count":"gate_lamps","need":7,"flag":"lamplighter_remembers"},{"pacify":"gate_lamp","if":"lamplighter_remembers","note":T("점등인이 등을 내려놓았다","The Lamplighter lowers his lamp")},{"count":"gate_lamps","need":7,"flag":"gate_open"}]) for i,c in glamp]
FIXV=T("틀린 주문 고쳐 주기","Correct the broken spell")
desks=[("obs_board_a",[106,29]),("obs_board_b",[119,29]),("obs_board_c",[112,36]),("obs_board_d",[107,39]),("obs_board_e",[118,39])]
for i,c in desks:
    objects.append({"id":i,"cell":c,"material":"wood","hp":12,"ac":12,"blocks_movement":True,"art":"lectern.open","lever":{"on":False,"once":True,"requires":["isern_in_party","isern_memory_restored"],"verb":FIXV,"check":{"ability":"int","skill":"arcana","dc":16},"art_off":"lectern.open","art_on":"lectern.closed","links":[{"vanish":"dusk_mage","note":T("같은 주문을 멈추고 돌아섰다","stops repeating the spell and turns away")}]}})
objects+=[crate("gate_crate",[21,122],{"white_bread":4,"red_apple":5,"gold":14}),crate("alley_crate",[53,82],{"potion_of_greater_healing":1,"oil_flask":2,"gold":38}),
 chest("alley_chest",[53,70],15,{"gold":165,"arrow_of_many_targets":4,"potion_of_superior_healing":1}),chest("garden_chest",[104,125],15,{"gold":150,"spell_scroll_revivify":1,"elixir_of_heroism":1}),
 crate("gate_plaza_crate",[151,90],{"potion_of_superior_healing":2,"gold":80})]
lights=[{"id":i,"cell":c,"bright":4,"dim":3,"off":True} for i,c in tor]+[{"id":i,"cell":c,"bright":5,"dim":3,"off":True} for i,c in glamp]+[L("great_lamp",135,62,5,5),L("gate_brazier_w",24,127,3,3),L("gate_brazier_e",36,127,3,3),L("queen_candles",125,121,2,3)]
# ── 굳은 인파 ──
figs=[]; busy=set()
def F(i,x,y,look,f,pose,**k): figs.append(fig(i,[x,y],look,f,pose,**k)); busy.add((x,y))
WF=person
# 축제 거리
crowd=[(33,64),(35,67),(32,70),(34,72),(33,76),(35,79),(32,81),(34,84),(33,88),(35,91),(32,94),(34,97),(29,72),(28,80),(29,89),(26,68),(25,84),(28,97)]
for n,(x,y) in enumerate(crowd): F("feast_%d"%n,x,y,person(),rnd.choice([[0,-1],[1,-1],[-1,0],[1,0],[0,1]]),rnd.choice([REACH,ST,ST,RUN2,RUN]))
GIRL=V("#e0b898","#a07040","#d8d0c0"); F("flower_girl",31,103,GIRL,[0,1],REACH,size=0.92)
F("drunk_man",36,87,V("#c09070","#4a3020","#7a4a6a"),[-1,0],REACH)
F("father",35,74,V("#c8a080","#2e241c","#3e5a7a"),[1,0],ST); F("child_up",36,74,V("#d8b090","#4a3020","#c88a3a"),[1,0],REACH,size=0.62)
F("old_woman",32,86,V("#d0a888","#d8d4c8","#6a5a4a"),[1,-1],ST,size=0.9)
F("orso_mother_fig",34,69,V("#7a8a60","#c8c0b0","#8a3a40"),[0,-1],REACH,size=1.02)
# 성문 마당
for n,(x,y,f,p) in enumerate([(27,119,[0,-1],ST),(34,116,[0,-1],REACH),(35,121,[-1,0],ST),(25,124,[1,0],RUN2),(23,117,[1,0],ST),(35,125,[-1,-1],RUN),(28,115,[0,-1],REACH)]): F("gate_folk_%d"%n,x,y,person(),f,p)
GU=dict(armor="chain_shirt",weapon="spear"); F("gate_guard_w",27,127,V("#c09070","#3a2a1e","#3a4a6a",**GU),[0,-1],ST); F("gate_guard_e",34,127,V("#b88860","#2a2018","#3a4a6a",**GU),[0,-1],ST)
# 광장
for n,(x,y,f,p) in enumerate([(66,54,[0,-1],REACH),(70,53,[0,-1],ST),(73,55,[0,-1],REACH),(79,53,[0,-1],ST),(83,54,[0,-1],REACH),(86,57,[-1,-1],ST),(62,58,[1,-1],ST),(61,66,[1,0],RUN2),(64,76,[0,-1],ST),(70,79,[0,-1],REACH),(82,79,[0,-1],ST),(90,73,[-1,0],RUN),(63,57,[0,-1],ST),(89,57,[0,-1],REACH),(73,58,[1,1],REACH),(78,59,[-1,1],ST),(72,69,[1,-1],ST),(65,81,[0,-1],REACH),(80,79,[-1,0],REACH),(76,79,[1,0],ST),(91,58,[-1,0],ST),(88,79,[-1,-1],REACH)]): F("square_folk_%d"%n,x,y,person(),f,p)
F("herald",75,47,V("#c8a080","#8a8074","#8a2f34",armor="sunwarmed_robe"),[0,1],REACH)
for n,(x,y,f) in enumerate([(115,109,[1,1]),(131,113,[-1,1]),(121,121,[1,0]),(129,121,[-1,0])]): F("mourner_%d"%n,x,y,person(),f,ST)
# 사슬에 묶인 바르탄 사람들(산 사람 — 풀려나면 사라진다)
VN=["!leonic_opened_land","!lamplighter_remembers"]
for n,(x,y) in enumerate([(142,62),(143,63),(144,62),(145,63),(142,64),(144,64),(143,65),(145,65)]): F("vartan_bound_%d"%n,x,y,V(rnd.choice(SKIN),rnd.choice(HAIR),(rnd.choice(["#5a4a3a","#6a5a48","#4a4a44"]),["#5a4a3a","#4c5868","#6e4a42","#4a4a44","#6a5a48","#55645a","#4a4a44","#6a5a48"][n])[1]),[-1,0],ST,amber=False,when=VN)
# ── 스폰 ──
sq=lambda i,c,m,f,when,name=None,**k:{"id":i,"cell":c,"monster":m,"team":"neutral","faction":k.pop("faction"),"facing":f,"when":when,**({"name":name} if name else {}),**k}
KN=T("재망토 기사","Ashcloak Knight"); MG=T("황혼 물든 마법사","Dusk-Stained Mage"); PR=T("저녁의 집 수사","Brother of the House")
spawns=[{"id":i,"cell":c} for i,c in(("fighter",[30,124]),("rogue",[31,124]),("cleric",[30,125]),("wizard",[31,125]),("calledan_entry",[30,125]),("gnomon_back_entry",[133,59]),("sewer_back_entry",[sew[0]+24,sew[1]+12]))]
spawns+=[{"id":"fest_wraith_%d"%n,"cell":list(c),"monster":"amber_wraith","faction":"ca_festival","facing":f} for n,(c,f) in enumerate([((25,65),[1,0]),((28,70),[1,0]),((24,76),[1,0]),((28,83),[1,0]),((25,89),[1,0]),((28,95),[1,0])])]
NB=["!square_blocked"]
spawns+=[sq("marok_square",[63,70],"marok_els",[1,0],["ashcloak_allied","!dead_marok","!act3_with_ashcloak","!square_blocked"],faction="ashcloak_square",story_id="marok")]
spawns+=[sq("square_knight_%d"%n,c,"ashcloak_veteran",[1,0],["!act3_with_ashcloak"]+NB,KN,faction="ashcloak_square") for n,c in enumerate([[62,68],[62,72],[64,73]])]
spawns+=[sq("serei_square",[88,68],"serei_dahm",[-1,0],["house_protected|house_seized","!dead_serei","!act3_with_house","!square_blocked"],faction="house_square",story_id="serei")]
spawns+=[sq("square_brother_%d"%n,c,"priest",[-1,0],["!act3_with_house"]+NB,PR,faction="house_square") for n,c in enumerate([[89,66],[89,70]])]
spawns+=[sq("osrel_square",[76,75],"osrel",[0,-1],["!dead_osrel"]+NB,faction="mage_square",story_id="osrel")]
spawns+=[sq("square_mage_%d"%n,c,"dusk_mage",f,NB,MG,faction="mage_square") for n,(c,f) in enumerate([([72,77],[1,-1]),([80,76],[-1,-1])])]
fo=lambda i,c,m,when,name=None,**k:{"id":i,"cell":c,"monster":m,"faction":"square_foes","facing":[0,1],"when":["square_blocked","!square_passed"]+when,**({"name":name} if name else {}),**k}
A=["ashcloak_slain"]; H=["!ashcloak_slain","house_kept_freed"]; M=["!ashcloak_slain","!house_kept_freed"]
spawns+=[fo("block_knight_%d"%n,c,"ashcloak_veteran",A,KN) for n,c in enumerate([[68,66],[82,66],[70,72],[80,72]])]
spawns+=[fo("block_serei",[75,70],"serei_dahm",H+["!dead_serei"],story_id="serei")]+[fo("block_priest_%d"%n,c,"priest",H,PR) for n,c in enumerate([[70,69],[81,69]])]
spawns+=[fo("block_mage_%d"%n,c,"dusk_mage",M,MG) for n,c in enumerate([[69,68],[82,68],[75,73]])]
spawns+=[{"id":"obs_mage_%d"%n,"cell":c,"monster":"dusk_mage","faction":"ca_observatory","facing":[0,1],"when":["!observatory_calmed"]} for n,c in enumerate([[105,28],[118,28],[111,33],[105,37],[120,37]])]
spawns+=[sq("calm_mage_%d"%n,c,"dusk_mage",f,["observatory_calmed"],MG,faction="mage_calm",dialogue="calledan_calm_mage") for n,(c,f) in enumerate([([107,30],[1,0]),([117,31],[-1,0]),([110,38],[1,1])])]
spawns+=[{"id":"lamplighter","cell":[133,64],"monster":"lamplighter","team":"neutral","faction":"gate_lamp","facing":[-1,0],"dialogue":"gnomon_gate","story_id":"lamplighter","death_flags":["gate_open"],"light":{"bright":2,"dim":3}}]
spawns+=[{"id":"gate_shade_%d"%n,"cell":c,"monster":"long_shadow","team":"neutral","faction":"gate_lamp","facing":[-1,0],"when":["!gate_open"]} for n,c in enumerate([[125,69],[127,74],[138,74],[141,69]])]
spawns+=[{"id":"odric","cell":[139,63],"monster":"odric_vartan","team":"neutral","faction":"vartan_gate","facing":[-1,0],"when":["!dead_odric"],"dialogue":"calledan_odric"},
 {"id":"gate_brother_0","cell":[138,60],"monster":"priest","team":"neutral","name":PR,"faction":"house_gate","facing":[-1,1],"when":["!act3_with_house"]},{"id":"gate_brother_1","cell":[140,60],"monster":"priest","team":"neutral","name":PR,"faction":"house_gate","facing":[-1,1],"when":["!act3_with_house"]}]
spawns+=[sq("gate_knight_%d"%n,c,"ashcloak_veteran",[1,0],["act3_with_ashcloak"],KN,faction="ashcloak_ally",dialogue="calledan_ally_knight") for n,c in enumerate([[122,64],[122,68],[121,66],[120,69]])]
spawns+=[sq("procession_%d"%n,c,"commoner",[0,-1],["house_kept_freed"],T("쉼터에서 깨어난 이","One Awakened from the Hospice"),faction="calledan_folk",dialogue="calledan_awakened",look=V(SKIN[n],HAIR[n+2],"#8a8478",weapon="")) for n,c in enumerate([[26,122],[27,124],[25,120]])]
# ── 조사 ──
exs=[ex("flower_girl_ex",[30,104],"wis","insight",8,T("꽃 파는 소녀","The Flower Girl"),T("열일곱쯤 된 소녀. 바구니에 흰 꽃이 가득하다. 올루네의 꽃이다. 장례 축제에선 죽은 이의 이름을 부르며 이 꽃을 던진다.","A girl of about seventeen, her basket full of white flowers. Olune's flowers. At the funeral feast you throw them while calling the names of the dead."),T("바구니에 흰 꽃이 가득한 소녀. 꽃 한 송이가 손끝에서 떠나지 못했다.","A girl with a basket of white flowers. One of them has not quite left her fingers.")),
 ex("drunk_ex",[35,88],"wis","insight",8,T("잔을 든 남자","The Man with the Cup"),T("잔을 들어 올렸다. 술이 넘치다 멈췄다. 입은 누군가의 이름을 외치는 모양이다. 웃는 얼굴인데 눈가가 젖어 있다.","His cup is raised, the wine stopped mid-spill. His mouth is shaped around someone's name. He is laughing, and his eyes are wet."),T("잔을 들어 올린 채 굳은 남자. 술이 넘치다 멈췄다.","A man frozen with his cup raised, the wine stopped mid-spill.")),
 ex("father_ex",[36,75],"wis","insight",8,T("아이를 데려온 아버지","The Father and Child"),T("아이가 동쪽을 가리킨다. 손끝을 따라가면 해시계탑 아래 발코니다. 왕이 이름을 읽던 자리. 아버지는 아이가 아니라 그 발코니를 보고 있다.","The child points east. Follow the finger and you find the balcony below the Gnomon, where the King read the names. The father is watching the balcony, not the child."),T("아이가 동쪽의 해시계탑을 가리키고 있다.","The child is pointing east, at the Gnomon.")),
 ex("old_woman_ex",[31,87],"wis","insight",8,T("늙은 여인","The Old Woman"),T("손에 쪽지를 쥐고 있다. 「올해는 내 이름도 읽히겠지. 그 양반 목소리로 듣고 싶었는데.」","A note in her hand: \"This year my name will be read too. I'd have liked to hear it in his voice.\""),T("손에 쪽지를 꼭 쥔 늙은 여인. 글씨가 손가락에 가려 있다.","An old woman clutching a note, the writing hidden by her fingers.")),
 ex("orso_mother_ex",[35,70],"wis","insight",8,T("흰 꽃을 든 하프오크 여인","The Half-Orc Woman with a White Flower"),T("늙은 하프오크 여인이 흰 꽃을 던지려 한다. 다른 손에 쪽지가 있다. 「오르소. 올해 이름 읽기 끝나면 술집에 가 볼게.」","An old half-orc woman about to throw a white flower. In her other hand, a note: \"Orso. When the names are read this year, I'll come by the tavern.\""),requires=["!orso_in_party"]),
 ex("shut_gate",[30,130],"wis","perception",5,T("닫힌 성문","The Closed Gate"),T("등 뒤에서 성문이 닫혔다. 바깥 들판의 바람 소리가 끊겼다. 문틈의 빛은 움직이지 않는다.","The gate has closed behind you. The wind of the fields is gone. The light in the gap does not move.")),
 ex("feast_board",[34,113],"int","history",8,T("축제 알림판","The Feast Notices"),T("「큰 해넘이제. 저녁 종 일곱 번에 이름 읽기 시작. 꽃은 한 사람에 한 송이. 술은 왕실이 낸다. 우는 이를 놀리지 말 것.」 맨 아래 한 줄은 새 글씨다. 「올해는 종이 울리지 않을 수 있음.」","\"The Great Sunset. The names begin at the seventh evening bell. One flower to each. The Crown pays for the wine. Do not mock those who weep.\" The bottom line is in a fresher hand: \"This year the bell may not ring.\"")),
 ex("fountain_ex",[77,67],"wis","perception",8,T("멈춘 분수","The Stopped Fountain"),T("물줄기가 공중에 멈춰 있다. 물방울 하나하나에 해가 들어 있다. 바닥에는 던져 넣은 동전 대신 접은 종이가 가득하다. 모두 이름이다.","The jets hang in the air, a small sun in every drop. The basin is full, not of coins but of folded papers. Every one is a name.")),
 ex("balcony_ex",[76,49],"int","history",10,T("이름의 발코니","The Balcony of Names"),T("왕이 140년 동안 이름을 읽던 자리. 난간 가운데가 손 모양으로 닳아 있다. 오른손 자리가 더 깊다. 왼손에는 늘 책을 들었다.","Where the King read the names for a hundred and forty years. The middle of the rail is worn to the shape of hands. The right is deeper. The left always held the book."),T("왕이 이름을 읽던 발코니. 난간 가운데가 닳아 있다.","The balcony where the King read the names. The middle of the rail is worn smooth.")),
 ex("sun_dial_ex",[126,67],"int","arcana",12,T("해시계탑 그림자","The Shadow of the Gnomon"),T("바닥의 눈금은 열두 개. 탑 그림자는 마지막 눈금의 바로 앞에서 멈춰 있다. 돌바닥이 그 자리만 검게 식었다. 15년 동안 한 번도 해를 못 본 돌이다.","Twelve marks are set in the paving. The tower's shadow stops just short of the last. The stone there is black and cold: it has not seen the sun in fifteen years."),T("바닥에 시각 눈금이 있다. 그림자가 마지막 눈금 바로 앞에서 멈춰 있다.","Hour-marks set in the paving. The shadow stops just short of the last.")),
 ex("queen_stone",[125,122],"wis","insight",8,T("왕비의 뜰","The Queen's Garden"),T("흰 꽃밭 한가운데 낮은 비석. 「리세아」. 아래에 해마다 하나씩 그은 금이 있다. 세어 보면 백서른아홉 개. 마지막 금 옆에 긋다 만 자국이 있다.","A low stone amid white flowers: \"Lisea.\" Beneath it, one notch for each year. A hundred and thirty-nine of them. Beside the last, one begun and never finished."),T("흰 꽃밭 한가운데 낮은 비석. 「리세아」라는 이름뿐이다.","A low stone amid white flowers. It bears only a name: \"Lisea.\"")),
 ex("tower_shut",[16,50],"wis","perception",5,T("무너진 망루","The Fallen Watchtower"),T("망루 꼭대기에 빛이 없다. 첫째 닻이 이미 무너졌다. 안쪽 계단이 내려앉아 문이 돌에 막혔다.","No light at the top of the tower. The first anchor has already failed. The stair within has fallen, and stone blocks the door."),requires=["seventh_anchor_cut"]),
 ex("great_lamp_ex",[136,63],"wis","insight",12,T("가장 큰 등","The Greatest Lamp"),T("받침에 숫자가 새겨져 있다. 「서른일곱」. 광장의 다른 등에도 번호가 있다. 서른에서 서른여섯. 심지는 새것인데 한 번도 불이 붙은 적이 없다. 이 등만 켜져 있고, 나머지는 켤 사람을 기다린다.","A number is cut into the base: \"Thirty-seven.\" The other lamps in the plaza are numbered too, thirty to thirty-six. Their wicks are new and have never been lit. Only this one burns. The rest are waiting for someone to light them."),T("받침에 「서른일곱」이라 새겨진 등. 광장의 다른 등은 모두 꺼져 있다.","A lamp with \"Thirty-seven\" cut into its base. Every other lamp in the plaza is dark."))]
# ── 소품 ──
SOL=[P("long_table","set",62,55),P("long_table","set",88,55),P("long_table","set",64,79),P("long_table","set",86,77),P("tavern_table","meal",74,80),P("tavern_table","after",78,80),P("brazier","lit",59,53),P("brazier","lit",93,53),P("brazier","lit",59,79),P("brazier","lit",93,78),P("fountain","running",75,64),P("market_stall","bread",22,113),P("market_stall","cloth",36,118),P("market_stall","pottery",24,103),P("market_stall","produce",35,100),P("market_stall","fish",24,72) if False else P("market_stall","produce",23,72),
 P("notice_board","notices",34,112),P("bench","base",22,126),P("bench","base",37,123),P("brazier","lit",24,127),P("brazier","lit",36,127),P("street_tree","guard",22,119),P("street_tree","guard",38,113),
 P("street_tree","guard",24,62),P("street_tree","guard",36,62),P("street_tree","guard",37,82),P("street_tree","guard",37,94),P("planter","flowers",37,70),P("planter","flowers",23,79),P("planter","shrub",37,90),
 P("flag_pole","stripes",60,50),P("flag_pole","stripes",92,50),P("flag_pole","quartered",60,80),P("flag_pole","quartered",91,80),P("bench","base",68,61),P("bench","base",82,61),P("bench","base",68,69),P("bench","base",82,71),
 P("street_tree","ring",66,57),P("street_tree","ring",85,60),P("street_tree","ring",66,74),P("street_tree","ring",86,75),P("market_stall","bread",59,60),P("market_stall","cloth",92,62),P("market_stall","empty",59,74),P("planter","flowers",72,49),P("planter","flowers",79,49),
 P("statue_robed","intact",70,47),P("statue_robed","intact",80,47),P("banner_hanging","chevron",68,46),P("banner_hanging","chevron",82,46),
 P("statue","intact",103,26),P("statue","intact",122,26),P("plaza_monument","sundial",112,38),P("bench","base",109,27),P("bench","base",115,27),P("tree_broadleaf","autumn",102,40),P("tree_broadleaf","b",124,40),P("hedge","straight",110,41),P("hedge","straight",114,41),
 P("street_lamp","lit",135,62),P("statue_robed","intact",126,60),P("statue_robed","intact",141,60),P("plaza_monument","obelisk",124,78),P("plaza_monument","obelisk",143,78),P("bench","base",131,75),P("bench","base",137,75),P("planter","shrub",130,60),P("planter","shrub",137,60),
 P("monument","offered",125,120),P("bench","base",121,117),P("bench","base",129,117),P("well","roofed",56,125),P("cart","barrels",48,112),P("barrel","stack",55,66),P("crate","stack",55,72),P("barrel","intact",53,90),P("cart","hay",54,97),P("goods_crate","closed",53,60) if False else P("crate","intact",54,60),
 P("street_tree","guard",96,72),P("street_tree","guard",96,60),P("street_tree","guard",26,51),P("street_tree","guard",41,51),P("street_tree","guard",41,60) ,P("street_tree","guard",56,95),P("street_tree","guard",96,108),P("flag_pole","tattered",8,50),P("cart","sacks",25,60) if False else P("barrel","intact",8,60)]
FLAT=[P("bunting","festive",x,y) for x,y in((30,63),(33,71),(30,79),(33,87),(30,95),(28,113),(33,113))] if False else []
FLAT+=[P("offerings","flowers",76,50),P("offerings","flowers",124,121),P("offerings","candles",126,121),P("abandoned_things","satchel",33,99),P("bottles","fallen",35,86),P("bottles","group",60,59),P("basket","toppled",24,73),P("abandoned_things","coins",25,104),P("item_document","letter",31,87),P("footprints","dust",31,108),P("footprints","dust",31,106),P("chair","toppled",26,73),P("scrolls","open",108,30),P("papers","a",113,34),P("papers","b",109,37),P("chained_lock","a",143,66) if False else P("abandoned_things","bundle",146,64)]
wide={"cart":2,"market_stall":2,"long_table":2,"bench":2,"fountain":2}
flags=[]
for p in SOL:
    if p["id"]=="fountain":
        cs=[(74,63),(75,63),(76,63),(74,64),(75,64),(76,64),(74,65),(75,65),(76,65)]
    else: cs=[(p["at"][0]+d,p["at"][1]) for d in range(wide.get(p["id"],1))]
    for c in cs: flags.append({"cell":list(c),"flags":["impassable"]}); busy.add(c)
flags+=tn.flags
# 칸 겹침 점검
occ=dict()
for s in spawns:
    c=tuple(s["cell"])
    if c in busy: print("겹침(소품/인물)",s["id"],c)
for o in objects:
    if tuple(o["cell"]) in busy: print("겹침(물체)",o["id"],o["cell"])
# ── 성벽 그림 ──
Y=4.8; Zf=132.87; tur=[6,20,46,62,78,94,110,126,142,153]
rb=[{"kind":"gatehouse","x":30.5,"z":133.0,"y":2.0}]+[{"kind":"turret","x":float(x),"z":132.0,"y":2.0,"h":4.2,"w":1.15,"d":1.15} for x in tur]
seg=[(7.2,18.8),(21.2,27.4),(33.6,44.8)]+[(a+1.2,b-1.2) for a,b in zip(tur[2:],tur[3:])]
rb+=[{"kind":"merlons","x0":a,"z0":Zf,"x1":b,"z1":Zf,"y":Y} for a,b in seg]
rb+=[{"kind":"stele","x":36.5,"z":111.5,"s":1.0},{"kind":"column","x":65.5,"z":49.6,"h":4.2,"r":0.24},{"kind":"column","x":85.5,"z":49.6,"h":4.2,"r":0.24}]
rects=[("gate_yard",19,112,38,129),("festival_street",22,61,38,102),("orso_mother_spot",32,67,36,72),("square",58,49,94,81),("observatory_quarter",100,24,126,41),("arrival_talk",24,116,37,122),("gate_square",113,57,152,92),("queen_garden",101,108,149,126),("west_gate_tower_yard",8,49,24,60),("lamp_front",122,58,146,80)]
m={"schema":"map_v2","id":"calledan","name":T("왕도 칼레단","Calledan, the Royal City"),
"note_ko":"황혼낙하 3막 1~2절(160×140, 9~10레벨) — 남서 성문 → 여관 '느린 해'(거점) → 축제 거리(ca_festival 호박 망령 6 — 횃불 넷) → 축제 광장(세 무리 calledan_factions, 혼자면 square_blocked) → 북 천문원·왕립 서고(ca_observatory, 이름의 책) / 서 망루 4층(ca_west_tower, 첫째 닻 — 일곱째를 끊었으면 돌에 막힘) / 남 물 관리청 지하 하수로(ca_sewer → 해시계탑 지하) / 동 정문 광장(점등인, 꺼진 등 일곱). 닫힌 집은 art.buildings closed. 생성 도구로 한 번 만들고 그 뒤로는 이 파일이 원본.",
"area_level":10,"size":[Wd,Hd],"seed":3151,"light":"bright","layers":layers,"houses":houses,
"zones":[{"id":i,"points":R(*r)} for i,*r in rects],
"spawns":spawns,"figures":figs,
"allies":[{"zone":"gate_square","faction":"ashcloak_ally","when":["act3_with_ashcloak"]}],
"escapes":[{"zone":"square","faction":"square_foes","set":["square_passed"]}],
"flag_effects":[{"flag":"seventh_anchor_kept","effects":[{"type":"break","object":"tower_rubble"}]},
 {"flag":"sewer_way_found","effects":[{"type":"mark","cell":[sew[0]+25,sew[1]+12],"text":T("해시계탑 지하","Beneath the Gnomon")}]}],
"waypoints":[{"id":"calledan_gate","cell":[31,124],"name":T("칼레단 성문","Calledan Gate")},{"id":"calledan_square","cell":[78,60],"name":T("축제 광장","The Festival Square")},{"id":"calledan_gnomon","cell":[116,69],"name":T("해시계탑 정문","The Gnomon Gate")},{"id":"calledan_archive","cell":[112,26],"name":T("천문원","The Observatory Quarter")}],
"transitions":[{"cell":[133,57],"to":"gnomon","spawn":"gnomon_entry","when":["gate_open"],"name":T("해시계탑으로","Into the Gnomon")}]+[{"cell":[sew[0]+26,sew[1]+y],"to":"gnomon","spawn":"sewer_entry","when":["greyear_tunnel_map|sewer_way_found"],"name":T("해시계탑 지하로","Beneath the Gnomon")} for y in(11,12)],
"objects":objects+[{"cell":[16,49],"id":"tower_rubble","material":"stone","hp":120,"ac":17,"blocks_movement":True,"art":"rubble.large"}],
"examines":exs,"light_sources":lights,"flags":flags,
"discoveries":[{"zone":"gate_yard","size":"medium","name":T("칼레단 성문 마당","Calledan Gate Yard")},{"zone":"festival_street","size":"medium","name":T("축제 거리","The Festival Street")},{"zone":"square","size":"medium","name":T("축제 광장","The Festival Square")},{"zone":"observatory_quarter","size":"medium","name":T("천문원 구역","The Observatory Quarter")},{"zone":"gate_square","size":"medium","name":T("해시계탑 정문 광장","The Gnomon Gate Plaza")},{"zone":"queen_garden","size":"small","name":T("왕비의 뜰","The Queen's Garden")},{"zone":"sewer","size":"medium","name":T("칼레단 하수로","The Calledan Sewers")},{"zone":"first_anchor_top","size":"small","name":T("서쪽 망루 꼭대기","The Top of the West Watchtower")}],
"zone_rewards":[{"zone":"festival_street","step":"combat_close_major"},{"zone":"observatory_quarter","step":"combat_close_major"},{"zone":"west_tower","step":"combat_close_major"},{"zone":"sewer","step":"combat_close_major"},{"zone":"gate_square","step":"combat_close_major"}],
"art":{"look":"ink","terrain":"ruin","ruin_walls":"rock","ruin_walls_built":["stone","wood"],"wall":"stone","wall_top":"a","cliff":"cave","cliff_rock":"cave","climb_art":"ladder","buildings":tn.build,
 "water":{"col":"#5f8069","deep":"#2a4540","k":0.8,"lift":0.7},
 "air":{"motes":[["petal",3],["amber",3]],"density":1.1,"haze":0.1,"mist_col":[0.95,0.68,0.34],"mist":[0.8,1.0,0.12,0.0]},
 "moods":[{"when":["act3_alone|act3_with_ashcloak|act3_with_house"],"exposure":0.95,"sfx":"far_bell"}],
 "clean_walls":[[4,129,155,134],[4,33,59,36],[57,6,155,9],[4,33,7,133],[153,6,156,133],[60,44,90,50],[112,42,154,60]],
 "stories":[{"scene":"stopped_dusk","at":[47,56]},{"scene":"still_petals","at":[31,90]},{"scene":"still_petals","at":[31,72]},{"scene":"still_petals","at":[76,57]},{"scene":"still_petals","at":[30,115]},{"scene":"quiet_prayer","at":[123,123]},{"scene":"settled_in","at":[13,57]}],
 "ruin_build":rb,"ruin_block":[[36,111]],"ruin_prop_gain":0.85,"ruin_stairs":[[x,y,">"] for x in(111,112) for y in range(65,72)],"props":SOL+FLAT},
"source":"original"}
for p in SOL+FLAT:
    assert p["id"] in kit and p["v"] in kit[p["id"]]["variants"],(p,list(kit.get(p["id"],{}).get("variants",{})))
open('/home/user/DuskFall/data/maps/calledan.json','w').write(dump(m)+'\n'); print('쓴 크기',len(dump(m)),'하수로',sew,'인물',len(figs),'스폰',len(spawns))
