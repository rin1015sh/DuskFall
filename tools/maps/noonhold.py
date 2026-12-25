"""한낮 수도원 — 정오를 붙잡은 벼랑(월드 확장 R6, 1막 4레벨). `python3 tools/maps/noonhold.py` → data/maps/noonhold.json + 언덕길·호박 평원 이음."""
from region import *
r=Region("noonhold",("한낮 수도원","Noonhold"),80,92,1207,4,4,0.9,
 "월드 확장 R6(80×92) — 천 계단 들머리(높이 2) → 순례자 처마(5, 거점) → 무너진 아랫계단(5→11, 문지기) → 거울 뜰(11, 일곱 거울 차례) → 본당(12, 1층 회중석·2층 숙사·3층 정오의 방 = 보스 하룬, 지하 재 창고 = 옛 원장). 다른 길 둘: 서쪽 마른 폭포 협곡(2→5→8→11 밧줄, 재 떨어지는 구멍으로 지하에 바로) · 동쪽 벼랑길(5→9 미끼 터→14 와이번 둥지). 거울 빛이 비치는 뜰은 환해서 숨을 수 없다",
 {"air":{"motes":[["dust",1.4],["leaf",0.4]],"density":0.7,"haze":0.1,"mist_col":[0.92,0.84,0.66],"mist":[1.0,1.4,0.18,0.03]},
  "moods":[{"exposure":1.0,"tint":[1.08,1.0,0.86],"shadow":[0.8,0.78,0.9]},{"zone":"mirror_court","when":["!nh_mirrors_dark","!nh_mirror_broken"],"exposure":1.16,"tint":[1.16,1.08,0.86],"shadow":[0.9,0.84,0.8]},
   {"zone":"mirror_court","when":["nh_mirrors_dark|nh_mirror_broken"],"exposure":0.92,"tint":[1.1,0.9,0.78],"shadow":[0.72,0.68,0.9]},{"zone":"dry_gorge","exposure":0.88,"tint":[0.94,0.96,1.02],"shadow":[0.66,0.7,0.86]},{"zone":"wyvern_nest","exposure":1.04,"tint":[1.1,0.98,0.84],"shadow":[0.78,0.76,0.92]}]})
# ── 정오의 금고(굴) ──
vault=r.cave("noon_vault",("해가 세 든 방","The Room the Sun Rents"),[26,18],[[[3,9],[8,8],[8,13],[3,12]],[[8,9],[13,9],[13,11],[8,11]],[[12,4],[21,3],[23,9],[21,14],[12,14]]],
 [([[14,5],[20,5],[21,9],[20,12],[14,12]],3,"paver")],height=2,floor="floor_cobble",rock=6)
r.meta("noon_vault",("해가 세 든 방","The Room the Sun Rents"),"small","combat_close_booster")
# ── 본당 3층 + 지하 ── at (29, 9), 23×15
f1=S(["#######################","#....#...........#....#","#....#...........#...U#","#....d...........d....#","#....#...........#....#","######...........######","#.....................#","#.....................#","#.....................#","#.....................#","#.....................#","#N....................#","#.....................#","#.....................#","##########...##########"],("한낮 본당","The Noon Nave"),4,4.4,"paver",
 props=[["shrine_altar","dressed",11,2],["great_mirror","active",11,1],["candles","lit",9,2,W],["candles","lit",13,2,W],["pew","short",4,7],["pew","short",16,7],["pew","short",4,9],["pew","short",16,9],["pew","short",4,12],["pew","short",16,12],
  ["pillar_white","intact",7,6],["pillar_white","intact",15,6],["pillar_white","intact",7,11],["pillar_white","cracked",15,11],["bookshelf","half",1,1],["scrolls","pile",3,4,W],["prayer_books","stack",2,1],["washstand","jug",18,1],["bedding","stack",20,1],["offering_box","chest",9,12],["banner_hanging","border",3,6,W],["banner_hanging","border",19,6,W]],
 zones=[{"id":"noon_nave","rect":[1,6,21,8]},{"id":"noon_nave","rect":[6,1,11,5]}],light_sources=[L("nave_sun",11,4,5,5),L("nave_w",5,9,3,4),L("nave_e",17,9,3,4)],
 examines=[ex("nave_sermon",[9,4],"int","religion",11,T("강론대의 두루마리","The Sermon on the Lectern"),
   T("「해는 지지 않는다. 우리가 눈을 돌릴 뿐이다.」 새 원장의 글씨다. 그 밑에 긁어 지운 옛 강론이 비친다. 「일을 마쳤으면 그늘에 앉아라. 브란께서는 저녁밥 냄새를 좋아하신다.」","\"The sun does not set. We only look away.\" That is the new abbot's hand. An older sermon shows through where it was scraped off. \"When the work is done, sit in the shade. Bran is fond of the smell of supper.\""),
   T("「해는 지지 않는다. 우리가 눈을 돌릴 뿐이다.」 옛 글을 긁어 내고 그 위에 썼다.","\"The sun does not set. We only look away.\" It's written over something that was scraped away."),unlock=["nh_old_sermon"])],
 objects=[crate("nave_pantry",[20,4],{"white_bread":3,"holy_water":1,"gold":14})])
