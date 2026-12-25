"""빛 없는 옥 — 왕을 재판하려던 이들의 지하 감옥(월드 확장 R5, 3막 9레벨). `python3 tools/maps/lightless_gaol.py` → data/maps/lightless_gaol.json + 칼레단 이음."""
from region import *
G="gaol"; W0,H0=66,50
r=Region("lightless_gaol",("빛 없는 옥","The Lightless Gaol"),W0,H0,4419,9,8,0.8,
 "월드 확장 R5(66×50, 전체 어둠·숙영 금지) — 우물 바닥(남서) → 옥문 앞마당(간수 순찰) → 옥사(3층: 1층 첫째 옥·초소, 2층 심문실·간수장 방, 지하 물 감옥·증거 보관실) → 판사의 독방(굴) → 동쪽 큰 배수로(탈출 버티기). 숨은 길: 서쪽 벼랑 턱 사다리 → 셋째 감방 틈·2층 물받이. 간수는 등불만 본다: private_zones 넷 + 끌 수 있는 등. 깃발 lg_*.",
 {"air":{"motes":[["dust",1]],"density":0.5,"haze":0.10,"mist_col":[0.42,0.5,0.6],"mist":[1.0,1.4,0.2,0.03]},
  "ruin_walls":"rock","moods":[{"exposure":0.98,"tint":[0.9,0.97,1.08],"shadow":[0.6,0.7,0.9]},{"zone":"water_gaol","exposure":0.95,"tint":[0.82,1.0,1.04],"shadow":[0.5,0.7,0.84]},{"zone":"hast_cell","exposure":1.04,"tint":[1.1,1.0,0.86],"shadow":[0.74,0.7,0.8]},{"zone":"storm_drain","exposure":1.0,"tint":[0.88,1.0,1.06],"shadow":[0.58,0.72,0.88]}]})
r.d["light"]="dark"
NOCAMP=lambda s,rows: s.setdefault("flags",[]).append({"rect":[0,0,len(rows[0]),len(rows)],"flags":["no_camp"]})
def door(i,c,dc,key="",art="iron_barred"):
    a="locked_door."+art
    return {"id":i,"cell":c,"material":"metal","hp":45,"ac":19,"blocks_movement":True,"art":a,"door":{"open":False,"art_closed":a,"art_open":"locked_door.open","art_locked":a},**({"lock":{"dc":dc,"key":key,"locked":True}} if dc else {})}
def lamp(i,c,off="torch_stand.lit",on="torch_stand.unlit"):  # 손으로 끄는 등 — 어둠을 만든다
    return lever("snuff_"+i,c,("불 끄기","Put out the light"),[{"light":i,"do":"off"}],off=off,on=on)
def shackle(who,c,req=()):  # 족쇄 풀기: 구한 사람 셈(1·3·6)
    return lever("shackle_"+who,c,("족쇄 풀어 주기","Unfasten the shackles"),[{"flag":"lg_free_"+who,"do":"on","note":T("배수로 쪽으로 발소리가 멀어진다","Footsteps fade toward the drain")}]+[{"count":"lg_saved","need":n,"flag":"lg_saved_%d"%n} for n in(1,3,6)],off="ironware_heap.chains",on="chained_lock.broken",requires=["lg_met_"+who]+list(req),blocks=False)
def lock(n,c,check=None,req=None):  # 아홉 자물쇠
    return lever("nine_%d"%n,c,("자물쇠 풀기","Work the lock"),[{"count":"lg_nine","need":9,"flag":"lg_vault_open"}],off="lock_pedestal.locked",on="lock_pedestal.unlocked",check=check,**({"requires":req} if req else {}))
