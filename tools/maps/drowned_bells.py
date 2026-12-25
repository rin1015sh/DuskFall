"""종골 — 물에 묻은 마을(월드 확장 R1, 1막 3레벨). `python3 tools/maps/drowned_bells.py` → data/maps/drowned_bells.json + 잿개울 이음."""
from region import *
r=Region("drowned_bells",("종골","Bellhollow"),84,84,2612,3,3,1.0,
 "월드 확장 R1(84×84) — 동쪽 둑 밑 들머리(높이 2) → 북쪽 물가 말뚝마을(5, 거점) → 둑마루(7, 수문 감개) → 물이 빠지면 아랫마을(1, 전투) → 주물 공방(2층+지하: 조율종 차례, 둘째 수문) → 종탑(3층, 버티기) → 종 구덩이(굴, 보스 하겐). 남쪽 물가 인양꾼 야영지(전투·협상·훔치기). 숨은 길: 북서 채석장(8) → 밧줄로 종탑 3층·부두에서 공방 2층. 물: floods lower(db_lower_dry)·pit(db_pit_dry).",
 {"air":{"motes":[["dust",1],["leaf",1]],"density":0.8,"haze":0.12,"mist_col":[0.62,0.74,0.72],"mist":[1.0,1.6,0.26,0.04]},
  "moods":[{"exposure":0.95,"tint":[0.95,1.02,1.02],"shadow":[0.72,0.84,0.94]},{"zone":"stilts","exposure":1.02,"tint":[1.1,1.0,0.86],"shadow":[0.86,0.84,0.92]},{"zone":"bell_pit","exposure":0.92,"tint":[0.86,1.0,1.04],"shadow":[0.6,0.76,0.9]},{"zone":"lower_town","when":["db_lower_dry"],"exposure":0.92,"tint":[0.94,1.0,0.94],"shadow":[0.66,0.78,0.8],"sfx":"far_bell"}]})
CLAY=["ground_mud","floor_dirt","floor_cobble"]
# ── 종 구덩이(굴) ── 바깥 고리 턱 4, 가운데 우물 바닥 2, 들머리 3
pit=r.cave("bell_pit",("종 구덩이","The Bell Pit"),[36,30],[[[2,13],[8,12],[8,18],[2,17]],[[7,8],[14,3],[24,3],[31,9],[32,18],[27,25],[17,27],[9,23],[6,16]],[[29,12],[34,11],[34,16],[29,16]]],
 [([[11,10],[16,6],[23,6],[28,11],[28,18],[23,23],[16,23],[11,19]],2,"ground_mud"),([[24,4],[31,9],[32,14],[28,13],[25,9]],4,"floor_cobble"),([[10,20],[17,26],[14,27],[8,22]],4,"floor_cobble")],height=3,floor="floor_cobble",rock=7)
r.meta("bell_pit",("종 구덩이","The Bell Pit"),"medium","combat_close_main")
# ── 주물 공방 2층 + 지하 ──
f1=S(["###############","#......#N....U#","#......#......#","#......d......#","#......#......#","#......####d###","#.............#","#.............#","#.............#","#.............#","#####...#######"],("주물 공방","The Foundry"),1,4.0,"paver",
 props=[["forge","cold",2,1],["bellows","torn",4,1],["quench_tub","dry",5,3],["crucible","spilled",2,4],["casting_mold","stack",9,1],["casting_mold","empty",9,3],["shield_rack","empty",11,1],["workbench","empty",2,7],["tool_rack_wall","sparse",4,6],["barrel","broken",12,8],["rubble","small",6,8,W],["mud_stain","a",8,8,W],["puddle","medium",4,8,W],["great_bell","leaning",10,8]],
 zones=[{"id":"foundry","rect":[1,1,13,9]}],light_sources=[L("foundry_glim",7,7,1,4),L("foundry_glim_b",11,3,1,3)])
