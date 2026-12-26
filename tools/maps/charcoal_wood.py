"""숯굽는 숲(2026-12-26, docs/plan/CONTENT_IMMERSION.md 4절 — 남는 몬스터가 사는 곳). `python3 tools/maps/charcoal_wood.py` → data/maps/charcoal_wood.json + 언덕길 북쪽 이음.
이야기: 북쪽에서 얼어 내려온 고블린 부대가 숯막 사람들을 잡고 숯을 굽게 한다. 가족은 숯광에 갇혔다. 싸움·흥정·몰래 빼내기 — 셋 다 끝까지 간다. 대화 cw_*, 깃발 cw_*."""
from content import monster,atk,quest,book,placed
from region import *
ID="charcoal_wood"
r=Region(ID,("숯굽는 숲","Charcoal Wood"),60,54,3126,4,4,0.9,
 "1막 곁 지역(60×54, 3~4레벨) — 남쪽 숲길(2) → 숯마당(2, 가마 넷) → 서북 말뚝 울타리 진영(3, 홉고블린 부대) · 동북 통나무 비탈(6, 오우거) · 동쪽 늑대 웅덩이(1, 워그) · 서쪽 도랑(0, 진영 뒤와 숯광으로 이어지는 몰래 길). 숯광(굴)에 갇힌 가족.",
 {"surround":{"biome":"forest"},"air":{"smokes":[[21,29,[0.95,0.95,0.92,0.62],1.25],[27,26,[0.34,0.56,1.0,0.8],0.7],[34,26,[0.86,0.68,0.24,0.6],1.1]],"motes":[["dust",2],["firefly",1]],"density":0.8,"haze":0.14,"mist_col":[0.46,0.42,0.42],"mist":[0.9,1.4,0.2,0.02]},
  "moods":[{"exposure":0.96,"tint":[1.06,0.95,0.86],"shadow":[0.76,0.64,0.68]},{"zone":"kiln_yard","exposure":0.98,"tint":[1.14,0.92,0.78],"shadow":[0.78,0.56,0.54]},{"zone":"worg_hollow","exposure":0.88,"tint":[0.94,0.96,0.96],"shadow":[0.52,0.56,0.68]},{"zone":"coal_cellar","exposure":0.92,"tint":[1.02,0.92,0.88],"shadow":[0.5,0.46,0.54]}]})
cv=r.cave("coal_cellar",("숯광","The Coal Cellar"),[26,16],[[[2,8],[5,3],[12,2],[17,5],[23,5],[24,10],[18,13],[10,13],[4,12]]],height=2,floor="ground_hardpan",rock=5)
r.meta("coal_cellar",("숯광","The Coal Cellar"),"small")
monster("karak_blackhand","hobgoblin_warrior",("카락 검은손","Karak Blackhand"),"자체 우두머리(숯굽는 숲, 4레벨 넷). 바탕 SRD 홉고블린 — CR 3. 불씨를 문 도끼. 반피에서 숯불을 걷어찬다.",
 {"skin":"#a85c38","hair":"#1e1612","extras":["ears_pointed"],"eye_color":"#e0a020","tunic":"#3a2a26","armor":"half_plate_armor","helmet":"#3e3a3c","weapon":"battleaxe","ranged":"longbow","offhand":"shield","cloak":"cloak_of_protection","cloak_color":"#4a2420","anatomy":{"skull":"orc","stance":{"splay":6,"arms":4}}},
 cr=3,xp=700,level=5,xp_category="miniboss",ac=17,hp=58,abilities={"str":16,"dex":12,"con":15,"int":13,"wis":12,"cha":14},saves={"str":3,"dex":1,"con":4,"int":1,"wis":3,"cha":2},
 actions=[atk("ember_axe","불씨 도끼","Ember Axe",5,"1d8+3 slashing, 1d6 fire"),atk("longbow","장궁","Longbow",4,"1d8+2 piercing","ranged",1,12)],multiattack={"count":2,"actions":["ember_axe"]},
 phases=[{"at_hp":0.5,"name":T("카락 — 불씨를 밟는다","Karak — stamps on the embers"),"say":T("겨울보다 네가 무섭겠나!","You think you scare me more than winter does?"),"cleanse":True}],
 omens=[{"id":"kick_embers","name":T("숯불 걷어차기","Kick the Embers"),"text":T("뜨겁게 해 주지!","Let me warm you up!"),"shape":"foes","save":"dex","dc":12,"damage":[{"dice":"2d6","damage_type":"fire"}],"radius":1,"count":1,"every":3,"from":2,"surface":{"id":"fire","turns":1}}],
 ai={"style":"melee","role":"defender"})