# ── 판사의 독방(굴) ──
hast=r.cave("hast_cell",("판사의 독방","The Judge's Cell"),[28,20],[[[2,9],[8,8],[9,14],[2,15]],[[8,10],[13,10],[13,13],[8,13]],[[13,5],[24,4],[25,15],[13,16]]],[([[18,5],[24,5],[24,10],[18,10]],3,"floor_old")],height=2,floor="floor_old",rock=6)
r.meta("hast_cell",("판사의 독방","The Judge's Cell"),"small")
# ── 옥사 1층: 첫째 옥 ──
f1=S(["##############################","#....#....#....#....#....#...#","#....#....#....#....#....#...#","#....#....#....#....#....#..U#","#....#....#....#....#....#...#","##d####d####d####d####d####d##",
 "#............................#","#............................#","#............................#","#............................#","#####d#########.....##########",
 "#.............#.....#........#","#.............#.....#........#","#.............#.....#........#","#.............d.....d........#","#.............#.....#.......N#","#.............#.....#........#",
 "#####d#########.....#####d####","#.............#.....#........#","#.............#.....#........#","#.............d.....#........#","#.............#.....#........#","#.............#.....#........#","################...###########"],
 ("첫째 옥","The First Gaol"),3,3.4,"paver",
 props=[["straw_pile","a",1,1,W],["water_bucket","empty",4,1],["straw_pile","b",9,1,W],["water_bucket","toppled",6,4,W],["straw_scatter","dung",12,3,W],["bones","scatter_a",11,4,W],["straw_pile","a",19,1,W],["water_bucket","empty",16,4],["straw_pile","b",24,1,W],["blanket","folded",22,2,W],
  ["key_rack","few",3,11],["desk","cluttered",7,13],["chair","s",7,12],["weapon_rack","half",12,11],["barrel","water",1,16],["bench","base",10,16],
  ["long_table","empty",4,20],["bench","base",4,21],["bench","base",4,19],["barrel","stack",12,22],["crate","stack",1,22],["keg_rack","empty",10,18],
  ["crate","stack",22,11],["crate","broken",23,16],["barrel","broken",27,12],["rope_coil","stack",21,16],["shrine_altar","plain",24,22],["pew","short",22,19],["pew","short",26,19],["statue_robed","weeping",27,22],
  ["puddle","small",8,8,W],["drag_marks","a",20,8,W],["mud_stain","wet",17,20,W],["cobweb","corner_l",26,1,W]],
 zones=[{"id":"guard_post","rect":[1,11,13,12]},{"id":"first_gaol","rect":[1,1,28,9]},{"id":"gate_hall","rect":[15,10,5,14]},{"id":"gaol_store","rect":[21,11,8,12]}],
 light_sources=[L("lamp_corr_w",5,6,2,4),L("lamp_corr_e",24,6,2,4),L("lamp_hall",15,17,2,4),L("lamp_post",12,14,2,4),L("lamp_mess",7,18,2,3),L("votive_gaol",21,22,1,2)],
 objects=[door("cell_havel",[2,5],15,"lg_cell_keys","iron_barred"),door("cell_siena",[7,5],15,"lg_cell_keys","iron_barred"),door("cell_empty",[12,5],10,"lg_cell_keys","iron_barred"),door("cell_pavel",[17,5],15,"lg_cell_keys","iron_barred"),door("cell_miro",[22,5],15,"lg_cell_keys","iron_barred"),
  door("post_door",[14,14],0,art="wood_unlocked"),door("store_door",[20,14],15,"lg_cell_keys"),
  lamp("lamp_corr_w",[5,6]),lamp("lamp_corr_e",[24,6]),lamp("lamp_hall",[15,17]),lamp("lamp_post",[12,14]),lamp("lamp_mess",[7,18]),
  shackle("havel",[4,3]),shackle("siena",[9,3],["!lg_riot"]),shackle("pavel",[19,3],["!lg_riot"]),shackle("miro",[21,4]),
  {"id":"key_board","cell":[4,11],"material":"wood","hp":10,"ac":13,"blocks_movement":True,"art":"key_rack.full","loot":{"lg_cell_keys":1}},
  lever("master_bar",[1,12],("큰 빗장 감기 — 감방 문이 한꺼번에 열린다","Wind back the master bar — every cell opens at once"),[{"door":[2,5],"do":"open","storey":0},{"door":[7,5],"do":"open","storey":0},{"door":[17,5],"do":"open","storey":0},{"door":[22,5],"do":"open","storey":0},{"flag":"lg_riot","do":"on","note":T("쇠문이 한꺼번에 열린다. 복도가 고함으로 찬다","The iron doors swing wide together, and the corridor fills with shouting")}],off="winch.idle",on="winch.turned2"),
  chest("store_chest",[28,18],15,{"gold":90,"potion_of_greater_healing":1,"holy_water":2}),crate("mess_crate",[2,18],{"white_bread":3,"gold":14}),crate("store_crate",[22,13],{"supply_pack":1,"oil_flask":2})],
 examines=[ex("gaol_register",[8,13],"int","investigation",12,T("죄수 명부","The Prisoners' Register"),
   T("이름 옆마다 죄목이 적혀 있다. 하벨, 문을 닫으라는 명을 거스름. 시에나, 금지된 노래. 파벨, 저녁이 길다고 말함. 미로, 편지를 나름. 도르나, 판결문을 베낌(이 층 위). 베라, 등불을 껐음(이 층 아래). 파벨의 줄에만 잉크 색이 다르다. 나중에 써 넣은 이름이다.","A crime stands beside every name. Havel: refused an order to shut a gate. Siena: a forbidden song. Pavel: said the evening was long. Miro: carried letters. Dorna: copied a verdict (floor above). Vera: put out a lamp (floor below). Only Pavel's line is in a different ink. Someone added that name later."),
   T("이름 옆마다 죄목이 적혀 있다. 하벨, 시에나, 파벨, 미로. 위층에 도르나. 아래층에 베라. 여섯이다.","A crime stands beside every name. Havel, Siena, Pavel, Miro. Dorna on the floor above, Vera below. Six in all."),unlock=["lg_register","lg_pavel_ink"]),
  ex("cell_tally",[13,1],"wis","insight",13,T("빈 감방의 벽","The Empty Cell's Wall"),
   T("날을 세는 금이 벽을 채웠다. 스무 개째에서 멈췄다. 십오 년이 지났는데 스무 밤이다. 햇빛이 한 번도 든 적 없는 곳이라 저녁도 반만 들어왔다. 여기 갇힌 사람들은 멈춘 것이 아니라 느려졌다. 벽 밑의 돌 하나는 새로 끼운 것이다.","Marks for the days cover the wall, and stop at twenty. Fifteen years have passed, and here it has been twenty nights. No sun ever reached this place, so the evening only half came in. The people here didn't stop. They slowed. One stone at the foot of the wall was set back not long ago."),
   T("날을 세는 금이 벽에 스무 개 있다. 십오 년이 지났는데 스무 밤이다.","There are twenty marks on the wall. Fifteen years outside, twenty nights in here."),unlock=["lg_slow_time"])])
