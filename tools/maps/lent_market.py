"""하루장터 — 시간을 사고파는 담장 안(월드 확장 R4, 2막 6레벨). `python3 tools/maps/lent_market.py` → data/maps/lent_market.json + 호박 평원 이음."""
from region import *
r=Region("lent_market",("하루장터","The Lent Market"),84,84,4406,6,6,0.6,
 "월드 확장 R4(84×84) — 북쪽 밀밭 길 → 북문 앞마당(높이 4) → 장마당(3, 거점) → 동쪽 단(5)의 저울 회관(2층 + 금고 지하) · 서쪽 빚꾼 여인숙 · 남서 모래 투기장(관중석 4, 바닥 1) · 남동 뒷골목(2, 등이 꺼져 발이 느려짐) → 숨은 체질장(굴). 숨은 길: 뒷골목 사다리 → 창고 지붕(8) → 회관 2층 창. 고유 규칙: 모래등이 깨지거나 꺼진 자리는 느린 시간(slow_time — 어려운 지형).",
 {"air":{"motes":[["dust",2]],"density":0.9,"haze":0.10,"mist_col":[0.86,0.70,0.48],"mist":[0.7,1.2,0.16,0.03]},
  "moods":[{"exposure":1.0,"tint":[1.08,1.0,0.88],"shadow":[0.80,0.74,0.84]},{"zone":"back_alley","exposure":0.9,"tint":[0.92,0.94,1.04],"shadow":[0.62,0.64,0.84]},{"zone":"sift_hall","exposure":0.92,"tint":[1.10,0.94,0.76],"shadow":[0.66,0.56,0.62]},
   {"zone":"plaza","when":["lm_sand_burned"],"exposure":0.86,"tint":[0.94,0.92,1.0],"shadow":[0.62,0.62,0.82]}]})
SLOW="slow_time"
# ── 체질장(굴) ── 들머리 3, 바닥 2, 위 난간 4
sift=r.cave("sift_hall",("체질장","The Sifting Hall"),[40,30],
 [[[2,12],[9,11],[9,17],[2,17]],[[8,6],[16,3],[30,4],[33,10],[33,20],[27,26],[13,26],[8,20]],[[32,12],[38,11],[38,18],[32,18]]],
 [([[14,5],[30,5],[31,9],[14,9]],4,"room_wood"),([[11,9],[14,9],[14,11],[11,11]],3,"floor_brick"),([[30,9],[33,9],[33,11],[30,11]],3,"floor_brick")],height=2,floor="floor_brick",rock=7)
# ── 저울 회관 ──
f1=S(["###############","#N.....#.....U#","#......#......#","#......d......#","#......#......#","#####d#####d###","#.............#","#.............#","#.............#","#.............#","#####...#######"],("저울 회관","The Scale Hall"),5,4.0,"paver",
 props=[["teller_counter","closed",3,8],["teller_counter","open",4,8],["teller_counter","end",5,8],["scale","weights",10,7],["plaza_monument","sundial",12,8],["queue_posts","rope",8,8,W],["bank_documents","pigeonholes",9,1],["bank_documents","stacks",12,3],["desk","cluttered",10,3],["bookshelf_tall","full",2,1],["deposit_lockers","closed",4,1],["deposit_lockers","one_open",5,1],["bench","base",11,9]],
 zones=[{"id":"hall_floor","rect":[1,1,13,9]}],light_sources=[L("hall_glim_a",4,7,2,5),L("hall_glim_b",11,7,2,5),L("hall_glim_c",3,3,1,3),L("hall_glim_d",11,2,1,4)])
f2=S(["###############","#......#.....N#","#......#......#","#......d......#","#......#......#","####d###......#","#......#......#","#......#......#","#......d......#","#......#......#","###############"],("회관 위층 문서고","The Hall Archive"),9,3.6,"floorboard",
 props=[["bookshelf_tall","full_b",1,1],["bookshelf_tall","ladder",2,1],["bookshelf_tall","full",3,1],["ledger","stack",5,2],["bank_documents","bundles",1,4],["desk","cluttered",3,3],["bookshelf_tall","half",1,6],["bookshelf_tall","full",2,6],["round_table","candle",4,8],["valuables_case","full",9,1],["armchair","s",10,7],["big_safe","closed",13,9],["gem_case","tray",9,9]],
 zones=[{"id":"hall_upper","rect":[1,1,13,9]}],light_sources=[L("archive_glim_a",5,2,1,3),L("archive_glim_b",10,3,1,4),L("archive_glim_c",4,8,1,3)],
 examines=[ex("lent_contract",[3,4],"int","investigation",13,T("빌린 하루의 계약서","The Contract of the Lent Day"),
   T("「빌린 하루는 그 하루가 저물 때 갚는다. 갚지 못하면 하루에 하루를 더한다.」 저물 때. 이 땅에서는 열다섯 해째 아무 하루도 저물지 않았다. 갚을 날이 온 적이 없다. 이자도 붙은 적이 없다.","\"A lent day is repaid when that day ends. If it is not repaid, one day is added for each day.\" When that day ends. In this land no day has ended for fifteen years. The debt has never come due. Not one day of interest was ever owed."),
   T("「빌린 하루는 그 하루가 저물 때 갚는다.」 글자가 작고 줄이 많다. 어딘가 이상한데 어디인지 짚지 못하겠다.","\"A lent day is repaid when that day ends.\" The print is small and there are many lines. Something is off, though you can't say where."),unlock=["lm_loophole"]),
  ex("vault_motto",[10,3],"int","history",12,T("조합의 신조 액자","The Guild's Framed Creed"),
   T("「한낮부터 팔아라. 밤은 덤으로 주어라. 저녁은 맨 끝에, 가장 비싸게 팔아라.」 액자 뒤에 모래시계 셋이 그려져 있다. 흰 것, 검은 것, 붉은 것. 금고의 차례다.","\"Sell the noon first. Throw in the night for free. Sell the evening last, and dearest.\" On the back of the frame are three hourglasses: white, black, red. It is the order of the vault."),
   T("「한낮부터 팔아라. 밤은 덤으로 주어라. 저녁은 맨 끝에, 가장 비싸게 팔아라.」","\"Sell the noon first. Throw in the night for free. Sell the evening last, and dearest.\""))],
 objects=[chest("archive_chest",[13,5],15,{"gold":70,"hourglass_sand":1})])