f2=S(["###############","#U.....#.....N#","#......#......#","#......d......#","#......#......#","########......#","#.............#","#.............#","#.............#","#.............#","###############"],("종장이의 방","The Bellfounder's Rooms"),4,3.6,
 props=[["bed","bare",2,8],["dresser","open",4,6],["desk","cluttered",11,6],["bookshelf","half",13,6],["stool","base",11,7,W],["cabinet","open",8,6],["books","scattered",9,8,W],["carpet","worn",5,8],["temple_bell","frame",3,1],["scrolls","open",6,4,W],["candles","stubs",12,8,W],["trinket","figurine",4,9,W]],
 zones=[{"id":"founder_rooms","rect":[1,1,13,9]}],light_sources=[L("rooms_lamp",11,8,2,4),L("bells_lamp",4,3,2,3)],
 objects=[lever("tune_%s"%i,[x,2 if x!=5 else 4],("조율종 두드리기","Strike the tuning bell"),[{"sequence":"db_tuning","step":n,"of":4,"flag":"db_vault_open","note":T("네 음이 맞물렸다 — 아래층 어딘가에서 빗장이 풀렸다","The four notes lock together. Somewhere below, a bolt slides back"),"wrong":[]}],off="temple_bell.frame",on="temple_bell.rope",once=False) for i,x,n in(("cracked",2,3),("small",3,1),("mute",5,4),("great",6,2))],
 examines=[ex("tuning_verse",[1,3],"int","religion",10,T("벽에 새긴 가락","The Verse on the Wall"),
   T("「새벽은 가장 작은 입으로 말하고, 한낮은 가장 큰 배로 웃는다. 저녁은 금이 가야 제 소리가 나고, 밤은 혀가 없다.」 줄마다 손때가 묻었다. 종 넷의 차례다. 작은 종, 큰 종, 금 간 종, 추 없는 종.","\"Dawn speaks with the smallest mouth. Noon laughs with the widest belly. Evening rings true only once it cracks, and night has no tongue.\" Each line is worn by fingers. It is an order for the four bells: small, great, cracked, and the one with no clapper."),
   T("「새벽은 가장 작은 입으로 말하고, 한낮은 가장 큰 배로 웃는다. 저녁은 금이 가야 제 소리가 나고, 밤은 혀가 없다.」","\"Dawn speaks with the smallest mouth. Noon laughs with the widest belly. Evening rings true only once it cracks, and night has no tongue.\"")),
  ex("hagen_letter",[10,7],"int","investigation",10,T("책상 위의 편지","The Letter on the Desk"),
   T("「오다, 종이 멎지 않소. 소리가 닿은 아이들이 문간에서 느려지고 있소. 장정 쉰하나를 데리고 내려가 추를 떼겠소. 우리가 올라올 때까지 수문을 붙들어 주시오. 하겐.」 봉투가 없다. 답장이 뒷면에 있다. 한 줄, 다른 글씨다. 「미안해요.」","\"Oda, the bell will not stop. The children it touches are slowing in their doorways. I am taking fifty-one men down to pull the clapper. Hold the gate until we come up. Hagen.\" There is no envelope. The answer is on the back, one line in another hand: \"I'm sorry.\""),
   T("하겐이 촌장 오다에게 쓴 편지다. 「우리가 올라올 때까지 수문을 붙들어 주시오.」 뒷면에 다른 글씨로 한 줄. 「미안해요.」","A letter from Hagen to the elder, Oda: \"Hold the gate until we come up.\" On the back, in another hand: \"I'm sorry.\""),unlock=["db_letter"])])
f2["examines"][1]["fail"]["unlock"]=["db_letter"]
fc=S(["###############","#############.#","#............U#","#.............#","#....#####....#","#....#...#....#","#....#...#....#","#....##d##....#","#.............#","#.............#","###############"],("공방 지하 물길","The Foundry Culvert"),3,3.4,"paver",
 props=[["barrel","intact",2,2],["ingots","copper_pallet",4,2],["ingots","iron_stack",6,2],["iron_ore","sacks",8,2],["coal_pile","pile",12,8],["puddle","small",7,8,W],["rubble","small",3,8,W],["storage_jar","group",1,5]],
 zones=[{"id":"foundry_culvert","rect":[1,1,13,9]}],light_sources=[L("culvert_glim",10,3,1,4),L("culvert_glim_b",7,8,1,4)],
 objects=[{"id":"vault_door","cell":[7,7],"material":"metal","hp":40,"ac":19,"blocks_movement":True,"blocks_sight":True,"art":"locked_door.iron_barred","door":{"open":False,"art_closed":"locked_door.iron_barred","art_open":"locked_door.open","art_locked":"locked_door.iron_barred"},"lock":{"dc":20,"key":"","locked":True}},
  chest("founder_chest",[7,5],0,{"founders_apron":1,"gold":45,"bell_dust":2}),
  lever("pit_valve",[2,6],("둘째 수문 돌리기","Turn the second gate"),[{"flag":"db_pit_dry","do":"on","note":T("발밑에서 물이 빠지는 소리가 오래 이어진다. 종 구덩이가 드러났다","Water drains beneath your feet for a long while. The bell pit lies open")}],off="valve_wheel.idle",on="valve_wheel.turned")])
r.house("foundry",[37,30],1,[f1,f2],"keep","stone",{"type":"ew","key":"slate","rise":0.62,"chimneys":[[40.0,32.0],[48.5,32.0]]},fc,"주물 공방 — 1층 도가니(아랫마을 물이 빠져야 들어감), 2층 종장이의 방(편지·조율종 넷), 지하 물길(금고 = 조율종 차례 또는 따기 20, 둘째 수문)")
# ── 종탑 3층 ──
t1=S(["#############","#....#.....U#","#....#......#","#....d......#","#....#......#","######......#","#...........#","#...........#","#...........#","#...........#","#####...#####"],("잠긴 종탑","The Sunken Tower"),1,4.0,"paver",
 props=[["pew","short",2,7],["pew","short",2,9],["pew","short",9,7],["temple_font","dry",10,9],["rubble","small",7,8,W],["mud_stain","wet",5,8,W],["crate","broken",2,1,W],["rope_coil","stack",3,1],["barrel","broken",1,4]],
 zones=[{"id":"tower_nave","rect":[1,1,11,9]}],light_sources=[L("nave_glim",6,7,1,4)],objects=[crate("nave_crate",[1,2],{"white_bread":3,"holy_water":1,"gold":9})])