f1["examines"][0]["fail"]["unlock"]=["lg_register"]; f1["examines"][1]["fail"]["unlock"]=["lg_slow_time"]
# ── 2층: 심문실·간수장 방·막사 ──
f2=S(["##############################","#..........#............#....#","#..........#............#....#","#..........#............#...N#"]+["#..........#............#....#"]*5+["#####d############d########d##"]+["#............................#"]*4+["######d##########d############"]+["#............#...............#"]*8+["##############################"],
 ("심문실과 간수장의 방","The Question Room and the Warden's Office"),3,3.4,"floorboard",
 props=[["brazier","embers",8,2],["chair","s",3,4],["desk","broken",6,6],["bones","crossed",9,7,W],["water_bucket","full",2,6],["ironware_heap","chains",1,1],
  ["desk","cluttered",18,3],["armchair","s",18,2],["bookshelf_tall","full",13,1],["bookshelf_tall","half",14,1],["cabinet","closed",22,1],["lantern","broken",21,7,W],["papers","stack",16,6,W],
  ["bunk_bed","made",2,16],["bunk_bed","messy",5,16],["bunk_bed","made",8,16],["bunk_bed","made",2,20],["bunk_bed","messy",5,20],["weapon_rack","full",11,22],
  ["bookshelf","empty",14,15],["bookshelf","broken",15,15],["bookshelf","half",24,15],["bookshelf","empty",25,15],["long_table","empty",20,18],["bench","base",20,20],["papers","b",23,19,W],["statue","headless",15,18],["books","scattered",26,18,W],["bench","base",16,21],["crate","stack",27,16],["barrel","intact",27,21],["banner_hanging","torn",20,15,W],["papers","a",20,11,W],["cobweb","corner_r",28,10,W]],
 zones=[{"id":"question_room","rect":[1,1,10,8]},{"id":"warden_office","rect":[12,1,12,8]},{"id":"gaol_upper","rect":[1,10,28,13]},{"id":"gaol_upper","rect":[25,1,4,8]}],
 light_sources=[L("ember_question",8,2,1,3),L("lamp_office",20,3,3,4),L("lamp_upper",14,10,2,4),L("lamp_barrack",9,19,1,3)],
 objects=[lamp("lamp_upper",[14,10]),lamp("lamp_barrack",[9,19]),door("question_door",[5,9],15,"lg_cell_keys"),door("office_door",[18,9],0,art="wood_unlocked"),
  shackle("dorna",[4,5]),
  chest("warden_chest",[13,7],20,{"gold":160,"potion_of_superior_healing":1,"lantern_glass":1}),crate("barrack_crate",[12,16],{"potion_of_healing":2,"gold":26})],
 examines=[ex("ash_brazier",[8,3],"int","investigation",12,T("심문실 화로","The Question Room Brazier"),
   T("재 속에 종이가 반쪽 남았다. 태우려다 그만둔 것이다. 불에 넣은 손이 도로 꺼냈다. 「…왕은 백성의 끝을 세금이라 부를 수 없다. 이에 본 법정은」 거기서 찢겼다. 뒷면에 엄지 자국이 있다. 간수장의 장갑 자국이다.","Half a page survives in the ash. Someone began to burn it and stopped. The hand that put it in the fire took it out again. \"...a king may not call his people's endings a tax. This court therefore\" and there it is torn. On the back is a thumbprint from a gaoler's glove."),
   T("재 속에 종이가 반쪽 남았다. 「…왕은 백성의 끝을 세금이라 부를 수 없다. 이에 본 법정은」 거기서 찢겼다.","Half a page survives in the ash. \"...a king may not call his people's endings a tax. This court therefore\" and there it is torn."),unlock=["lg_half"]),
  ex("warden_desk",[17,3],"dex","sleight_of_hand",15,T("간수장의 서랍","The Warden's Drawer"),
   T("소리 없이 서랍이 열린다. 작은 열쇠가 하나 있다. 꼬리표에 「아홉 가운데 일곱째」라고 적혀 있다. 그 밑에 왕의 명령서가 접혀 있다. 「판사는 살려 두어라. 죽이면 그 말이 옳은 것이 된다.」","The drawer slides open without a sound. Inside is a small key, tagged \"Seventh of nine.\" Beneath it lies a folded order from the king: \"Keep the judge alive. A dead judge is a judge proven right.\""),
   T("서랍이 삐걱거린다. 손에 잡히는 대로 접힌 종이만 꺼냈다. 왕의 명령서다. 「판사는 살려 두어라.」 열쇠 꼬리표가 안쪽에서 짤랑거렸다.","The drawer creaks, and you take only what your hand lands on: a folded order from the king. \"Keep the judge alive.\" Somewhere at the back, a key tag clinks."),unlock=["lg_key_seven","lg_royal_order"])])