def glass(i,c,ko,en,step): return lever(i,c,("%s 모래시계 뒤집기"%ko,"Turn the %s hourglass"%en),[{"sequence":"lm_vault","step":step,"of":3,"flag":"lm_vault_open","wrong":[{"flag":"lm_alarm","do":"on","note":T("벽감에 서 있던 저울이 팔을 뻗는다. 종이 운다","The great scale in the alcove unfolds its arms. A bell rings")}],"note":T("모래가 다 떨어지지 않고 멈춘다","The sand stops halfway")}],off="lock_pedestal.locked",on="lock_pedestal.unlocked",once=False,requires=["!lm_vault_open"])
fc=S(["###############","#U............#","#.............#","#.............#","#.............#","######d########","#.............#","#.............#","#.............#","#.............#","###############"],("시간 금고","The Vault of Hours"),4,3.8,"paver",
 props=[["bank_grille","panel",2,3],["deposit_lockers","closed",9,1],["deposit_lockers","looted",10,1],["strongbox","closed",13,1],["coin_piles","sack",2,6,W],["coin_piles","tray",12,6,W],["storage_jar","group",1,9],["storage_jar","amphora",13,9],["trinket","hourglass",4,9,W],["trinket","hourglass",10,9,W]],
 zones=[{"id":"vault_front","rect":[1,1,13,4]},{"id":"hall_vault","rect":[1,6,13,4]}],light_sources=[L("vault_glim_a",6,2,4,8),L("vault_glim_b",7,8,4,8)],
 objects=[glass("glass_black",[5,2],"검은","black",2),glass("glass_red",[7,2],"붉은","red",3),glass("glass_white",[9,2],"흰","white",1),
  {"id":"hours_door","cell":[6,5],"material":"metal","hp":60,"ac":19,"blocks_movement":True,"art":"locked_door.iron_barred","door":{"open":False,"art_closed":"locked_door.iron_barred","art_open":"locked_door.open","art_locked":"locked_door.iron_barred"},"lock":{"dc":20,"key":"","locked":True}},
  lever("first_hour_stand",[7,7],("받침에서 반지를 집어 든다","Lift the ring from its stand"),[{"flag":"lm_first_hour","do":"on","note":T("반지 안쪽에서 모래 한 알이 구른다","A single grain rolls inside the ring")}],off="pedestal.orb",on="pedestal.empty"),
  chest("hours_chest",[11,8],15,{"gold":140,"hourglass_sand":2})],
 examines=[ex("debt_ledger",[3,8],"int","investigation",10,T("빚 장부","The Ledger of Debts"),
   T("이름마다 빌린 하루와 갚을 하루가 적혀 있다. 다리야 — 하루. 갚을 것 삼천 하루. 밑에 작은 글씨. 「동생 쪽이 모래가 더 나온다.」 장부를 통째로 품에 넣었다.","Every name has a column for days lent and days owed. Dariya: one day lent. Three thousand owed. Beneath, in small writing: \"The brother will yield more sand.\" You take the whole ledger."),
   T("이름마다 빌린 하루와 갚을 하루가 적혀 있다. 다리야 — 하루. 갚을 것 삼천 하루. 장부를 통째로 품에 넣었다.","Every name has a column for days lent and days owed. Dariya: one day lent. Three thousand owed. You take the whole ledger."),unlock=["lm_ledger"])])
fc["examines"][0]["fail"]["unlock"]=["lm_ledger"]
r.house("hall",[57,28],5,[f1,f2],"keep","stone",{"type":"ew","key":"slate","rise":0.6,"chimneys":[[60.0,30.0]]},fc,"저울 회관 — 1층 창구(조합장 살로메), 2층 문서고(계약서·신조), 지하 금고(모래시계 셋 = 차례, 따기 20)")
inn=S(["#################","#....#....#.....#","#....#....#.....#","#....d....d.....#","######....#######","#...............#","#...............#","#...............#","#...............#","######...########"],("빚꾼 여인숙","The Debtors' Inn"),3,3.4,"floorboard",
 props=[["bunk_bed","messy",1,1],["bunk_bed","made",3,1],["bunk_bed","messy",12,1],["bunk_bed","messy",14,1],["bedroll","used",12,3,W],["fireplace","lit",7,1],["inn_bar","straight",2,5],["inn_bar","mugs",3,5],["keg_rack","tapped",1,5],["round_table","candle",7,7],["stool","base",6,7,W],["long_table","broken",11,6],["washtub","laundry",14,8],["blanket","crumpled",13,8,W]],
 zones=[{"id":"debtor_inn","rect":[1,1,15,8]}],light_sources=[L("inn_hearth",7,2,3,4),L("inn_candle",7,7,2,3)])
r.house("inn",[11,27],3,[inn],"cottage","wood",{"type":"ew","key":"shingle","rise":0.6,"chimneys":[[18.0,28.5]]},None,"빚꾼 여인숙 — 다리야와 유스가 묵는 방, 쉼터")
A=r.at
# ── 땅 ──
r.pre=[{"type":"fill","material":"grass","floor":"ground_meadow","height":3},
 reg("북쪽 밀밭",[[0,0],[84,0],[84,15],[0,15]],3,"ground_redsoil","earth","slope",0.8),
 rect("장터 안마당",8,16,75,72,3,"ground_hardpan","earth"),
 reg("서쪽 바위 등",[[0,14],[7.5,15],[7.5,84],[0,84]],9,"ground_rock","stone","cliff",0),
 reg("동쪽 바위 등",[[76,15],[84,14],[84,84],[76,84]],9,"ground_rock","stone","cliff",0),
 reg("남쪽 바위 등",[[7,73],[76,73],[76,84],[7,84]],9,"ground_rock","stone","cliff",0),
 noway("바위 등은 못 간다(서)",R(0,15,7,83)),noway("바위 등은 못 간다(동)",R(76,15,83,83)),noway("바위 등은 못 간다(남)",R(8,73,75,83)),
 rect("북문 앞마당",9,17,74,24,4,"floor_cobble","stone"),
 rect("장마당",9,25,52,50,3,"floor_cobble","stone"),
 rect("저울 회관 단",53,25,74,45,5,"floor_brick","stone","cliff"),
 rect("뒷골목",42,51,74,71,2,"ground_mud","earth","cliff"),
 rect("창고 지붕",61,46,74,50,8,"room_wood","wood","cliff"),
 rect("지붕길 널다리",73,33,74,45,8,"room_wood","wood","cliff"),
 rect("투기장 관중석",12,51,40,71,4,"floor_flag","stone","cliff"),
 rect("투기장 바닥",17,55,35,67,1,"floor_dirt","sand","cliff")]