t2=S(["#############","#U.........N#","#...........#","#...........#","#...........#","#...........#","#...........#","#...........#","#...........#","#...........#","#############"],("종줄 방","The Rope Room"),4,3.6,"floorboard",
 props=[["temple_bell","rope",6,2],["bench","base",4,6],["rope_coil","spool",9,8],["candles","stubs",3,3,W],["bones","scatter_a",8,5,W],["storage_jar","crock",1,9]],zones=[{"id":"rope_room","rect":[1,1,11,9]}],light_sources=[L("rope_glim",6,5,2,4)],
 examines=[ex("nameplates",[6,8],"wis","insight",10,T("문패 더미","The Heap of Nameplates"),
  T("마을 사람들이 집마다 문패를 떼어 여기 모아 두었다. 물이 차오르는 동안 한 일이다. 도망칠 시간에 이름을 옮겼다. 쉰두 장이다. 맨 위는 「로트 — 하겐, 미레」.","As the water rose, someone went door to door and brought the nameplates here. They spent the time they had to run on carrying names. There are fifty-two. The top one reads: \"Rote. Hagen, Mire.\""),
  T("집집의 문패가 쌓여 있다. 쉰두 장이다.","Nameplates from every house, stacked in a heap. Fifty-two of them."),unlock=["db_nameplates"])])
t2["examines"][0]["fail"]["unlock"]=["db_nameplates"]
t3=S(["#############","#..........N#"]+["#...........#"]*8+["#############"],("종루","The Belfry"),4,3.6,"floorboard",
 props=[["great_bell","hung_l",3,3],["great_bell","hung_r",9,3],["rubble","small",5,8,W],["railing","broken",2,9],["rope_coil","single",9,9],["crate","stack",1,1]],zones=[{"id":"belfry","rect":[1,1,11,9]}],flags=[{"rect":[0,0,13,11],"flags":["no_camp"]}],
 light_sources=[L("belfry_glim",6,5,3,4)],
 objects=[lever("belfry_rope",[6,2],("종줄 당기기 — 물속의 것들이 들을 것이다","Pull the bell rope — the things in the water will hear"),[{"flag":"db_tower_rung","do":"on","note":T("젖은 발소리가 계단을 오른다","Wet footsteps climb the stairs")}],off="temple_bell.rope",on="temple_bell.frame"),
  {"id":"ringer_locker","cell":[11,8],"material":"wood","hp":12,"ac":15,"blocks_movement":True,"art":"chest.locked","art_open":"chest.open","lock":{"dc":25,"key":"","locked":True},"loot":{"floodgate_shield":1,"gold":40}}])
r.house("tower",[14,40],1,[t1,t2,t3],"keep","stone",{"type":"ns","key":"slate","rise":0.9,"belfry":[3,2.7]},None,"종탑 — 1층 예배칸, 2층 문패 더미, 3층 종루(종줄 = 네 라운드 버티기, 채석장에서 밧줄로도 들어온다)",links=[])
A=r.at
for i,c in enumerate(([3,8],[6,9],[9,8])): r.foe("tower_drowned_%d"%i,A("tower",2,c),"drowned_villager","db_tower",(0,-1),when=["db_tower_rung","!db_tower_held"])
r.link([43,28],A("foundry",1,[7,9]),"rope",("부두 밧줄로 공방 지붕창에","Along the pier rope to the foundry skylight"),("밧줄로 부두에","Back along the rope to the pier"))
r.link([22,10],A("tower",2,[10,1]),"rope",("채석 밧줄로 종루에 내려가기","Down the quarry line to the belfry"),("채석장으로 오르기","Up to the quarry"))
r.link([24,60],pit(3,15),"cave",("종 구덩이로 내려가기","Down into the bell pit"),("아랫마을로 나가기","Out to the lower town"),art_a="pit_trap.empty",art_b="stairs_up.worn")
r.link([63,40],[60,40],"ladder",("둑 사다리 오르기","Climb the dam ladder"),("둑 밑으로","Down to the foot of the dam"))
# ── 땅 ──
r.pre=[{"type":"fill","material":"grass","floor":"ground_meadow","height":4},
 reg("북쪽 물가 마을 터",[[9,13],[62,11],[64,25],[56,26.5],[12,26.5]],5),
 reg("북쪽 채석 산등성이",[[0,0],[84,0],[84,14],[66,12],[60,7],[28,8],[26,13],[14,15],[9,26],[0,30]],10,"ground_rock","stone","cliff",1.2),
 reg("서쪽 벼랑",[[0,26],[9,25],[8,48],[10,68],[0,72]],10,"ground_rock","stone","cliff",1.2),
 reg("남쪽 산등성이",[[0,72],[12,74],[40,77],[60,77],[84,74],[84,84],[0,84]],9,"ground_rock","stone","cliff",1.0),
 reg("옛 채석장 턱",[[12,3],[26,2.5],[27,11.5],[18,13],[11,11]],8,"ground_rock","stone","cliff",0.5),
 reg("둑 밑 골짜기",[[63,32],[84,30],[84,68],[63,68]],2,"ground_meadow","grass","slope",1.0,run=1),
 reg("마을이 있던 못 바닥",[[11,27.5],[56,27.5],[58,40],[58,58],[52,66],[26,66],[13,60],[10,44]],1,"ground_mud","earth","cliff",0.6)]
