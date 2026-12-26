"""초소 지하 감방 — 새 게임이 시작하는 곳(2026-12-26, docs/plan/OPENING_AND_COMPANIONS.md 3절 · 열 장면으로 넓힘 CONTENT_IMMERSION.md 6절).
`python3 tools/maps/tithe_cells.py` → data/maps/tithe_cells.json
방 차례가 곧 배우는 차례다: 감방(판정·유리) → 복도(숨기·소매치기) → 압수품 창고(장비) → 초소(첫 싸움) → 긴 복도(질주·도약·이탈) → 의무실(휴식)
 → 기름 창고(함께 싸우기·높이·불) → 무너진 통로(선택) → 계단."""
from region import *
W0,H0=62,35; X,Y=1,1
r=Region("tithe_cells",("초소 지하 감방","The Cells Below the Watch"),W0,H0,1701,1,1,3.0,
 "튜토리얼(2026-12-26). 바르탄의 수금꾼들이 경계로 넘길 사람을 모아 두는 지하 감방 — 플레이어는 까닭을 모른다(첫 시간에는 바르탄 이름을 말하지 않는다). 감방 → 복도(조는 간수) → 압수품 창고 → 초소 → 긴 복도(천장이 내려앉는다) → 의무실(하룻밤) → 기름 창고(죄수들의 봉기) → 무너진 통로 → 계단 → ashbrook_vale 남쪽 길. 깃발 tc_*.",
 {"air":{"motes":[["dust",2]],"density":0.8,"haze":0.08,"mist_col":[0.6,0.52,0.42],"mist":[0.8,1.2,0.15,0.03]},
  "moods":[{"exposure":1.06,"tint":[1.06,0.98,0.88],"shadow":[0.66,0.7,0.86]},{"zone":"oil_store","exposure":1.04,"tint":[1.12,0.98,0.82],"shadow":[0.7,0.66,0.76]},{"zone":"long_hall","exposure":0.98,"tint":[1.04,0.94,0.86],"shadow":[0.62,0.62,0.8]},{"zone":"infirmary","exposure":1.1,"tint":[1.06,1.0,0.94],"shadow":[0.72,0.72,0.84]},{"zone":"fallen_way","exposure":1.0,"tint":[0.94,0.98,1.06],"shadow":[0.62,0.7,0.88]}]})
r.d["light"]="dim"
r.art["surround"]={"biome":"cave"}
def door(i,c,art="iron_barred",dc=0,key=""):
    a="locked_door."+art
    return {"id":i,"cell":c,"material":"metal" if "iron" in art else "wood","hp":18,"ac":15,"blocks_movement":True,"art":a,"door":{"open":False,"art_closed":a,"art_open":"locked_door.open","art_locked":a},**({"lock":{"dc":dc,"key":key,"locked":True}} if dc else {})}
def lamp(i,c): return {"id":i,"cell":c,"material":"glass","hp":3,"ac":12,"blocks_movement":True,"art":"lantern.lit","contents":{"surface":"fire","radius":1}}
def oil(i,c): return {"id":i,"cell":c,"material":"wood","hp":4,"ac":12,"weight_kg":60,"blocks_movement":True,"art":"barrel.intact","contents":{"surface":"oil","radius":1}}
# ---- 칸: 모두 벽에서 시작해 방을 판다(도면 안 좌표) ----
WW,HH=60,33
g=[["#"]*WW for _ in range(HH)]
def dig(x0,y0,x1,y1,ch="."):
    for y in range(y0,y1+1):
        for x in range(x0,x1+1): g[y][x]=ch
for x in(1,7,13): dig(x,1,x+4,5)                  # 앞줄(5행)은 창살 그림이 막는다
dig(6,2,6,3); dig(12,2,12,3)                      # 감방 사이 창살(그림 창살이 막는다)
for x in(3,9,15): g[5][x]="d"
dig(1,6,24,8); g[9][5]="d"; dig(1,10,9,12)         # 복도 · 압수품 창고
g[7][25]="d"; dig(26,1,36,12); g[6][38]="d"; g[6][37]="."; dig(37,1,37,12); dig(39,1,44,7)   # 초소 · 장부방
g[13][32]="d"; dig(30,14,57,17)                    # 긴 복도
dig(43,14,44,16,"P")                               # 꺼진 바닥(2단계 아래, 남쪽 한 칸은 들보로 이어짐)
dig(47,1,57,12); g[13][52]="d"                     # 의무실
g[18][55]="d"; dig(20,19,57,26)                    # 기름 창고
for y in range(19,27):
    if y not in(22,23): g[y][50]="#"               # 숨어 있던 칸막이