C=r.town.closed
C("저울추 가게",29,26,35,31,"cottage",[4,2.0],{"type":"ew","key":"shingle","rise":0.6},base=3)
C("등잔 가게",42,26,49,31,"cottage",[4,2.0],{"type":"ew","key":"slate","rise":0.55},base=3)
C("늙은 시계공 집",11,41,17,47,"cottage",[4,1.8],{"type":"ew","key":"shingle","rise":0.6},base=3)
C("밥집",20,42,27,47,"cottage",[4,2.0],{"type":"ew","key":"shingle","rise":0.6,"chimneys":[[22.0,43.5]]},base=3)
C("빈 쪽방",44,54,50,59,"cottage",[3,1.6],{"type":"ew","key":"shingle","rise":0.5},base=2,lit=False)
C("겹친 쪽방",55,55,62,60,"cottage",[4,2.0],{"type":"ew","key":"shingle","rise":0.6},base=2,lit=False)
C("무너져 가는 쪽방",44,64,51,69,"cottage",[3,1.4],{"type":"ew","key":"shingle","rise":0.5},base=2,lit=False)
r.layers=[
 wallrow("맵 테두리",[[0,0],[83,0],[83,83],[0,83],[0,0]]),
 {"type":"flags","note_ko":"북쪽 길 트임","points":R(40,0,44,0),"flags":["impassable"]},
 wallrow("장터 담 서·북서",[[38,16],[8,16],[8,72],[75,72],[75,16],[46,16]]),
 road("북쪽 밀밭 길 → 북문",[[42.5,0.5],[42.5,8],[42.5,18]],3.2,"floor_dirt","earth"),
 road("앞마당 → 장마당 큰길",[[42.5,18],[39,26],[38.5,36],[36,44],[30,51]],3.0,"floor_flag","stone",grade=False),
 road("장마당 → 회관",[[38,35.5],[46,35.5],[53,35.5]],2.6,"floor_flag","stone",grade=False),
 rect("회관 단 계단",52,34,52,37,4,"floor_cobble","stone"),
 rect("회관 단 남쪽 계단 위",54,46,56,46,4,"floor_cobble","stone"),rect("회관 단 남쪽 계단 아래",54,47,56,50,3,"floor_cobble","stone"),
 *[rect("투기장 내려가는 계단 %d"%h,25,y,27,y,h,"floor_cobble","stone") for h,y in((3,55),(2,56))],
 rect("투기장 상품 궤짝 턱",13,68,16,70,5,"room_wood","wood","cliff"),
 {"type":"light","note_ko":"뒷골목 어스름","points":R(42,51,74,71),"light":"dim"},
 {**rect("느려지는 골목 가",52,61,60,66,2,"ground_mud","earth"),"surface":SLOW},{**rect("느려지는 쪽방 앞",45,60,50,63,2,"ground_mud","earth"),"surface":SLOW},
 {**rect("느려지는 모퉁이",66,53,71,56,2,"ground_mud","earth"),"surface":SLOW},
 wallrow("야적장 담",[[64,62],[74,62]]),wallrow("야적장 담 서쪽",[[64,62],[64,71]]),
 woods("길가 마른 나무 서쪽",[[4,3],[34,3],[34,13],[4,13]],AUT,0.14,4),woods("길가 마른 나무 동쪽",[[50,3],[80,3],[80,13],[50,13]],AUT,0.14,4),
 litter("멈춘 밀",[["grass_tall",6,"dry"],["grass_tall",3,"wide"],["fallen_leaves",2,"autumn"],["weeds",2,"dead_bush"]],0.2,[[1,1],[83,1],[83,14],[1,14]]),
 litter("장터 바닥",[["straw_scatter",3,"a"],["straw_scatter",2,"b"],["dust",3,"a"],["dust",2,"c"],["gravel",2,"sparse"],["cart_ruts",1,"h"]],0.05,R(9,17,52,50),("room_wood","floor_flag")),
 litter("뒷골목 바닥",[["puddle",3,"murky"],["trash_heap",1,"small"],["dust",4,"drift"],["abandoned_things",2,"boot"],["abandoned_things",2,"bundle"],["mud_stain",3,"a"]],0.09,R(42,51,74,71),("room_wood","floor_flag")),
 litter("투기장 모래",[["blood_splat",2,"c"],["drag_marks",3,"a"],["footprints",3,"dust"],["dust",4,"b"]],0.07,R(17,55,35,67),("floor_cobble",))]