r.town.closed("촌장 댁",33,9,42,15,"cottage",[4,2.2],{"type":"ew","key":"shingle","rise":0.62,"chimneys":[[35.4,11.0]]},base=5)
r.town.closed("베 짜는 집",46,9,54,15,"cottage",[4,2.0],{"type":"ew","key":"shingle","rise":0.6},base=5)
r.town.closed("그물 집",17,16,23,21,"cottage",[4,1.6],{"type":"ew","key":"shingle","rise":0.6},base=5)
for i,(x0,y0,x1,y1) in enumerate(((13,31,19,36),(24,33,31,38),(30,45,36,50),(43,46,50,51),(40,56,47,61),(28,54,34,58))):
    r.town.closed("물에 잠겼던 집 %d"%i,x0,y0,x1,y1,"cottage",[3,1.6],{"type":"ew","key":"shingle","rise":0.5},base=1,lit=False)
r.layers=[
 rect("둑",57,18,61,72,7,"floor_cobble","stone","cliff"),
 wallrow("맵 테두리",[[0,0],[83,0],[83,83],[0,83],[0,0]]),
 {"type":"river","note_ko":"둑 밑 물길","points":[[62,50],[70,51],[84,55]],"width":[4,5],"deep_width":2.0,"bank":"earth","bank_floor":"floor_dirt","material":"earth","floor":"ground_mud","height":1},
 road("큰길: 동쪽 들머리 → 둑 밑 → 북쪽 마을",[[83,61],[76,61],[70,58],[69,50],[69,40],[70,30],[67,22],[60,19.5],[50,20],[38,20],[28,21],[25,24]],3,surface="",bridge="wood"),
 road("둑 밑 → 남쪽 물가 → 인양꾼 터",[[70,58],[67,66],[64,71],[56,73.5],[46,71],[36,71],[26,71]],2.4),
 road("채석장 가는 숨은 길",[[25,24],[14,24],[11.5,19],[13,14],[15,11.5]],1.6,"ground_hardpan"),
 rect("동쪽 부두(돌)",41,26,44,29,5,"floor_flag","stone","cliff"),rect("서쪽 부두(돌)",23,26,25,29,5,"floor_flag","stone","cliff"),
 *[rect("마을 내려가는 계단 %d"%h,32,y,35,y,h,"floor_cobble","stone","none") for h,y in((4,25),(3,26),(2,27),(1,28))],
 *[rect("남쪽 물가 계단 %d"%h,44,y,46,y,h,"floor_cobble","stone","none") for h,y in((4,67),(3,66),(2,65),(1,64))],
 road("물 밑의 큰거리",[[33.5,29],[33.5,41],[39.5,45],[39.5,53],[37.5,57],[37.5,62],[45,63.4]],2.6,"floor_cobble","stone",grade=False),
 road("물 밑의 종탑 길",[[33.5,41.6],[28.6,44],[28.3,51],[25,53.5],[24,60]],2.2,"floor_cobble","stone",grade=False),
 road("종탑 문 앞",[[25,53.5],[19.5,53],[19.5,51]],1.8,"floor_cobble","stone",grade=False),
 road("물 밑의 공방 길",[[33.5,43],[43.5,43.5],[44,41]],2.2,"floor_cobble","stone",grade=False),
 noway("북쪽 산등성이는 못 간다",R(27,0,83,5)),
 woods("동쪽 언덕 숲",[[72,14],[84,15],[84,30],[74,31]],AUT,0.3),woods("남동 숲",[[70,64],[84,66],[84,74],[70,74]],AUT,0.3),
 woods("물가 나무",[[10,64],[24,68],[24,75],[8,74]],PINE,0.22),
 litter("갈대·물풀",[["cattail",4,"a"],["cattail",3,"b"],["reed_thorn",2,"a"],["grass_tall",2,"dry"]],0.16,[[62,44],[84,48],[84,62],[62,58]]),
 litter("못 바닥 찌꺼기",[["debris_wood",2,"planks"],["debris_wood",2,"splinters"],["mud_stain",4,"a"],["mud_stain",3,"wet"],["puddle",3,"small"],["puddle",2,"medium"],["flotsam",2,"mixed"],["bones",1,"scatter_a"],["storage_jar",1,"cracked"]],0.10,[[11,28],[57,28],[57,65],[12,62]],("floor_flag","floorboard")),
 litter("물가 풀",[["grass_tall",4,"dry"],["weeds",3,"tuft_dry"],["fallen_leaves",3,"autumn"],["gravel",1,"sparse"]],0.07)]