f2=S(["#######################","#....#.......#.......N#","#....#.......#........#","#....d.......d........#","#....#.......#........#","######.......##########","#....#.......#........#","#....#.......#........#","#....d.......d........#","#....#.......#........#","######.......##########","#U...#.......#........#","#....#.......#........#","#....d.......d........#","#######################"],("수사 숙사","The Dormitory"),4,3.6,"floorboard",
 props=[["bed","made",1,6],["bed","messy",3,6],["bed","made",1,9],["table","toppled",9,2],["bench","base",8,12],["bookshelf","empty",7,1],["washtub","laundry",11,1],["coat_pegs","hats",9,1,W],["prayer_kneeler","plain",16,6],["prayer_kneeler","cushion",19,6],["candles","unlit",18,9,W],["bookshelf","full",15,1],["lectern","open",17,1],["bookshelf_tall","half",19,1],["nest","base",19,12],["brazier","lit",17,11],["great_mirror","active",21,11],["bedding","pillows",15,12],["chair","e",14,2]],
 zones=[{"id":"noon_dorm","rect":[1,1,21,13]}],light_sources=[L("dorm_hall",9,7,2,4),L("dorm_reg",17,2,2,3),L("dorm_egg",18,12,3,3),L("dorm_cell",17,8,1,2)],
 objects=[{"id":"penance_door","cell":[13,8],"material":"wood","hp":22,"ac":15,"blocks_movement":True,"art":"locked_door.iron_barred","door":{"open":False,"art_closed":"locked_door.iron_barred","art_open":"locked_door.open","art_locked":"locked_door.iron_barred"},"lock":{"dc":15,"key":"","locked":True}},
  lever("egg_cradle",[20,12],("데운 모래에서 알을 꺼내기","Lift the egg from the heated sand"),[{"flag":"nh_has_egg","do":"on","note":T("알이 품 안에서 한 번 뒤척인다","The egg turns over once in your arms")}],off="nest.eggs",on="nest.base"),
  crate("dorm_crate",[1,4],{"potion_of_healing":1,"supply_pack":1,"gold":11})],
 examines=[ex("pilgrim_register",[18,3],"int","investigation",11,T("순례 명부","The Pilgrim Register"),
   T("해가 흔들린 밤부터 스물세 명. 이름마다 손등에 그린 반쪽 해, 그 옆에 작은 원이 있다. 원이 채워지면 「정오에 듦」. 스물둘이 채워졌다. 나간 날을 적는 칸은 자를 대고 그어 놓았는데, 한 칸도 쓰지 않았다. 마지막 이름은 욜 하른. 원이 비어 있다.","Twenty-three names since the night the sun shook. Beside each is a half sun, drawn as it looks on the back of a hand, and next to that a small circle. When the circle is filled, the note reads \"Entered noon.\" Twenty-two are filled. There is a neatly ruled column for the day of leaving, and nothing in it. The last name is Yol Harn. The circle is empty."),
   T("해가 흔들린 밤부터 스물세 명. 스물둘 옆에 「정오에 듦」이라고 적혀 있다. 나간 날을 적는 칸은 모두 비었다.","Twenty-three names since the night the sun shook. Twenty-two are marked \"Entered noon.\" The column for the day of leaving is blank all the way down."),unlock=["nh_register"]),
  ex("shoe_shelf",[7,2],"wis","insight",9,T("신발 선반","The Shoe Shelf"),
   T("순례자는 신을 벗고 본당에 든다. 선반에 신이 스물두 켤레다. 나갈 때 신으라고 가지런히 놓았다. 가장 앞의 것에는 거미줄이 없다. 누가 날마다 턴다.","Pilgrims take off their shoes before they enter. Twenty-two pairs stand on the shelf, set neatly for the way out. There are no cobwebs even on the oldest. Someone dusts them every day."),
   T("신이 스물두 켤레 놓여 있다. 나갈 때 신으라고 앞코를 문 쪽으로 돌려놓았다.","Twenty-two pairs of shoes, toes turned toward the door for the way out."),unlock=["nh_shoes"])])
for e in f2["examines"]: e["fail"]["unlock"]=e["success"]["unlock"]
f3=S(["#######################","#.....................#","#.....................#","#.....................#","#.....................#","#.....................#","#.....................#","#.....................#","#.....................#","#.....................#","#.....................#","#.N...................#","#.....................#","#.....................#","#######################"],("정오의 방","The Noon Chamber"),4,4.0,"paver",
 props=[["altar","ritual",11,4],["ash_pile","pyre",11,6,W],["scorch_mark","a",10,7,W],["scorch_mark","b",13,6,W],["ash_pile","ash",8,8,W],["pillar_white","glowing",6,3],["pillar_white","glowing",16,3],["pillar_white","intact",6,11],["pillar_white","cracked",16,11],["prayer_kneeler","cushion",9,10],["prayer_kneeler","plain",13,10],["candles","lit",2,2,W],["candles","lit",20,2,W],["abandoned_things","bundle",18,12,W]],
 zones=[{"id":"noon_room","rect":[1,1,21,13]}],flags=[{"rect":[0,0,23,15],"flags":["no_camp"]}],light_sources=[L("noon_beam",11,5,6,5),L("noon_l",4,9,3,4),L("noon_r",18,9,3,4)],
 objects=[lever("noon_glass_%s"%i,c,("거울을 벽으로 돌리기 — 원장의 빛이 준다","Turn the mirror to the wall — the abbot's light dims"),[{"dim":"abbot_harun","action":"noon_mace","note":T("철퇴의 빛이 사그라든다","The light on the mace sinks")},{"dim":"abbot_harun","action":"noon_brand","note":T("달군 쇠의 빛이 식는다","The glow on the brand cools")},{"dim":"abbot_harun","action":"noon_ray","note":T("빛줄기가 가늘어진다","The beam grows thin")}],off="great_mirror.active",on="great_mirror.dormant",check=["str","athletics",11]) for i,c in (("a",[2,6]),("b",[20,6]))]+[lever("noon_great_mirror",[11,2],("큰 거울을 깨뜨리기","Break the great mirror"),[{"flag":"nh_mirror_broken","do":"on","note":T("빛이 바닥에 쏟아졌다가 스민다","The light spills across the floor and soaks away")}],off="great_mirror.active",on="great_mirror.broken",once=True,requires=["nh_harun_down","dead_edwin_sorel","!nh_mirrors_dark"])],
 examines=[ex("noon_altar",[11,5],"wis","medicine",12,T("정오의 단","The Noon Altar"),
   T("돌판에 손 모양이 스물두 번 겹쳐 탔다. 왼손만, 손등을 위로. 표식은 정말 사라졌다. 손과 함께. 태우는 빛이 표식에서 멈춘 자국은 하나도 없다.","The outline of a hand is burned into the slab, twenty-two times over. Always the left, always palm down. The mark did vanish, and so did the hand beneath it. Nowhere on the stone is there any sign that the light stopped at the mark."),
   T("돌판에 손 모양이 여러 번 겹쳐 탔다. 재가 줄눈마다 끼었다.","The outline of a hand is burned into the slab, over and over. Ash has worked into every joint."),unlock=["nh_altar_hands"])])