# ── 드나드는 곳 ──
r.party(42,3); r.entry("amber_entry",42,3)
r.exit([[x,1] for x in(41,42,43)],"amber_fields","lent_market_entry","호박 평원으로","To the Amber Fields")
r.link(A("hall",-1,[13,7]),sift(36,14),"cave",("벽 뒤 모래 미끄럼길로","Down the sand chute behind the wall"),("금고로 기어오르기","Climb back to the vault"),art_a="wall_hole.a",art_b="ladder.wall")
r.link([70,69],sift(4,14),"cave",("모래 묻은 뚜껑문 아래로","Down the sand-dusted hatch"),("야적장으로","Up to the yard"),art_a="ladder.hatch",art_b="ladder.wall")
r.link([68,52],[68,49],"ladder",("창고 벽 사다리 오르기","Climb the warehouse ladder"),("뒷골목으로","Down to the back alley"))
r.link([73,34],A("hall",1,[12,2]),"rope",("지붕에서 문서고 창으로","From the roof through the archive window"),("창밖 지붕으로","Out onto the roof"))
# ── 깃발 ──
LAMPS={"plaza_a":(33,35),"plaza_b":(44,38),"plaza_c":(24,38),"plaza_d":(36,47),"yard_a":(35,21),"yard_b":(50,21),"hall_a":(55,32),"hall_b":(55,42)}
r.add("flag_effects",{"flag":"lm_bout3","effects":[{"type":"break","object":"lamp_"+k} for k in("pit_a","pit_b","pit_c","pit_d")]},{"flag":"lm_sift_known","effects":[{"type":"unlock","object":"sift_yard_door"},{"type":"mark","object":"sift_yard_door","text":T("체질장으로 가는 야적장 문","The yard door to the sifting hall")}]},
 {"flag":"lm_vault_open","effects":[{"type":"unlock","object":"hours_door"}]},
 {"flag":"lm_roof_known","effects":[{"type":"mark","cell":[68,52],"text":T("지붕으로 오르는 사다리","The ladder to the rooftops")}]},
 {"flag":"lm_dariya_met","effects":[{"type":"mark","spawn":"salome","text":T("조합장 — 다리야의 빚","The guildmaster: Dariya's debt")}]},
 {"flag":"lm_sand_burned","effects":[{"type":"break","object":"lamp_"+k} for k in LAMPS]+[{"type":"link","link":{"surface":SLOW,"cell":[x,y],"radius":2}} for x,y in((33,37),(44,40),(22,36),(47,23))]})
# ── 구역 ──
r.zone("wheat_road",r=(30,1,56,14),name=("하루장터 북쪽 길","The North Road"),size="small")
r.zone("yard",r=(9,17,74,24),name=("북문 앞마당","The North Yard"),size="small")
r.zone("plaza",r=(9,25,52,50),name=("하루장터","The Lent Market"),size="medium",reward="combat_close_major")
r.zone("hall_terrace",r=(53,25,74,45)); r.zone("back_alley",r=(42,51,63,71),name=("등 꺼진 골목","The Unlit Alley"),size="small")
r.zone("sift_yard",r=(64,51,74,71)); r.zone("arena_stands",r=(12,51,40,54)); r.zone("arena",r=(17,55,35,67),name=("모래 투기장","The Sand Pit"),size="small",reward="combat_close_main")
r.zone("rooftops",r=(61,46,74,50),name=("지붕길","The Rooftops"),size="small")
r.meta("sift_hall",("체질장","The Sifting Hall"),"medium","combat_close_main"); r.meta("hall_vault",("시간 금고","The Vault of Hours"),"small"); r.meta("vault_front",reward="combat_close_booster"); r.meta("hall_upper",("회관 문서고","The Hall Archive"),"small")
OPEN=["lm_hall_pass|lm_share|lm_market_freed"]
r.add("private_zones",*[{"zone":z,"faction":"lm_hall_guard","allow":OPEN,"warn":T("거기 누구냐. 위아래층은 조합 사람만 다닌다. 지금 나가라.","Who's there? Only guild folk above and below. Out. Now."),"grace":2} for z in("hall_upper","vault_front","hall_vault")])
r.add("holds",{"zone":"arena","rounds":4,"faction":"lm_bout_two","when":["lm_bout2"],"set":["lm_bout2_won"],"sign":T("둘째 판 — 모래시계가 다 떨어질 때까지 네 라운드를 서 있어라","Second bout: stay standing for four rounds, until the glass runs out"),"text":T("모래가 다 떨어졌다. 유리로 된 것들이 멈춘다","The glass runs out, and the things of glass go still")})
r.add("allies",{"zone":"plaza","faction":"lm_debtors","when":["lm_crowd_won"]})
r.way("market_gate",[42,14],"하루장터 북문","The Market Gate"); r.way("market_plaza",[38,34],"장마당","The Market Square"); r.way("debtor_inn",[18,38],"빚꾼 여인숙","The Debtors' Inn"); r.way("sand_pit",[26,53],"모래 투기장","The Sand Pit"); r.way("unlit_alley",[52,53],"등 꺼진 골목","The Unlit Alley")
# ── 물건 ──
def lamp(k,x,y): return {"id":"lamp_"+k,"cell":[x,y],"material":"glass","hp":6,"ac":12,"blocks_movement":True,"art":"street_lamp.lit","contents":{"surface":SLOW,"radius":2},"on_break":[{"light":"sand_"+k,"do":"off"}]}
r.add("objects",*[lamp(k,x,y) for k,(x,y) in LAMPS.items()],*[lamp(k,x,y) for k,x,y in(("pit_a",19,57),("pit_b",33,57),("pit_c",19,65),("pit_d",33,65))],
 {"id":"lamp_sift_a","cell":sift(12,16),"material":"glass","hp":6,"ac":12,"blocks_movement":True,"art":"street_lamp.lit","contents":{"surface":SLOW,"radius":2},"on_break":[{"light":"sift_lamp_a","do":"off"}]},
 {"id":"lamp_sift_b","cell":sift(24,22),"material":"glass","hp":6,"ac":12,"blocks_movement":True,"art":"street_lamp.lit","contents":{"surface":SLOW,"radius":2},"on_break":[{"light":"sift_lamp_b","do":"off"}]},
 {"id":"sift_yard_door","cell":[69,62],"material":"metal","hp":35,"ac":19,"blocks_movement":True,"art":"locked_door.iron_barred","door":{"open":False,"art_closed":"locked_door.iron_barred","art_open":"locked_door.open","art_locked":"locked_door.iron_barred"},"lock":{"dc":20,"key":"","locked":True}},
 lever("gong_one",[24,58],("첫째 징을 친다 — 개들의 판","Strike the first gong: the hounds"),[{"flag":"lm_bout1","do":"on","note":T("우리 문이 올라간다","The cage gate goes up")}],off="temple_bell.frame",on="temple_bell.rope",requires=["lm_pit_one"]),
 lever("gong_two",[26,58],("둘째 징을 친다 — 네 라운드를 버티는 판","Strike the second gong: outlast the glass"),[{"flag":"lm_bout2","do":"on","note":T("큰 모래시계가 뒤집힌다","The great hourglass is turned over")}],off="temple_bell.frame",on="temple_bell.rope",requires=["lm_pit_two"]),
 lever("gong_three",[28,58],("셋째 징을 친다 — 등을 깨는 판","Strike the third gong: the lamps go"),[{"surface":SLOW,"cell":[x,y],"radius":3} for x,y in((22,61),(30,61),(22,65),(30,65))]+[{"flag":"lm_bout3","do":"on","note":T("모래등 넷이 깨지고 바닥에 모래가 흐른다","Four sand lamps shatter, and sand runs across the floor")}],off="temple_bell.frame",on="temple_bell.rope",requires=["lm_pit_three"]),
 lever("market_bell",[31,40],("장종을 쳐 사람들을 모은다","Ring the market bell and call everyone"),[{"flag":"lm_rally","do":"on","note":T("흥정하던 소리가 뚝 그친다","The haggling stops dead")}],off="temple_bell.rope",on="temple_bell.frame",requires=["lm_nail|lm_sift_seen|lm_bern_told","!lm_market_freed","!lm_sand_burned","!lm_share"]),
 lever("sift_furnace",sift(29,14),("모래를 전부 가마에 붓는다","Pour all the sand into the furnace"),[{"flag":"lm_sand_burned","do":"on","note":T("모래가 운다. 위에서 등이 하나씩 터진다","The sand cries out. Above, the lamps burst one by one")}],off="forge.embers",on="forge.lit",requires=["!lm_market_freed","!lm_share"]),
 crate("yard_goods",[71,65],{"supply_pack":1,"hourglass_sand":1,"gold":25}),crate("alley_crate",[43,70],{"potion_of_greater_healing":1,"gold":18}),
 chest("roof_chest",[62,47],15,{"gold":90,"potion_of_greater_healing":1,"oil_of_accuracy":1}),chest("sift_chest",sift(11,24),15,{"gold":80,"hourglass_sand":2,"holy_water":1}))