r.party(78,60); r.entry("vale_entry",79,61)
r.exit([[82,y] for y in(60,61,62)],"ashbrook_vale","drowned_bells_entry","잿개울 골짜기로","To Ashbrook Vale")
r.add("floods",{"id":"lower","note_ko":"아랫마을 — 첫째 수문","dry":["db_lower_dry"],"max_height":1,"points":[[9.5,27.5],[57,27.5],[57,65],[44,65],[27,68],[9.5,62]]},
 {"id":"pit","note_ko":"종 구덩이 어귀 — 둘째 수문","dry":["db_pit_dry"],"max_height":1,"points":R(18,57,29,65)})
r.add("flag_effects",{"flag":"db_vault_open","effects":[{"type":"unlock","object":"vault_door"}]},
 {"flag":"db_bell_heard","effects":[{"type":"mark","object":"sluice_winch","text":T("둑마루의 수문 감개","The sluice winch on the dam")}]},
 {"flag":"db_salvage_known","effects":[{"type":"mark","spawn":"lasko","text":T("수문 손잡이를 가져간 인양꾼","The salvager who took the crank")}]},
 {"flag":"db_pit_dry","effects":[{"type":"mark","cell":[24,60],"text":T("드러난 종 구덩이","The bell pit, laid bare")}]})
# ── 구역 ──
r.zone("dam_foot",r=(63,34,83,67),name=("종골 둑","The Bellhollow Dam"),size="small")
r.zone("stilts",[12,14],[62,12],[63,26],[12,26],name=("말뚝마을","The Stilt Village"),size="small")
r.zone("dam",r=(57,27,61,70)); r.zone("quarry",[11,3],[27,2],[27,12],[18,13.5],[11,11.5],name=("옛 채석장","The Old Quarry"),size="small")
r.zone("salvage",[22,66.5],[56,68],[58,75],[22,75],name=("인양꾼 터","The Salvagers' Landing"),size="small",reward="combat_close_booster")
r.zone("lower_town",[11,28.5],[57,28.5],[57,64],[26,66],[12,60],name=("물에 묻은 마을","The Drowned Village"),size="medium",reward="combat_close_major")
r.meta("belfry",("물 위의 종루","The Belfry Above the Water"),"small","combat_close_booster"); r.meta("founder_rooms",("종장이의 방","The Bellfounder's Rooms"),"small"); r.meta("foundry_culvert",None,None,None)
r.add("holds",{"zone":"belfry","rounds":4,"faction":"db_tower","set":["db_tower_held"],"sign":T("종소리가 물속의 것들을 부른다 — 네 라운드를 버텨라","The bell calls up what lies in the water. Hold for four rounds"),"text":T("종이 멎는다. 물속의 것들이 돌아서서 계단을 내려간다","The bell falls silent. The drowned turn and go back down the stairs")})
r.way("bellhollow_road",[76,60],"종골 들머리","Bellhollow Road"); r.way("stilt_village",[29,22],"말뚝마을","The Stilt Village"); r.way("bell_dam",[59,30],"둑마루","The Dam Crest"); r.way("salvage_landing",[48,72],"인양꾼 터","The Salvagers' Landing")
# ── 둑 위 장치 ──
r.add("objects",
 lever("sluice_winch",[59,47],("수문 감개 돌리기","Turn the sluice winch"),[{"flag":"db_lower_dry","do":"on","note":T("둑이 우르릉 울린다. 십오 년 묵은 물이 빠진다","The dam groans. Fifteen years of water runs out")}],off="winch.idle",on="winch.turned2",requires=["db_handle","!db_lower_dry"]),
 lever("sluice_gear",[59,50],("맨손으로 톱니 돌리기","Turn the gears by hand"),[{"flag":"db_lower_dry","do":"on","note":T("손바닥이 벗겨진다. 톱니가 한 칸씩 넘어간다. 물이 빠진다","Your palms tear. The gears give, one tooth at a time, and the water runs out")}],off="valve_wheel.rusted",on="valve_wheel.turned",check=["str","athletics",17],requires=["!db_lower_dry"]),
 crate("dam_crate",[60,33],{"supply_pack":1,"gold":12}),
 chest("quarry_chest",[15,5],15,{"gold":55,"potion_of_healing":2,"bell_dust":1}),
 {"id":"salvage_powder","cell":[39,69],"material":"wood","hp":5,"ac":12,"blocks_movement":True,"art":"barrel.intact","contents":{"surface":"oil","radius":1}},
 crate("salvage_goods",[33,73],{"supply_pack":1,"potion_of_healing":1,"gold":18}),
 chest("street_chest",[27,42],15,{"gold":48,"drowned_ring":1}),
 lever("knell_a",pit(12,8),("조율종 울리기 — 물속의 사람을 재운다","Ring the tuning bell — it lays the drowned to rest"),[{"vanish":"drowned_villager","note":T("물속의 사람이 눕는다","one of the drowned lies down")}],off="temple_bell.frame",on="temple_bell.rope",check=["dex","performance",12]),
 lever("knell_b",pit(26,21),("조율종 울리기 — 물속의 사람을 재운다","Ring the tuning bell — it lays the drowned to rest"),[{"vanish":"drowned_villager","note":T("물속의 사람이 눕는다","one of the drowned lies down")}],off="temple_bell.frame",on="temple_bell.rope",check=["dex","performance",12]),
 lever("knell_c",pit(29,10),("금 간 종 울리기 — 하겐의 망치가 무뎌진다","Ring the cracked bell — Hagen's hammer falters"),[{"dim":"hagen_rote","action":"founders_hammer","note":T("하겐의 손이 떨린다","Hagen's hands shake")}],off="temple_bell.frame",on="temple_bell.rope",check=["dex","performance",12]))
