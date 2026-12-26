"""얼어붙은 여울(2026-12-26, docs/plan/CONTENT_IMMERSION.md 5절). `python3 tools/maps/frozen_ford.py` → data/maps/frozen_ford.json + 멈춘 들판 북쪽 이음.
이야기: 해가 묶인 순간 겨울의 가장 추운 한 시각이 이 여울에 걸렸다. 얼음에 갇힌 나룻배, 열다섯 해째 기다리는 아내(남편은 아직 스물둘), 가족의 손을 얼음 너머로 잡고 있는 서리 거인,
 열다섯 해째 어린 용, 고블린 아이 마흔하나(숯굽는 숲의 숯이 오는 곳). 화로 셋을 아래쪽부터 피워 얼음을 연다. 대화 ff_*, 깃발 ff_*."""
from content import monster,atk,quest,book,placed
from region import *
ID="frozen_ford"
SNOW=[["tree_pine",5,"snowy"],["tree_pine",1,"dead"],["tree_broadleaf",1,"bare"]]
r=Region(ID,("얼어붙은 여울","The Frozen Ford"),66,60,4127,9,8,0.8,
 "2막 곁 지역(66×60, 8~9레벨) — 남쪽 눈길(3) → 나루터와 엘케의 집(3) · 서남 고블린 아이들 천막(3) → 얼어붙은 강(2, 나룻배·화로 셋·미끄러운 얼음) → 북쪽 둑(4, 서리 거인) → 서북 용 바위(8) · 동북 얼음 굴(레모라즈). 화로를 켜고 엘케에게 말하면 강이 풀린다(floods — 여울목 바위 줄은 남는다).",
 {"wall_cover":"snow","surround":{"biome":"forest","floor":"ground_snow","patch":"ground_snow","wall":[["tree_pine",6,["snowy"]],["rock_ice",1,["snowcap"]]],"low":[["bush",2,["snowy"]],["weeds",2,["dead_bush"]]],"far":[["tree_pine",1,["snowy"]]]},
  "air":{"motes":[["dust",3]],"density":1.0,"haze":0.2,"mist_col":[0.62,0.68,0.78],"mist":[1.2,1.7,0.3,0.02]},
  "moods":[{"zone":"under_ice","exposure":0.92,"tint":[0.86,0.98,1.12],"shadow":[0.42,0.54,0.74]},{"zone":"worm_den","exposure":0.96,"tint":[1.14,0.94,0.86],"shadow":[0.6,0.5,0.58]},{"when":["!ff_thaw"],"exposure":0.9,"tint":[0.92,0.97,1.08],"shadow":[0.56,0.62,0.82]},{"when":["ff_thaw"],"exposure":0.94,"tint":[1.1,0.97,0.88],"shadow":[0.7,0.62,0.72]}]})
cv=r.cave("under_ice",("얼음 밑 굴","Under the Ice"),[38,29],[[[2,9],[6,6],[11,7],[12,13],[7,15],[3,14]],[[10,8],[16,4],[23,4],[25,10],[21,14],[14,14],[10,12]],[[23,7],[28,5],[35,6],[36,14],[31,19],[25,17],[22,11]]],height=2,floor="ground_ice",rock=6)
r.meta("under_ice",("얼음 밑 굴","Under the Ice"),"medium")
r.zone("worm_den",r=(cv(24,4)[0],cv(24,4)[1],cv(37,20)[0],cv(37,20)[1]))
monster("iskil","young_white_dragon",("흰 이빨 이스킬","Iskil Whitefang"),"자체 우두머리(얼어붙은 여울, 8~9레벨 넷). 바탕 SRD 어린 백룡 — 열다섯 해째 자라지 못한 용. HP 210, 반피에서 날개 돌풍.",None,hp=210,xp=2900,cr=8,xp_category="miniboss",
 phases=[{"at_hp":0.5,"name":T("이스킬 — 겨울을 들이마신다","Iskil — draws in the winter"),"say":T("이 겨울은 내 거야! 열다섯 해 동안 내가 지켰어!","This winter is mine! I've guarded it for fifteen years!"),"cleanse":True}],
 omens=[{"id":"falling_ice","name":T("고드름 떨어뜨리기","Shake Down the Icicles"),"text":T("위를 봐, 작은 것들아!","Look up, little things!"),"shape":"foes","save":"dex","dc":15,"damage":[{"dice":"4d8","damage_type":"cold"}],"radius":1,"count":2,"every":3,"from":2,"surface":{"id":"ice","turns":3}}])