r.add("examines",
 ex("gate_prices",[38,18],"int","history",9,T("장터 시세판","The Price Board"),
  T("「한 시간 — 은화 여덟. 하루 — 금화 스물. 한 해 — 조합과 상의.」 맨 밑에 작은 글씨. 「모래는 어디서도 나지 않음. 조합만 가지고 있음.」 어디서도 나지 않는 것을 어떻게 이만큼 갖고 있을까.","\"An hour: eight silver. A day: twenty gold. A year: ask the Guild.\" In small print at the bottom: \"Sand is found nowhere. Only the Guild has it.\" If it is found nowhere, how do they have so much of it?"),
  T("「한 시간 — 은화 여덟. 하루 — 금화 스물. 한 해 — 조합과 상의.」","\"An hour: eight silver. A day: twenty gold. A year: ask the Guild.\"")),
 ex("broken_lamp",[53,52],"wis","medicine",13,T("깨진 모래등","The Broken Sand Lamp"),
  T("쏟아진 모래를 손끝으로 헤쳤다. 호박빛 알갱이 사이에 얇고 둥근 조각이 있다. 손톱이다. 아이 것이다. 모래는 캔 것이 아니다. 긁어낸 것이다.","You sift the spilled sand with a fingertip. Among the amber grains is a thin, curved sliver. A fingernail. A child's. The sand wasn't mined. It was scraped off."),
  T("쏟아진 모래가 호박빛이다. 발을 들이자 무릎까지 무거워진다. 등이 꺼진 자리에서는 누구나 느려진다.","The spilled sand is amber. Step into it and your legs grow heavy to the knee. Where a lamp goes dark, everyone slows."),unlock=["lm_nail"]),
 ex("sift_tables",sift(19,15),"int","investigation",10,T("체질하는 상","The Sifting Tables"),
  T("굳은 사람이 상 위에 누워 있다. 어깨부터 손목까지 곱게 갈려 나갔다. 피는 없다. 옆의 꼬리표. 「추수꾼, 고요골 길. 넉 달치.」 상이 열두 개다. 빈 상이 셋이다.","One of the stilled lies on the table, filed smooth from shoulder to wrist. There is no blood. A tag beside it reads: \"Reaper, Stillvale road. Four months' worth.\" There are twelve tables. Three are empty."),
  T("굳은 사람이 상 위에 누워 있다. 어깨부터 손목까지 곱게 갈려 나갔다. 피는 없다.","One of the stilled lies on the table, filed smooth from shoulder to wrist. There is no blood."),unlock=["lm_sift_seen"]),
 ex("roof_scuffs",[60,52],"wis","perception",12,T("벽의 신발 자국","Scuffs on the Wall"),
  T("창고 벽에 신발 자국이 줄지어 있다. 동쪽 모퉁이에 낡은 사다리가 있고, 지붕은 회관 뒤까지 이어진다. 문서고 창에는 창살이 없다.","A line of scuffs runs along the warehouse wall. There is an old ladder at the east corner, and the roofs run all the way behind the hall. The archive window has no bars."),
  T("창고 벽에 신발 자국이 줄지어 있다.","A line of scuffs runs along the warehouse wall."),unlock=["lm_roof_known"]))
