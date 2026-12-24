import json,sys,random
sys.path.insert(0,'/tmp/claude-0/s/702357965474/scratchpad')
from mapdump import dump
T=lambda ko,en:{"ko":ko,"en":en}
W="walk"; random.seed(714)
def L(i,x,y,b=2,d=4,**k): return {"id":i,"cell":[x,y],"bright":b,"dim":d,**k}
def ex(i,c,ab,sk,dc,name,ok,no=None,**k): return {"id":i,"cell":c,"ability":ab,"skill":sk,"dc":dc,"name":name,**k,"success":{"text":ok},"fail":{"text":no or ok}}
def crate(i,c,loot,art="crate.intact"): return {"cell":c,"id":i,"material":"wood","hp":8,"ac":15,"blocks_movement":True,"art":art,"loot":loot}
def chest(i,c,dc,loot):
    o={"cell":c,"id":i,"material":"wood","hp":12,"ac":15,"blocks_movement":True,"art":"chest.locked","art_open":"chest.open"}
    if dc: o["lock"]={"dc":dc,"key":"","locked":True}
    else: o["art"]="chest.closed"
    o["loot"]=loot; return o
NOT=["!bruna_goddess_released","!bruna_mantle_taken","!bruna_voice_embraced","!olune_released","!olune_given_to_king"]
OLUNE={"skin":"#c2a78e","hair":"#cfc8bb","hair_style":"hair_bun","eye_style":"eye_sleepy","beard":"beard_none","body_type":"body_f","tunic":"#8a5648","outfit_parts":["shawl","stole"],"accent":"#a5764a","accent2":"#d8b070","mood":"tired"}
PRIEST={"tunic":"#7d6a4a","outfit_parts":["stole"],"accent":"#c8a868","accent2":"#8a5a2a"}
# ── 지성소(21×17) + 지하 납골당 ──
nave=["#####################","#....#aaaaaaaaa#...N#","#....#aaaaaaaaa#....#","#....#aaaaaaaaa#....#","#....d.........d....#","#....#.........#....#","######.........######"]+["#...................#"]*9+["#########...#########"]
crypt=["#####################","#....#........#....U#","#....#........#.....#","#....#........#.....#","#....d........d.....#","#....#........#.....#","######........#######"]+["#...................#"]*4+["####d#####d######d###"]+["#.....#.......#.....#"]*4+["#####################"]
sanct={"level":5,"wall_h":5.0,"floor":"paver","name":T("지성소","The Sanctum"),"rows":nave,"heights":{"a":1},
 "zones":[{"id":"sanctum","rect":[1,7,19,9]},{"id":"sanctum_heart","rect":[6,1,9,6]}],"flags":[{"rect":[0,0,21,17],"flags":["no_camp"]}],
 "props":[["rose_window","glowing",10,1],["carpet","red",10,3],["candelabra","lit",6,1],["candelabra","lit",14,1],["candles","lit",8,3,W],["candles","stubs",12,2,W],["offerings","flowers",9,4,W],["offerings","candles",12,4,W],["flower_box","dead",6,3] if False else ["shrine_statuette","single",6,2],["shrine_statuette","single",14,2],
  ["pew","facing_n",4,8],["pew","facing_n",7,8],["pew","facing_n",13,8],["pew","facing_n",16,8],["pew","facing_n",4,10],["pew","facing_n",7,10],["pew","books",13,10],["pew","facing_n",16,10],["pew","facing_n",4,12],["pew","facing_n",16,12],
  ["temple_font","dry",2,14],["statue_robed","weeping",18,14],["candlestick","unlit",9,7],["candlestick","unlit",11,7],["tapestry","sun",3,7] if False else ["banner_hanging","torn",3,7],["banner_hanging","torn",17,7],
  ["lectern","open",2,3],["bookshelf","half",1,1],["bookshelf","empty",2,1],["desk","cluttered",4,1],["scrolls","case",1,4] if False else ["books","stack",1,4],["coat_pegs","coats",17,1] if False else ["cabinet","closed",16,1],["bedroll","used",17,5]],
 "light_sources":[L("olune_light",10,3,4,4),L("vestry_lamp",3,3,2,3)],
 "objects":[crate("vestry_stores",[18,5],{"supply_pack":1,"potion_of_greater_healing":1,"gold":35})],
 "examines":[ex("vespers_book",[2,3],"int","religion",8,T("저녁 기도 기록","The Vespers Book"),
  T("하루에 한 줄씩, 날마다 같은 말로 끝난다. 「하루 닫음.」 마지막 쪽은 줄이 반만 차 있다. 「해 질 녘. 종을 칠 차례는 세」 거기서 멈췄다. 앞쪽 여백에는 아이 글씨로 「오늘 종 브루나가 닦음」이 여러 번 적혀 있다.","One line a day, each ending with the same words: \"The day is closed.\" On the last page the line is half filled. \"Dusk. The bell falls to Ser\", and there it stops. In the earlier margins, in a child's hand, over and over: \"Bells polished today by Bruna.\""),
  T("날마다 「하루 닫음」으로 끝나는 기록. 마지막 줄만 끝나지 않았다.","A record that ends every day with \"The day is closed.\" Only the last line is unfinished."))],
 "figures":[{"id":"olune","cell":[10,2],"look":OLUNE,"facing":[0,1],"pose":["down",9.0],"amber":False,"when":NOT}]}