monster("rime_shade","amber_wraith",("서리 망령","Rime Shade"),"자체 몬스터(얼어붙은 여울). 바탕 호박 망령 — 물에 빠진 채 그 한 시각에 걸린 뱃사람. CR 4, 냉기.",
 {"skin":"#8aa8bc","hair":"#00000000","tunic":"#3a5264","eye_color":"#c8f0ff","eye_doll":{"white":False},"hunch":12,"arms_forward":True,"body_mul":{"arm":1.2,"waist":0.85},"anatomy":{"skull":"shade","hands":"claw","feet":"none","body":["wraith"],"weight":"float"}},drop=("traits",),
 cr=4,xp=1100,level=7,ac=14,hp=78,actions=[atk("rime_touch","서리 손길","Rime Touch",6,"2d8+3 cold")],multiattack={"count":2,"actions":["rime_touch","rime_touch"]},immunities=["poison","cold"],resistances=["necrotic"],vulnerabilities=["fire"])
# ── 땅 ──
RIV=[[0,24],[14,25],[28,27],[44,26],[55,28],[66,28],[66,39],[55,39],[44,37],[30,38],[14,36],[0,35]]
r.pre=[{"type":"fill","material":"earth","floor":"ground_snow","height":3},
 reg("북쪽 둑",[[0,0],[66,0],[66,22],[50,22],[40,21],[26,22],[14,20],[0,19]],4,"ground_snow","earth","slope",0.9,run=2),
 reg("용 바위 아랫단",[[3,2],[21,2],[23,9],[20,16],[12,18],[3,17]],6,"ground_snow","earth","cliff",0.7),
 reg("용 바위 꼭대기",[[4,3],[17,3],[18,9],[14,13],[4,13]],8,"ground_snow","earth","cliff",0.6),
 reg("얼음 굴 벼랑",[[46,1],[64,1],[64,12],[57,14],[46,12]],8,"ground_snow","stone","cliff",0.8),
 reg("얼어붙은 강",RIV,2,"ground_ice","stone","slope",0.7,run=1)]