dig(38,19,43,20,"2"); g[21][38]="1"; g[21][39]="1" # 북쪽 다락(플레이어가 먼저 오를 수 있다)
dig(21,25,27,26,"2"); g[24][27]="1"; g[24][26]="1" # 쇠뇌잡이 다락
g[24][19]="d"; dig(1,19,18,26)                     # 무너진 통로
dig(10,27,13,27); dig(1,28,18,31)                  # 계단
SOLID=[[all(g[y+j][x+i]=="#" for i in(-1,0,1) for j in(-1,0,1) if 0<=x+i<WW and 0<=y+j<HH) for x in range(WW)] for y in range(HH)]   # 방에서 두 칸 넘게 떨어진 벽 = 파지 않은 바위
for y in range(HH):
    for x in range(WW):
        if SOLID[y][x]: g[y][x]=" "
rows=["".join(q) for q in g]
runs=[]                                                                             # 바위가 아닌 칸을 줄마다 묶은 것
for y in range(HH):
    x=0
    while x<WW:
        if g[y][x]==" ": x+=1; continue
        x1=x
        while x1+1<WW and g[y][x1+1]!=" ": x1+=1
        runs.append((x,y,x1)); x=x1+1
bars=[["bars",v,x,5] for x,v in((1,"panel"),(4,"panel"),(5,"panel"),(7,"panel"),(8,"panel"),(10,"rusty"),(11,"panel"),(13,"rusty"),(14,"panel"),(16,"bent"),(17,"panel"))]
f=S(rows,("초소 지하 감방","The Cells Below the Watch"),3,2.0,"paver",props=bars+[["bars","post",6,2],["bars","post",6,3],
  ["straw_pile","a",1,1,W],["water_bucket","empty",5,1],["straw_scatter","b",3,3,W],["straw_pile","b",11,1,W],["blanket","folded",10,2,W],["skeleton_chained","base",15,1],["straw_scatter","dung",14,3,W],["water_bucket","toppled",17,4,W],
  ["drag_marks","a",12,7,W],["puddle","small",8,8,W],["mud_stain","wet",15,7,W],["barrel","water",24,8],["cobweb","corner_l",1,6,W],["stool","base",20,8],
  ["crate","stack",2,10],["sack","pile",3,10],["sack","full",9,12],["weapon_rack","half",9,10],
  ["long_table","empty",29,4],["bench","base",29,3],["bench","base",29,5],["bunk_bed","made",27,1],["bunk_bed","messy",30,1],["key_rack","few",34,1],["barrel","stack",37,12],["crate","broken",27,12],["weapon_rack","empty",37,1],["straw_scatter","a",33,9,W],
  ["desk","cluttered",41,2],["chair","s",41,1],["bookshelf","half",44,1],["sack","pile",44,5],["sack","slumped",43,5],["sack","open",40,5,W],["papers","stack",43,2,W],
  # 긴 복도
  ["mine_support","sagging",36,14],["mine_support","sagging",48,14],["ground_crack","a",34,16,W],["ground_crack","c",39,15,W],["fallen_plaster","lath",41,17,W],["debris_wood","splinters",46,16,W],["cobweb","corner_r",57,14,W],["crate","broken",57,17],["rubble","scatter",32,17,W],
  # 의무실
  ["bed","made",47,2],["bed","messy",47,5],["bed","bare",47,8],["bed","messy",57,2],["washstand","used",50,1],["wall_shelf","bottles",53,1],["goods_shelf","potions",55,1],["kitchen_table","messy",52,5],["stool","base",51,6],["bedding","stack",57,5],["washtub","water",57,8],["blanket","folded",48,11,W],["blood_splat","c",54,7,W],["straw_scatter","b",49,10,W],
  # 기름 창고
  ["keg_rack","full",22,19],["keg_rack","full",31,19],["barrel","stack",36,19],["barrel","stack",49,26],["crate","stack",49,19],["cart","broken",31,26],["mine_support","sagging",45,26],["rope_coil","stack",43,26],["puddle","medium",33,23,W],["ground_crack","a",36,22,W],
  ["crate","stack",51,20],["sack","pile",51,25],["barrel","stack",57,26],["crate","broken",57,20],["straw_scatter","a",54,23,W],
  ["ceiling_block","bloody",4,20],["ceiling_block","dust",6,21],["ceiling_block","fallen",3,22],["ceiling_block","bloody",8,22],["collapsed_timber","rafters",4,24],["ceiling_block","dust",2,25],["ceiling_block","fallen",15,25],["debris_wood","planks",11,21,W],["debris_wood","splinters",13,24,W],["fallen_plaster","lath",10,23,W],["fallen_plaster","lath",6,25,W],["mine_support","sagging",12,19],["mine_support","collapsed",7,24],["ground_crack","wide",10,26,W],["ground_crack","c",14,22,W],["rubble","large",1,20],["rubble","brick_large",17,19],
  ["stairs_up","worn",3,28,W],["ceiling_block","bloody",7,28],["fallen_plaster","lath",8,30,W],["barrel","broken",17,28],["cobweb","corner_r",18,19,W],["torch_stand","fallen",15,29,W]],
 heights={"P":-2},
 zones=[{"id":"cell_row","rect":[1,1,24,8]},{"id":"belongings","rect":[1,10,9,3]},{"id":"guardroom","rect":[26,1,12,12]},{"id":"ledger_room","rect":[39,1,6,7]},{"id":"long_hall","rect":[30,14,21,4]},{"id":"infirmary","rect":[47,1,11,12]},{"id":"oil_store","rect":[20,19,38,8]},{"id":"fallen_way","rect":[1,19,18,8]},{"id":"way_out","rect":[1,28,18,4]}],
 light_sources=[L("glow_corr",21,6,4,5),L("glow_cell",9,7,3,5),L("glow_store",4,11,3,4),L("glow_guard",32,6,6,5),L("glow_ledger",42,3,4,3),L("glow_hall_a",33,15,3,5),L("glow_hall_b",47,15,3,5),L("glow_hall_c",55,15,3,4),L("glow_bed",52,4,6,6),L("glow_oil_a",36,23,4,4),L("glow_oil_b",24,22,4,4),L("glow_oil_c",46,22,3,4),L("glow_hide",55,22,3,3),L("glow_way",12,20,3,5),L("day_way",3,29,4,6)],
 objects=[door("cell_a",[3,5],dc=10,key="tc_ring"),door("cell_b",[9,5],"iron_unbarred"),door("cell_c",[15,5],"iron_unbarred"),
  door("belongings_door",[5,9],"wood_chained",10,"tc_ring"),door("guard_door",[25,7],"wood_unlocked"),door("ledger_door",[38,6],"wood_unlocked"),door("hall_door",[32,13],"wood_unlocked"),door("bed_door",[52,13],"wood_unlocked"),door("oil_door",[55,18],"wood_unlocked"),door("way_door",[19,24],"wood_unlocked"),
  lever("loose_bar",[2,5],("녹슨 창살을 힘으로 휘기","Bend the rusted bars"),[{"flag":"tc_cell_open","do":"on","note":T("창살이 휘면서 문의 걸쇠까지 빠집니다","The bars bend, and the latch comes out with them")}],off="bars.rusty",on="bars.bent",check=("str","athletics",10)),
  {"id":"belongings_chest","cell":[7,10],"material":"wood","hp":12,"ac":15,"blocks_movement":True,"art":"chest.closed","art_open":"chest.open","loot":{"potion_of_healing":1}},
  crate("guard_crate",[36,11],{"white_bread":2,"potion_of_healing":1,"gold":12}),
  {**crate("bed_cupboard",[49,1],{"supply_pack":1,"potion_of_healing":1}),"art":"cupboard.closed" if "cupboard" in kit and "closed" in kit["cupboard"]["variants"] else "crate.intact"},
  crate("oil_crate",[48,26],{"potion_of_healing":1,"oil_flask":2}),
  oil("oil_a",[34,22]),oil("oil_b",[32,24]),oil("oil_c",[27,21]),lamp("lamp_oil_a",[35,24]),lamp("lamp_oil_b",[28,22]),
  {**crate("loft_steps",[43,19],{"gold":9,"javelin":2}),"art":"crate.intact"}],
 examines=[
  ex("cell_tally",[14,2],"int","investigation",10,T("옆 감방의 벽","The Next Cell's Wall"),
   T("벽에 숫자가 새겨져 있습니다. 열넷까지 있고, 옆마다 다른 사람의 글씨로 이름이 붙어 있습니다. 끌려가기 전에 저마다 제 이름을 남긴 모양입니다. 열다섯째부터는 아직 비어 있습니다.","Numbers are cut into the wall, one to fourteen, and beside each is a name in a different hand. They must have each left their own before they were taken. From fifteen on, the wall is still blank."),
   T("벽에 숫자와 이름이 빼곡합니다. 너무 어두워서 다 읽을 수는 없지만, 글씨가 전부 다릅니다.","The wall is crowded with numbers and names. It's too dark to read them all, but no two are in the same hand."),unlock=["tc_names"]),
  ex("sack_ledger",[41,3],"int","investigation",12,T("펼쳐진 장부","The Open Ledger"),
   T("「밀가루 열일곱 자루. 북쪽 길, 밤에만. 자루가 말을 하거든 재갈을 물릴 것.」 자루마다 키와 나이가 적혀 있습니다. 열일곱째 자루는 당신입니다. 맨 밑에는 밀 이삭 셋을 묶은 도장이 찍혀 있습니다.","\"Seventeen sacks of flour. North road, by night only. If a sack talks, gag it.\" Beside each sack is a height and an age. The seventeenth sack is you. At the bottom is a seal: three ears of wheat, bound together."),
   T("「밀가루 열일곱 자루. 북쪽 길, 밤에만.」 그런데 자루마다 키와 나이가 적혀 있습니다. 맨 밑에는 밀 이삭 도장이 있습니다.","\"Seventeen sacks of flour. North road, by night only.\" But every sack has a height and an age. At the bottom is a seal with ears of wheat."),unlock=["tc_ledger"]),
  ex("bed_chart",[53,5],"wis","medicine",10,T("침대 옆의 석판","The Slate by the Beds"),
   T("환자마다 이름 대신 번호가 있고, 옆에 「걸을 수 있음」이라고만 적혀 있습니다. 다 나았는지는 적지 않습니다. 여기서는 걸을 수만 있으면 되는 모양입니다.","Each patient has a number instead of a name, and beside it only the words \"can walk.\" Nobody has written down whether they're well. Walking is all that anyone here seems to need."),
   T("환자마다 번호가 있고 같은 말이 적혀 있습니다. 「걸을 수 있음.」","Every patient has a number, and the same words beside it. \"Can walk.\"")),
  ex("oil_look",[47,21],"wis","perception",10,T("기름 냄새","The Smell of Oil"),
   T("통 셋이 새고 있고, 바로 옆 바닥에 등잔이 놓여 있습니다. 저 등잔이 깨지면 이 방 한가운데가 불바다가 됩니다. 누가 그 옆에 서 있을 때면 더 좋겠습니다.","Three barrels are leaking, and someone has left lamps on the floor right beside them. Break a lamp, and the middle of this room goes up. Best done when somebody is standing there."),
   T("기름 냄새가 코를 찌릅니다. 불은 조심하는 편이 좋겠습니다.","The whole room reeks of oil. Best be careful with fire."),unlock=["tc_oil"])])