cel={"level":4,"wall_h":3.6,"floor":"paver","name":T("납골당","The Crypt"),"rows":crypt,"zones":[{"id":"crypt","rect":[1,1,19,15]}],
 "props":[["sarcophagus","open",2,1],["sarcophagus","ajar",2,3],["sarcophagus","open",7,1],["sarcophagus","open",11,1],["sarcophagus","ajar",7,3],["sarcophagus","open",11,3],["candles","stubs",9,5,W],["sarcophagus","open",3,8],["sarcophagus","ajar",7,8],["sarcophagus","open",12,8],["sarcophagus","open",16,8],["bones","scatter_a",9,9,W],["candlestick","lit",10,7],["shrine_altar","plain",9,1] if False else ["statue_robed","weeping",9,1],
  ["storage_jar","group",1,15],["storage_jar","crock",5,12],["rubble","small",4,14,W],["sarcophagus","broken",9,13],["sarcophagus","open",12,14],["bookshelf","empty",16,12],["skull","pair",18,12,W],["crate","broken",19,15,W]],
 "light_sources":[L("crypt_candle",10,7,2,4),L("crypt_stair_light",18,3,1,4),L("crypt_foot",3,13,1,4)],
 "objects":[chest("crypt_chest",[18,14],15,{"gold":140,"spell_scroll_lesser_restoration":1,"potion_of_healing":2})],
 "examines":[ex("empty_niches",[9,8],"wis","insight",10,T("빈 석관","Empty Sarcophagi"),
  T("뚜껑이 모두 안에서 밀려 있다. 억지로 연 자국은 없다. 바닥 먼지에 맨발 자국이 줄을 지어 계단으로 이어진다. 뛰지도 헤매지도 않았다. 늘 가던 시간에 늘 가던 곳으로 간 발걸음이다.","Every lid has been pushed aside from within, none of them forced. Bare footprints cross the dust in a line toward the stair. No one ran, no one wandered. They went where they always went, at the hour they always did."),
  T("뚜껑이 모두 안에서 밀려 있다. 관은 비었다.","Every lid has been pushed aside from within. The coffins are empty."))]}