r.layers=[*[rect("용 바위 오름길 아래 %d"%h,x,13,x+1,16,h,"ground_snow","earth") for h,x in((5,20),)],*[rect("용 바위 오름길 위 %d"%h,10,y,14,y,h,"ground_snow","earth") for h,y in((7,13),)],
 wallrow("맵 테두리",[[0,0],[65,0],[65,22],[65,23]],"earth"),wallrow("맵 테두리 남",[[65,42],[65,59],[0,59],[0,42]],"earth"),wallrow("맵 테두리 서북",[[0,19],[0,0]],"earth"),
 woods("북쪽 눈숲",[[24,2],[44,2],[44,9],[26,9]],SNOW,0.24),woods("남쪽 눈숲 서",[[3,51],[27,51],[27,58],[3,58]],SNOW,0.26),woods("남쪽 눈숲 동",[[36,49],[63,47],[63,58],[36,58]],SNOW,0.24),woods("동쪽 둑 숲",[[52,15],[63,15],[63,23],[52,23]],SNOW,0.18),
 road("눈길: 남쪽 → 나루터",[[31,58],[31,51],[32,45],[32,39]],2.4,"floor_dirt"),road("나루터 → 아이들 천막",[[31,46],[24,46],[17,46]],2.0,"floor_dirt"),road("둑길: 여울목 → 거인",[[22,24],[25,20],[33,17],[38,16]],2.2,grade=False,floor="ground_snow"),
 road("둑길 → 용 바위",[[27,18],[25,15.5],[23,15]],2.0,grade=False,floor="ground_snow"),road("둑길 → 얼음 굴",[[40,16],[47,17],[51,16],[52,14]],2.2,grade=False,floor="ground_snow"),
 rect("여울목 바위",21,23,23,38,2,"ground_snow"),
 *[reg("화로 바위 %s"%n,[[x-1.4,y-1],[x+1.2,y-1.4],[x+2,y+0.8],[x+0.4,y+2],[x-1.2,y+1.6]],3,"ground_snow","stone","none",0.3) for n,x,y in(("아래",54.5,33.5),("가운데",40.5,31.5),("위",9.5,29.5))],
 *[reg("미끄러운 얼음 %d"%i,p,2,"ground_ice","stone","none",0.6,surface="ice") for i,p in enumerate(([[26,28],[33,28.5],[34,33],[27,33]],[[44,28],[50,29],[50,34],[45,33]],[[12,28],[18,29],[18,34],[13,33]],[[57,30],[63,30],[63,36],[57,36]]))],
 noway("북쪽 숲",R(0,0,65,1)),noway("용 바위 서벽",R(0,2,2,18)),noway("동쪽 숲",R(64,2,65,23)),noway("강 서쪽 끝",R(0,19,1,42)),noway("강 동쪽 끝",R(64,24,65,42)),
 litter("눈더미",[["bush",4,"snowy"],["rock_ice",2,"snowcap"],["weeds",3,"dead_bush"],["stump",1,"a"]],0.02,None,("ground_ice","floor_dirt","floor_flag")),
 litter("얼음 조각",[["rock_ice",3,"shards_a"],["rock_ice",3,"shards_b"],["ground_crack",2,"b"]],0.03,RIV,("ground_rock",))]
r.party(31,55); r.entry("amber_entry",31,55)
r.exit([[x,58] for x in(30,31,32)],"amber_fields","frozen_entry","멈춘 들판으로","To the Amber Fields")
r.zone("landing",r=(25,39,44,52),name=("엘케의 나루터","Elke's Landing"),size="medium")
r.zone("goblin_tents",r=(7,40,24,51),name=("마흔한 켤레의 천막","The Tents of Forty-One"),size="small")
r.zone("ice_field",*RIV,name=("멈춘 강","The Stopped River"),size="medium",reward="combat_close_main")
r.zone("giant_bank",r=(28,10,46,24),name=("거인이 앉은 둑","Where the Giant Sits"),size="small",reward="combat_close_booster")
r.zone("dragon_rock",r=(3,2,23,17),name=("흰 이빨 바위","Whitefang Rock"),size="medium",reward="combat_close_main")
r.way("ford_landing",[33,44],"엘케의 나루터","Elke's Landing"); r.way("ford_bank",[30,19],"북쪽 둑","The North Bank")
r.link([52,14],cv(4,11),"cave",("얼음 틈으로 들어가기","Go in through the cleft in the ice"),("밖으로","Out to the bank"),art_a="wall_hole.b",art_b="stairs_ice.ice")
# ── 강이 풀린다: 바위 줄과 화로 바위만 남는다 ──
r.add("floods",{"id":"river","dry":["!ff_thaw"],"points":RIV,"surface":"deep_water","max_height":2,"keep":[[x,y] for x in(21,22,23) for y in range(22,40)]})
# ── 화로 셋(아래쪽부터) ──
def brazier(i,c,k): return lever(i,c,("화로에 숯을 붓고 불 피우기","Load the brazier with charcoal and light it"),[{"sequence":"ford_ice","step":k,"of":3,"flag":"ff_lit","note":T("강 전체가 낮게 운다. 엘케에게 알려야 한다","The whole river groans, low and long. You'd better tell Elke"),
  "wrong":[{"flag":"ff_jammed","do":"on","note":T("위쪽 얼음이 먼저 갈라져 밀려 내려온다. 갈 데 없는 얼음이 화로를 덮친다","The ice upstream breaks first and has nowhere to go. It piles up over the braziers and puts them out")},{"surface":"ice","cell":[c[0],c[1]+1],"radius":2}]}],off="brazier.cold",on="brazier.lit",once=False,requires=["ff_fuel","ff_hruna_yes|dead_ff_hruna"],
  why=T("숯이 있어야 하고, 얼음을 지키는 거인이 허락해야 한다","You need charcoal, and the giant guarding the ice has to allow it"))