# ── 땅 ──
r.pre=[{"type":"fill","material":"grass","floor":"ground_forest","height":2},
 reg("통나무 비탈 위",[[34,3],[56,3],[57,19],[47,21],[36,19]],6,"ground_grass","grass","cliff",0.9),
 reg("진영 언덕",[[9,6],[27,6],[28,20],[20,22],[9,20]],3,"ground_hardpan","earth","slope",0.6,run=1),
 reg("늑대 웅덩이",[[44,30],[55,29],[57,38],[52,43],[44,40]],1,"ground_mud","earth","slope",0.9,run=1),
 reg("서쪽 도랑",[[2,8],[7,8],[7,20],[8,30],[7,42],[10,46],[3,47],[2,30]],0,"ground_mud","earth","cliff",0.7),
 reg("숯마당",[[18,25],[30,23],[42,25],[43,34],[35,39],[22,38],[17,32]],2,"ground_ash","earth","none",1.2)]
r.layers=[*[rect("통나무 굴리는 비탈 %d"%h,40,y,46,y+1,h,"floor_dirt","earth") for h,y in((5,18),(4,20),(3,22))],*[rect("비탈 오름길 %d"%h,53,y,56,y+1,h,"floor_dirt","earth") for h,y in((5,19),(4,21),(3,23))],
 wallrow("맵 테두리",[[0,0],[59,0],[59,53],[0,53],[0,0]],"earth"),
 woods("남쪽 솔숲 서",[[11,41],[25,43],[25,51],[11,51]],PINE,0.24),woods("남쪽 솔숲 동",[[34,43],[57,45],[57,51],[34,51]],PINE,0.24),woods("동쪽 가장자리",[[44,24],[50,25],[50,28],[44,28]],AUT,0.16),
 woods("비탈 위 숲",[[36,4],[56,4],[56,8],[36,8]],PINE,0.26),woods("진영과 비탈 사이",[[29,4],[33,4],[33,20],[30,20]],PINE,0.26),woods("도랑과 마당 사이",[[10,23],[15,24],[15,38],[10,38]],AUT,0.2),
 road("숲길: 남쪽 → 숯마당",[[30,52],[29,45],[31,40],[30,34]],2.4),road("숯마당 → 진영 문",[[28,30],[21,26],[18,21],[18,17]],2.2),road("숯마당 → 비탈",[[36,31],[46,28],[55,26],[55,25]],2.0),road("비탈 꼭대기",[[55,18],[50,13]],2.0,grade=False),road("숲길 → 늑대 웅덩이",[[32,42],[42,41],[47,37]],1.6,"ground_mud"),road("숲길 → 도랑",[[28,47],[16,40],[11,44],[7,44]],1.6,"ground_mud"),
 noway("북쪽 숲",R(0,0,59,2)),noway("동쪽 숲",R(58,3,59,51)),noway("서쪽 숲",R(0,3,1,52)),
 litter("잿더미·부스러기",[["ash_pile",3,"ash"],["debris_wood",3,"splinters"],["scorch",2,"b"],["gravel",2,"sparse"]],0.08,[[18,25],[42,25],[42,38],[18,38]],()),
 litter("숲 바닥",[["grass_tall",4,"dry"],["weeds",3,"fern"],["fallen_leaves",3,"autumn"],["mushroom",1,"cluster_a"],["roots",1,"a"]],0.09,None,("floor_dirt","ground_ash","ground_hardpan")),
 litter("늑대 먹이",[["bones",3,"scatter_a"],["bones",2,"ribcage"],["drag_marks",2,"a"]],0.1,[[45,31],[55,31],[54,41],[46,40]],())]