sanctum={"id":"sanctum","note_ko":"지성소 — 제단에 누운 올루네(figures, olune_last), 서쪽 제의실, 동쪽 계단방 → 지하 납골당(정원 묘당 뒷길과 이어짐)","at":[30,10],"base":5,"style":"abbey","material":"stone","roof":{"type":"ns","key":"slate","rise":0.62,"cross":[[18.5,6.0]]},"storeys":[sanct],"cellar":cel}
# ── 종탑(13×12, 4층) ──
t1=["#############","#....#.....U#","#....#......#","#....d......#","#....#......#","######......#","#...........#","#...........#","#...........#","#...........#","#...........#","#########.###"]
t2=["#############","#U.........N#","#...........#","#...........#","#...........#","#...........#","#...........#","#...........#","#...........#","#...........#","#...........#","#############"]
t3=["#############","#N....#.....#","#.....#.....#","#.....d.....#","#.....#.....#","#######.....#","#...........#","#...........#","#...........#","#...........#","#..........U#","#############"]
t4=["#############"]+["#...........#"]*9+["#..........N#","#############"]
NC=[{"rect":[0,0,13,12],"flags":["no_camp"]}]
b1={"level":4,"wall_h":4.0,"floor":"paver","name":T("종탑","Bell Tower"),"rows":t1,"zones":[{"id":"tower_foot","rect":[1,1,11,10]}],"flags":NC,
 "props":[["temple_bell","rope",8,2],["rope_coil","stack",2,1],["rope_coil","spool",3,1],["crate","stack",1,4],["workbench","tools",2,2] if False else ["barrel","intact",1,1],["bench","base",3,7],["prayer_kneeler","cushion",9,7],["candelabra","unlit",11,8],["rubble","small",5,8,W],["statue_robed","headless",1,9] if False else ["statue","headless",1,9]],
 "light_sources":[L("tower_foot_lamp",8,6)],
 "examines":[ex("polish_wall",[4,6],"wis","perception",8,T("닦는 아이들의 벽","The Polishers' Wall"),
  T("종을 닦은 아이들이 벽에 이름을 새겨 놓았다. 수십 개다. 가장 낮은 곳에 삐뚤빼뚤하게 「브루나」. 그보다 한 뼘 위, 반듯하고 오래된 글씨로 「세레이」.","The children who polished the bells carved their names here, dozens of them. At the very bottom, crooked: \"Bruna.\" A hand's breadth above it, neat and much older: \"Serei.\""),
  T("벽에 작은 이름들이 빼곡히 새겨져 있다.","The wall is thick with small carved names."))]}
b2={"level":4,"wall_h":3.6,"floor":"floorboard","name":T("종줄 방","The Rope Room"),"rows":t2,"zones":[{"id":"rope_room","rect":[1,1,11,10]}],"flags":NC,
 "props":[["temple_bell","rope",4,2],["temple_bell","rope",8,2],["bench","base",5,6],["rope_coil","single",9,4],["carpet","worn",2,9],["candles","stubs",7,6,W],["crate","broken",10,7,W],["storage_jar","crock",11,9]],
 "light_sources":[L("rope_lamp",6,5)]}
b3={"level":4,"wall_h":3.6,"floor":"floorboard","name":T("종지기의 방","The Ringer's Room"),"rows":t3,"zones":[{"id":"ringer_room","rect":[1,1,11,10]}],"flags":NC,
 "props":[["bed","made",8,1],["nightstand","candle",10,1],["dresser","open",11,1],["table","round",9,6],["stool","base",8,6,W],["wall_shelf","bottles",3,1],["bookshelf","half",5,1],["carpet","round",3,3],["fireplace","cold",3,6] if False else ["barrel","intact",1,9],["water_bucket","full",2,9],["books","open",9,8,W]],
 "light_sources":[L("ringer_lamp",8,6)],
 "objects":[crate("ringer_stores",[1,6],{"white_bread":4,"honeyed_ham":2,"gold":22})],
 "examines":[ex("ringer_log",[9,8],"int","investigation",10,T("종지기의 수첩","The Ringer's Notebook"),
  T("「종이 안 울린 지 사흘. 줄을 당기면 기울기만 한다.」 「스무날. 정원 쪽이 시끄럽다.」 「헤아릴 수 없음. 나라도 쳐야겠다. 줄이 안 되면 손으로, 손이 안 되면 종추로.」 뒤는 없다. 마지막 글씨는 힘을 너무 줘서 종이가 찢어졌다.","\"Three days since the bells last rang. Pull the rope and they only tilt.\" \"Twenty days. It is noisy out in the garden.\" \"Lost count. Someone has to ring them. If the rope won't do it, my hands. If my hands won't, the clapper.\" Nothing after that. The last words were pressed so hard they tore the page."),
  T("종이 울리지 않는다는 말만 되풀이된다. 뒤로 갈수록 글씨가 거칠다.","It says only, again and again, that the bells won't ring. The hand grows rougher toward the end."))]}