r.add("examines",
 ex("sluice_ledger",[60,44],"int","investigation",11,T("수문 장부","The Sluice Ledger"),
  T("날마다 여닫은 때를 적었다. 마지막 줄은 황혼낙하 그날이다. 「저녁 종 뒤. 닫음.」 도둑이 망가뜨렸다면 장부를 적을 리 없다. 닫은 사람이 제 손으로 적었다. 마을 공고문과 같은 글씨, 촌장의 글씨다.","It records every opening and closing. The last line is the day of Duskfall: \"After the evening bell. Closed.\" A thief who broke the gate would not have written it down. Whoever closed it signed for it, in the same hand as the village notices. The elder's."),
  T("마지막 줄은 황혼낙하 그날이다. 「저녁 종 뒤. 닫음.」 누군가 제 손으로 적었다.","The last line is the day of Duskfall: \"After the evening bell. Closed.\" Someone wrote it by hand."),unlock=["db_ledger"]),
 ex("wet_walker",[71,57],"wis","medicine",11,T("길 위의 시체","The Body on the Road"),
  T("물에 오래 있던 몸이다. 그런데 발바닥에 흙이 묻었다. 죽은 뒤에 걸어왔다. 손은 아직 줄을 당기는 모양이다. 종지기의 손이다.","This body has been in water a long time, yet there is dirt on the soles of its feet. It walked here after it died. The hands are still curled as if around a rope. A bell-ringer's hands."),
  T("물에 오래 있던 몸이다. 발바닥에 마른 흙이 묻었다.","This body has been in water a long time. There is dry dirt on the soles of its feet."),unlock=["db_heard_bell"]),
 ex("village_notice",[36,17],"int","history",8,T("마을 공고문","The Village Notice"),
  T("「수문을 망가뜨린 도둑 바엘 둔을 마을에서 내쫓았다. 열다섯 해가 지나도 우리는 잊지 않는다. 촌장 오다 벨름.」 둔. 남쪽 물가 인양꾼들의 깃발에도 그 이름이 있다.","\"Bael Dunn, the thief who broke the gate, was driven from this village. Fifteen years on, we have not forgotten. Oda Belm, Elder.\" Dunn. The same name flies on the salvagers' flag across the water."),
  T("「수문을 망가뜨린 도둑 바엘 둔을 마을에서 내쫓았다. 촌장 오다 벨름.」","\"Bael Dunn, the thief who broke the gate, was driven from this village. Oda Belm, Elder.\""),unlock=["db_notice"]),
 ex("lasko_locker",[52,73],"dex","sleight_of_hand",13,T("인양꾼 두목의 궤짝","The Salvage Boss's Locker"),
  T("그물 밑에 손을 넣었다. 쇠 손잡이가 잡힌다. 톱니가 감개와 맞는다. 아무도 보지 못했다.","You slip a hand beneath the nets and close it around an iron crank. The teeth will fit the winch. No one saw."),
  T("쇠붙이가 부딪쳤다. 갑판 쪽에서 고개가 돌아간다. 손을 뺐다.","Metal clinks. A head turns by the rafts, and you draw your hand back."),unlock=["db_handle"],requires=["!db_handle"]),
 ex("quarry_marks",[18,8],"wis","survival",12,T("닳은 밧줄 고리","The Worn Rope Ring"),
  T("돌 고리에 새 밧줄이 매여 있다. 종루까지 이어진다. 아이 신발 자국이 여럿이다. 누군가 자주 오간다.","A new rope is tied to the old stone ring. It runs all the way to the belfry. There are a child's footprints, many of them. Someone comes here often."),
  T("돌 고리에 새 밧줄이 매여 있다. 종루까지 이어진다.","A new rope is tied to the old stone ring. It runs all the way to the belfry."),unlock=["db_pim_rope"]),
 ex("doorways",[31,40],"wis","insight",11,T("문간의 사람들","The People in the Doorways"),
  T("집집마다 문간에 사람이 서 있었던 자국이 있다. 물이 들어오기 전에 이미 멈춰 있었다. 물은 이들을 죽이지 않았다. 종이 먼저였다.","In every doorway there are marks where someone stood. They had already stopped before the water came. The water didn't take these people. The bell did."),
  T("집집마다 문간에 사람이 서 있었던 자국이 있다.","In every doorway there are marks where someone stood."),unlock=["db_doorways"]))