r.d["examines"][2]["fail"]["unlock"]=["lm_sift_seen"]
# ── 사람 ──
DARI=look("#b88860","#2e241c","#6a4a5a","hair_braid",["shawl"],"#c88a3a"); YUS=look("#b88860","#3a2a1e","#5a6a7a","hair_messy",["scarf"],"#c8a03a"); SALO=look("#d8b090","#c8c0b0","#5a2e3a","hair_bun",["stole"],"#c8a040","#3a2430")
PIM=look("#d0a888","#6a3a1e","#4a7a72","hair_messy",["scarf"],"#c8a03a"); TRICK=look("#c8a080","#1e1a1a","#3a4a3a","hair_swept",["glove_left"],"#a84038"); BERN=look("#c09070","#8a8074","#5a5044",None,["glove_left"],"#d8d0c0")
UP=["!lm_market_freed"]
r.npc("vello",A("hall",0,[4,7]),"lm_vello",("저울지기 벨로","Vello, the Weigher"),look("#e0b898","#5a3a24","#4a4a6a","hair_swept",["stole"],"#c8a040"),faction="lm_guild",when=UP+["!lm_sand_burned"])
r.npc("salome",A("hall",0,[10,2]),"lm_salome",("조합장 살로메 바인","Guildmaster Salome Vayne"),SALO,faction="lm_guild",when=UP+["!lm_sand_burned","!lm_uprising"])
r.npc("dariya",A("inn",0,[12,2]),"lm_dariya",("빚꾼 다리야","Dariya, a Debtor"),DARI,story="dariya",faction="lm_folk",when=["!lm_dariya_lost"])
r.npc("yus_well",A("inn",0,[14,3]),"lm_yus",("유스","Yus"),YUS,story="yus",faction="lm_folk",when=["lm_dariya_free","!lm_sand_burned","!lm_dariya_lost"])
r.fig("yus_slow",A("inn",0,[14,3]),{**YUS},(0,1),("idle",0.2),size=0.8,when=["!lm_dariya_free","!lm_dariya_lost"])
r.npc("orven",A("inn",0,[4,7]),"lm_orven",("여인숙 주인 오르벤","Orven, the Innkeeper"),look("#d0a888","#c8c0b0","#5a6a4a",None,["tabard"],"#c8a040"),faction="lm_folk")
r.fig("yus_still",A("inn",0,[14,3]),{**YUS},(0,1),("idle",0.2),size=0.8,when=["lm_dariya_free","lm_sand_burned","!lm_dariya_lost"])
r.npc("trick",[49,61],"lm_trick",("거간꾼 트릭","Trick the Broker"),TRICK,"broker_trick",faction="lm_trick",when=["!lm_heist_returned","!lm_trick_gone"],death_flags=["lm_trick_gone"])
for i,c in enumerate(((51,60),(48,62))): r.d["spawns"].append({"id":"trick_knife_%d"%i,"cell":list(c),"monster":"bandit_captain","name":T("트릭의 칼잡이","Trick's Knife"),"team":"neutral","faction":"lm_trick","facing":[0,-1],"dialogue":"lm_knife","when":["!lm_heist_returned","!lm_trick_gone"]})
r.npc("bern",[67,59],"lm_bern",("체질꾼 베른","Bern the Sifter"),BERN,faction="lm_folk",story="bern_sifter")
r.npc("berge",[26,52],"lm_berge",("투기장 주인 베르게","Berge, Master of the Pit"),look("#8a6040","#2e241c","#7a3a2a","hair_short",["tabard"],"#c8a040"),faction="lm_pit")
r.npc("pim_runner",[40,32],"lm_pim",("심부름꾼 핌","Pim the Runner"),PIM,story="pim",faction="lm_folk",when=["db_pim_leaves"])
for i,(c,l,n) in enumerate((((34,40),look("#c09070","#4a3020","#8a5a3a"),("밀을 파는 사람","Grain-Seller")),((22,35),look("#d8b090","#8a8074","#6a5a48"),("하루를 사는 노인","Old Man Buying a Day")),((47,46),look("#a87850","#2e241c","#5a7a4a"),("짐꾼","Porter")),((30,22),look("#e0b898","#a07040","#7a4a6a"),("줄 선 여행자","Traveler in Line")))):
    r.npc("folk_%d"%i,list(c),"lm_folk_%d"%i,n,l,faction="lm_folk",when=["lm_market_freed|!lm_uprising"])