b4={"level":4,"wall_h":3.6,"floor":"paver","name":T("종루","The Belfry"),"rows":t4,"zones":[{"id":"bell_tower","rect":[1,1,11,10]}],"flags":[{"rect":[0,0,13,12],"flags":["no_camp","shadow"]}],
 "props":[["great_bell","hung_l",3,3],["great_bell","hung_r",9,3],["great_bell","hung_r",3,8],["great_bell","hung_l",9,7],["rubble","small",6,8,W],["rope_coil","single",1,1],["rubble","brick",11,1,W],["bones","scatter_b",7,2,W]],
 "light_sources":[L("belfry_glow",6,5,1,4)],
 "objects":[chest("ringer_chest",[6,1],0,{"olunes_little_bell":1,"gold":90})],
 "spawns":[{"id":"bell_keeper","cell":[6,4],"monster":"bell_keeper","faction":"os_belfry","facing":[0,1]}]+[{"id":"belfry_priest_%d"%i,"cell":c,"monster":"amber_wraith","faction":"os_belfry","facing":f,"name":T("일어선 사제","Risen Priest"),"look":PRIEST} for i,(c,f) in enumerate([([2,5],[1,0]),([5,7],[0,1]),([10,5],[-1,0])])]}
tower={"id":"bell_tower","note_ko":"종탑 — 1층 줄 방, 2층 종줄 방(남쪽 벽 문 = 회랑 위 복도로 이어진 다리), 3층 종지기의 방, 4층 종루(선택 전투 종 지기 + 사제 3)","at":[58,25],"base":3,"style":"keep","material":"stone","roof":{"type":"ns","key":"slate","rise":0.9,"belfry":[3,2.7]},"storeys":[b1,b2,b3,b4]}
houses=[sanctum,tower]
# 위층 자리(house_plans.expand와 같은 셈)
def places():
    x=80+44; y=1; cw=0; out={}
    for h in houses:
        r=h['storeys'][0]['rows']; w,hh=len(r[0]),len(r)
        for k in list(range(1,len(h['storeys'])))+([-1] if 'cellar' in h else []):
            if y+hh+1>80: x+=cw+13; y=1; cw=0
            out[(h['id'],k)]=(x,y); y+=hh+13; cw=max(cw,w)
    return out
PL=places(); print(PL)
at=lambda h,k,c:[PL[(h,k)][0]+c[0],PL[(h,k)][1]+c[1]]
links=[{"a":[60,37],"b":at("bell_tower",1,[2,10]),"kind":"stairs","name":T("다리에서 종탑으로","From the bridge into the bell tower"),"name_b":T("다리로 나가기","Out to the bridge"),"art_a":"","art_b":""},
 {"a":[20,60],"b":at("sanctum",-1,[3,15]),"kind":"stairs","name":T("묘당 계단으로 납골당에 내려가기","Down the tomb stair to the crypt"),"name_b":T("정원 묘당으로 올라가기","Up to the garden tomb"),"art_b":""}]