f3["examines"][0]["fail"]["unlock"]=["nh_altar_hands"]
fc=S(["#######################","#U..............#.....#","#...............#.....#","#...............d.....#","#...............#.....#","#..####.....###########","#..####...............#","#..####...............#","#..####...............#","#.....................#","#.....................#","########......#########","#.............#.......#","#.............d.......#","#######################"],("재 창고","The Ash Cellar"),4,3.4,"paver",
 props=[["ash_pile","ash",6,2,W],["ash_pile","pyre",9,3,W],["ash_pile","ash",12,1,W],["ash_pile","ash",14,7,W],["ash_pile","pyre",18,9,W],["storage_jar","group",3,1],["storage_jar","cracked",13,4],["sack","pile",20,6],["cart","broken",9,12],["barrel","intact",1,9],["abandoned_things","boot",7,3,W],["abandoned_things","satchel",16,8,W],["rubble","small",3,12,W],["bones","scatter_a",11,9,W],["bed","bare",18,1],["books","stack",20,1],["candles","stubs",19,4,W],["crate","broken",16,12],["mine_support","sagging",8,10]],
 zones=[{"id":"ash_cellar","rect":[1,1,15,10]},{"id":"ash_cellar","rect":[14,6,8,5]},{"id":"ash_cellar","rect":[1,12,13,2]}],light_sources=[L("ash_chute_light",2,12,2,4),L("edwin_light",19,2,1,3),L("cellar_mirror_l",11,8,5,4,off=True)],
 objects=[{"id":"edwin_door","cell":[16,3],"material":"metal","hp":35,"ac":18,"blocks_movement":True,"art":"locked_door.iron_barred","door":{"open":False,"art_closed":"locked_door.iron_barred","art_open":"locked_door.open","art_locked":"locked_door.iron_barred"},"lock":{"dc":15,"key":"","locked":True}},
  lever("cellar_mirror",[4,9],("거울을 돌려 재 속까지 빛을 들이기","Turn the mirror to throw light into the ash"),[{"light":"cellar_mirror_l"},{"vanish":"ash_pilgrim","note":T("재 하나가 빛 속에서 가라앉는다","one of the ash-figures settles in the light")}],off="great_mirror.dormant",on="great_mirror.active",check=["wis","perception",11]),
  chest("cellar_chest",[20,13],15,{"gold":52,"potion_of_healing":1,"ash_glass_beads":1})],
 examines=[ex("ash_heap",[8,2],"wis","medicine",11,T("재 더미","The Heap of Ash"),
   T("장작 재가 아니다. 단추가 있고, 죔쇠가 있고, 유리로 녹은 반지가 있다. 아이 신발의 징도 있다. 체로 쳐서 쇠붙이를 골라낸 사람이 있다. 골라낸 것을 버리지는 못하고 항아리에 담아 두었다.","This isn't wood ash. There are buttons in it, and buckles, and a ring melted into glass. There are hobnails from a child's shoe. Someone sifted out the metal, couldn't bring themselves to throw it away, and put it in a jar."),
   T("장작 재가 아니다. 단추와 죔쇠가 섞여 있다.","This isn't wood ash. There are buttons in it, and buckles."),unlock=["nh_ash_seen"])])
fc["examines"][0]["fail"]["unlock"]=["nh_ash_seen"]
r.house("hall",[29,9],12,[f1,f2,f3],"keep","stone",{"type":"ew","key":"tile","rise":0.6,"chimneys":[[48.5,11.5]]},fc,"한낮 본당 — 1층 회중석, 2층 숙사(참회방 = 유니·욜, 순례 명부, 알 부화실), 3층 정오의 방(하룬, 거울 둘), 지하 재 창고(옛 원장, 재 된 순례자, 협곡으로 난 재 구멍)")
A=r.at
# ── 땅 ──
r.pre=[{"type":"fill","material":"grass","floor":"ground_meadow","height":2},
 reg("산 몸(거울 뜰 높이)",[[0,0],[80,0],[80,50],[74,60],[62,64],[50,60],[28,60],[24,64],[14,66],[0,70]],11,"ground_rock","stone","cliff",1.2),
 reg("북쪽 봉우리",[[0,0],[80,0],[80,14],[58,16],[55,7],[27,7],[24,16],[12,30],[0,40]],17,"ground_rock","stone","cliff",1.2),
 reg("본당 단",R(27,8,53,26),12,"paver","stone","none",0),
 reg("순례자 처마 단",[[27,59],[52,59],[64,62],[72,66],[72,78],[58,80],[42,81],[28,79],[26,68]],5,"ground_meadow","grass","cliff",0.8),
 reg("마른 폭포 협곡",[[4,46],[10,40],[21,42],[24,50],[23,62],[20,80],[5,80],[3,64]],2,"ground_rock","stone","cliff",0.8),
 reg("협곡 첫 턱",[[5,50],[13,49],[15,57],[7,60]],5,"ground_rock","stone","cliff",0.4),
 reg("협곡 둘째 턱",[[14,42],[21,43],[23,51],[16,52]],8,"ground_rock","stone","cliff",0.4),
 reg("벼랑길 아랫턱",[[60,60],[74,56],[79,60],[79,76],[70,78],[66,68]],5,"ground_hardpan","earth","cliff",0.6),
 reg("미끼 터",[[59,50],[79,48],[79,62],[70,63],[60,60]],9,"ground_hardpan","earth","cliff",0.6),
 reg("와이번 둥지 단",[[57,20],[78,18],[79,46],[66,48],[58,42]],14,"ground_rock","stone","cliff",0.8),
 reg("둥지 바위 어깨",[[70,19],[78,19],[78,30],[71,29]],17,"ground_rock","stone","cliff",0.6)]