f2["examines"][0]["fail"]["unlock"]=["lg_half"]; f2["examines"][1]["fail"]["unlock"]=["lg_royal_order"]
# ── 지하: 물 감옥·증거 보관실(아홉 자물쇠) ──
A2="#"+"2"*28+"#"; pit="#22222"+"."*15+"22222222#"
fc=S(["##############################"]+["#222222222#222222222222222222#"]*2+["#222222222d222222222222222222#"]+["#222222222#222222222222222222#"]*2+["#222122222#222222222222222222#","#####################d########","#222"+"1"+"2"*24+"#",A2,pit,pit,"#22222"+"."*15+"12222222#","#22222"+"."*15+"12222222#",pit,"#22222"+"."*15+"2222222U#",pit,A2,"###d####################d#####"]+["#22222#2222222222222222222222#"]*4+["##############################"],
 ("물 감옥","The Water Gaol"),3,3.4,"paver",heights={"U":2,"d":2},
 props=[["chest","empty",2,5],["crate","stack",8,6],["bookshelf_tall","half",6,1],["statue","ruined",8,1],["papers","b",4,4,W],["display_cabinet","broken",1,3],
  ["bookshelf_tall","empty",12,1],["bookshelf_tall","half",13,1],["desk","intact",25,2],["papers","stack",24,4,W],
  ["bars","panel",9,12],["bars","rusty",10,12],["bars","bent",9,15],["skeleton_chained","base",13,11],["puddle","large",12,14,W],["puddle","murky",17,12,W],["bones","ribcage",18,14,W],["drain_grate","clogged",15,13,W],
  ["barrel","broken",23,9],["water_bucket","toppled",26,12,W],["straw_pile","a",1,21,W],["bones","scatter_b",5,19,W],["crate","broken",12,21],["barrel","toppled",17,20,W],["rubble","small",22,19,W],["rubble","large_b",9,19]],
 zones=[{"id":"evidence_vault","rect":[1,1,9,6]},{"id":"nine_locks","rect":[11,1,18,6]},{"id":"water_gaol","rect":[1,8,28,10]},{"id":"last_cell","rect":[1,19,5,4]},{"id":"deep_passage","rect":[7,19,22,4]}],
 light_sources=[L("lamp_nine",20,1,2,4),L("lamp_vault",5,1,1,3),L("water_glim",13,13,1,4),L("lamp_landing",27,17,1,3),L("deep_glim",16,22,1,3),L("lamp_last",2,22,1,2)],
 objects=[door("vault_door",[10,3],25,"","iron_barred"),door("last_door",[3,18],0,"","iron_unbarred"),door("deep_door",[24,18],15,"lg_cell_keys"),
  lock(1,[13,6],["dex","sleight_of_hand",14]),lock(2,[15,6],["dex","sleight_of_hand",17]),lock(3,[17,6],["str","athletics",16]),lock(4,[19,6],["int","arcana",15]),lock(5,[23,6],["int","history",14]),lock(6,[25,6],["wis","perception",15]),
  lock(7,[15,1],req=["lg_key_seven"]),lock(8,[18,1],req=["lg_wax_mold"]),lock(9,[22,1],req=["lg_taul_wire"]),
  chest("royal_seizures",[3,1],0,{"day_counter":1,"gold":240,"potion_of_superior_healing":1}),
  lever("water_valve",[4,9],("물 빼기 — 물 밑의 것들도 드러난다","Drain the cells — and whatever is lying in them"),[{"flag":"lg_water_dry","do":"on","note":T("검은 물이 돌아 내려간다. 바닥에서 여럿이 일어선다","Black water spins away. On the floor beneath it, several shapes stand up")}],off="valve_wheel.idle",on="valve_wheel.turned"),
  shackle("vera",[8,13]),
  crate("deep_crate",[27,22],{"supply_pack":1,"potion_of_greater_healing":1})],
 secrets=[{"id":"vault_backdoor","cell":[4,7],"dc_find":17,"door":True}],
 examines=[ex("seal_press",[2,3],"int","investigation",12,T("압수품 선반","The Shelf of Seizures"),
   T("왕이 빼앗은 물건에 꼬리표가 달려 있다. 아이의 해시계. 종 없는 종틀. 새벽을 그린 그림. 맨 끝에 법정의 인장이 있다. 「하스트 판사. 돌려주지 말 것.」 아직 인주가 묻어 있다.","Everything the king took has a tag. A child's sundial. A bell frame with no bell. A painting of dawn. At the end is the seal of a court: \"Judge Hast. Not to be returned.\" There is still wax on it."),
   T("왕이 빼앗은 물건에 꼬리표가 달려 있다. 맨 끝에 법정의 인장이 있다. 「하스트 판사. 돌려주지 말 것.」","Everything the king took has a tag. At the end is the seal of a court: \"Judge Hast. Not to be returned.\""),unlock=["lg_seal"]),
  ex("last_door_words",[4,17],"wis","insight",13,T("문에 새긴 글","Words Cut into a Door"),
   T("「열지 마시오.」 안쪽에서 새긴 글이다. 글자가 문을 뚫고 나왔다. 문에는 자물쇠가 없다. 십오 년 동안 잠긴 적이 없는 문이다. 안에 있는 사람이 나오지 않았을 뿐이다.","\"Do not open.\" The words were cut from the inside, so deep that they came through. There is no lock on this door. In fifteen years it was never locked. Whoever is inside simply never came out."),
   T("「열지 마시오.」 안쪽에서 새긴 글이다. 글자가 문을 뚫고 나왔다.","\"Do not open.\" The words were cut from the inside, so deep that they came through."),unlock=["lg_last_words"])])
fc["examines"][0]["fail"]["unlock"]=["lg_seal"]; fc["examines"][1]["fail"]["unlock"]=["lg_last_words"]
for s in(f1,f2,fc): NOCAMP(s,s["rows"])
r.house(G,[18,4],2,[f1,f2],"keep","stone",{"type":"flat","key":"slate","rise":0.2},fc,"옥사 — 1층 첫째 옥(감방 다섯·초소·큰 빗장), 2층 심문실·간수장 방·막사, 지하 증거 보관실(아홉 자물쇠)·물 감옥·마지막 문")
# 레버의 문 칸(도면 안) → 1층은 집 자리만큼 옮긴다
for o in f1["objects"]:
    for l in o.get("lever",{}).get("links",[]):
        if "door" in l: l["door"]=[18+l["door"][0],4+l["door"][1]]; l.pop("storey",None)
A=r.at
# ── 땅 ──
r.pre=[{"type":"fill","material":"stone","floor":"ground_rock","height":9},
 reg("우물 바닥과 옥문 앞마당",[[4,38],[6,34],[11,31],[17,29],[49,28],[49,40],[43,42],[34,41],[24,42],[17,46],[9,47],[4,44]],2,"floor_old","stone","cliff",0.6),
 rect("큰 배수로 바닥",50,1,63,42,2,"floor_cobble","stone","cliff")]