r.party(29,49); r.entry("ember_entry",29,49)
r.exit([[x,52] for x in(29,30,31)],"ember_road","charcoal_entry","언덕길로","To the Hill Road")
# 말뚝 울타리: 두 칸짜리 말뚝 줄(그림) + 막힌 칸(규칙). 서쪽 (9,11~13)은 부서진 틈
PAL=[(x,6) for x in range(10,27,2)]+[(x,20) for x in(10,12,14,20,22,24)]
r.walk(*[("palisade","straight_a" if i%3 else "straight_b",x,y) for i,(x,y) in enumerate(PAL)],("palisade","broken",9,13),*[("palisade","spiked",9,y) for y in(8,10,15,17,19)],*[("palisade","spiked",27,y) for y in(8,10,12,14,16,18,19)])
r.add("flags",*[{"cell":[x,y],"flags":["impassable","blocks_sight"]} for x,y in [(x,6) for x in range(9,28)]+[(x,20) for x in range(9,16)]+[(x,20) for x in range(20,28)]+[(9,y) for y in list(range(7,12))+list(range(13,20))]+[(27,y) for y in range(7,20)]])
r.zone("kiln_yard",r=(17,24,43,39),name=("숯마당","The Kiln Yard"),size="medium",reward="combat_close_booster")
r.zone("war_camp",r=(9,6,27,21),name=("말뚝 진영","The Stake Camp"),size="medium",reward="combat_close_main")
r.zone("log_slope",r=(35,4,57,20),name=("통나무 비탈","The Log Slope"),size="small")
r.zone("worg_hollow",[43,29],[57,28],[58,40],[52,44],[43,42],name=("늑대 웅덩이","The Worg Hollow"),size="small",reward="combat_close_booster")
r.zone("west_ditch",r=(2,8,9,47))
r.way("charcoal_yard",[30,37],"숯마당","The Kiln Yard"); r.way("charcoal_path",[29,46],"숲길 들머리","The Forest Path")
# ── 이음: 도랑 → 진영 뒤 · 숯광 양쪽 ──
r.link([7,12],[11,12],"rope",("울타리 틈으로 기어들기","Crawl through the gap in the stakes"),("울타리 틈으로 빠져나가기","Slip out through the gap in the stakes"))
r.link([4,26],cv(4,8),"cave",("흙에 가려진 구멍으로","Into the hole behind the dirt"),("도랑으로","Out to the ditch"),art_a="wall_hole.a",art_b="stairs_up.worn")
r.link([13,9],cv(22,7),"cave",("숯광 뚜껑을 열고 내려가기","Down through the cellar hatch"),("진영으로","Up to the camp"),art_a="pit_trap.empty",art_b="ladder.wall")
r.add("private_zones",{"zone":"war_camp","faction":"cw_band","allow":["cw_let_in|cw_deal|cw_drove"],"warn":T("거기 서. 대장이 부르지 않은 사람은 울타리 안에 못 들어간다.","Stop there. Nobody comes inside the stakes unless the captain sends for them.")})
# ── 가마 넷: 연기를 보고 익은 가마를 연다(b = 푸른 연기, 뒤지면 숯과 숨긴 돈) ──
FIRE=lambda c:[{"surface":"fire","cell":[c[0],c[1]+1],"radius":1}]
r.add("objects",
 lever("kiln_a",[21,29],("가마 헐기","Break open the kiln"),[{**FIRE([21,29])[0],"note":T("바람이 들어가자 가마가 통째로 불길을 토한다","Air rushes in, and the whole kiln belches fire")},{"flag":"cw_kiln_burst","do":"on"}],off="mound.a",on="mound.ruin"),
 {"id":"kiln_b","cell":[27,26],"material":"earth","hp":30,"ac":12,"blocks_movement":True,"art":"mound.b","art_open":"mound.ruin","loot":{"lump_of_coal":2,"gold":35,"potion_of_healing":2}},
 lever("kiln_c",[34,26],("가마 헐기","Break open the kiln"),[{**FIRE([34,26])[0],"note":T("덜 익은 숯이 확 타오른다","The half-made charcoal bursts into flame")},{"flag":"cw_kiln_burst","do":"on"}],off="mound.a",on="mound.ruin"),
 lever("kiln_d",[39,30],("가마 들여다보기","Look inside the kiln"),[{"flag":"cw_kiln_cold","do":"on","note":T("식은 가마 안에서 까만 얼굴 하나가 당신을 올려다본다","A sooty face looks up at you from inside the cold kiln")}],off="mound.b",on="mound.b"),
 {"id":"coal_sled","cell":[23,17],"material":"wood","hp":18,"ac":13,"blocks_movement":True,"art":"cart.sacks"},
 chest("captain_chest",[12,16],15,{"gold":55,"oil_of_bane":1,"elixir_of_viciousness":1,"arrow_of_humanoid_slaying":1}),
 crate("camp_stores",[24,9],{"supply_pack":2,"gold":8}),
 crate("slope_crate",[53,11],{"supply_pack":1,"oil_flask":2}),crate("ditch_bag",[4,40],{"gold":14,"antidote":1}),
 *[{"id":"log_roll_%s"%i,"cell":[x,17],"material":"wood","hp":30,"ac":12,"weight_kg":400,"art":"log.a","roll":{"dir":[0,1],"max":16,"damage":"3d6","damage_type":"bludgeoning","save":"dex","dc":12}} for i,x in(("a",41),("b",44))],
 *[{"id":"log_peg_%s"%i,"cell":[x+1,17],"material":"wood","hp":5,"ac":11,"blocks_movement":False,"art":"wood_post.braced","on_break":[{"roll":"log_roll_%s"%i}]} for i,x in(("a",41),("b",44))])