STEPS=[rect("아랫계단 %d"%h,34,y,42,y+1,h,"floor_cobble","stone","none") for h,y in((6,58),(7,56),(8,54),(9,52),(10,50))]
r.layers=[
 {"type":"wall","note_ko":"맵 테두리","points":[[0,0],[79,0],[79,91],[0,91],[0,0]],"material":"stone"},
 road("천 계단 길: 남쪽 들머리 → 처마",[[40,90],[40,86],[39,83.5]],4,"floor_cobble","stone",grade=False),
 *[rect("처마 계단 %d"%h,36,y,42,y,h,"floor_cobble","stone","none") for h,y in((3,82),(4,81))],
 rect("처마 큰길",36,60,41,80,5,"floor_cobble","stone"),
 *STEPS,
 rect("거울 뜰",27,28,53,48,11,"floor_flag","stone"),
 rect("뜰에서 계단참",34,49,42,49,11,"floor_cobble","stone"),
 rect("본당 앞 단",36,24,43,27,12,"floor_flag","stone"),
 road("협곡 들머리",[[36,86],[26,86.5],[16,84],[13,76],[12,68],[13,62]],2.4,"ground_hardpan",grade=False),
 road("처마 → 벼랑길",[[41,72],[52,71],[62,70],[70,68],[74,64]],2.6,"ground_hardpan",grade=False),
 *[rect("벼랑길 오르막 %d"%h,72,y,77,y,h,"ground_hardpan","earth","none") for h,y in((6,65),(7,64),(8,63))],
 rect("벼랑길 오르막 꼭대기",70,58,77,62,9,"ground_hardpan","earth"),
 *[rect("둥지 오르막 %d"%h,59,y,63,y,h,"ground_rock","stone","none") for h,y in((10,51),(11,50),(12,49),(13,48))],
 rect("둥지 오르막 꼭대기",59,44,63,47,14,"ground_rock","stone"),
 rect("뜰과 둥지 사이 바위 끊음",54,20,56,46,11,"ground_rock","stone"),
 noway("서쪽 산등성이는 못 간다",[[0,0],[27,0],[27,28],[24,40],[10,39],[3,46],[2,66],[0,70]]),
 noway("북쪽 봉우리는 못 간다",R(0,0,79,7)),noway("북동 봉우리",R(54,0,79,17)),
 noway("협곡 동쪽 산등성이",[[25,50],[33,50],[33,58],[26,62],[24,64]]),noway("계단 동쪽 산등성이",[[43,50],[58,50],[59,60],[50,59],[43,59]]),
 {"type":"light","note_ko":"거울 뜰 — 붙잡아 둔 정오","points":R(27,28,53,48),"light":"bright"},
 {"type":"light","note_ko":"협곡 그늘","points":[[4,46],[10,40],[21,42],[24,50],[23,62],[20,76],[5,76],[3,64]],"light":"dim"},
 woods("들머리 솔숲",[[2,82],[34,88],[34,91],[2,91]],PINE,0.3),woods("들머리 동쪽 솔숲",[[46,83],[78,80],[78,91],[46,91]],PINE,0.3),
 woods("처마 가장자리 나무",[[45,76.5],[58,76.5],[58,79],[45,80]],AUT,0.16),
 litter("마른 풀",[["grass_tall",4,"dry"],["weeds",3,"tuft_dry"],["fallen_leaves",2,"autumn"],["gravel",2,"sparse"]],0.08),
 litter("바위 부스러기",[["gravel",4,"sparse"],["rubble",2,"scatter"],["rock",1,"small_a"]],0.08,[[2,40],[24,40],[24,78],[2,78]],("floor_cobble","floor_flag","paver")),
 litter("협곡 바닥 재",[["ash_pile",3,"ash"],["bones",1,"scatter_b"]],0.09,[[5,60],[18,60],[18,70],[5,70]],()),
 litter("둥지 뼈",[["bones",3,"scatter_a"],["bones",2,"ribcage"],["bones",1,"pile"]],0.07,[[58,20],[78,18],[79,46],[66,48],[58,42]],())]
r.party(39,87); r.entry("ember_entry",40,88)
r.exit([[x,90] for x in(39,40,41)],"ember_road","noonhold_entry","언덕길로","To the Hill Road")
# ── 구역 ──
r.zone("pilgrim_eaves",[27,62],[62,64],[62,79],[42,81],[27,79],name=("순례자 처마","The Pilgrims' Eaves"),size="small")
r.zone("broken_stairs",r=(33,49,43,59),name=("무너진 아랫계단","The Broken Stair"),size="small",reward="combat_close_booster")
r.zone("dry_gorge",[4,46],[10,40],[21,42],[24,50],[23,62],[20,78],[5,78],[3,64],name=("마른 폭포 협곡","The Dry Falls"),size="medium",reward="combat_close_booster")
r.zone("mirror_court",r=(27,28,53,48),name=("거울 뜰","The Court of Mirrors"),size="medium")
r.zone("bait_shelf",[59,50],[79,48],[79,62],[70,63],[60,60],name=("미끼 터","The Bait Shelf"),size="small")
r.zone("wyvern_nest",[57,20],[78,18],[79,47],[59,47],name=("와이번 둥지","The Wyvern's Nest"),size="small",reward="combat_close_major")
r.meta("noon_nave",("한낮 본당","The Noon Nave"),"small"); r.meta("noon_room",("정오의 방","The Noon Chamber"),"small","combat_close_main"); r.meta("ash_cellar",("재 창고","The Ash Cellar"),"small","combat_close_booster")
r.add("private_zones",{"zone":"noon_dorm","faction":"noon_monks","allow":["nh_admitted|nh_monks_told|nh_harun_down|nh_harun_kept"],"warn":T("숙사입니다. 순례자는 아래층까지만 드십시오.","These are the brothers' quarters. Pilgrims stay below.")})
r.way("noon_foot",[41,86],"천 계단 들머리","Foot of the Thousand Steps"); r.way("noon_eaves",[39,72],"순례자 처마","The Pilgrims' Eaves"); r.way("noon_court",[39,46],"거울 뜰","The Court of Mirrors"); r.way("noon_nest_path",[74,67],"벼랑길","The Cliff Path")
# ── 층 이음 ──
r.link([15,62],[11,57],"rope",("순례 밧줄로 첫 턱에","Up the pilgrim rope to the first ledge"),("협곡 바닥으로","Down to the gorge floor"))
r.link([13,52],[17,50],"ladder",("삭은 사다리로 둘째 턱에","Up the rotting ladder to the second ledge"),("첫 턱으로","Down to the first ledge"))
r.link([20,45],[28,44],"rope",("두레박 줄로 거울 뜰에","Up the well rope to the Court of Mirrors"),("두레박 줄로 협곡에","Down the well rope into the gorge"))
r.link([17,45],A("hall",-1,[2,13]),"rope",("재 떨어지는 구멍으로 기어들기","Crawl up the ash chute"),("재 구멍으로 협곡에","Down the ash chute to the gorge"),art_a="wall_hole.a")
r.link([51,29],vault(4,10),"cave",("거울 뒤 바위틈으로","Through the cleft behind the mirrors"),("거울 뜰로","Back to the Court of Mirrors"),art_a="wall_hole.a",art_b="stairs_up.worn")
r.link([57,40],[53,40],"ladder",("바윗등을 타고 거울 뜰로","Over the ridge into the Court of Mirrors"),("바윗등을 타고 둥지로","Over the ridge to the nest"))
# ── 장치 ──
MIR=[("rooster",[31,44],("수탉 거울 돌리기","Turn the mirror of the rooster")),("dew",[49,36],("이슬 거울 돌리기","Turn the mirror of the dew")),("plough",[31,36],("쟁기 거울 돌리기","Turn the mirror of the plough")),("well",[49,44],("두레박 거울 돌리기","Turn the mirror of the well")),
 ("roof",[35,31],("기와 거울 돌리기","Turn the mirror of the roof")),("shade",[45,31],("그림자 거울 돌리기","Turn the mirror of the shadow")),("bell",[40,34],("종 거울 돌리기","Turn the mirror of the bell"))]