R=lambda x0,y0,x1,y1:[[x0,y0],[x1+1,y0],[x1+1,y1+1],[x0,y1+1]]
ROADF=["floor_dirt","floor_cobble","ground_hardpan","floor_flagstone"]
trees=[["tree_broadleaf",3,"autumn"],["tree_pine",3,"a"],["tree_broadleaf",1,"bare"],["tree_pine",1,"b"]]
layers=[
{"type":"fill","material":"grass","floor":"ground_meadow","height":1},
{"type":"region","note_ko":"장례 정원(높이 2)","points":[[10,53],[70,53],[72,66],[64,75],[18,75],[8,66]],"height":2,"wobble":1.4,"material":"grass","floor":"ground_grass","edge":"slope","run":1},
{"type":"region","note_ko":"사원 터(높이 3)","points":[[14,30],[20,24],[74,22],[76,52],[60,55],[16,55]],"height":3,"wobble":1.0,"material":"grass","floor":"ground_grass","edge":"slope","run":1},
{"type":"region","note_ko":"지성소 언덕(높이 5 — 남쪽 계단으로만)","points":[[24,6],[56,6],[57,20],[55,29],[25,29],[22,18]],"height":5,"wobble":0.8,"material":"grass","floor":"ground_grass","edge":"cliff"},
{"type":"region","note_ko":"북쪽 등성이(높이 9)","points":[[0,0],[80,0],[80,12],[62,10],[52,6],[28,6],[18,10],[0,16]],"height":9,"wobble":1.2,"material":"stone","floor":"ground_rock","edge":"cliff"},
{"type":"wall","note_ko":"맵 테두리","points":[[0,0],[79,0],[79,79],[0,79],[0,0]]},
{"type":"scatter","note_ko":"서쪽 숲","points":[[0,16],[14,16],[13,40],[9,54],[7,66],[16,79],[0,79]],"props":trees,"density":0.28,"min_gap":3,"block":True},
{"type":"scatter","note_ko":"동쪽 숲","points":[[76,16],[79,16],[79,79],[62,79],[73,66],[76,50]],"props":trees,"density":0.28,"min_gap":3,"block":True},
{"type":"scatter","note_ko":"남쪽 숲","points":[[16,75],[36,76],[36,79],[14,79]],"props":trees,"density":0.24,"min_gap":3,"block":True},
{"type":"scatter","note_ko":"남쪽 숲(동)","points":[[45,76],[64,75],[66,79],[45,79]],"props":trees,"density":0.24,"min_gap":3,"block":True},
{"type":"region","note_ko":"회랑 안뜰 바닥돌","points":R(27,33,53,52),"height":3,"wobble":0,"material":"stone","floor":"floor_cobble","edge":"none"},
{"type":"region","note_ko":"안뜰 잔디(가운데 뜰)","points":[[33,43],[47,43],[48,49],[46,50],[34,50],[32,49]],"height":3,"wobble":0.5,"material":"grass","floor":"ground_grass","edge":"none"},
{"type":"wall","note_ko":"회랑 담 — 서쪽 가운데는 무너져 뒷길이 된다","out":1,"points":[[26,53],[26,32],[54,32],[54,53],[26,53]],"thick":1,"material":"stone"},
{"type":"region","note_ko":"회랑 위 복도(높이 7) — 북동쪽, 계단으로 오른다","points":R(45,33,53,38),"height":7,"wobble":0,"material":"stone","floor":"floor_cobble","edge":"cliff"},
{"type":"path","note_ko":"무너진 서쪽 담 — 정원 숲길에서 넘어온다","points":[[24,57],[20,51],[21,43],[25,41.5],[31,41.5]],"width":2,"material":"earth","floor":"floor_dirt"},
{"type":"path","note_ko":"동문 → 종탑 문","points":[[49,48],[56,48],[66,47],[67.5,42],[67.5,37.5]],"width":3,"material":"stone","floor":"floor_cobble"},
{"type":"path","note_ko":"묘당 가는 길","points":[[39.5,65],[30,64],[21,62.5]],"width":1.5,"material":"earth","floor":"floor_dirt"},
{"type":"path","note_ko":"큰길: 들머리 → 정원 → 회랑 남문","points":[[40.5,79],[40.5,72],[39.5,64],[40.5,56],[40.5,50]],"width":3,"material":"stone","floor":"floor_cobble"},
{"type":"path","note_ko":"안뜰 → 지성소 계단","points":[[40.5,40],[40.5,26]],"width":3,"material":"stone","floor":"floor_cobble"},
*[{"type":"region","note_ko":"복도 계단 "+str(h)+"단","points":R(49,y,50,y+1),"height":h,"wobble":0,"material":"stone","floor":"floor_cobble","edge":"cliff"} for h,y in((6,39),(5,41),(4,43))],
{"type":"region","note_ko":"종탑으로 건너는 다리(높이 7)","points":R(52,37,61,38),"height":7,"wobble":0,"material":"stone","floor":"floor_cobble","edge":"cliff"},
{"type":"flags","note_ko":"다리 위 담 지움","points":R(52,37,61,38),"flags":["wall","impassable"],"remove":True},
{"type":"flags","note_ko":"회랑 그늘(shadow) — 사제들은 빛이 닿지 않는 안뜰에 선다","points":R(27,33,53,52),"flags":["shadow","no_camp"]},
{"type":"flags","note_ko":"북쪽 등성이·언덕 뒤는 못 간다","points":R(0,0,79,9),"flags":["impassable"]},
{"type":"scatter","note_ko":"정원 풀·흰 꽃","points":[[10,54],[70,54],[70,75],[12,75]],"props":[["flowers",5,"white"],["grass_tall",4,"dry"],["weeds",3,"tuft_dry"],["fallen_leaves",2,"autumn"]],"density":0.12,"min_gap":1,"block":False,"avoid_floors":ROADF},
{"type":"scatter","note_ko":"풀·낙엽","props":[["grass_tall",4,"dry"],["weeds",3,"tuft_dry"],["fallen_leaves",3,"autumn"],["gravel",1,"sparse"]],"density":0.06,"min_gap":1,"block":False,"avoid_floors":ROADF}]
P=lambda i,v,x,y,**k:{"id":i,"v":v,"at":[x,y],**k}
SOL=[P("statue_robed","weeping",40,46),P("statue_robed","intact",36,56),P("statue_robed","intact",45,56),P("signpost","one",43,74),P("bench","base",33,51),P("bench","broken",46,51),P("temple_font","dry",37,37),P("temple_font","dry",44,40) if False else P("candelabra","unlit",43,36),P("cart","broken",55,58),P("shovel_dirt","a",54,60) if False else P("wheelbarrow","base",30,72) if False else P("crate","broken",56,60)]
FLAT=[P("offerings","flowers",39,47),P("offerings","candles",41,47),P("candles","stubs",38,38),P("candles","stubs",42,38),P("footprints","dust",40,58),P("footprints","dust",33,58),P("old_door","fallen",24,43),P("books","scattered",30,36),
 P("house_door","reinforced",60,37,dy=-34)]
