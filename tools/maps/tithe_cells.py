"""초소 지하 감방 — 새 게임이 시작하는 곳(2026-12-26, docs/plan/OPENING_AND_COMPANIONS.md 3절). `python3 tools/maps/tithe_cells.py` → data/maps/tithe_cells.json
방 차례가 곧 배우는 차례다: 감방(판정) → 복도(숨기) → 압수품 창고(장비) → 초소(첫 싸움) → 기름 창고(높이·불) → 무너진 통로(선택) → 계단."""
from region import *
W0,H0=48,30; X,Y=1,1
r=Region("tithe_cells",("초소 지하 감방","The Cells Below the Watch"),W0,H0,1701,1,1,4.0,
 "튜토리얼(2026-12-26). 바르탄의 수금꾼들이 경계로 넘길 사람을 모아 두는 지하 감방 — 플레이어는 까닭을 모른다(첫 시간에는 바르탄 이름을 말하지 않는다). 감방 → 복도(등 돌린 간수) → 압수품 창고 → 초소 → 기름 창고 → 무너진 통로 → 계단 → fallen_watch. 깃발 tc_*.",
 {"air":{"motes":[["dust",2]],"density":0.8,"haze":0.08,"mist_col":[0.6,0.52,0.42],"mist":[0.8,1.2,0.15,0.03]},
  "moods":[{"exposure":1.06,"tint":[1.06,0.98,0.88],"shadow":[0.66,0.7,0.86]},{"zone":"oil_store","exposure":1.04,"tint":[1.12,0.98,0.82],"shadow":[0.7,0.66,0.76]},{"zone":"fallen_way","exposure":1.0,"tint":[0.94,0.98,1.06],"shadow":[0.62,0.7,0.88]}]})
r.d["light"]="dim"
r.art["surround"]={"biome":"cave"}
def door(i,c,art="iron_barred",dc=0,key=""):
    a="locked_door."+art
    return {"id":i,"cell":c,"material":"metal" if "iron" in art else "wood","hp":18,"ac":15,"blocks_movement":True,"art":a,"door":{"open":False,"art_closed":a,"art_open":"locked_door.open","art_locked":a},**({"lock":{"dc":dc,"key":key,"locked":True}} if dc else {})}
def lamp(i,c): return {"id":i,"cell":c,"material":"glass","hp":3,"ac":12,"blocks_movement":True,"art":"lantern.lit","contents":{"surface":"fire","radius":1}}
def oil(i,c): return {"id":i,"cell":c,"material":"wood","hp":4,"ac":12,"weight_kg":60,"blocks_movement":True,"art":"barrel.intact","contents":{"surface":"oil","radius":1}}
rows=["##############################################",
 "#.....#.....#.....#########...........#......#",
 "#...........#.....#########...........#......#",
 "#...........#.....#########...........#......#",
 "#.....#.....#.....#########...........#......#",
 "#..d..#..d..#..d..########............#......#",
 "#........................#............d......#",
 "#........................d............#......#",
 "#........................#............########",
 "#####d####################............########",
 "#.........################............########",
 "#.........################............########",
 "#.........################............########",
 "################################d#############",
 "#..................#..................1222222#",
 "#..................#..................1222222#",
 "#..................#...................222222#",
 "#..................#...................222222#",
 "#..................#...................222222#",
 "#..................d...................222222#",
 "#..................#..................1222222#",
 "#..................#..................1222222#",
 "##########....################################",
 "#..................###########################",
 "#..................###########################",
 "#..................###########################",
 "#..................###########################",
 "##############################################"]