r.add("objects",brazier("brazier_low",[54,33],1),brazier("brazier_mid",[40,31],2),brazier("brazier_up",[9,29],3),
 crate("landing_crate",[35,40],{"supply_pack":2,"gold":12}),
 chest("hoard_chest",[6,5],20,{"gold":240,"arrow_of_dragon_slaying":2,"spell_scroll_freezing_sphere":1}),
 crate("hoard_bag",[13,4],{"gold":60,"potion_of_superior_healing":1}),
 crate("drowned_pack",cv(8,13),{"gold":45,"malice":1,"potion_of_greater_healing":1}))
r.add("examines",
 ex("ferry_ice",[33,33],"wis","insight",12,T("얼음 속의 나룻배","The Ferry in the Ice"),
  T("뱃사공이 노를 짚은 채 뒤를 돌아보고 있습니다. 남쪽 나루터에 선 누군가에게 손을 흔들던 참입니다. 등불의 불꽃이 [slow]흔들리다 만 모양 그대로[/slow] 서 있습니다. 얼음이 아니라 시간이 언 것입니다.","The ferryman is leaning on his oar and looking back over his shoulder. He was waving to someone on the south landing. The flame in his lantern [slow]has stopped halfway through a flicker.[/slow] It isn't the water that froze here. It's the hour."),
  T("뱃사공 하나가 얼음 속에서 웃고 있습니다. 스물을 갓 넘긴 얼굴입니다.","A ferryman is smiling inside the ice. He can't be much past twenty.")),
 ex("ford_notches",[30,41],"int","investigation",12,T("나루터 말뚝의 눈금","Notches on the Mooring Post"),
  T("해마다 얼음이 풀린 날을 새긴 눈금입니다. 줄마다 끌로 판 화살표가 셋, 모두 [b]아래쪽 화로에서 위쪽으로[/b] 갑니다. 그 밑에 작게 적혀 있습니다. 「물이 갈 데부터 만들어라.」 마지막 눈금은 열다섯 해 전 것입니다.","Notches mark the day the ice broke each year. Beside each one are three chiseled arrows, always running [b]from the downstream brazier up.[/b] Beneath them, in small letters: \"First give the water somewhere to go.\" The last notch is fifteen years old."),
  T("해마다 얼음이 풀린 날을 새긴 눈금입니다. 줄마다 화살표가 셋씩 있는데, 눈이 얼어붙어 방향이 잘 보이지 않습니다. 마지막 눈금은 열다섯 해 전 것입니다.","Notches mark the day the ice broke each year. There are three arrows beside each one, but the frost has filled them in, and you can't tell which way they point. The last notch is fifteen years old."),unlock=["ff_order"]),
 ex("hand_in_ice",[38,22],"wis","perception",13,T("얼음에 파인 손자국","A Handprint Worn into the Ice"),
  T("얼음에 문짝만 한 손자국이 깊이 파여 있습니다. 같은 자리를 [slow]아주 오래[/slow] 짚고 있었던 자국입니다. 바로 아래 얼음 속에 작은 손 하나가 마주 대고 있습니다. 작다고 해도 당신의 머리만 합니다.","A handprint as big as a door is sunk deep into the ice. Someone has been leaning on this same spot for [slow]a very long time.[/slow] Right beneath it, inside the ice, a smaller hand is pressed up against the other side. It's still as big as your head."),
  T("얼음에 문짝만 한 손자국이 파여 있습니다. 눈이 쌓일 틈이 없었는지 거기만 맑습니다.","A handprint as big as a door is worn into the ice. It must never have had time to snow over. The ice is clear only there.")),
 ex("claw_tally",[16,8],"int","history",13,T("발톱으로 그은 줄","Lines Scored by a Claw"),
  T("바위에 발톱으로 그은 줄이 열다섯. 줄의 높이가 모두 같습니다. 해마다 여기 서서 [slow]키를 잰 것입니다.[/slow] 한 번도 자라지 않았습니다.","Fifteen lines are scored into the rock, all at the same height. Someone stood here once a year [slow]to see how tall they'd grown.[/slow] They hadn't."),
  T("바위에 발톱으로 그은 줄이 열다섯. 모두 같은 높이입니다.","Fifteen lines are scored into the rock, all at the same height."),unlock=["ff_tally"]),
 ex("small_boots",[20,18],"wis","survival",12,T("눈 위의 작은 발자국","Small Footprints in the Snow"),
  T("맨발 자국 하나가 용 바위 쪽으로 올라갔습니다. 발가락이 넷입니다. 끌려간 자국은 없습니다. 중간중간 [slow]깡충 뛴 자리[/slow]까지 있습니다.","One set of bare footprints goes up toward the dragon's rock. There are four toes on each foot. Nobody was dragged. Here and there, whoever it was [slow]was skipping.[/slow]"),
  T("맨발 자국 하나가 용 바위 쪽으로 올라갔습니다. 아이 발입니다.","One set of bare footprints goes up toward the dragon's rock. They're a child's."),unlock=["ff_mog_trail"]),
 ex("worm_glow",cv(23,10),"int","nature",13,T("녹아내리는 벽","The Melting Wall"),
  T("벽이 땀을 흘립니다. 안쪽에서 무언가 뜨거운 것이 자고 있습니다. 이 속도면 거인들이 갇힌 얼음은 [b]밑에서부터[/b] 무너집니다. 깨어나는 게 아니라, 깔립니다.","The wall is sweating. Something hot is asleep on the other side. At this rate the ice that holds the giants will give way [b]from below.[/b] They won't wake up. They'll be crushed."),
  T("벽이 땀을 흘립니다. 여름날의 돌담처럼 따뜻합니다.","The wall is sweating. It's as warm as a garden wall in summer."),unlock=["ff_worm_seen"]))