bell=lambda i,c:{"id":i,"cell":c,"material":"metal","hp":30,"ac":19,"blocks_movement":True,"art":"great_bell.leaning","lever":{"on":False,"once":True,"verb":T("종 바로 세우기","Right the bell"),"check":{"ability":"str","skill":"athletics","dc":14},"art_off":"great_bell.leaning","art_on":"great_bell.upright","links":[{"vanish":"amber_wraith","note":T("종소리에 누웠다","lay down at the sound of the bell")}]}}
bells=[bell("court_bell_w",[31,45]),bell("court_bell_n",[38,35]),bell("court_bell_e",[48,51])]
wide={"cart":2,"bench":2}
used={tuple(o["cell"]) for o in bells}|{(20,60),(60,37)}
solid=[(p['at'][0]+d,p['at'][1]) for p in SOL for d in range(wide.get(p['id'],1))]
# 무덤: 줄지은 비석 + 그 아래 안에서 열린 구덩이
stones=[]; graves=[]
for j,y in enumerate((57,61,65,69,73)):
    for x in range(13+(j%2),69,3):
        if abs(x-40)<=3 or (x<27 and y<=65 and 17<=x<=25) or random.random()<0.1: continue
        if y==65 and 20<x<40 : continue
        x2=x+random.choice((0,0,0,1)); v=random.choice(("round","round","point","square","leaning","leaning","broken"))
        if (x2,y) in solid or (y==73 and not 20<x2<62): continue
        stones.append(P("headstone",v,x2,y)); solid.append((x2,y))
        if random.random()<0.88: graves.append(P("open_grave",random.choice("ab"),x2,y+1,dy=random.choice((14,18,22))))