r.layers=[
 rect("옥사 터",17,3,48,28,2,"floor_flag"),
 reg("서쪽 벼랑 턱",[[12,8],[15,1],[36,1],[36,4],[18,4],[17.5,30],[12,31]],5,"ground_rock","stone","cliff",0.2),
 rect("옥사 자리",18,4,47,27,2,"floor_flag"),
 rect("배수로 물길",56,1,59,42,0,"ground_mud","earth","cliff"),
 {"type":"river","note_ko":"큰 배수로 물","points":[[58,42],[58,1]],"width":[3,3],"deep_width":0,"bank":"earth","bank_floor":"ground_mud","material":"earth","floor":"ground_mud","height":0},
 rect("배수로 다리 북",55,16,60,17,2,"floorboard","wood","none"),rect("배수로 다리 남",55,32,60,33,2,"floorboard","wood","none"),
 rect("마당 칸막이 바위",49,28,49,42,9,"ground_rock","stone","cliff"),rect("배수로 쪽문 터",49,34,49,34,2,"floor_flag"),
 rect("수문 벽",50,7,63,7,7,"floor_old","stone","cliff"),rect("수문 터",53,7,53,7,2,"floor_flag"),
 wallrow("맵 테두리",[[0,0],[W0-1,0],[W0-1,H0-1],[0,H0-1],[0,0]]),
 {"type":"flags","note_ko":"옥에서는 긴 휴식을 못 한다","points":[[0,0],[260,0],[260,H0],[0,H0]],"flags":["no_camp"]},
 {"type":"light","note_ko":"물 없는 우물 위의 저녁빛","points":[[6,38],[11,38],[11,43],[6,43]],"light":"dim"},
 {"type":"light","note_ko":"수문 밖 저녁빛","points":[[50,1],[64,1],[64,7],[50,7]],"light":"dim"},
 litter("옥 바닥 찌꺼기",[["gravel",4,"sparse"],["rubble",2,"small"],["puddle",3,"small"],["puddle",2,"medium"],["bones",1,"scatter_a"]],0.05,R(1,1,63,47),("floorboard","ground_mud"))]
r.party(8,42); r.entry("well_entry",9,41); r.entry("lightless_gaol_entry",9,41)
r.exit([[6,39],[6,40]],"calledan","lightless_gaol_entry","밧줄로 우물 위에","Up the rope to the tower yard")
r.exit([[x,1] for x in(51,52,53,54)],"calledan","lightless_drain_entry","배수로 밖, 칼레단 거리로","Out of the drain, into Calledan",when=["lg_gate_up"])
r.link([13,34],[14,29],"ladder",("무너진 비계를 타고 벼랑 턱에","Up the broken scaffold to the ledge"),("비계를 타고 우물 바닥에","Down the scaffold to the well floor"))
r.link([31,3],A(G,0,[13,3]),"cave",("벽 틈으로 빈 감방에","Through the crack into an empty cell"),("벽 틈으로 벼랑 턱에","Through the crack to the ledge"),art_a="cracked_wall.broken",art_b="cracked_wall.loose")
r.link([16,18],A(G,1,[1,11]),"ladder",("물받이를 타고 2층 환기구에","Up the gutter to the second-floor vent"),("환기구로 벼랑 턱에","Out the vent to the ledge"))
r.link(A(G,-1,[27,20]),hast(3,12),"ladder",("깊은 독방으로 내려가기","Down to the deep cell"),("물 감옥 뒷길로 오르기","Up to the passage behind the water gaol"),art_a="pit_trap.empty")
r.link(A(G,-1,[8,21]),[51,38],"cave",("토사 물길로 배수로에","Through the silt pipe to the drain"),("토사 물길로 물 감옥에","Through the silt pipe to the water gaol"),art_a="drain_grate.open",art_b="drain_grate.open",bar={"flag":"lg_pipe_open","end":"b","text":T("안쪽에서 쇠살이 물려 있다. 물 감옥 쪽에서 밀어야 열린다.","The grate is wedged from within. It will only open from the water gaol side."),"open":T("쇠살을 밀어냈다 — 이제 배수로와 물 감옥이 이어졌다","You push the grate free. The drain and the water gaol are joined now")})
# ── 물·구역 ──
r.add("floods",{"id":"lg_cells","note_ko":"물 감옥 — 감방 바닥","dry":["lg_water_dry"],"cells":[A(G,-1,[x,y]) for y in range(10,17) for x in range(6,21)]})
r.zone("well_bottom",[4,37],[11,32],[17,33],[17,46],[9,47],[4,44],name=("우물 바닥","The Bottom of the Well"),size="small")
r.zone("gaol_yard",r=(18,28,48,41),name=("옥문 앞마당","The Gaol Yard"),size="small",reward="combat_close_booster")
r.zone("wall_ledge",[12,8],[15,1],[36,1],[36,4],[18,4],[17.9,30],[12,31])
r.zone("storm_drain",r=(50,8,63,42),name=("큰 배수로","The Storm Drain"),size="medium",reward="combat_close_main")
r.zone("outfall",r=(50,1,63,6))
r.meta("first_gaol",("첫째 옥","The First Gaol"),"medium","combat_close_major"); r.meta("water_gaol",("물 감옥","The Water Gaol"),"medium","combat_close_major"); r.meta("warden_office",("간수장의 방","The Warden's Office"),"small","combat_close_major"); r.meta("evidence_vault",("왕의 압수품","The King's Seizures"),"medium"); r.meta("last_cell",("마지막 문","The Last Door"),"small")
WARN=T("…어둠이 움직였다. 거기 누구냐. 등불을 들어라.","...Something moved. Who goes there? Raise your lamp.")
for z,f in(("gaol_yard","lg_yard"),("gate_hall","lg_block"),("first_gaol","lg_block"),("guard_post","lg_block"),("gaol_upper","lg_upper"),("warden_office","lg_upper")): r.add("private_zones",{"zone":z,"faction":f,"allow":["lg_pass|lg_dealt"],"warn":WARN,"grace":2})
PURSUE=T("사슬 끄는 소리가 뒤에서 온다 — 네 라운드를 버티거나 수문 밖으로 달려라","Chains drag up the tunnel behind you. Hold four rounds, or run for the gate")
r.add("holds",{"zone":"storm_drain","rounds":4,"faction":"lg_pursuit","when":["lg_gate_up"],"set":["lg_held"],"sign":PURSUE,"text":T("마지막 사람이 수문을 빠져나갔다. 등불들이 멈칫하더니 돌아선다","The last of them is through the gate. The lamps falter, then turn back")})
r.add("escapes",{"zone":"storm_drain","faction":"lg_pursuit","set":["lg_fled"]})
r.add("allies",{"zone":"storm_drain","faction":"lg_taul","when":["lg_taul_oath"]},{"zone":"storm_drain","faction":"lg_freed_fighter","when":["lg_free_havel"]})
r.add("collapses",{"id":"drain_vault","cells":[[x,y] for y in(24,25) for x in(51,52,53,54)],"drop":1,"note_ko":"수문을 감으면 서쪽 둑길이 내려앉는다"})
r.add("flag_effects",{"flag":"lg_gate_up","effects":[{"type":"mark","cell":[53,3],"text":T("열린 수문","The open gate")}]},{"flag":"lg_vault_open","effects":[{"type":"unlock","object":"vault_door"}]},
 {"flag":"lg_dealt","effects":[{"type":"unlock","object":o} for o in("cell_havel","cell_siena","cell_empty","cell_pavel","cell_miro","store_door","question_door","deep_door","drain_wicket")]},{"flag":"lg_gate_up","effects":[{"type":"unlock","object":"storm_gate"}]},
 {"flag":"lg_register","effects":[{"type":"mark","cell":A(G,1,[5,9]),"text":T("심문실 — 도르나","The question room: Dorna")},{"type":"mark","cell":A(G,-1,[8,13]),"text":T("물 감옥 — 베라","The water gaol: Vera")}]},
 {"flag":"lg_drain_known","effects":[{"type":"mark","object":"storm_winch","text":T("배수로 수문 감개","The storm gate winch")}]})