# ── 사람들 ──
ELKE=look("#c89878","#9a8a78","#4a5a6a","hair_braid",("scarf","belt"),"#a04a3a","#2e3640",cloak="cloak_of_protection",cloak_color="#5a4a3a",weapon="",body_type="body_f")
JOST=look("#d0a080","#7a5030","#6a7a5a","hair_short",("suspenders","rolled_sleeves"),"#3a302a",weapon="",beard="beard_short",body_type="body_m")
GOB=lambda i:{"template":"small","skin":["#7a8a4a","#8a9450","#6e8248"][i%3],"hair":"#00000000","extras":["ears_big"],"body_mul":{"head_r":1.34},"eye_color":"#d8b030","tunic":FEST[(i*3+1)%10],"weapon":"","hunch":6,"anatomy":{"skull":"goblin","feet":"bare","hands":"claw","stance":{"crouch":16,"splay":8,"arms":8,"neck":12},"weight":"light"}}
r.npc("elke",[33,41],"ff_elke",("나루터의 엘케","Elke of the Landing"),ELKE,story="ff_elke",faction="ff_landing",f=(0,-1))
r.npc("jost",[34,42],"ff_jost",("뱃사공 요스트","Jost the Ferryman"),JOST,story="ff_jost",faction="ff_landing",when=["ff_thaw"],f=(-1,0))
r.fig("jost_ice",[33,31],JOST,(0,1),("cast_point",0.3),ice=True,when=["!ff_thaw"])
r.fig("rider_a",[34,31],look("#c09070","#4a3a2a","#7a4a3a"),(1,0),("idle",0.0),ice=True,when=["!ff_thaw"])
r.npc("ff_hruna",[38,20],"ff_hruna",("서리 거인 흐루나","Hruna of the Frost"),monster="frost_giant",story="ff_hruna",faction="ff_giants",f=(0,1))
r.npc("ff_orm",[42,16],"ff_orm",("흐루나의 남편 오름","Orm, Hruna's Husband"),monster="frost_giant",faction="ff_giants",when=["ff_thaw"],f=(0,1))
GI={"skin":"#a8b8c8","hair":"#e0e8f0","tunic":"#3a4a5a","weapon":"","body_mul":{"head_r":0.95,"shoulder":1.1,"arm_r":1.2,"leg_r":1.15},"anatomy":{"skull":"giant","body":["loin"],"weight":"heavy"}}
r.fig("orm_ice",cv(17,8),{**GI,"extras":["beard"],"helmet":"#7a8088"},(0,1),("cast_point",0.3),size=2.0,ice=True,when=["!ff_thaw"])
r.fig("giant_child_ice",cv(20,9),GI,(0,1),("cast_point",0.3),size=1.35,ice=True,when=["!ff_thaw"])
r.fig("giant_child",[39,17],GI,(0,1),("idle",0.0),size=1.35,amber=False,when=["ff_thaw"])
r.npc("iskil",[9,7],"ff_iskil",("흰 이빨 이스킬","Iskil Whitefang"),monster="iskil",story="iskil",faction="ff_dragon",f=(1,0))
r.npc("mog_rock",[13,9],"ff_mog",("고블린 아이 모그","Mog, a Goblin Child"),GOB(0),faction="ff_kids",when=["!ff_mog_home"],f=(-1,0),monster="goblin_minion")
r.npc("mog_tent",[16,44],"ff_mog",("모그","Mog"),GOB(0),faction="ff_kids",when=["ff_mog_home"],f=(1,0),monster="goblin_minion")
r.npc("mup",[17,46],"ff_mup",("보모 할멈 뭅","Granny Mup"),{**GOB(1),"extras":["ears_big"],"hunch":22,"tunic":"#6a4a5a"},story="ff_mup",faction="ff_kids",f=(1,0),monster="goblin_minion")
r.npc("karak_ford",[20,44],"ff_karak",("카락 검은손","Karak Blackhand"),monster="karak_blackhand",story="cw_captain",faction="ff_kids",when=["cw_deal|cw_drove"],f=(-1,0))
for i,c in enumerate(((11,44),(13,43),(12,47),(14,48),(19,48),(10,46))): r.fig("gob_kid_%d"%i,list(c),GOB(i),(1 if i<4 else -1,0),("idle",0.0),size=0.72,amber=False)
for i,c in enumerate(([28,30],[18,31],[14,27])): r.foe("ff_shade_%d"%i,c,"rime_shade","ff_shades",(0,1),when=["!ff_thaw"])
r.foe("ff_worm",cv(30,11),"remorhaz","ff_worm",(-1,0),story_id="ff_worm",death_flags=["ff_worm_dead"],when=["!ff_thaw"])
# ── 소품 ──
r.closed("엘케의 집",36,42,43,47,"timber",[2.4],{"type":"ns","key":"shingle","rise":0.7},base=3,door=39)
r.solid(("boat","mast",33,30),("rock_ice","block",32,30),("rock_ice","shards_b",35,31),("boat","beached",28,42),("wood_post","plain",30,40),("signpost","leaning",29,52),("stump","axe",45,45),
 ("tent","hide",9,42),("tent","collapsed",12,41),("boat","wreck",9,49),("firepit","embers",15,46),("palisade","broken",21,42),
 ("giant_bone","rib_arch",43,13),("log","a",33,14),("rock_ice","pillar",46,14),("rock_ice","pillar_broken",56,16),("rock_ice","block_cracked",50,27),("rock_ice","block",18,26),("rock_ice","pillar_frozen",60,34),("rock_ice","block",5,33),("rock_ice","snowcap",48,20),
 ("statue","headless",10,4),("pillar","broken",7,9),("great_bell","leaning",15,5),("cart","broken",5,11),("planted_sword","cluster",12,11),
 *[{"id":k,"v":v,"at":cv(*c)} for k,v,c in(("rock_ice","block",(15,8)),("rock_ice","block_cracked",(19,7)),("rock_ice","shards_a",(21,8)),("rock_ice","pillar",(9,8)),("rock_ice","pillar_broken",(24,8)),("rock_ice","shards_b",(12,12)),("bones","ribcage",(33,8)),("bones","pile",(28,16)))])