FIRE=[{"surface":"fire","cell":[40,39],"radius":1}]
r.add("objects",*[lever("mirror_"+i,c,v,[{"sequence":"noon_mirrors","step":n+1,"of":7,"flag":"nh_mirrors_aligned","wrong":FIRE,"note":T("일곱 빛이 바위틈 한 점에 모인다. 안쪽에서 빗장이 녹아 떨어진다","Seven beams meet at one point in the cleft. Inside, a bar melts and drops")}],off="great_mirror.dormant",on="great_mirror.active") for n,(i,c,v) in enumerate(MIR)],
 {"id":"noon_vault_door","cell":vault(13,10),"material":"metal","hp":45,"ac":19,"blocks_movement":True,"art":"locked_door.iron_barred","door":{"open":False,"art_closed":"locked_door.iron_barred","art_open":"locked_door.open","art_locked":"locked_door.iron_barred"},"lock":{"dc":20,"key":"","locked":True}},
 {k:v for k,v in chest("noon_coffer",vault(18,7),10,{"noon_lens":1,"gold":70,"noon_salve":2}).items() if k!="lock"},
 lever("bait_stake",[69,55],("말뚝에 염소를 매고 피를 뿌리기","Stake the goat and spill the blood"),[{"flag":"nh_bait_set","do":"on","note":T("벼랑 위에서 날개 접는 소리가 멎는다. 그림자가 온다","Above, the rustle of wings goes still. A shadow comes")}],off="wood_post.braced",on="wood_post.braced",requires=["nh_bait_known","!nh_wyvern_slain","!nh_wyvern_left"]),
 *[o for i,x in (("a",66),("b",73)) for o in ({"id":"bait_boulder_"+i,"cell":[x,46],"material":"stone","hp":60,"ac":17,"weight_kg":900,"art":"boulder_mossy.a","roll":{"dir":[0,1],"max":14,"damage":"3d6","damage_type":"bludgeoning","save":"dex","dc":13}},
   {"id":"bait_wedge_"+i,"cell":[x+1,46],"material":"wood","hp":6,"ac":12,"blocks_movement":False,"art":"wood_post.braced","on_break":[{"roll":"bait_boulder_"+i}]})],
 crate("gorge_crate",[7,74],{"supply_pack":1,"gold":9,"oil_flask":1}),
 chest("ledge_chest",[9,52],15,{"gold":38,"potion_of_healing":1,"noon_salve":1}),
 crate("shelf_crate",[77,51],{"supply_pack":1,"gold":13}),
 crate("eaves_crate",[59,75],{"white_bread":2,"gold":8}))
r.add("flag_effects",{"flag":"nh_mirrors_aligned","effects":[{"type":"unlock","object":"noon_vault_door"}]},
 {"flag":"nh_monks_told","effects":[{"type":"unlock","object":"penance_door"},{"type":"unlock","object":"edwin_door"}]},
 {"flag":"nh_harun_down","effects":[{"type":"unlock","object":"penance_door"},{"type":"unlock","object":"edwin_door"}]},
 {"flag":"nh_hesta_met","effects":[{"type":"mark","cell":A("hall",0,[11,13]),"text":T("욜이 올라간 본당","The hall where Yol went")}]},
 {"flag":"nh_bait_known","effects":[{"type":"mark","object":"bait_stake","text":T("게르트의 미끼 말뚝","Gert's bait stake")}]})