r.add("examines",
 ex("smoke_white",[21,31],"int","nature",10,T("흰 연기가 오르는 가마","The Kiln with White Smoke"),
  T("연기가 희고 축축합니다. 나무에서 아직 물이 빠지는 중입니다. 지금 헐면 바람이 들어가 통째로 타오를 것입니다.","The smoke is white and damp. The wood inside is still sweating out its water. Break the kiln open now and the air will set the whole thing ablaze."),
  T("가마에서 흰 연기가 뭉게뭉게 오릅니다. 가까이 가면 얼굴이 축축해집니다.","White smoke billows from the kiln. Standing close leaves your face damp.")),
 ex("smoke_blue",[27,28],"int","nature",10,T("푸른 연기가 오르는 가마","The Kiln with Blue Smoke"),
  T("연기가 가늘고 푸릅니다. 다 익은 가마입니다. 숯쟁이라면 오늘 안에 헐 것입니다. 옆면의 흙은 한 번 파냈다가 다시 덮은 자리입니다.","The smoke is thin and blue. This kiln is done, and a burner would open it before the day is out. On one side, the earth has been dug up once and packed back."),
  T("가느다란 푸른 연기 한 줄이 곧게 올라갑니다. 다른 가마보다 조용합니다.","A single thin line of blue smoke rises straight up. This kiln is quieter than the others.")),
 ex("smoke_yellow",[34,28],"int","nature",10,T("누런 연기가 오르는 가마","The Kiln with Yellow Smoke"),
  T("연기가 누렇고 맵습니다. 반쯤 익은 가마입니다. 하루는 더 두어야 합니다. 급하게 헐었다가 눈썹을 잃은 숯쟁이 이야기는 어디에나 있습니다.","The smoke is yellow and bites at your eyes. This kiln is half done and needs another day. Every village has a story about a burner who couldn't wait and lost his eyebrows."),
  T("누런 연기가 낮게 깔립니다. 눈이 맵습니다.","Yellow smoke hangs low over the ground. It stings your eyes.")),
 ex("smoke_none",[39,32],"wis","perception",11,T("연기가 없는 가마","The Kiln with No Smoke"),
  T("이 가마만 식어 있습니다. 바람구멍에 귀를 대자 [whisper]작은 코골이 소리[/whisper]가 납니다.","This is the only cold kiln. You put your ear to the vent and hear [whisper]someone snoring, very quietly.[/whisper]"),
  T("이 가마만 식어 있습니다. 바람구멍 둘레의 흙에 작은 손자국이 찍혀 있습니다.","This is the only cold kiln. There are small handprints in the earth around the vent.")),
 ex("sled_mittens",[22,18],"int","investigation",11,T("숯을 실은 썰매","The Sled of Charcoal"),
  T("숯 자루 사이마다 털실 벙어리장갑이 끼어 있습니다. 손가락 네 개짜리, 어른 손바닥 반만 한 장갑입니다. [slow]마흔 켤레쯤 됩니다.[/slow] 전쟁에 쓸 물건은 아닙니다.","Wool mittens are tucked between the sacks. They're made for four-fingered hands, and each is half the size of your palm. [slow]There must be forty pairs.[/slow] These aren't supplies for a war."),
  T("숯 자루가 높이 쌓여 있습니다. 썰매 날이 넓습니다. 눈밭을 멀리 갈 썰매입니다.","The sacks are piled high. The sled has broad runners, the kind made for a long way over snow."),unlock=["cw_mittens"]),
 ex("worg_tracks",[42,42],"wis","survival",11,T("진흙의 큰 발자국","Big Tracks in the Mud"),
  T("늑대보다 두 배는 큰 발자국 셋이 웅덩이를 돕니다. 사람 신발 자국 하나가 웅덩이로 들어갔는데, 나온 자국은 없습니다. 바람은 웅덩이에서 이쪽으로 붑니다. 지금은 냄새를 들키지 않을 것입니다.","Three sets of tracks, twice the size of a wolf's, circle the hollow. One pair of boots went in and never came out. The wind is blowing from the hollow toward you, so they won't have your scent yet."),
  T("늑대 발자국인데, 너무 큽니다.","They look like wolf tracks, except that they're far too big.")),
 ex("ditch_dirt",[6,28],"wis","perception",12,T("새로 덮은 흙","Freshly Packed Dirt"),
  T("도랑 벽에 흙을 새로 덮은 자리가 있습니다. 안쪽에서 바람이 새어 나옵니다. 숯 냄새와, [whisper]사람들이 숨죽인 소리[/whisper]가 섞여 있습니다.","There's a patch of fresh dirt on the wall of the ditch, with air seeping out from behind it. You can smell charcoal, and you can hear [whisper]people trying to be quiet.[/whisper]"),
  T("도랑 벽의 흙이 한 군데만 젖지 않았습니다.","One patch of dirt on the wall of the ditch is still dry.")))