r.way("lg_well",[10,43],"우물 바닥","The Bottom of the Well"); r.way("lg_drain",[52,40],"큰 배수로","The Storm Drain")
# ── 바깥 장치 ──
r.add("objects",door("drain_wicket",[49,34],20,"lg_cell_keys"),
 {**door("storm_gate",[53,7],25,""),"lock":{"dc":25,"key":"","locked":True}},
 lever("storm_winch",[61,33],("수문 감기 — 온 옥이 듣는다","Raise the storm gate — the whole gaol will hear"),[{"door":[53,7],"do":"open"},{"collapse":"drain_vault"},{"flag":"lg_gate_up","do":"on","note":T("쇠수문이 비명을 지르며 오른다. 바람이 들어온다","The iron gate shrieks upward, and wind comes in")}],off="winch.idle",on="winch.turned2",requires=["lg_saved_1|lg_drain_known"]),
 lamp("lamp_yard_w",[27,31]),lamp("lamp_yard_e",[41,31]),
 crate("yard_crate",[46,39],{"supply_pack":1,"gold":18}),crate("ledge_crate",[14,12],{"potion_of_greater_healing":1,"arrow_of_darkness":3}),
 chest("drain_chest",[62,10],15,{"gold":70,"potion_of_greater_healing":1}))
r.add("examines",
 ex("well_rope",[7,40],"wis","perception",11,T("우물 벽의 자국","Marks on the Well Wall"),
  T("손바닥으로 두드린 자국이 벽을 따라 번들거린다. 세 번, 쉬고, 세 번. 소리가 위로 가라고 여기까지 나온 사람이 있다. 그리고 다시 돌아갔다. 도로 들어가야만 했던 까닭이 있었다.","Palms have worn the wall smooth. Three knocks, a pause, three more. Someone came this far out so that the sound would carry up. And then they went back in. They had a reason to go back."),
  T("손바닥으로 두드린 자국이 벽을 따라 번들거린다. 세 번, 쉬고, 세 번.","Palms have worn the wall smooth. Three knocks, a pause, three more."),unlock=["lg_knock_marks"]),
 ex("ledge_soot",[29,2],"wis","survival",13,T("벼랑 턱의 그을음 없는 돌","Clean Stone on the Ledge"),
  T("다른 돌은 모두 등불 그을음이 앉았는데 이 틈의 둘레만 깨끗하다. 어깨로 문지른 자국이다. 누가 드나들었다. 안쪽에서 짚 냄새가 난다. 감방이다.","Every other stone here is black with lamp soot, but the edges of this crack are clean, rubbed so by someone's shoulders. A smell of straw comes from inside. It opens into a cell."),
  T("바위 틈에서 짚 냄새가 난다. 안쪽이 비어 있다.","A smell of straw comes from the crack. There is a hollow behind it."),unlock=["lg_crack"]),
 ex("gate_dead",[54,9],"wis","medicine",12,T("수문 앞의 뼈","Bones at the Gate"),
  T("여덟 사람이다. 수문까지 와서 죽었다. 손가락뼈가 쇠살 사이로 나가 있다. 감개는 물 건너에 있다. 누군가 남아서 감아야 문이 열린다. 여덟 가운데 아무도 남겠다고 하지 않았거나, 모두 남겠다고 했다.","Eight people. They died within reach of the gate, with their finger bones through the bars. The winch is across the water. Someone has to stay behind and turn it. Either none of the eight would stay, or all of them offered to."),
  T("여덟 사람이다. 수문까지 와서 죽었다. 감개는 물 건너에 있다.","Eight people. They died within reach of the gate. The winch is across the water."),unlock=["lg_drain_known"]))