# ── 사람 ──
ODA=look("#c8a080","#c8c0b0","#4a5a5e","hair_bun",["shawl"],"#7a8a86"); RENNA=look("#b88860","#8a8074","#7a4a4a","hair_braid",["shawl"],"#b8864a"); PIM=look("#d0a888","#6a3a1e","#4a7a72","hair_messy",["scarf"],"#c8a03a")
LASKO=look("#a87850","#2e241c","#5a4a34","hair_swept",["glove_left"],"#8a4a2a")
r.npc("oda",[31,19],"db_oda",("촌장 오다 벨름","Oda Belm, the Elder"),ODA,story="oda_belm",when=["!db_oda_left"],faction="stilts")
r.npc("renna",[48,18],"db_renna",("베 짜는 레나","Renna the Weaver"),RENNA,faction="stilts",when=["!db_bell_sold"])
r.npc("pim",[24,25],"db_pim",("뱃사공 핌","Pim the Ferrier"),PIM,story="pim",faction="stilts",when=["!db_hagen_done"])
r.npc("pim_pit",pit(5,14),"db_pim_bell",("뱃사공 핌","Pim the Ferrier"),PIM,story="pim",faction="stilts",f=(1,0),when=["db_hagen_done","!db_bell_right","!db_bell_broken","!db_bell_sold"])
r.npc("pim_after",[27,23],"db_pim_after",("뱃사공 핌","Pim the Ferrier"),PIM,story="pim",faction="stilts",when=["db_bell_right|db_bell_broken"])
for i,(c,l,n) in enumerate((([38,23],look("#c09070","#4a3020","#5a6a5a"),("그물 깁는 사람","Net-Mender")),([53,22],look("#d8b090","#8a8074","#6a5a48"),("늙은 어부","Old Fisher")))): r.npc("folk_%d"%i,c,"db_folk",n,l,faction="stilts",when=["!db_bell_sold"])
r.npc("lasko",[44,71],"db_lasko",("인양꾼 라스코 둔","Lasko Dunn, Salvager"),LASKO,"lasko_dunn",story="lasko_dunn",faction="salvagers",death_flags=["db_handle","db_lasko_dead"])
for i,(c,m) in enumerate((([38,71],"salvage_diver"),([49,69],"salvage_diver"),([34,70],"salvage_diver"),([51,71],"salvage_diver"))):
    r.d["spawns"].append({"id":"diver_%d"%i,"cell":c,"monster":m,"team":"neutral","faction":"salvagers","facing":[0,-1],"dialogue":"db_diver"})
# ── 적 ──
for i,(c,m) in enumerate((([36,41],"drowned_villager"),([30,42],"drowned_villager"),([39,53],"drowned_villager"),([32,51],"drowned_villager"),([36,55],"bell_crier"))): r.foe("drowned_%d"%i,c,m,"db_drowned",(0,-1),when=["db_lower_dry"])
r.foe("hagen_rote",pit(20,14),"hagen_rote","db_pit",(-1,0),story_id="hagen_rote",dialogue="db_hagen",death_flags=["db_hagen_done"],when=["!db_hagen_done"])
for i,c in (("a",(16,9)),("b",(22,20))): r.foe("pit_drowned_"+i,pit(*c),"drowned_villager","db_pit",(-1,0),when=["!db_hagen_done"])
r.foe("pit_crier",pit(26,10),"bell_crier","db_pit",(-1,0),when=["!db_hagen_done"])
# 굳은 사람들(문간)
for i,(c,f,p) in enumerate((([16,37],(0,1),"idle"),([28,39],(1,0),"cast_point"),([47,52],(0,1),"walk"),([43,62],(0,-1),"idle"),([31,59],(1,0),"walk"))): r.fig("stopped_%d"%i,c,person(),f,(p,0.3),size=0.72 if i in(1,3) else 1.0)
# ── 소품 ──
r.solid(("boat","beached",15,25),("barrel","stack",40,17),("barrel","water",45,17),("firewood","cord",55,16),("clothesline","laundry",29,17),("workbench","empty",52,17),("crate","stack",25,18),("notice_board","notices",36,16),("well","roofed",43,22),("chicken_coop","closed",57,13),("produce_crate","roots",41,17),
 ("street_lamp","lit",30,23),("street_lamp","lit",48,22),("street_lamp","unlit",58,34),("street_lamp","unlit",58,56),("street_lamp","unlit",35,38),("street_lamp","bent",40,46),("signpost","two",72,59),("crate","broken",73,56),
 ("tent","hide",35,68),("tent","hide",46,73),("rope_coil","stack",51,73),("boat","mast",53,69),("boat","wreck",26,70),("crate","stack",30,72),("barrel","stack",32,69),("winch","idle",41,69),("temple_bell","frame",37,73),("firepit","embers",42,72),("flag_pole","tattered",48,74),
 ("mine_cart","rubble",13,8),("crate","broken",24,5),("rock","large_b",20,5),("mine_support","collapsed",23,7),
 ("statue_robed","weeping",25,53),("fountain","broken",38,47),("cart","broken",41,54),("bench","broken",35,44),("market_stall","wrecked",38,44),("headstone","round",17,56),("headstone","point",14,55),
 {"id":"great_bell","v":"leaning","at":pit(20,12)},{"id":"casting_mold","v":"empty","at":pit(24,17)},{"id":"rope_coil","v":"stack","at":pit(30,12)},{"id":"mine_support","v":"sagging","at":pit(9,11)},{"id":"mine_support","v":"collapsed","at":pit(17,24)},{"id":"barrel","v":"broken","at":pit(12,22)})