r.add("examines",
 ex("stair_shoes",[42,61],"wis","insight",10,T("계단에 놓인 신발","Shoes on the Stair"),
  T("아이 신 한 켤레가 계단 끝에 놓여 있다. 앞코가 아래를 본다. 올라가는 사람이 벗었다면 반대로 놓였을 것이다. 누가 위에서 가지고 내려와, 돌아가라고 놓았다.","A child's shoes stand at the edge of the stair with the toes pointing down. If someone had taken them off on the way up, they'd face the other way. Someone carried them down from above and set them here to say: go back."),
  T("아이 신 한 켤레가 계단 끝에 놓여 있다. 앞코가 아래를 본다.","A child's shoes stand at the edge of the stair, toes pointing down."),unlock=["nh_shoes_stair"]),
 ex("mirror_verse",[40,46],"int","religion",10,T("뜰 어귀의 비문","The Verse at the Court Gate"),
  T("「먼저 우는 것은 볏이 붉다. 그 눈물이 풀잎에서 마르면 쇠가 흙을 연다. 목마른 이들이 줄을 서고, 고양이가 뜨거워서 내려온다. 발이 저를 밟으면, 쇠가 열두 번 운다.」 해 뜰 때부터 정오까지의 하루다. 거울 등마다 그림이 하나씩 새겨져 있다. 수탉, 이슬, 쟁기, 두레박, 기와, 그림자, 종.","\"First cries the one with the red comb. When its tears have dried from the grass, iron opens the earth. The thirsty stand in line, and the cat comes down because it burns. When your feet stand upon yourself, iron cries twelve times.\" It is a day, from dawn to noon. A picture is carved on the back of each mirror: a rooster, dew, a plough, a well bucket, a roof tile, a shadow, a bell."),
  T("「먼저 우는 것은 볏이 붉다. 그 눈물이 풀잎에서 마르면 쇠가 흙을 연다. 목마른 이들이 줄을 서고, 고양이가 뜨거워서 내려온다. 발이 저를 밟으면, 쇠가 열두 번 운다.」 거울 등마다 그림이 하나씩 새겨져 있다.","\"First cries the one with the red comb. When its tears have dried from the grass, iron opens the earth. The thirsty stand in line, and the cat comes down because it burns. When your feet stand upon yourself, iron cries twelve times.\" A picture is carved on the back of each mirror.")),
 ex("gorge_ash",[15,68],"int","investigation",11,T("협곡에 쌓인 재","Ash in the Gorge"),
  T("비 온 적 없는 협곡 바닥에 재가 무릎까지 쌓였다. 위쪽 바위 구멍에서 떨어진 것이다. 구멍은 사람 하나가 기어들 만하고, 밧줄 고리가 아직 박혀 있다. 재 속에서 허리띠 죔쇠가 나왔다.","Ash lies knee-deep on a gorge floor that has seen no fire. It fell from a hole in the rock above, wide enough to crawl through, with a rope ring still set in the stone. There is a belt buckle in the ash."),
  T("협곡 바닥에 재가 무릎까지 쌓였다. 위쪽 바위 구멍에서 떨어진 것이다.","Ash lies knee-deep on the gorge floor. It fell from a hole in the rock above."),unlock=["nh_ash_seen"]),
 ex("blood_steps",[66,69],"wis","survival",11,T("피 묻은 벼랑길","Blood on the Cliff Path"),
  T("염소를 끌고 간 자국이다. 발톱 자국은 두 발뿐이고 사이가 여섯 걸음이다. 날개 달린 큰 것이 여기 내려앉았다가 위로 돌아갔다. 새끼가 있는 짐승은 먼 데서 사냥하지 않는다. 가까운 말뚝 하나면 내려올 것이다.","A goat was dragged through here. There are claw prints from two feet only, six paces apart. Something large and winged set down and went back up. A beast with young doesn't hunt far. One stake close by would bring it down."),
  T("염소를 끌고 간 자국이다. 발톱 자국이 어른 팔뚝만 하다.","A goat was dragged through here. The claw prints are as long as a forearm."),unlock=["nh_blood_seen"]),
 ex("broken_bow",[74,60],"int","investigation",10,T("부러진 활","A Broken Bow"),
  T("한 번에 꺾였다. 화살통에는 화살이 하나 남았는데, 촉에 파란 비늘이 박혀 있다. 비늘 밑은 무르다. 배 쪽을 맞힌 사람이 있다.","It was snapped in one blow. A single arrow is left in the quiver, a blue scale stuck on its point. The flesh under the scale is soft. Someone hit it in the belly."),
  T("한 번에 꺾였다. 화살통에 화살이 하나 남았다.","It was snapped in one blow. One arrow is left in the quiver."),unlock=["nh_blood_seen"]),
 ex("nest_scrape",[68,26],"wis","animal_handling",11,T("빈 둥지","The Empty Nest"),
  T("알자리가 둘인데 알은 없다. 하나는 오래전에 깨졌고, 하나는 아직 눌린 자국이 남았다. 둘레에 맨발 자국이 있다. 수사들이 신는 샌들이다. 어미는 도둑맞은 알을 찾아 계단을 뒤진 것이다.","There are hollows for two eggs and no eggs. One broke long ago. The other still holds the shape of what lay there. Around it are the prints of sandals, the kind the monks wear. The mother has been searching the stairs for what was stolen."),
  T("알자리가 둘인데 알은 없다. 둘레에 샌들 자국이 있다.","There are hollows for two eggs and no eggs. Sandal prints ring the nest."),unlock=["nh_egg_stolen"]),
 ex("dry_well",[54,68],"int","nature",9,T("처마의 우물","The Well at the Eaves"),
  T("물이 줄었다. 돌벽에 남은 물때가 손 두 뼘 위다. 위쪽 거울이 바위를 데우면 샘이 마른다. 거울이 더 밝아지면 이 우물은 끝이다.","The water is low. The stain on the stones is two hands above it. The mirrors heat the rock and the spring dries. If they burn any brighter, this well is finished."),
  T("물이 줄었다. 돌벽에 남은 물때가 손 두 뼘 위다.","The water is low. The stain on the stones is two hands above it.")))
for e in r.d["examines"]:
    if e["success"].get("unlock"): e["fail"]["unlock"]=e["success"]["unlock"]