f["examines"][0]["fail"]["unlock"]=["tc_names"]; f["examines"][1]["fail"]["unlock"]=["tc_ledger"]
f["objects"][10]["lever"]["check"]["adv"]=[{"requires":["tc_hint"],"why":T("옆방 사람이 약한 마디를 알려 주었다","Your neighbour showed you the weak spot")}]
f["rock"]=True
f["flags"]=[{"rect":[0,0,WW,HH],"flags":["no_camp"]},{"rect":[43,14,2,3],"flags":["climb"]}]
r.house("cells",[X,Y],2,[f],"dungeon","stone",{"type":"flat","key":"slate","rise":0.2},None,"초소 지하 — 감방 셋·복도·압수품 창고·초소·장부방·긴 복도·의무실·기름 창고·무너진 통로")
r.pre=[{"type":"fill","material":"stone","floor":"ground_rock","height":5}]
r.layers=[*[rect("감방 터",X+a,Y+y,X+b,Y+y,2,"floor_flag") for a,y,b in runs],wallrow("맵 테두리",[[0,0],[W0-1,0],[W0-1,H0-1],[0,H0-1],[0,0]])]
A=lambda x,y:[X+x,Y+y]
r.d["spawns"]=[{"id":"fighter","cell":A(3,3),"facing":[0,1]},{"id":"tithe_cells_entry","cell":A(4,3)}]
r.d["spawns"].append({"id":"tis","cell":A(8,3),"team":"neutral","facing":[-1,0],"dialogue":"tc_tis","story_id":"tis","companion":{"class":"rogue","build":{"background":"charlatan","skills":["acrobatics","perception","investigation","stealth"]},"name":T("티스 마르로우","Tis Marlowe")}})
COL={"tunic":"#6a5a3a","armor":"leather","outfit_parts":["scarf"],"accent":"#b8903a"}
def col(i,c,f,name,**k): r.foe(i,A(*c),k.pop("m","tithe_collector"),"tc_"+k.pop("g"),f,name=T(*name),look={**COL,**k.pop("lk",{})},**k)
# 조는 간수: 아직 적이 아니다. 깨어서 복도의 당신을 보면 한 번 고함치고, 그래도 보이면 덤빈다(private_zones). 열쇠는 허리춤에(pockets.json tc_gaoler)
col("gaoler",(19,7),(1,0),("졸린 간수","Drowsy Gaoler"),g="gaol",when=["!tc_gaoler_fooled"],team="neutral",dialogue="tc_gaoler",lk={"head":{"shape":"hood","color":"#4a4238"}})
r.add("private_zones",{"zone":"cell_row","faction":"tc_gaol","allow":["tc_gaoler_ok"],"grace":2,"warn":T("어… 어? 야, 너 어떻게 나왔어. 들어가. 얼른 들어가!","Huh? Hey, how'd you get out? Get back in there. Now!")})
col("collector_a",(31,6),(0,1),("수금꾼","Collector"),g="guard")
for i,c in(("chaser_a",(30,17)),("chaser_b",(31,17)),("chaser_c",(30,16))): col(i,c,(1,0),("달려온 수금꾼","Running Collector"),g="hall",lk={"hair":["#8a5a2a","#2a2420","#6a3a1e"][ord(i[-1])-97]},**({"when":["tc_tis_joined"]} if i=="chaser_c" else {}))
col("carter",(33,21),(1,0),("짐꾼","Carter"),g="oil",lk={"hair":"#2a2420"}); col("foreman",(36,25),(1,0),("수금꾼 조장","Head Collector"),g="oil",lk={"head":{"shape":"hood","color":"#7a3a2a"}})
col("lookout",(24,25),(1,0),("다락의 쇠뇌잡이","Loft Crossbowman"),g="oil",m="bandit"); col("collector_b",(30,22),(1,0),("수금꾼","Collector"),g="oil",when=["tc_tis_joined"],lk={"hair":"#8a5a2a"})
# 함께 싸우는 죄수 셋(allies) — 쓰러져도 죽지 않는다(downs)
def reb(i,c,name,lk): r.npc(i,A(*c),"tc_revolt",name,lk,monster="tithe_collector",faction="tc_rebels",f=(-1,0),downs=True)
reb("hada",(52,22),("하다","Hada"),look("#a87850","#2e241c","#5a5048","hair_bun",["shawl"],"#8a4a30",weapon="club"))
reb("obin",(52,24),("오빈","Obin"),look("#d8b090","#c8c0b0","#6a5a6a",None,["scarf"],"#7a7a4a",weapon="club"))
reb("jent",(54,24),("젠트","Jent"),look("#c8a080","#6a3a1e","#7a6a50",None,[],weapon="club"))
r.add("allies",{"zone":"oil_store","faction":"tc_rebels","when":["tc_revolt"]})
r.npc("odile",A(53,3),"tc_odile",("오딜","Odile"),look("#c09070","#8a8074","#d8d0c0","hair_bun",["apron"],"#a84038"),faction="tc_prisoners",f=(0,1))
r.npc("corin",A(8,25),"tc_trapped",("들보에 깔린 남자","The Man Under the Beam"),look("#c8a080","#4a3020","#7a6a50",None,["shawl"],"#8a7a5a"),story="tc_corin",faction="tc_prisoners",when=["!tc_freed_corin"])
r.npc("bessa",A(9,25),"tc_trapped",("돌을 파내는 아이","The Child Digging"),look("#d8b090","#6a3a1e","#6a5a6a","hair_braid",["scarf"],"#a84038"),faction="tc_prisoners",when=["!tc_freed_corin"],f=(-1,0))
r.exit([A(x,28) for x in(2,3,4)],"ashbrook_vale","cells_entry","계단을 올라 밖으로","Up the stairs and out")
r.add("escapes",{"zone":"long_hall","faction":"tc_hall","set":["tc_hall_out"]})
strips=[[A(x,y) for x in range(x0,x0+4) for y in range(14,18) if not(43<=x<=44 and y<17)] for x0 in range(30,50,4)]
r.extra={"confiscate":"belongings_chest","bunks":["infirmary"],
 "cave_ins":[{"id":"long_hall_roof","zone":"long_hall","strips":strips,"dice":"1d6","dc":11,
  "sign":T("천장이 내려앉습니다. 싸우지 말고 동쪽 문으로 달리세요","The roof is coming down. Don't fight it out. Run for the east door"),
  "text":T("복도의 천장이 한 줄 내려앉았다","Another stretch of the roof comes down")}]}