r.walk(("corpse","rotten",71,57),("footprints","wet",73,59),("footprints","wet",75,60),("footprints","wet",32,29),("books","open",60,44),("offerings","candles",24,27),("offerings","flowers",33,24),("blanket","folded",47,17),("drag_marks","a",43,71),("bones","crossed",30,54),
 {"id":"puddle","v":"medium","at":pit(15,15)},{"id":"puddle","v":"murky","at":pit(23,13)},{"id":"puddle","v":"small","at":pit(18,20)},{"id":"bones","v":"pile","at":pit(14,12)},{"id":"abandoned_things","v":"boot","at":pit(25,15)},{"id":"abandoned_things","v":"bucket","at":pit(17,18)},{"id":"skull","v":"pair","at":pit(24,20)},{"id":"rubble","v":"scatter","at":pit(20,17)})
r.add("light_sources",L("lamp_stilt_a",30,23,3,5),L("lamp_stilt_b",48,22,3,5),L("salvage_fire",42,72,2,5),L("pit_glow",*pit(20,13),2,6),L("pit_glow_b",*pit(29,11),1,4),L("pit_glow_c",*pit(11,22),1,4),L("pit_mouth",*pit(4,15),1,3))
r.rb=[{"kind":"wall_low","x":57.4,"z":30.5,"len":3.0,"rot":0.0},{"kind":"stele","x":63.5,"z":31.5,"s":0.9,"tilt":0.05},{"kind":"rubble","x":64.0,"z":46.0,"n":6,"spread":0.8},{"kind":"rubble","x":41.0,"z":63.0,"n":6,"spread":0.8},{"kind":"tree","x":45.5,"z":24.5,"s":1.0,"leaf":"leaves_red"},{"kind":"tree","x":28.5,"z":15.5,"s":1.1,"leaf":"leaves_red"},{"kind":"tree","x":73.5,"z":47.5,"s":1.1,"leaf":"leaves_red"},{"kind":"tree","x":78.5,"z":56.5,"s":1.0,"leaf":"leaves_green"}]
r.rblk=[[45,24],[28,15],[73,47],[78,56],[63,31],[64,46]]
r.write()
# ── 잿개울 이음 ── 고블린 땅 정면 길 끝(30, 83)에서 서쪽 물가를 따라 종골로
TAG="[종골 길]"
link_hub("ashbrook_vale",{
 "layers":[road(TAG+" 상류 물가 길",[[31,83.5],[20,85],[10,86],[0,86.5]],2.2,surface="")],
 "transitions":[{"cell":[1,y],"to":"drowned_bells","spawn":"vale_entry","name":T("종골로","To Bellhollow")} for y in(85,86,87)],
 "spawns":[{"id":"drowned_bells_entry","cell":[5,86]}],
 "waypoints":[{"id":"bellhollow_path","cell":[12,86],"name":T("종골 가는 물가 길","The Bellhollow Path")}],
 "examines":[ex("bellhollow_sign",[16,84],"int","history",8,T("기울어진 이정표","A Leaning Signpost"),
   T("「종골 — 저녁 종 짓는 곳.」 글자 밑에 누가 칼로 덧새겼다. 「세지 마라.」 물이 상류에서 낮은 소리를 싣고 온다. 한 번. 한참 뒤에 또 한 번.","\"Bellhollow: Makers of the Evening Bells.\" Someone has scratched beneath it with a knife: \"Don't count.\" The stream carries a low sound down from above. Once. After a long while, once more."),
   T("「종골 — 저녁 종 짓는 곳.」 누가 밑에 덧새겼다. 「세지 마라.」","\"Bellhollow: Makers of the Evening Bells.\" Someone has scratched beneath it: \"Don't count.\""),unlock=["db_heard_road"])]},
 lambda k,x: x.get("note_ko","").startswith(TAG) or x.get("to")=="drowned_bells" or x.get("id") in("drowned_bells_entry","bellhollow_path","bellhollow_sign"))