SOL+=stones; FLAT=graves+FLAT
pr=lambda i,c:{"id":"court_priest_%d"%i,"cell":c,"monster":"amber_wraith","faction":"os_cloister","facing":[0,-1],"name":T("일어선 사제","Risen Priest"),"look":PRIEST,"when":["!os_priests_rest"]}
ROWS=[[35,38],[38,39],[43,39],[34,41],[38,42],[43,42]]
spawns=[{"id":i,"cell":c} for i,c in(("fighter",[40,75]),("rogue",[41,75]),("cleric",[40,76]),("wizard",[41,76]),("amber_entry",[40,75]))]
spawns+=[pr(i,c) for i,c in enumerate(ROWS)]
spawns+=[{"id":"serei","cell":[43,28],"monster":"serei_dahm","team":"neutral","dialogue":"serei_olune","faction":"house","story_id":"serei","facing":[-1,-1],"when":["serei_met_bruna","!dead_serei"]}]
HAIR=["#c8c0b0","#6a5a48","#3a2e24","#d8d2c4","#8a7a62","#4a3a2c"]
figures=[{"id":"rest_%d"%i,"cell":c,"look":{"skin":"#c8b49a","hair":HAIR[i],"tunic":"#8a785a","outfit_parts":["stole"],"accent":"#c8a868","accent2":"#8a5a2a"},"facing":[(1,0),(-1,0)][i%2],"pose":["down",9.0],"amber":False,"solid":False,"when":["os_priests_rest"]} for i,c in enumerate(ROWS)]
exs=[ex("empty_graves",[37,66],"wis","perception",10,T("빈 무덤들","Empty Graves"),
  T("정원의 무덤이 모두 열려 있다. 흙은 바깥쪽으로 밀려났다. 누가 판 것이 아니라 안에서 걸어 나온 것이다. 발자국은 전부 북쪽, 회랑을 향한다.","Every grave in the garden stands open, the earth pushed outward. No one dug these. They walked out. Every set of footprints leads north, to the cloister."),
  T("정원의 무덤이 모두 열려 있다. 비어 있다.","Every grave in the garden stands open. All of them are empty.")),
 ex("fallen_bell",[31,46],"int","religion",10,T("떨어진 종","A Fallen Bell"),
  T("종루의 종 일곱 가운데 셋이 안뜰로 떨어졌다. 배에는 지평선에 반쯤 걸린 해, 입술에는 「하루 닫음」이라고 새겨져 있다. 금은 가지 않았다. 바로 세우기만 하면 울릴 것이다. 저 사제들이 평생 하루를 끝내던 소리다.","Three of the belfry's seven bells fell into the court. A sun half-sunk on the horizon is cast into the waist, and around the lip: \"The day is closed.\" It isn't cracked. Set upright, it would ring. For these priests, that sound ended every day of their lives."),
  T("종루에서 떨어진 큰 종이다. 기울어 있을 뿐 깨지지는 않았다.","A great bell fallen from the belfry. Tilted, not broken."))]
rb=[]; blk=[]
def col(x,z,h=2.3,**k): rb.append({"kind":"column","x":x+.5,"z":z+.5,"h":h,"r":0.2,**k}); blk.append([x,z])
for x in (28,32,36): col(x,36)
for cx in (30.5,34.5): rb.append({"kind":"arch","cx":cx,"spring":5.2,"z":36.5,"r":1.55,"depth":0.22})
for x,z,h in ((29,40,2.3),(29,44,1.4),(29,48,0.9),(51,50,2.3),(46,50,0) ,(33,50,0),(37,51,1.0),(44,51,1.5)):
    if h: col(x,z,h,**({"broken":True} if h<2 else {}))