r.walk(("footprints","dust",26,46),("dishes","bowls",16,47),("blanket","crumpled",11,45),("blanket","folded",12,45),("straw_pile","a",10,45),("bones","scatter_a",8,12),("coin_piles","silver",7,5),("coin_piles","heap",8,4),
 *[{"id":k,"v":v,"at":cv(*c)} for k,v,c in(("puddle","large",(27,10)),("puddle","medium",(30,15)),("icicles","a",(14,6)),("icicles","b",(6,8)),("scorch","a",(32,12)),("drag_marks","curved",(27,13)))])
r.add("light_sources",L("ff_fire",15,46,3,5),L("ff_lantern",33,31,2,4),L("ff_elke_door",39,48,2,4),L("ff_worm_heat",*cv(31,12),4,7),L("ff_ice_a",*cv(17,9),3,6),L("ff_ice_b",*cv(5,11),2,5))
r.write()
# ── 멈춘 들판 이음(북쪽, 별배 길과 사원 길 사이) ──
TAG="[얼어붙은 여울]"
link_hub("amber_fields",{"layers":[{"type":"flags","note_ko":TAG+" 길 치움","points":[[128,1],[133,1],[134,20],[141,34],[136,36],[129,20]],"flags":["impassable"],"remove":True},road(TAG+" 북쪽 눈길",[[130.5,1],[131,12],[134,22],[139,33]],2.2)],
 "transitions":[{"cell":[x,1],"to":ID,"spawn":"amber_entry","name":T("얼어붙은 여울로","To the Frozen Ford")} for x in(129,130,131)],"spawns":[{"id":"frozen_entry","cell":[130,5]}],
 "waypoints":[{"id":"frozen_path","cell":[132,14],"name":T("눈 내리는 길목","The Snowbound Track")}],
 "examines":[ex("frozen_track",[135,24],"wis","survival",12,T("녹지 않은 눈","Snow That Hasn't Melted"),
   T("여기부터 북쪽으로만 눈이 쌓여 있습니다. 숯 부스러기가 떨어진 썰매 자국이 [b]북쪽으로[/b] 나 있고, 그 옆을 네 발가락짜리 작은 발자국들이 나란히 갔습니다. 노래라도 불렀는지 발걸음이 모두 맞습니다.","The snow starts here and covers everything to the north. A sled has gone [b]that way,[/b] shedding crumbs of charcoal, with a crowd of small four-toed footprints beside it. They're all in step. Maybe they were singing."),
   T("여기부터 북쪽으로만 눈이 쌓여 있습니다. 선을 그은 것처럼 뚜렷합니다. 눈송이 몇 개는 떨어지다 말고 떠 있습니다.","The snow starts here and covers everything to the north, as sharply as if someone had drawn a line. A few flakes are hanging in the air, not quite fallen."),unlock=["ff_track_seen"])]},
 lambda k,x: x.get("note_ko","").startswith(TAG) or x.get("to")==ID or x.get("id") in("frozen_entry","frozen_path","frozen_track"))