bars=[["bars",v,x,5] for x,v in((1,"panel"),(2,"rusty"),(4,"panel"),(5,"panel"),(7,"panel"),(8,"panel"),(10,"rusty"),(11,"panel"),(13,"rusty"),(14,"panel"),(16,"bent"),(17,"panel"))]
bars=[b for b in bars if b[2:]!=[2,5]]
f=S(rows,("초소 지하 감방","The Cells Below the Watch"),3,2.0,"paver",props=bars+[["bars","post",6,2],["bars","post",6,3],
  ["straw_pile","a",1,1,W],["water_bucket","empty",5,1],["straw_scatter","b",3,3,W],["straw_pile","b",11,1,W],["blanket","folded",10,2,W],["skeleton_chained","base",15,1],["straw_scatter","dung",14,3,W],["water_bucket","toppled",17,4,W],
  ["drag_marks","a",12,7,W],["puddle","small",8,8,W],["mud_stain","wet",15,7,W],["barrel","water",24,8],["cobweb","corner_l",1,6,W],
  ["crate","stack",2,10],["sack","pile",3,10],["sack","full",9,12],["weapon_rack","half",9,10],
  ["long_table","empty",29,4],["bench","base",29,3],["bench","base",29,5],["bunk_bed","made",27,1],["bunk_bed","messy",30,1],["key_rack","few",34,1],["barrel","stack",37,12],["crate","broken",27,12],["weapon_rack","empty",37,1],["straw_scatter","a",33,9,W],
  ["desk","cluttered",41,2],["chair","s",41,1],["bookshelf","half",44,1],["sack","pile",44,5],["sack","slumped",43,5],["sack","open",40,5,W],["papers","stack",43,2,W],
  ["keg_rack","full",22,14],["keg_rack","full",26,14],["barrel","stack",20,14],["barrel","stack",44,14],["crate","stack",44,21],["cart","broken",22,21],["mine_support","sagging",36,21],["rope_coil","stack",43,21],["puddle","medium",25,18,W],["ground_crack","a",30,17,W],
  ["ceiling_block","bloody",4,15],["ceiling_block","dust",6,16],["ceiling_block","fallen",3,17],["ceiling_block","bloody",8,17],["collapsed_timber","rafters",4,19],["ceiling_block","dust",2,20],["ceiling_block","fallen",15,20],["debris_wood","planks",11,16,W],["debris_wood","splinters",13,19,W],["fallen_plaster","lath",10,18,W],["fallen_plaster","lath",6,20,W],["mine_support","sagging",12,14],["mine_support","collapsed",7,19],["ground_crack","wide",10,21,W],["ground_crack","c",14,17,W],["rubble","large",1,15],["rubble","brick_large",17,14],
  ["stairs_up","worn",3,23,W],["ceiling_block","bloody",7,23],["fallen_plaster","lath",8,25,W],["barrel","broken",17,23],["cobweb","corner_r",18,14,W],["torch_stand","fallen",15,24,W]],
 zones=[{"id":"cell_row","rect":[1,1,24,8]},{"id":"belongings","rect":[1,10,9,3]},{"id":"guardroom","rect":[26,1,12,12]},{"id":"ledger_room","rect":[39,1,6,7]},{"id":"oil_store","rect":[20,14,25,8]},{"id":"fallen_way","rect":[1,14,18,8]},{"id":"way_out","rect":[1,23,18,4]}],
 light_sources=[L("glow_corr",21,6,4,5),L("glow_cell",9,7,3,5),L("glow_store",4,11,3,4),L("glow_guard",32,6,6,5),L("glow_ledger",42,3,4,3),L("glow_oil_a",31,16,4,4),L("glow_oil_b",41,18,4,4),L("glow_way",12,15,3,5),L("day_way",3,24,4,6)],
 objects=[door("cell_a",[3,5],dc=10,key="tc_ring"),door("cell_b",[9,5],"iron_unbarred"),door("cell_c",[15,5],"iron_unbarred"),
  door("belongings_door",[5,9],"wood_chained",10,"tc_ring"),door("guard_door",[25,7],"wood_unlocked"),door("ledger_door",[38,6],"wood_unlocked"),door("oil_door",[32,13],"wood_unlocked"),door("way_door",[19,19],"wood_unlocked"),
  lever("loose_bar",[2,5],("녹슨 창살을 힘으로 휘기","Bend the rusted bars"),[{"flag":"tc_cell_open","do":"on","note":T("창살이 휘면서 문의 걸쇠까지 빠집니다","The bars bend, and the latch comes out with them")}],off="bars.rusty",on="bars.bent",check=("str","athletics",10)),
  {"id":"key_hook","cell":[17,6],"material":"wood","hp":6,"ac":12,"blocks_movement":True,"art":"key_rack.few","loot":{"tc_ring":1}},
  {"id":"belongings_chest","cell":[7,10],"material":"wood","hp":12,"ac":15,"blocks_movement":True,"art":"chest.closed","art_open":"chest.open","loot":{"potion_of_healing":1}},
  crate("guard_crate",[36,11],{"white_bread":2,"potion_of_healing":1,"gold":12}),crate("oil_crate",[43,14],{"potion_of_healing":1,"oil_flask":2}),
  oil("oil_a",[33,17]),oil("oil_b",[36,19]),oil("oil_c",[27,20]),lamp("lamp_oil_a",[34,16]),lamp("lamp_oil_b",[28,19]),
  {**crate("loft_steps",[37,21],{"gold":9}),"art":"crate.intact"}],
 examines=[
  ex("cell_tally",[14,2],"int","investigation",10,T("옆 감방의 벽","The Next Cell's Wall"),
   T("벽에 숫자가 새겨져 있습니다. 열넷까지 있고, 옆마다 다른 사람의 글씨로 이름이 붙어 있습니다. 끌려가기 전에 저마다 제 이름을 남긴 모양입니다. 열다섯째부터는 아직 비어 있습니다.","Numbers are cut into the wall, one to fourteen, and beside each is a name in a different hand. They must have each left their own before they were taken. From fifteen on, the wall is still blank."),
   T("벽에 숫자와 이름이 빼곡합니다. 너무 어두워서 다 읽을 수는 없지만, 글씨가 전부 다릅니다.","The wall is crowded with numbers and names. It's too dark to read them all, but no two are in the same hand."),unlock=["tc_names"]),
  ex("sack_ledger",[41,3],"int","investigation",12,T("펼쳐진 장부","The Open Ledger"),
   T("「밀가루 열일곱 자루. 북쪽 길, 밤에만. 자루가 말을 하거든 재갈을 물릴 것.」 자루마다 키와 나이가 적혀 있습니다. 열일곱째 자루는 당신입니다. 맨 밑에는 밀 이삭 셋을 묶은 도장이 찍혀 있습니다.","\"Seventeen sacks of flour. North road, by night only. If a sack talks, gag it.\" Beside each sack is a height and an age. The seventeenth sack is you. At the bottom is a seal: three ears of wheat, bound together."),
   T("「밀가루 열일곱 자루. 북쪽 길, 밤에만.」 그런데 자루마다 키와 나이가 적혀 있습니다. 맨 밑에는 밀 이삭 도장이 있습니다.","\"Seventeen sacks of flour. North road, by night only.\" But every sack has a height and an age. At the bottom is a seal with ears of wheat."),unlock=["tc_ledger"]),
  ex("oil_look",[33,14],"wis","perception",10,T("기름 냄새","The Smell of Oil"),
   T("통 셋이 새고 있고, 바로 옆 바닥에 등잔이 놓여 있습니다. 저 등잔이 깨지면 이 방 한가운데가 불바다가 됩니다. 누가 그 옆에 서 있을 때면 더 좋겠습니다.","Three barrels are leaking, and someone has left lamps on the floor right beside them. Break a lamp, and the middle of this room goes up. Best done when somebody is standing there."),
   T("기름 냄새가 코를 찌릅니다. 불은 조심하는 편이 좋겠습니다.","The whole room reeks of oil. Best be careful with fire."),unlock=["tc_oil"])])