# ── 사람들 ──
MAGO=look("#b88868","#8a8278","#4a3a34","hair_bun",("apron","rolled_sleeves","belt"),"#3a302a","#2a2422",weapon="handaxe",body_type="body_f")
BEN=look("#c09070","#5a3a24","#5a4a3a","hair_short_curly",("rolled_sleeves","suspenders"),"#3a302a",weapon="",body_type="body_m")
RUD=look("#b08060","#4a4038","#6a5a48","hair_short",("scarf",),"#7a4a3a",weapon="",beard="beard_full",body_type="body_m")
F2="cw_free|cw_deal|cw_drove|dead_cw_captain"
r.npc("mago",[30,30],"cw_mago",("숯막 주인 마고","Mago of the Kilns"),MAGO,story="cw_mago",faction="cw_burners",f=(0,1))
r.npc("benno",[24,32],"cw_benno",("숯쟁이 벤노","Benno the Burner"),BEN,faction="cw_burners",f=(0,-1))
r.npc("rud",cv(7,7),"cw_rud",("마고의 남편 루드","Rud, Mago's Husband"),RUD,story="rud",faction="cw_burners",when=["!cw_free","!cw_deal","!cw_drove"],f=(1,0))
r.npc("rud_yard",[32,31],"cw_rud",("마고의 남편 루드","Rud, Mago's Husband"),RUD,story="rud",faction="cw_burners",when=[F2],f=(-1,0))
KID=lambda i:look(SKIN[i%8],HAIR[(i+3)%8],FEST[(i*3)%10],"hair_short_curly" if i%2 else "hair_bob",body_mul={"head_r":1.1},weapon="")
for i,c in enumerate(((5,10),(9,10),(11,6),(8,4))): r.fig("held_%d"%i,cv(*c),KID(i) if i<2 else person(),(1,0),("idle",0.0),amber=False,**({"size":0.82} if i<2 else {}),when=["!cw_free","!cw_deal","!cw_drove","!dead_cw_captain"])
for i,c in enumerate(((33,33),(34,32),(26,34))): r.fig("back_%d"%i,list(c),KID(i) if i<2 else person(),(-1,0),("idle",0.0),amber=False,**({"size":0.82} if i<2 else {}),when=[F2])
r.npc("tobi",[39,31],"cw_tobi",("가마 속의 아이 토비","Tobi, the Boy in the Kiln"),KID(4),faction="cw_burners",when=["cw_kiln_cold","!cw_tobi_home"],f=(0,1))
r.npc("tobi_home",[29,31],"cw_tobi",("토비","Tobi"),KID(4),faction="cw_burners",when=["cw_tobi_home"],f=(1,0))
STAY=["!cw_deal","!cw_drove"]
r.npc("cw_captain",[15,13],"cw_captain",("카락 검은손","Karak Blackhand"),monster="karak_blackhand",story="cw_captain",faction="cw_band",when=["!cw_drove"],f=(0,1))
r.npc("cw_gate",[19,22],"cw_gate",("문지기 우그","Ugg the Gatekeeper"),monster="bugbear_warrior",faction="cw_band",when=["!cw_drove"],f=(0,1))
r.npc("cw_guard_a",[18,12],"cw_guard",("숯을 세는 병사","Soldier Counting Coal"),monster="hobgoblin_warrior",faction="cw_band",when=["!cw_drove"],f=(-1,0))
r.npc("cw_guard_b",[22,14],"cw_guard",("진영을 지키는 병사","Camp Soldier"),monster="hobgoblin_warrior",faction="cw_band",when=["!cw_drove","!cw_ogre_rampage"],f=(0,1))
r.npc("cw_yard_guard",[36,33],"cw_guard",("숯마당 병사","Yard Soldier"),monster="hobgoblin_warrior",faction="cw_band",when=STAY,f=(-1,0))
r.npc("cw_jailer",cv(17,9),"cw_jailer",("조는 간수 보름","Borm, the Dozing Jailer"),monster="bugbear_warrior",faction="cw_band",when=STAY+["!cw_free"],f=(1,0))
r.npc("cw_ogre",[44,12],"cw_ogre",("통나무 끄는 오우거","The Log-Hauling Ogre"),monster="ogre",faction="cw_ogre",when=["!cw_ogre_gone","!cw_ogre_ally"],f=(0,1))
r.npc("cw_ogre_friend",[34,35],"cw_ogre",("뭉치","Lump"),monster="ogre",faction="cw_burners",when=["cw_ogre_ally"],f=(-1,0))
for i,c in enumerate(([48,33],[52,36],[49,39])): r.foe("cw_worg_%d"%i,c,"worg","cw_worgs",(0,1))
r.npc("cw_goblin_sew",[21,9],"cw_sewer",("바느질하는 고블린 니트","Nit, a Goblin with a Needle"),monster="goblin_minion",faction="cw_band",when=["!cw_drove"],f=(0,1))
# ── 소품 ──
r.solid(("firewood","pile",19,34),("firewood","cord",31,25),("firewood","block",26,30),("coal_pile","shovel",33,30),("coal_pile","pile",22,35),("cart","empty",36,37),("tent","hide",12,8),
 ("tent","hide",19,8),("tent","hide",23,11),("firepit","lit",16,14),("weapon_rack","half",21,17),("flag_pole","tattered",14,18),("log","a",39,10),("log","a",46,7),("log","hollow",37,14),("firewood","pile",49,9),("stump","axe",42,14),("stump","a",51,16),("giant_bone","rib_single",54,33),("rock","large_b",46,41),("rock","medium_a",56,42),
 ("boulder_mossy","a",3,18),("log","mossy",5,33),("signpost","leaning",32,47),
 *[{"id":k,"v":v,"at":cv(*c)} for k,v,c in(("coal_pile","bin",(14,4)),("coal_pile","pile",(20,11)),("mine_support","intact",(13,3)),("crate","open",(19,6)),("firepit","embers",(16,11)))])