# ── 일지·조우·이름 있는 물건 ──
END=lambda a,ko,en: a
book(ID,"quests",[quest("sq_frozen_hour",("겨울의 한 시각","One Hour of Winter"),("멈춘 들판 북쪽의 여울에 겨울의 한 시각이 열다섯 해째 걸려 있다. 나룻배 하나가 그 안에 갇혔다.","North of the Amber Fields, one hour of winter has been caught on a ford for fifteen years, and a ferry is trapped inside it."),["flag ff_elke_met","flag ff_hruna_met"],[
  ("elke","flag ff_elke_met","엘케의 남편이 얼음 속 나룻배에 있다. 강의 화로 셋을 피우면 얼음이 풀린다.","Elke's husband is on the ferry in the ice. Lighting the three braziers on the river will break it."),
  ("order","tag ff_order","화로는 아래쪽부터 위쪽으로 피운다. 물이 갈 데부터 만들어야 한다.","Light the braziers from downstream up. The water needs somewhere to go first."),
  ("fuel","flag ff_fuel","화로에 넣을 땔감을 구했다.","Got something to burn in the braziers."),
  ("hruna","flag ff_hruna_met","서리 거인 흐루나가 얼음을 지킨다. 얼음 밑에 남편과 아이가 있다.","Hruna, a frost giant, is guarding the ice. Her husband and child are beneath it."),
  ("worm","tag ff_worm_seen","얼음 밑 굴에서 뜨거운 것이 자고 있다. 거인 가족의 얼음이 밑에서부터 녹는다.","Something hot is asleep under the ice. It's melting the giants' ice from below."),
  ("worm_dead","flag ff_worm_dead","얼음을 녹이던 벌레가 죽었다.","The worm that was melting the ice is dead."),
  ("lit","flag ff_lit","화로 셋이 모두 탄다. 엘케에게 알린다.","All three braziers are burning. Tell Elke."),
  ("thaw","flag ff_thaw","강이 풀렸다. 겨울의 한 시각이 지나갔다.","The river has broken. The hour has passed.",1),
  ("left","flag ff_left & !flag ff_thaw","엘케는 얼음을 그대로 두기로 했다.","Elke chose to leave the ice as it is.",1),
  ("lost","flag dead_ff_elke & !flag ff_thaw","엘케가 죽었다. 배를 기다리는 사람이 없다.","Elke is dead. No one is waiting for the ferry now.","fail")]),
 quest("sq_forty_one",("마흔한 번째 아이","The Forty-First Child"),("여울 옆 천막에 고블린 아이 마흔 명이 산다. 마흔한 명이어야 한다.","Forty goblin children live in the tents by the ford. There ought to be forty-one."),["flag ff_mup_asked","tag ff_mog_trail","flag ff_mog_met"],[
  ("asked","flag ff_mup_asked","보모 할멈 뭅이 모그라는 아이를 찾는다.","Granny Mup is looking for a child called Mog."),
  ("trail","tag ff_mog_trail","아이의 발자국이 용 바위로 올라갔다. 끌려간 자국은 없다.","A child's footprints go up to the dragon's rock. Nobody was dragged."),
  ("met","flag ff_mog_met","모그가 용의 바위에 있다. 용에게 이야기를 해 주고 있다.","Mog is on the dragon's rock, telling the dragon stories."),
  ("home","flag ff_mog_home & !flag dead_iskil","모그가 천막으로 돌아갔다. 마흔한 명이다.","Mog has gone back to the tents. That makes forty-one.",1),
  ("home_quiet","flag ff_mog_home & flag dead_iskil","모그가 천막으로 돌아갔다. 이야기는 이제 하지 않는다.","Mog has gone back to the tents. She doesn't tell stories anymore.",1)])],"얼어붙은 여울 서브퀘스트")