# ── 사람 ──
HESTA=look("#c09070","#4a3020","#6a5a48","hair_bun",["scarf"],"#a8864a"); GERT=look("#a87850","#8a8074","#4a4a34","hair_short",["glove_left"],"#5a3a26"); NONA=look("#d0a888","#c8c0b0","#8a6a3a","hair_braid",["shawl"],"#c8a03a")
MONK={"tunic":"#d8c48a","outfit_parts":["stole"],"accent":"#f0e0a8","accent2":"#a8742a"}
YUNI={"skin":"#d8b090","hair":"#3a2a1e","hair_style":"hair_messy",**MONK,"tunic":"#c8b478"}; YOL=look("#b88860","#2e241c","#5a6a7a","hair_short",(),None); EDWIN={"skin":"#c8a080","hair":"#d8d8d0","hair_style":"hair_long","beard":"beard_full",**MONK,"tunic":"#8a8478"}
r.npc("hesta",[45,66],"nh_hesta",("헤스타 하른","Hesta Harn"),HESTA,faction="eaves",story="hesta_harn",when=["!nh_hesta_lie"])
BACK=["nh_mirrors_bright","nh_mirrors_dark|nh_mirror_broken"]  # 하룬과 손잡아 떠났다가, 거울이 꺼지면 돌아온다
r.npc("gert",[50,69],"nh_gert",("사냥꾼 게르트","Gert the Hunter"),GERT,story="nh_gert",faction="eaves",when=["!nh_mirrors_bright"])
r.npc("gert_back",[50,69],"nh_gert",("사냥꾼 게르트","Gert the Hunter"),GERT,story="nh_gert",faction="eaves",when=BACK)
r.npc("nona",[33,68],"nh_nona",("처마지기 노나","Nona of the Eaves"),NONA,story="nh_nona",faction="eaves",when=["!nh_mirrors_bright"])
r.npc("nona_back",[33,68],"nh_nona",("처마지기 노나","Nona of the Eaves"),NONA,story="nh_nona",faction="eaves",when=BACK)
r.npc("yol_eaves",[46,67],"nh_yol",("욜 하른","Yol Harn"),YOL,story="yol_harn",faction="eaves",when=["nh_yol_free"])
r.npc("yuni_eaves",[35,70],"nh_yuni",("견습 수사 유니","Yuni the Novice"),YUNI,story="nh_yuni",faction="eaves",when=["nh_yuni_free"])
r.npc("yuni_cell",A("hall",1,[17,7]),"nh_yuni",("견습 수사 유니","Yuni the Novice"),YUNI,story="nh_yuni",faction="noon_kept",when=["!nh_yuni_free"])
r.npc("yol_cell",A("hall",1,[19,8]),"nh_yol",("욜 하른","Yol Harn"),YOL,story="yol_harn",faction="noon_kept",when=["!nh_yol_free","!nh_yol_burned"])
r.npc("edwin",A("hall",-1,[19,3]),"nh_edwin",("옛 원장 에드빈","Edwin, the Old Abbot"),EDWIN,faction="noon_kept",story="edwin_sorel",when=["!nh_edwin_free"])
r.npc("edwin_noon",A("hall",2,[9,8]),"nh_edwin_noon",("옛 원장 에드빈","Edwin, the Old Abbot"),EDWIN,faction="noon_kept",story="edwin_sorel",when=["nh_edwin_free","nh_harun_down","!nh_mirrors_dark","!nh_mirror_broken"])
r.npc("edwin_court",[40,30],"nh_edwin_after",("원장 에드빈","Abbot Edwin"),EDWIN,faction="noon_kept",story="edwin_sorel",when=["nh_mirrors_dark"])
# 문지기 셋과 본당 수사들. 수사들에게 알리면(nh_monks_told) 칼을 내린다
r.npc("gav",[38,50],"nh_gav",("문지기 수사 가브","Brother Gav, Keeper of the Stair"),{"skin":"#a87850","hair":"#2e241c","hair_style":"hair_short",**MONK,"armor":"chain_shirt","weapon":"spear"},"noon_warden",faction="noon_gate",death_flags=["nh_gate_open"],when=["!nh_mirrors_dark","!nh_mirror_broken"])
for i,c in enumerate(([35,50],[41,50],[36,48],[42,47])): r.d["spawns"].append({"id":"gate_warden_%d"%i,"cell":c,"monster":"noon_acolyte" if i==3 else "noon_warden","team":"neutral","faction":"noon_gate","facing":[0,1],"dialogue":"nh_monk","when":["!nh_mirrors_dark","!nh_mirror_broken"]})
for i,c in enumerate(([6,8],[18,10])): r.npc("nave_monk_%d"%i,A("hall",0,c),"nh_monk",("한낮의 수사","Brother of the Noon"),MONK,"noon_acolyte",faction="noon_monks",f=(0,-1),when=["!nh_mirror_broken"])
r.npc("dorm_monk",A("hall",1,[9,6]),"nh_monk",("숙사 지기 수사","Keeper of the Dormitory"),MONK,"noon_warden",faction="noon_monks",f=(0,1),when=["!nh_mirror_broken","!nh_monks_told"])
r.npc("harun",A("hall",2,[11,6]),"nh_harun",("원장 하룬 벨","Harun Vell, the Abbot"),None,"abbot_harun",faction="noon_abbot",story="harun_vell",death_flags=["nh_harun_down","nh_harun_slain"],when=["!nh_harun_down"])
r.d["spawns"][-1]["id"]="abbot_harun"
for i,(c,m) in enumerate((([8,3],"noon_warden"),([14,3],"noon_warden"),([5,8],"noon_acolyte"))): r.d["spawns"].append({"id":"abbot_guard_%d"%i,"cell":A("hall",2,c),"monster":m,"team":"neutral","faction":"noon_abbot","facing":[0,1],"when":["!nh_harun_down","!nh_monks_told"]})
for i,(c,l) in enumerate((([41,43],{"skin":"#c8a080","hair":"#6a3a1e",**MONK}),([37,41],{"skin":"#8a6040","hair":"#2e241c",**MONK}))): r.npc("dusk_monk_%d"%i,c,"nh_monk",("저녁을 보는 수사","Brother Watching the Dusk"),l,faction="noon_monks",when=["nh_mirrors_dark|nh_mirror_broken"])
# ── 적 ──
for i,c in enumerate(([10,64],[14,70],[8,69],[17,66])): r.foe("gorge_ash_%d"%i,c,"ash_pilgrim","nh_ash",(1,1))
for i,c in enumerate(([9,2],[13,8],[18,8],[6,10])): r.foe("cellar_ash_%d"%i,A("hall",-1,c),"ash_pilgrim","nh_ash_cellar",(0,1))
r.foe("wyvern_mother",[67,31],"noonhold_wyvern","nh_wyvern",(0,1),dialogue="nh_wyvern",death_flags=["nh_wyvern_slain"],when=["!nh_bait_set","!nh_wyvern_left"])
r.foe("wyvern_baited",[72,50],"noonhold_wyvern","nh_wyvern",(0,1),death_flags=["nh_wyvern_slain"],when=["nh_bait_set","!nh_wyvern_left"])
# ── 소품 ──
r.solid(("tent","hide",30,75),("crate","stack",31,66),("well","roofed",54,67),("firepit","embers",44,70),("bench","base",46,72),("clothesline","laundry",29,71),("shrine_statue","offerings",43,63),("signpost","two",44,85),("cart","broken",57,72),("barrel","water",34,66),("street_lamp","lit",43,79),("street_lamp","lit",34,62),
 ("statue","mossy",34,84),("statue","headless",45,82),("pillar_white","broken",32,61),("rock","large_b",44,56),
 ("temple_column","fluted",29,46),("temple_column","fluted",51,46),("temple_column","fluted",29,30),("temple_column","fluted",48,29),("rock","large_b",29,53),("rock","large_b",31,57),("rock","large_b",46,53),("rock","large_b",50,57),("rock","large_b",54,53),("statue_robed","intact",34,46),("statue_robed","intact",43,46),("bench","base",30,40),("bench","base",48,40),("street_lamp","unlit",53,36),
 ("rock","large_b",63,40),("nest","base",67,25),("giant_bone","rib_arch",73,38),("giant_bone","skull",61,32),("giant_bone","vertebra",70,41),("rock","large_b",76,36),
 ("cart","broken",64,57),("rock","large_b",78,60),("mine_support","collapsed",12,44),("winch","idle",22,46),("statue","broken",18,74),("rock","large_b",6,66),("mine_support","sagging",9,55))