r.npc("stall_guild",[40,41],"lm_stall",("조합 가게 점원","Guild Stallkeeper"),look("#d0a888","#3a2a1e","#4a4a6a",None,["stole"],"#c8a040"),faction="lm_guild",when=UP+["!lm_sand_burned","!lm_uprising"])
r.npc("stall_folk",[40,41],"lm_stall_folk",("빚꾼 장사꾼","Debtor Stallkeeper"),look("#b88860","#6a3a1e","#8a5a3a","hair_braid",["shawl"],"#c88a3a"),faction="lm_folk",when=["lm_market_freed"])
# 조합 경비: 광장(말만), 회관 위아래(들키면 싸움)
for i,(c,f) in enumerate((((38,19),(0,-1)),((47,19),(0,-1)),((56,34),(-1,0)))): r.d["spawns"].append({"id":"gate_guard_%d"%i,"cell":list(c),"monster":"hourglass_guard","team":"neutral","faction":"lm_guild","facing":list(f),"dialogue":"lm_guard","when":UP+["!lm_uprising","!lm_sand_burned"]})
HG=UP+["!lm_sand_burned"]
for i,(k,c,f) in enumerate(((1,(10,5),(0,-1)),(1,(11,8),(-1,0)),(1,(5,8),(1,0)),(-1,(12,2),(-1,0)))): r.d["spawns"].append({"id":"hall_guard_%d"%i,"cell":A("hall",k,c),"monster":"sand_weigher" if i==1 else "hourglass_guard","team":"neutral","faction":"lm_hall_guard","facing":list(f),"dialogue":"lm_guard","when":HG})
# ── 적 ──
r.foe("vault_golem",A("hall",-1,[10,3]),"sand_golem","lm_vault_golem",(-1,0),when=["lm_alarm","!lm_golem_down"],death_flags=["lm_golem_down"])
for i,c in enumerate(((3,3),(12,3))): r.foe("vault_glass_%d"%i,A("hall",-1,c),"glass_hound","lm_vault_golem",(0,-1),when=["lm_alarm","!lm_golem_down"])
r.foe("houndmaster",[26,64],"pit_houndmaster","lm_bout_one",(0,-1),when=["lm_bout1","!lm_bout1_won"],death_flags=["lm_bout1_won"],retreat={"at_hp":0,"with_faction":True,"set":["lm_bout1_won"],"line":T("졌다! 개들은 놔둬. 개들은 잘못 없어!","I yield! Leave the hounds be. The hounds did nothing!")})
for i,c in enumerate(((22,62),(30,62),(24,65),(28,65))): r.foe("bout_hound_%d"%i,c,"glass_hound","lm_bout_one",(0,-1),when=["lm_bout1","!lm_bout1_won"])
r.foe("bout_golem",[26,63],"sand_golem","lm_bout_two",(0,-1),when=["lm_bout2","!lm_bout2_won"])
for i,c in enumerate(((21,60),(31,60),(20,64),(32,64))): r.foe("bout_glass_%d"%i,c,"glass_hound","lm_bout_two",(0,-1),when=["lm_bout2","!lm_bout2_won"])
r.foe("hadan",[26,64],"hadan_slowblade","lm_bout_three",(0,-1),when=["lm_bout3","!lm_bout3_won"],death_flags=["lm_bout3_won"],retreat={"at_hp":0.25,"with_faction":True,"set":["lm_bout3_won"],"line":T("…거기까지. 십오 년 만에 제때 맞았군.","...That's enough. First time in fifteen years a blow has landed on time.")})
for i,(c,m) in enumerate((((22,63),"hourglass_guard"),((30,63),"hourglass_guard"),((26,66),"sand_weigher"))): r.foe("bout_second_%d"%i,c,m,"lm_bout_three",(0,-1),when=["lm_bout3","!lm_bout3_won"])
END={"at_hp":0.2,"mercy":True,"with_faction":True,"set":["lm_salome_fled","lm_market_freed"],"line":T("그만. 장부는 가져가요. 대신 한 가지만 세어 봐요. 내 등 밑에서 안 굳은 사람이 몇인지.","Enough. Take the books. But count one thing for me: how many never went still, because of my lamps.")}
r.foe("salome_plaza",[36,32],"salome_vayne","lm_uprising",(0,1),when=["lm_uprising","!lm_market_freed"],death_flags=["lm_salome_dead","lm_market_freed"],retreat=END)
for i,(c,m) in enumerate((((33,33),"hourglass_guard"),((40,34),"hourglass_guard"),((37,30),"sand_weigher"),((42,33),"hourglass_guard"),((49,36),"hourglass_guard"))): r.foe("rise_guard_%d"%i,c,m,"lm_uprising",(0,1),when=["lm_uprising","!lm_market_freed"])
r.foe("salome_sift",sift(35,15),"salome_vayne","lm_sift_foes",(-1,0),when=["lm_sand_burned","!lm_market_freed"],death_flags=["lm_salome_dead","lm_market_freed"],retreat=END)
for i,(c,m) in enumerate((((34,12),"hourglass_guard"),((34,17),"hourglass_guard"),((22,7),"sand_weigher"),((6,13),"hourglass_guard"))): r.foe("sift_guard_%d"%i,sift(*c),m,"lm_sift_foes",(-1,0),when=["lm_sand_burned","!lm_market_freed"])
for i,c in enumerate(((32,43),(37,44),(40,45))): r.d["spawns"].append({"id":"riser_%d"%i,"cell":list(c),"monster":"debtor_blade","name":T("일어선 빚꾼","Risen Debtor"),"team":"neutral","faction":"lm_debtors","facing":[0,-1],"dialogue":"lm_riser","when":["lm_crowd_won"]})
# 굳은 사람(밀밭·체질장 상)
for i,(c,f,p) in enumerate((((36,6),(1,0),"cast_point"),((49,9),(-1,0),"walk"),((53,5),(0,1),"idle"))): r.fig("reaper_%d"%i,c,person(),f,(p,0.3))
for i,c in enumerate(((17,13),(21,13),(25,13),(17,18),(21,18),(26,18),(15,22),(20,23))): r.fig("sifted_%d"%i,sift(*c),person(),(0,1),("idle",0.3),size=0.7 if i in(3,6) else 1.0,when=["!lm_market_freed"])
for i,c in enumerate(((33,5),(34,11),(39,10),(47,4),(52,11),(55,8))): r.fig("returned_%d"%i,c,person(),((1,0),(-1,0),(0,1))[i%3],("idle",0.3),size=0.7 if i==3 else 1.0,when=["lm_market_freed"],amber=False)
r.fig("dariya_taken",sift(28,21),{**DARI},(0,1),("walk",0.3),when=["lm_dariya_lost"])
# ── 소품 ──
r.solid(("signpost","two",47,11),("cart","sacks",47,7),("market_stall","produce",25,33),("market_stall","cloth",30,36),("market_stall","pottery",41,43),("market_stall","empty",46,43),("market_stall","bread",22,49),("plaza_monument","sundial",36,38),("fountain","dry",28,40),
 ("notice_board","notices",38,17),("queue_posts","rope",33,20),("queue_posts","single",31,20),("handcart","loaded",28,18),("crate","stack",55,19),("barrel","stack",57,18),("cart","hay",64,20),("hay_bale","stack",68,19),("tent","canvas",15,20),("tent","canvas_b",20,19),
 ("firepit","embers",18,22),("well","plain",50,48),("bench","base",34,43),("street_tree","ring",20,40),("street_tree","trimmed",49,41),("planter","shrub",54,29),("statue","headless",55,38),("flag_pole","quartered",54,26),("shop_sign","inn",20,38),
 ("weapon_rack","full",14,53),("bench","base",19,53),("bench","base",31,53),("bench","broken",37,58),("bench","base",37,62),("bench","base",13,58),("flag_pole","chevron",16,53),("flag_pole","tattered",36,53),("barrel","intact",38,68),("treasure_coffer","closed",14,69),("scale","coins",29,52),
 ("junk_pile","large",43,52),("crate","broken",52,68),("clothesline","sheets",53,63),("washtub","empty",52,58),("barrel","broken",63,54),("street_lamp","bent",54,52),("street_lamp","unlit",47,61),("street_lamp","unlit",63,64),
 ("crate","stack",66,64),("sack","pile",66,66),("handcart","tipped",72,67),("chimney","stone",66,47),("chimney","brick",71,48),
 {"id":"workbench","v":"tools","at":sift(17,15)},{"id":"workbench","v":"empty","at":sift(22,15)},{"id":"workbench","v":"tools","at":sift(25,16)},{"id":"workbench","v":"empty","at":sift(18,20)},{"id":"storage_jar","v":"group","at":sift(28,24)},{"id":"storage_jar","v":"amphora","at":sift(30,22)},{"id":"goods_shelf","v":"hardware","at":sift(18,6)},{"id":"goods_shelf","v":"sparse","at":sift(24,6)},{"id":"cart","v":"sacks","at":sift(10,10)},{"id":"grain_bin","v":"full","at":sift(27,10)},{"id":"grain_bin","v":"low","at":sift(29,11)})