book(ID,"encounters",[{"id":"ff_dragon","map":ID,"zone":"dragon_rock","source":"original","waves":[{"round":2,"min":"normal","sign":T("조각상들의 얼음에 금이 갑니다","Cracks run through the ice on the statues"),"text":T("용이 모은 얼음 조각들이 눈을 뜹니다","The dragon's frozen treasures open their eyes"),"foes":[{"monster":"rime_shade","cell":[11,5]},{"monster":"rime_shade","cell":[6,10]}]}]},{"id":"ff_ice","map":ID,"zone":"ice_field","source":"original"},{"id":"ff_worm","map":ID,"zone":"worm_den","source":"original"},{"id":"ff_giant","map":ID,"zone":"giant_bank","source":"original","waves":[{"round":2,"min":"normal","sign":T("거인이 짚고 있던 얼음이 갈라집니다","The ice under the giant's hand is splitting"),"text":T("거인이 손을 뗀 자리로 물에 빠졌던 이들이 기어오릅니다","Where the giant's hand was, the drowned come crawling up"),"foes":[{"monster":"rime_shade","cell":[36,24]},{"monster":"rime_shade","cell":[41,24]}]}]}],"얼어붙은 여울 조우 보탬")
placed(ID,on={"iskil":"rimeshard_amulet","ff_hruna":"titanfeller_greatsword"},at={"hoard_chest":"frostfern_robe"})