# ── 사람 ──
HAVEL=look("#b88860","#4a4440","#5a5450",None,["glove_left"],"#8a4a2a"); SIENA=look("#e0b898","#a07040","#5a4a6a","hair_long",["scarf"],"#c8a03a"); PAVEL=look("#d0a888","#8a8074","#8a7a5a",None,["shawl"],"#c8b890"); MIRO=look("#c8a080","#2e241c","#4a5a6a","hair_messy",["scarf"],"#a84038")
DORNA=look("#a87850","#3a2a1e","#3e4a5a","hair_bun",["shawl"],"#9a8a6a"); VERA=look("#8a6040","#c8c0b0","#3a3a44","hair_braid",["glove_left"],"#6a7a8a"); ROEN=look("#c09070","#e0dcd0","#2a2430","hair_long",["stole"],"#a8864a"); TAUL=look("#7a5a40","#2a2420","#3a2a26",None,["glove_left"],"#5a2a22")
NAMES={"havel":("재망토 하벨","Havel of the Ashcloaks"),"siena":("노래꾼 시에나","Siena the Singer"),"pavel":("빵장수 파벨","Pavel the Baker"),"miro":("심부름꾼 미로","Miro the Runner"),"dorna":("서기 도르나","Dorna the Clerk"),"vera":("등지기 베라","Vera the Lamp-Keeper")}
LOOKS=dict(havel=HAVEL,siena=SIENA,pavel=PAVEL,miro=MIRO,dorna=DORNA,vera=VERA)
CELL={"havel":A(G,0,[2,2]),"siena":A(G,0,[8,2]),"pavel":A(G,0,[18,2]),"miro":A(G,0,[23,3]),"dorna":A(G,1,[3,5]),"vera":A(G,-1,[8,12])}
WAIT={"siena":[51,11],"pavel":[54,12],"miro":[52,12],"dorna":[51,13],"vera":[54,10]}
for k,c in CELL.items():
    r.npc(k,c,"lg_"+k,NAMES[k],LOOKS[k],story="lg_"+k,faction="lg_prisoners",when=["!lg_free_"+k]+(["!lg_riot"] if k in("siena","pavel") else [])+(["lg_water_dry"] if k=="vera" else []))
    if k in WAIT: r.npc(k+"_wait",WAIT[k],"lg_waiting",NAMES[k],LOOKS[k],story="lg_"+k,faction="lg_prisoners",f=(0,1),when=["lg_free_"+k,"!lg_gate_up"])
r.npc("havel_wait",[53,14],"lg_waiting",NAMES["havel"],{**HAVEL,"weapon":"longsword"},"ashcloak_veteran",story="lg_havel",faction="lg_freed_fighter",when=["lg_free_havel","!lg_held","!lg_fled"])
for k in("siena","pavel"): r.fig(k+"_lost",{"siena":A(G,0,[7,7]),"pavel":A(G,0,[17,8])}[k],LOOKS[k],(0,1),("death",1.0),when=["lg_riot","!lg_free_"+k])
r.npc("roen",hast(20,7),"lg_roen",("판사 로엔 하스트","Judge Roen Hast"),ROEN,story="lg_roen",faction="lg_judge",when=["!lg_judge_free"])
r.npc("roen_wait",[52,10],"lg_waiting",("판사 로엔 하스트","Judge Roen Hast"),ROEN,story="lg_roen",faction="lg_judge",when=["lg_judge_free","!lg_gate_up"])
r.npc("taul",A(G,-1,[3,21]),"lg_taul",("형리 타울","Taul the Headsman"),None,"lg_taul",story="lg_taul",faction="lg_taul",f=(0,-1),when=["!lg_taul_oath","!lg_taul_wild","!lg_taul_ended"])
r.npc("taul_ally",[54,15],"lg_taul_oath",("형리 타울","Taul the Headsman"),None,"lg_taul",story="lg_taul",faction="lg_taul",when=["lg_taul_oath","!lg_held","!lg_fled"])
r.foe("taul_wild",[61,20],"lg_taul","lg_pursuit",(-1,0),story_id="lg_taul",death_flags=["lg_taul_down"],when=["lg_taul_wild","lg_gate_up","!lg_held","!lg_fled","!dead_lg_taul"])
# ── 간수들(중립 — 등불을 들고 돈다. 암시야가 없다) ──
def guard(i,c,m,fac,f=(0,1),patrol=None,when=None,dlg="lg_turnkey",light=True,**k):
    r.d["spawns"].append({"id":i,"cell":c,"monster":m,"team":"neutral","faction":fac,"facing":list(f),"dialogue":dlg,**({"patrol":patrol} if patrol else {}),**({"light":{"bright":2,"dim":2}} if light else {}),**({"when":when} if when else {}),**k})