for z,n,sz,rw in(("belongings",("압수품 창고","The Confiscation Room"),"small",None),("guardroom",("수금꾼의 방","The Collectors' Room"),"small","combat_close_booster"),("ledger_room",("장부방","The Ledger Room"),"small",None),("long_hall",("내려앉는 복도","The Falling Hall"),"small",None),("infirmary",("의무실","The Infirmary"),"small",None),("oil_store",("기름 창고","The Oil Store"),"small","combat_close_main"),("fallen_way",("무너진 통로","The Fallen Passage"),"small",None)): r.meta(z,n,sz,rw)
[z for z in r.d["zone_rewards"] if z["zone"]=="oil_store"][0]["set"]=["tc_oil_won"]
r.add("flag_effects",{"flag":"tc_cell_open","effects":[{"type":"unlock","object":"cell_a"},{"type":"mark","object":"cell_a","text":T("열린 감방 문","The open cell door")}]})
r.write()
cut("cells_wake","tithe_cells",{"arrive":True},[
 {"cam":A(3,3),"zoom":1.5,"cut":True,"fade":1,"fade_sec":0.0,"wait":1.0,"text":T("당신은 길에서 붙잡혔습니다. 자루를 쓰고, 마차에 실리고, 계단을 내려왔습니다. 까닭은 아무도 말해 주지 않았습니다.","You were taken on the road. There was a sack over your head, then a cart, then stairs going down. Nobody told you why.")},
 {"fade":0,"fade_sec":1.2,"wait":1.2},
 {"shake":0.6,"sfx":"thunder","wait":1.6,"light":{"exposure":1.4,"tint":[1.3,0.95,0.6]},"light_sec":0.1,"text":T("사흘째 밤, 땅 밑까지 [wave]꿀렁했습니다.[/wave] 땅이 흔들린 것이 아니었습니다. 흔들린 것은 [b]하늘[/b]이었습니다.","On the third night, everything gave a [wave]lurch,[/wave] even down here. It wasn't the ground that had moved. It was the [b]sky.[/b]")},
 {"light":{"exposure":1.0,"tint":[1.06,0.98,0.88]},"light_sec":1.6,"wait":1.2,"text":T("그리고 당신의 손등에 [gold]잿빛 반쪽 해[/gold]가 떠올랐습니다. 아프지는 않습니다.","And on the back of your hand, [gold]half a grey sun[/gold] came up. It doesn't hurt.")},
 {"cam":A(9,4),"zoom":1.0,"sec":2.0,"title":T("초소 지하 감방","The Cells Below the Watch"),"sub":T("해가 흔들린 밤","The night the sky lurched")},
 {"cam":A(3,3),"zoom":1.0,"sec":1.4}],set=["tc_prisoner"])
# 밖으로 나온 첫 장면은 골짜기 쪽 data/cutscenes/vale_from_below.json