r.walk(("drag_marks","a",42,15),("drag_marks","b",42,20),("bedroll","out",22,12),("blanket","crumpled",20,10),("bones","crossed",50,35),("abandoned_things","satchel",47,38),("footprints","dust",24,28),("dishes","bowls",31,32),
 *[{"id":k,"v":v,"at":cv(*c)} for k,v,c in(("bedroll","used",(6,8)),("straw_pile","a",(8,9)),("straw_pile","b",(10,11)),("dishes","dirty",(9,7)),("bedroll","out",(18,10)),("dust","a",(13,8)))])
r.add("light_sources",L("cw_fire",16,14,4,6),L("cw_kiln_a",21,30,2,4),L("cw_kiln_b",27,27,2,4),L("cw_kiln_c",34,27,2,4),L("cw_cellar",*cv(16,11),2,5),L("cw_cellar_hatch",*cv(22,7),2,4),L("cw_cellar_hole",*cv(4,8),1,3))
r.add("movers",*[{"kind":"banner","cell":[x,19.9],"y":3.4,"w":0.8,"len":1.6,"col":"#5a2a22","wind":0.6} for x in(15.5,20.5)])
r.write()
# ── 언덕길 이음 ──
TAG="[숯굽는 숲]"
link_hub("ember_road",{"layers":[{"type":"flags","note_ko":TAG+" 길 치움","points":[[24,1],[29,1],[31,14],[31,36],[27,36],[27,14]],"flags":["impassable"],"remove":True},road(TAG+" 북쪽으로 가는 숯쟁이 길",[[26,1],[28,12],[29,24],[29,34]],2.2)],
 "transitions":[{"cell":[x,1],"to":ID,"spawn":"ember_entry","name":T("숯굽는 숲으로","To Charcoal Wood")} for x in(25,26,27)],"spawns":[{"id":"charcoal_entry","cell":[26,4]}],
 "waypoints":[{"id":"charcoal_track","cell":[28,10],"name":T("숯쟁이 길 어귀","The Burners' Track")}],
 "examines":[ex("charcoal_track_sign",[29,30],"wis","survival",9,T("숯 부스러기가 떨어진 길","A Trail of Charcoal Crumbs"),
   T("북쪽으로 난 길에 숯 부스러기가 떨어져 있습니다. 숯을 실은 썰매가 여러 번 [b]북쪽으로[/b] 갔습니다. 돌아온 자국에는 숯이 없는데도 더 깊습니다. 빈 썰매가 아니라 사람을 태우고 온 것입니다.","Crumbs of charcoal lie along the track that runs north. A loaded sled has gone [b]north[/b] many times. There's no charcoal on the return trail, yet the ruts are deeper. The sled wasn't empty. It was carrying people."),
   T("북쪽으로 난 길에 숯 부스러기가 떨어져 있습니다. 저 너머 나무들 위로 연기 네 줄기가 보입니다. 하나는 아주 가늡니다.","Crumbs of charcoal lie along the track that runs north. Beyond the trees you can see smoke rising in several columns. One is very thin."),unlock=["cw_sled_seen"])]},
 lambda k,x: x.get("note_ko","").startswith(TAG) or x.get("to")==ID or x.get("id") in("charcoal_entry","charcoal_track","charcoal_track_sign"))