r.walk(("abandoned_things","boot",42,61),("abandoned_things","boot",35,60),("drag_marks","a",66,69),("drag_marks","a",67,66),("offerings","candles",42,64),("offerings","flowers",44,64),("blanket","folded",47,66),("rubble","scatter",37,56),("rubble","small",41,53),("scorch_mark","a",40,39),("ash_pile","ash",14,67),("ash_pile","pyre",15,67),
 {"id":"offerings","v":"coins","at":vault(16,8)},{"id":"candles","v":"lit","at":vault(20,6)},{"id":"candles","v":"lit","at":vault(15,6)},{"id":"glow_crack","v":"red","at":vault(18,10)})
r.add("light_sources",L("eaves_fire",44,70,3,5),L("eaves_lamp_a",43,79,2,4),L("eaves_lamp_b",34,62,2,4),L("court_sun",40,38,8,6),L("chute_glow",17,46,1,3),L("vault_glow",*vault(18,9),3,5),L("vault_mouth",*vault(5,10),1,3))
r.rb=[{"kind":"wall_low","x":28.0,"z":33.0,"len":4.0,"rot":1.57},{"kind":"wall_low","x":52.6,"z":41.0,"len":4.0,"rot":1.57},{"kind":"stele","x":38.0,"z":45.6,"s":0.9,"tilt":0.03},{"kind":"rubble","x":43.0,"z":58.0,"n":7,"spread":0.9},{"kind":"rubble","x":33.6,"z":52.0,"n":5,"spread":0.7},{"kind":"tree","x":50.5,"z":77.5,"s":1.1,"leaf":"leaves_red"}]
r.rblk=[[43,58],[33,52],[50,77]]
r.write()
# ── 언덕길 이음 ── 불탄 마차 앞 갈림에서 북쪽 천 계단으로
TAG="[천 계단]"
link_hub("ember_road",{
 "layers":[road(TAG+" 수도원 가는 옛 돌길",[[61,19],[58.5,15],[57,9],[57,0.5]],2.2,"floor_cobble","stone")],
 "transitions":[{"cell":[x,1],"to":"noonhold","spawn":"ember_entry","name":T("천 계단으로","To the Thousand Steps")} for x in(56,57,58)],
 "spawns":[{"id":"noonhold_entry","cell":[57,4]}],
 "waypoints":[{"id":"thousand_steps","cell":[57,7],"name":T("천 계단 어귀","The Thousand Steps")}],
 "examines":[ex("noon_milestone",[59,12],"int","religion",9,T("해를 새긴 이정표","A Milestone Carved with a Sun"),
   T("「한낮 수도원 — 천 계단. 브란의 집에는 저녁이 없다.」 새로 판 글이 밑에 있다. 「손등에 표식 든 이는 올라오라. 정오가 태워 준다.」 그 밑에 숯으로 쓴 서툰 글씨. 「내려온 사람 못 봄.」","\"Noonhold. A thousand steps. In Bran's house there is no evening.\" Fresh letters are cut beneath: \"You who bear the mark on your hand, come up. Noon will burn it away.\" Under that, someone has scrawled in charcoal: \"Never seen one come down.\""),
   T("「한낮 수도원 — 천 계단. 손등에 표식 든 이는 올라오라. 정오가 태워 준다.」","\"Noonhold. A thousand steps. You who bear the mark on your hand, come up. Noon will burn it away.\""),unlock=["nh_heard_road"])]},
 lambda k,x: x.get("note_ko","").startswith(TAG) or x.get("to")=="noonhold" or x.get("id") in("noonhold_entry","thousand_steps","noon_milestone"))
# ── 2막: 풀려난 유니가 물방앗간에서 앓는 이를 돌본다 ──
link_hub("amber_fields",{"spawns":[{"id":"yuni_mill","cell":[41,110],"monster":"commoner","team":"neutral","faction":"mill","facing":[0,1],"dialogue":"nh_yuni_mill","name":T("치유사 유니","Yuni the Healer"),"look":{**YUNI,"outfit_parts":["shawl"],"accent":"#8a9a8a"},"story_id":"nh_yuni","when":["nh_yuni_free","!dead_nh_yuni"]}]},
 lambda k,x: x.get("id")=="yuni_mill")