r.walk(("price_tags","chalk_board",26,34),("straw_scatter","b",24,34),("carpet","worn",30,37),("offerings","coins",36,40),("dust","drift",53,53),("bottle_shards","clear",53,51),("bones","scatter_b",29,60),("skull","single",22,58),("carpet","red",28,51),
 {"id":"dust","v":"drift","at":sift(20,16)},{"id":"dust","v":"drift","at":sift(26,14)},{"id":"dust","v":"b","at":sift(15,19)},{"id":"ledger","v":"open","at":sift(22,8)},{"id":"abandoned_things","v":"satchel","at":sift(14,23)},{"id":"abandoned_things","v":"boot","at":sift(16,24)},{"id":"abandoned_things","v":"bundle","at":sift(12,22)})
r.add("light_sources",*[L("sand_"+k,x,y,3,5) for k,(x,y) in LAMPS.items()],*[L("sand_"+k,x,y,3,4) for k,x,y in(("pit_a",19,57),("pit_b",33,57),("pit_c",19,65),("pit_d",33,65))],L("sift_lamp_a",*sift(12,16),3,5),L("sift_lamp_b",*sift(24,22),3,5),L("sift_forge",*sift(29,14),2,5),L("sift_door",*sift(5,14),1,3),L("inn_door",20,39,2,3),L("trick_lantern",50,62,1,3))
r.rb=[{"kind":"tree","x":12.5,"z":22.5,"s":1.0,"leaf":"leaves_red"},{"kind":"tree","x":60.5,"z":21.5,"s":1.1,"leaf":"leaves_red"}]; r.rblk=[[12,22],[60,21]]
r.write()
# ── 호박 평원 이음 ── 밭고랑 남쪽 끝(61, 98)에서 고요골 서쪽을 돌아 남쪽 숲 사이로
TAG="[하루장터 길]"
link_hub("amber_fields",{
 "layers":[road(TAG+" 고요골 서쪽 샛길",[[61,97],[56.5,103],[52,112],[50,124],[51,132],[51.5,139.5]],2.4,surface=""),{"type":"flags","note_ko":TAG+" 남쪽 테두리(길이 지운 자리)","points":R(50,139,53,139),"flags":["impassable"]}],
 "transitions":[{"cell":[x,138],"to":"lent_market","spawn":"amber_entry","name":T("하루장터로","To the Lent Market")} for x in(50,51,52)],
 "spawns":[{"id":"lent_market_entry","cell":[51,135]}],
 "waypoints":[{"id":"lent_market_path","cell":[51,128],"name":T("하루장터 가는 길","The Lent Market Path")}],
 "examines":[ex("lent_market_sign",[54,110],"int","investigation",9,T("모래가 묻은 이정표","A Sand-Dusted Signpost"),
   T("「하루 팝니다. 남쪽으로 반나절.」 밑동에 호박빛 모래가 조금 흘러 있다. 발을 대자 저리던 다리가 가벼워진다. 수레바퀴 자국이 고요골에서 와서 남쪽으로 간다. 갈 때가 더 깊다.","\"Days for sale. Half a day south.\" A little amber sand has spilled at the foot of the post. Touch it with your boot, and the ache goes out of your leg. Cart ruts come from Stillvale and lead south. They are deeper going than coming."),
   T("「하루 팝니다. 남쪽으로 반나절.」 밑동에 호박빛 모래가 조금 흘러 있다.","\"Days for sale. Half a day south.\" A little amber sand has spilled at the foot of the post."),unlock=["lm_heard_road"])]},
 lambda k,x: x.get("note_ko","").startswith(TAG) or x.get("to")=="lent_market" or x.get("id") in("lent_market_entry","lent_market_path","lent_market_sign"))
# ── 3막 칼레단 이음 ── 다리야가 빚을 갚으러 온다(함께 싸우는 이웃 — allies.gd)
C1=["lm_dariya_free","!lm_dariya_lost","!dead_dariya"]; AT=C1+["act3_with_ashcloak|act3_with_house|act3_alone|square_passed"]; SQ=C1+["square_blocked","!square_passed"]
LK={"skin":"#b88860","hair":"#2e241c","tunic":"#6a4a5a","hair_style":"hair_braid","outfit_parts":["shawl"],"accent":"#c88a3a"}
def ally(i,c,m,name,when,lk=None,**k): return {"id":i,"cell":c,"monster":m,"team":"neutral","faction":"lm_debtors","facing":[1,0],"dialogue":"lm_dariya_calledan","name":T(*name),"when":when,**({"look":lk} if lk else {}),**k}
link_hub("calledan",{
 "spawns":[ally("dariya_square",[70,77],"dariya_blade",("다리야","Dariya"),SQ,LK,story_id="dariya"),ally("lm_debtor_square",[78,78],"debtor_blade",("장터에서 온 빚꾼","Debtor from the Market"),SQ),
  ally("dariya_gate",[119,72],"dariya_blade",("다리야","Dariya"),AT,LK,story_id="dariya"),ally("lm_debtor_gate",[118,74],"debtor_blade",("장터에서 온 빚꾼","Debtor from the Market"),AT)],
 "allies":[{"zone":"gate_square","faction":"lm_debtors","when":C1},{"zone":"square","faction":"lm_debtors","when":C1}]},
 lambda k,x: x.get("faction")=="lm_debtors")