# 복도·다리 남쪽 벽의 눈속임 아치
for cx in (46.5,): rb+= [{"kind":"recess","x0":cx-0.8,"x1":cx+0.8,"y0":3.0,"spring":5.0,"z":39.16},{"kind":"arch","cx":cx,"spring":5.0,"z":39.18,"r":0.8,"depth":0.12}]
for cx in (56.5,59.5): rb+= [{"kind":"recess","x0":cx-1.0,"x1":cx+1.0,"y0":3.0,"spring":4.9,"z":39.16},{"kind":"arch","cx":cx,"spring":4.9,"z":39.18,"r":1.0,"depth":0.12}]
# 묘당
for x,z,h in((18,59,1.9),(22,59,1.9),(18,62,1.2),(22,62,0.8)): col(x,z,h,**({"broken":True} if h<1.5 else {}))
rb+=[{"kind":"wall_low","x":18.5,"z":58.6,"len":4.0},{"kind":"stele","x":36.5,"z":74.5,"s":0.9,"tilt":0.06},{"kind":"rubble","x":25.5,"z":40.2,"n":6,"spread":0.6},{"kind":"rubble","x":25.5,"z":44.2,"n":7,"spread":0.7},
 {"kind":"tree","x":45.5,"z":45.5,"s":1.0,"leaf":"leaves_red"}]
blk+=[[36,74],[45,45],[19,58],[20,58],[21,58]]
m={"schema":"map_v2","id":"olune_sanctum","name":T("올루네 사원","The Temple of Olune"),
"note_ko":"황혼낙하 2막 7절(80×80) — 호박 평원 북동 길 끝. 남쪽 들머리 → 장례 정원(빈 무덤, 높이 2) → 회랑 안뜰(일어선 사제 = 호박 망령 6 — 브루나와 장례 노래 cloister_song이면 전투 없음, 떨어진 종 셋을 세우면 하나씩 눕는다) → 지성소(높이 5 — 올루네 olune_last). 동쪽 종탑 4층(2층은 회랑 위 복도에서 다리로, 꼭대기 종 지기 — 선택), 서쪽 무너진 담, 정원 묘당 → 납골당 → 지성소 뒷길. 생성 스크립트 없이 JSON이 원본.",
"area_level":8,"size":[80,80],"seed":2714,"light":"bright","layers":layers,"houses":houses,"links":links,
"zones":[{"id":"garden","points":R(12,57,68,75)},{"id":"cloister_gate","points":R(36,52,44,56)},{"id":"cloister","points":R(27,33,53,52)}],
"spawns":spawns,"figures":figures,
"waypoints":[{"id":"temple_road","cell":[40,73],"name":T("사원 들머리","Temple Approach")},{"id":"temple_gate","cell":[40,57],"name":T("회랑 남문","The Cloister Gate")},{"id":"sanctum_door","cell":[40,28],"name":T("지성소 문 앞","The Sanctum Door")}],
"transitions":[{"cell":[x,78],"to":"amber_fields","spawn":"temple_entry","name":T("호박 평원으로","To the Amber Fields")} for x in(39,40,41)],
"objects":bells,"examines":exs,
"flags":[{"cell":list(c),"flags":["impassable"]} for c in solid],
"discoveries":[{"zone":"garden","size":"small","name":T("장례 정원","The Funeral Garden")},{"zone":"sanctum","size":"medium","name":T("올루네의 지성소","Olune's Sanctum")},{"zone":"bell_tower","size":"small","name":T("종루","The Belfry")},{"zone":"crypt","size":"small","name":T("납골당","The Crypt")}],
"zone_rewards":[{"zone":"cloister","step":"combat_close_major"},{"zone":"bell_tower","step":"combat_close_booster"}],
"art":{"look":"ink","terrain":"ruin","ruin_walls":"rock","ruin_walls_built":["stone","wood"],"wall":"stone","wall_top":"a","cliff":"cave","cliff_rock":"cave","climb_art":"ladder","buildings":[],
"water":{"col":"#5f8069","deep":"#2a4540","k":0.8,"lift":0.7},
"air":{"motes":[["amber",2],["leaf",2]],"density":1.0,"haze":0.1,"mist_col":[0.92,0.68,0.42],"mist":[0.8,1.0,0.12,0.004]},
"moods":[{"when":["bruna_goddess_released|olune_released"],"exposure":0.94,"sfx":"far_bell"}],
"clean_walls":[[26,31,55,54]],
"ruin_build":rb,"ruin_block":blk,"ruin_prop_gain":0.85,"props":SOL+FLAT},
"source":"original"}
open('/home/user/DuskFall/data/maps/olune_sanctum.json','w').write(dump(m)+'\n')