f["examines"][0]["fail"]["unlock"]=["tc_names"]; f["examines"][1]["fail"]["unlock"]=["tc_ledger"]
f["flags"]=[{"rect":[0,0,46,len(rows)],"flags":["no_camp"]}]
r.house("cells",[X,Y],2,[f],"dungeon","stone",{"type":"flat","key":"slate","rise":0.2},None,"초소 지하 — 감방 셋·복도·압수품 창고·초소·장부방·기름 창고·무너진 통로")
r.pre=[{"type":"fill","material":"stone","floor":"ground_rock","height":2}]
r.layers=[rect("감방 터",X,Y,X+45,Y+len(rows)-1,2,"floor_flag"),wallrow("맵 테두리",[[0,0],[W0-1,0],[W0-1,H0-1],[0,H0-1],[0,0]])]
A=lambda x,y:[X+x,Y+y]
r.d["spawns"]=[{"id":"fighter","cell":A(3,3),"facing":[0,1]},{"id":"tithe_cells_entry","cell":A(4,3)}]
r.d["spawns"].append({"id":"tis","cell":A(8,3),"team":"neutral","facing":[-1,0],"dialogue":"tc_tis","story_id":"tis","companion":{"class":"rogue","build":{"background":"charlatan","skills":["acrobatics","perception","investigation","stealth"]},"name":T("티스 마르로우","Tis Marlowe")}})
COL={"tunic":"#6a5a3a","armor":"leather","outfit_parts":["scarf"],"accent":"#b8903a"}
def col(i,c,f,name,**k): r.foe(i,A(*c),k.pop("m","tithe_collector"),"tc_"+k.pop("g"),f,name=T(*name),look={**COL,**k.pop("lk",{})},**k)
col("gaoler",(19,7),(1,0),("졸린 간수","Drowsy Gaoler"),g="gaol",lk={"head":{"shape":"hood","color":"#4a4238"}})
col("collector_a",(31,6),(0,1),("수금꾼","Collector"),g="guard"); col("collector_b",(34,9),(0,-1),("수금꾼","Collector"),g="guard",lk={"hair":"#8a5a2a"})
col("carter",(29,17),(1,0),("짐꾼","Carter"),g="oil",lk={"hair":"#2a2420"}); col("lookout",(41,17),(-1,0),("다락의 쇠뇌잡이","Loft Crossbowman"),g="oil",m="bandit"); col("foreman",(35,17),(0,-1),("수금꾼 조장","Head Collector"),g="oil",when=["tc_tis_joined"],lk={"head":{"shape":"hood","color":"#7a3a2a"}})
r.npc("corin",A(8,20),"tc_trapped",("들보에 깔린 남자","The Man Under the Beam"),look("#c8a080","#4a3020","#7a6a50",None,["shawl"],"#8a7a5a"),story="tc_corin",faction="tc_prisoners",when=["!tc_freed_corin"])
r.npc("bessa",A(9,20),"tc_trapped",("돌을 파내는 아이","The Child Digging"),look("#d8b090","#6a3a1e","#6a5a6a","hair_braid",["scarf"],"#a84038"),faction="tc_prisoners",when=["!tc_freed_corin"],f=(-1,0))
r.exit([A(x,23) for x in(2,3,4)],"fallen_watch","cells_entry","계단을 올라 밖으로","Up the stairs and out")
for z,n,sz,rw in(("belongings",("압수품 창고","The Confiscation Room"),"small",None),("guardroom",("수금꾼의 방","The Collectors' Room"),"small","combat_close_major"),("ledger_room",("장부방","The Ledger Room"),"small",None),("oil_store",("기름 창고","The Oil Store"),"small","combat_close_main"),("fallen_way",("무너진 통로","The Fallen Passage"),"small",None)): r.meta(z,n,sz,rw)
r.add("flag_effects",{"flag":"tc_cell_open","effects":[{"type":"unlock","object":"cell_a"},{"type":"mark","object":"cell_a","text":T("열린 감방 문","The open cell door")}]})
r.extra={"confiscate":"belongings_chest"}
r.write()
cut("cells_wake","tithe_cells",{"arrive":True},[
 {"cam":A(3,3),"zoom":1.5,"cut":True,"fade":1,"fade_sec":0.0,"wait":1.0,"text":T("당신은 길에서 붙잡혔습니다. 자루를 쓰고, 마차에 실리고, 계단을 내려왔습니다. 까닭은 아무도 말해 주지 않았습니다.","You were taken on the road. There was a sack over your head, then a cart, then stairs going down. Nobody told you why.")},
 {"fade":0,"fade_sec":1.2,"wait":1.2},
 {"shake":0.6,"sfx":"thunder","wait":1.6,"light":{"exposure":1.4,"tint":[1.3,0.95,0.6]},"light_sec":0.1,"text":T("사흘째 밤, 땅 밑까지 [wave]꿀렁했습니다.[/wave] 땅이 흔들린 것이 아니었습니다. 흔들린 것은 [b]하늘[/b]이었습니다.","On the third night, everything gave a [wave]lurch,[/wave] even down here. It wasn't the ground that had moved. It was the [b]sky.[/b]")},
 {"light":{"exposure":1.0,"tint":[1.06,0.98,0.88]},"light_sec":1.6,"wait":1.2,"text":T("그리고 당신의 손등에 [gold]잿빛 반쪽 해[/gold]가 떠올랐습니다. 아프지는 않습니다.","And on the back of your hand, [gold]half a grey sun[/gold] came up. It doesn't hurt.")},
 {"cam":A(9,4),"zoom":1.0,"sec":2.0,"title":T("초소 지하 감방","The Cells Below the Watch"),"sub":T("해가 흔들린 밤","The night the sky lurched")},
 {"cam":A(3,3),"zoom":1.0,"sec":1.4}],set=["tc_prisoner"])
cut("watch_from_below","fallen_watch",{"arrive":True},[
 {"cam":[5,9],"zoom":1.5,"cut":True,"fade":1,"fade_sec":0.0,"wait":1.0,"text":T("계단 끝의 문을 밀자 [slow]바깥 공기[/slow]가 들어옵니다. 사흘 만입니다.","You push the door at the top of the stairs, and [slow]outside air[/slow] comes in. The first in three days.")},
 {"fade":0,"fade_sec":0.9,"sfx":"far_bell","wait":1.6},
 {"cam":[24,15],"zoom":0.5,"sec":4.0,"title":T("무너진 초소","The Fallen Watch"),"sub":T("감방 위의 탑은 그날 밤 골짜기 위로 쓰러졌다","The tower above the cells came down across the ridge that same night")},
 {"cam":[8,10],"zoom":1.0,"sec":2.2,"text":T("북쪽 길에 마차 여러 대가 뒤집혀 있습니다. 창살 달린 마차도 한 대 있습니다. 당신이 실려 온 마차입니다.","Several wagons lie overturned on the north road. One of them has bars. It's the one that brought you here.")}],req=["tc_prisoner"])