Q=["!lg_riot","!lg_gate_up"]
guard("yard_a",[24,33],"lg_turnkey","lg_yard",(1,0),[[24,33],[24,39],[31,39],[31,33]],["!lg_gate_up"])
guard("yard_b",[44,36],"lg_turnkey","lg_yard",(-1,0),[[44,36],[37,39],[37,32],[44,31]],["!lg_gate_up"])
guard("yard_c",[35,29],"lg_chainman","lg_yard",(0,1),None,["!lg_gate_up"])
guard("block_a",A(G,0,[3,7]),"lg_turnkey","lg_block",(1,0),[A(G,0,[3,7]),A(G,0,[14,7])],Q)
guard("block_b",A(G,0,[26,8]),"lg_turnkey","lg_block",(-1,0),[A(G,0,[26,8]),A(G,0,[16,8])],Q)
guard("post_a",A(G,0,[6,14]),"lg_turnkey","lg_block",(1,0),None,Q)
guard("post_b",A(G,0,[9,12]),"lg_chainman","lg_block",(-1,0),None,Q)
guard("upper_a",A(G,1,[6,11]),"lg_turnkey","lg_upper",(1,0),[A(G,1,[6,11]),A(G,1,[22,11])],Q)
guard("upper_b",A(G,1,[14,3]),"lg_turnkey","lg_upper",(0,1),None,["!lg_gate_up"])
guard("bask",A(G,1,[19,5]),"lg_bask","lg_upper",(0,1),None,["!lg_gate_up"],"lg_bask",story_id="lg_bask",name=T("간수장 바스크","Warden Bask"))
r.d["spawns"][-1]["when"].append("!dead_lg_bask")
for i,(c,m) in enumerate((([3,7],"lg_turnkey"),([13,8],"lg_turnkey"),([25,7],"lg_turnkey"),([17,9],"lg_chainman"))): r.foe("riot_%d"%i,A(G,0,c),m,"lg_riot",(0,1),when=["lg_riot","!lg_gate_up"],light={"bright":2,"dim":2})
for i,c in enumerate(([11,11],[17,11],[12,15],[18,15])): r.foe("water_%d"%i,A(G,-1,c),"lg_drowned_convict","lg_water",(0,-1),when=["lg_water_dry"])
CH=["lg_gate_up","!lg_dealt","!lg_held","!lg_fled"]
r.foe("bask_chase",[52,34],"lg_bask","lg_pursuit",(0,-1),when=CH+["!dead_lg_bask"],story_id="lg_bask",light={"bright":3,"dim":4})
for i,(c,m) in enumerate((([51,36],"lg_turnkey"),([54,36],"lg_turnkey"),([53,38],"lg_chainman"),([52,39],"lg_turnkey"))): r.foe("chase_%d"%i,c,m,"lg_pursuit",(0,-1),when=CH,light={"bright":2,"dim":2})
for i,c in enumerate(([62,14],[61,12])): r.foe("betray_%d"%i,c,"lg_turnkey","lg_pursuit",(-1,0),when=CH+["lg_free_pavel","!lg_pavel_turned"],light={"bright":2,"dim":2})
# ── 소품 ──
r.solid(("well","broken",5,41),("rope_coil","stack",10,38),("crate","broken",13,43),("barrel","broken",12,45),("mine_support","sagging",12,33),("street_lamp","unlit",20,31),("street_lamp","bent",47,30),("statue_robed","weeping",32,30),("statue_robed","weeping",38,30),("weapon_rack","half",30,36),("cart","broken",40,39),("barrel","stack",21,38),("bench","base",33,39),("crate","stack",45,33),
 ("bars","panel",51,8),("bars","panel",52,8),("bars","rusty",54,8),("bars","rusty",55,8),("winch","idle",62,34),("barrel","broken",61,38),("crate","broken",62,26),("mine_support","sagging",51,21),("mine_support","collapsed",61,24),("rubble","large_b",62,17),
 *[{"id":i,"v":v,"at":hast(*c)} for i,v,c in(("desk","cluttered",(20,9)),("bookshelf_tall","half",(15,6)),("bookshelf_tall","empty",(16,6)),("bed","bare",(22,12)),("chair","s",(22,8)),("bars","rusty",(13,9)),("bars","panel",(13,14)),("mine_support","sagging",(8,9)))])
r.walk(("bones","pile",53,9),("skull","pair",51,9),("bones","crossed",54,9),("puddle","large",8,39),("puddle","medium",10,41),("footprints","wet",15,36),("lantern","broken",36,34),("bones","scatter_a",28,40),("drag_marks","a",35,31),
 *[{"id":i,"v":v,"at":hast(*c)} for i,v,c in(("papers","stack",(18,8)),("papers","a",(17,11)),("papers","b",(15,12)),("candles","stubs",(21,10)),("books","scattered",(18,13)),("bones","scatter_a",(5,13)))])
r.add("light_sources",L("lamp_yard_w",27,31,2,4),L("lamp_yard_e",41,31,2,4),L("lamp_gate",35,28,1,3),L("well_light",8,40,1,4),L("drain_light",53,5,2,6),L("drain_glim",60,16,1,3),L("gate_glim",52,11,1,4),L("drain_glim_b",61,34,1,4),L("drain_glim_c",53,37,1,3),L("roen_candle",*hast(20,8),3,4),L("roen_mouth",*hast(4,12),1,3))
r.write()
# ── 칼레단 이음 ── 서문 탑 마당의 마른 우물(탑 북쪽 — 더 남쪽은 높은 탑 지붕에 가린다), 광장의 얼굴들
SQ={"havel":[67,79],"siena":[72,81],"miro":[62,78],"dorna":[87,80],"vera":[84,81],"pavel":[90,78]}
faces=[]
for k,c in SQ.items():
    w={"pavel":["lg_pavel_turned"],"vera":["!lg_fled"],"havel":["!dead_lg_havel"]}.get(k,[])
    faces.append({"id":"lg_face_"+k,"cell":c,"monster":"commoner","team":"neutral","faction":"lg_faces","facing":[0,-1],"dialogue":"lg_face_"+k,"name":T(*NAMES[k]),"look":LOOKS[k],"when":["lg_home","lg_free_"+k]+w})
faces.append({"id":"lg_face_roen","cell":[76,81],"monster":"commoner","team":"neutral","faction":"lg_faces","facing":[0,-1],"dialogue":"lg_face_roen","name":T("판사 로엔 하스트","Judge Roen Hast"),"look":ROEN,"when":["lg_home","lg_judge_free"]})
link_hub("calledan",{
 "objects":[{"id":"gaol_well","cell":[12,51],"material":"stone","hp":60,"ac":17,"blocks_movement":True,"art":"well.plain"}],
 "transitions":[{"cell":[x,52],"to":"lightless_gaol","spawn":"well_entry","name":T("마른 우물 속으로","Down the Dry Well")} for x in(12,13)],
 "spawns":[{"id":"lightless_gaol_entry","cell":[14,55]},{"id":"lightless_drain_entry","cell":[20,55]}]+faces,
 "examines":[ex("gaol_well_look",[11,51],"wis","perception",12,T("탑 마당의 마른 우물","The Dry Well in the Tower Yard"),
   T("두레박이 없다. 대신 새 밧줄이 매여 있다. 매듭은 안쪽에서 지은 것이다. 귀를 대면 멀리서 두드리는 소리가 난다. 세 번, 쉬고, 세 번. 물소리는 아니다.","There is no bucket, but the rope is new, and the knot was tied from the inside. Put an ear to it and you hear knocking, far down. Three knocks, a pause, three more. That isn't water."),
   T("귀를 대면 멀리서 두드리는 소리가 난다. 세 번, 쉬고, 세 번.","Put an ear to it and you hear knocking, far down. Three knocks, a pause, three more."),unlock=["lg_knock"])]},
 lambda k,x: x.get("to")=="lightless_gaol" or str(x.get("id","")).startswith(("lg_face_","gaol_well","lightless_")))