# ── 일지·조우·이름 있는 물건 ──
book(ID,"quests",[quest("sq_charcoal",("검은손의 겨울","Blackhand's Winter"),("언덕길 북쪽 숲에서 고블린 부대가 숯막 사람들에게 숯을 굽게 한다.","In the wood north of the hill road, a goblin band is making the charcoal burners work for them."),["tag cw_sled_seen","flag cw_met","flag cw_rud_met","flag cw_tobi_met","flag cw_truth","flag cw_deal","flag cw_drove","flag cw_free","flag dead_cw_captain"],[
  ("sled","tag cw_sled_seen","숯을 실은 썰매가 북쪽으로 갔다가 사람을 태우고 돌아왔다.","A sled went north loaded with charcoal and came back carrying people."),
  ("mago","flag cw_met","마고의 남편과 아이들이 진영 밑 숯광에 갇혀 있다. 대장은 카락 검은손이다.","Mago's husband and the children are locked in the coal cellar under the camp. The captain is Karak Blackhand."),
  ("mittens","tag cw_mittens","썰매에 고블린 아이의 벙어리장갑이 마흔 켤레 실려 있다.","The sled holds forty pairs of mittens, sized for goblin children."),
  ("freed","flag cw_free","숯광의 사람들을 도랑으로 빼냈다. 이제 카락에게는 인질이 없다.","Got the captives out of the cellar through the ditch. Karak has no hostages now."),
  ("slain","flag dead_cw_captain","카락 검은손이 쓰러졌다. 마고에게 알린다.","Karak Blackhand is dead. Tell Mago."),
  ("drove","flag cw_drove","카락이 숯을 반만 싣고 떠났다. 마고에게 알린다.","Karak left with half the charcoal. Tell Mago."),
  ("deal","flag cw_deal","카락이 값을 치르기로 했다. 갇힌 사람들은 풀려났다. 마고에게 알린다.","Karak agreed to pay. The captives are free. Tell Mago."),
  ("done_deal","flag cw_done & flag cw_deal","고블린은 값을 치르고, 마고는 값을 받는다. 북쪽으로 숯이 간다.","The goblins pay, and Mago takes their silver. The charcoal goes north.",1),
  ("done_drove","flag cw_done & flag cw_drove","부대는 숯을 반만 싣고 떠났다. 숯막은 다시 마고의 것이다.","The band left with half the charcoal. The kilns belong to Mago again.",1),
  ("done_slain","flag cw_done & flag dead_cw_captain & !flag cw_deal & !flag cw_drove","카락은 죽었고, 숯막은 다시 마고의 것이다.","Karak is dead, and the kilns belong to Mago again.",1),
  ("lost","flag dead_cw_mago","마고가 죽었다. 가마의 불이 꺼졌다.","Mago is dead, and the kilns have gone out.","fail")])],"숯굽는 숲 서브퀘스트")
book(ID,"encounters",[
 {"id":"cw_camp","map":ID,"zone":"war_camp","source":"original","waves":[{"round":3,"min":"hard","caller":"cw_captain","sign":T("카락이 뿔나팔을 붑니다. 카락을 쓰러뜨리지 않으면 정찰병이 돌아옵니다","Karak blows a horn. Unless Karak falls, the scouts will come back"),"text":T("정찰 나갔던 병사가 문으로 뛰어듭니다","A scout runs in through the gate"),"foes":[{"monster":"hobgoblin_warrior","cell":[18,19]}]}]},
 {"id":"cw_yard","map":ID,"zone":"kiln_yard","source":"original"},{"id":"cw_hollow","map":ID,"zone":"worg_hollow","source":"original"}],"숯굽는 숲 조우 보탬")
placed(ID,on={"cw_captain":"kiln_battleaxe"})
