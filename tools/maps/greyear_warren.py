"""회색귀 옛 굴(월드 확장 R2, 2막 7레벨). `python3 tools/maps/greyear_warren.py` → data/maps/greyear_warren.json + 호박 평원 북서 숲 이음."""
from region import *
r=Region("greyear_warren",("회색귀 옛 굴","The Old Greyear Warren"),52,40,2613,7,7,0.7,
 "월드 확장 R2(지상 52×40 + 굴 다섯) — 버섯 숲 들머리(4) → 큰 입구 → 버섯밭 계단(warren, 6→2로 내려감, 전투) → 우물방(쉼터, 니브의 동생) → 새끼방(굳은 새끼들·뿌리 마디 셋) → 어미버섯 굴(우두머리). 갈래 길: 무너진 숨구멍 밧줄 → 숨구멍 갱도(독 홀씨 함정 길, 도전), 바위로 막힌 지름길(그루샥이 밀거나 운동 18)",
 {"air":{"motes":[["amber",3],["dust",2]],"density":1.4,"haze":0.16,"mist_col":[0.78,0.72,0.5],"mist":[0.8,1.4,0.24,0.02]},
  "moods":[{"exposure":0.94,"tint":[1.08,0.98,0.8],"shadow":[0.74,0.74,0.78]},{"zone":"warren","exposure":0.96,"tint":[1.1,0.95,0.74],"shadow":[0.72,0.62,0.6]},{"zone":"well_room","exposure":1.0,"tint":[0.94,1.04,1.0],"shadow":[0.66,0.76,0.82]},{"zone":"vent_gallery","exposure":0.92,"tint":[0.92,1.06,0.78],"shadow":[0.62,0.72,0.56]},{"zone":"nursery","exposure":0.98,"tint":[1.12,1.0,0.84],"shadow":[0.78,0.68,0.72]},{"zone":"mother_cap","exposure":0.98,"tint":[1.14,0.92,0.86],"shadow":[0.7,0.52,0.64]}]})
def C(p,pts): return [p(a,b) for a,b in pts]
# ── 굴 다섯 ──
wa=r.cave("warren",("버섯밭 계단","The Mushroom Terraces"),[46,34],[[[2,2],[16,2],[17,13],[2,12]],[[14,4],[31,2],[33,14],[15,14]],[[29,5],[44,6],[44,21],[31,21]],[[18,15],[44,18],[41,32],[20,32]],[[2,16],[21,17],[21,32],[2,32]],[[36,1],[43,1],[43,4],[41,4],[41,7],[39,7],[39,4],[36,4]]],
 [([[2,2],[15,2],[15,13],[2,12]],6,"ground_forest"),([[15,2],[31,2],[32,14],[15,14]],5,"ground_mud"),([[31,5],[44,5],[44,18],[32,18]],4,"ground_forest"),([[19,15],[31,15],[31,18],[44,18],[42,32],[20,32]],3,"ground_mud"),([[2,16],[20,16],[20,32],[2,32]],2,"ground_forest"),([[36,1],[43,1],[43,4],[41,4],[41,7],[39,7],[39,4],[36,4]],4,"ground_rock")],height=4,floor="ground_mud",rock=9)
we=r.cave("well_room",("우물방","The Well Room"),[26,20],[[[2,8],[6,3],[18,2],[23,7],[23,14],[17,18],[7,17]]],[([[8,6],[16,5],[19,10],[15,14],[8,13]],2,"floor_old")],height=3,floor="ground_rock",rock=7,dark=False)
ve=r.cave("vent_gallery",("숨구멍 갱도","The Breathing Gallery"),[46,16],[[[1,5],[8,4],[9,11],[2,11]],[[7,6],[16,3],[18,6],[9,9]],[[15,3],[23,8],[21,12],[14,6]],[[20,9],[30,10],[30,13],[20,13]],[[28,4],[33,4],[33,13],[28,13]],[[31,4],[39,3],[39,7],[31,7]],[[37,3],[44,3],[44,13],[38,13]]],
 [([[1,5],[8,4],[9,11],[2,11]],5,"ground_rock"),([[37,8],[44,8],[44,13],[38,13]],3,"ground_rock")],height=4,floor="ground_hardpan",rock=8)
nu=r.cave("nursery",("새끼방","The Nursery"),[24,18],[[[2,6],[8,2],[18,2],[22,8],[20,15],[10,16],[3,13]]],[([[8,2],[18,2],[20,6],[8,6]],3,"ground_forest")],height=2,floor="ground_forest",rock=6)
mo=r.cave("mother_cap",("어미버섯 굴","The Mother Cap's Hollow"),[38,32],[[[15,26],[22,26],[22,30],[15,30]],[[6,8],[14,3],[26,3],[34,9],[35,19],[28,27],[10,27],[3,18]]],
 [([[10,10],[16,6],[24,6],[30,11],[30,19],[24,24],[13,24],[8,18]],2,"ground_mud"),([[14,8],[23,8],[24,14],[13,14]],3,"ground_forest")],height=4,floor="ground_forest",rock=9)
for id,n,sz,rw in(("warren",("버섯밭 계단","The Mushroom Terraces"),"medium","combat_close_major"),("well_room",("우물방","The Well Room"),"small",None),("vent_gallery",("숨구멍 갱도","The Breathing Gallery"),"small",None),("nursery",("새끼방","The Nursery"),"small",None),("mother_cap",("어미버섯 굴","The Mother Cap's Hollow"),"medium","combat_close_main")): r.meta(id,n,sz,rw)
# ── 지상 ──
r.pre=[{"type":"fill","material":"grass","floor":"ground_forest","height":4},
 reg("북쪽 바위 등성이",[[0,0],[52,0],[52,8],[42,10],[33,8.5],[27,9],[18,12],[8,10],[0,14]],10,"ground_rock","stone","cliff",1.1),
 reg("서쪽 등성이",[[0,10],[6,12],[7,24],[4,32],[0,34]],9,"ground_rock","stone","cliff",1.0),
 reg("남쪽 등성이",[[0,33],[12,34],[22,36],[40,35.5],[52,33],[52,40],[0,40]],9,"ground_rock","stone","cliff",1.0),
 reg("어귀 둔덕",[[24,9],[36,9],[38,14],[32,17],[25,15]],6,"ground_rock","stone","slope",0.8,run=1),
 reg("꺼진 땅",[[9,20],[18,19],[20,28],[12,31],[8,27]],2,"ground_mud","earth","slope",0.9,run=1),
 rect("막힌 지름길 굴",27,33,29,36,4,"ground_mud","earth")]
r.layers=[wallrow("맵 테두리",[[0,0],[51,0],[51,39],[0,39],[0,0]]),
 road("숲길: 동쪽 → 큰 입구",[[51,21],[43,21.5],[37,20],[32,17],[30,12]],2.4,"ground_hardpan"),
 road("숲길 → 꺼진 땅",[[37,20.5],[27,23],[19,24],[14,25]],2,"ground_hardpan"),
 road("숲길 → 지름길",[[27,23],[29,28],[28,33]],1.6,"ground_hardpan"),
 noway("북쪽 등성이",R(0,0,51,7)),noway("남쪽 등성이",R(0,37,51,39)),noway("서쪽 등성이",R(0,8,3,36)),
 noway("지름길 굴 뒤",R(26,36,30,37)),
 woods("동쪽 숲",[[40,9],[50,9],[50,18],[42,18]],AUT,0.24),woods("남동 숲",[[34,25],[50,25],[50,33],[34,34]],AUT,0.24),woods("서쪽 숲",[[7,13],[20,14],[20,18],[8,19]],PINE,0.2),
 litter("작은 버섯",[["mushroom",4,"cluster_a"],["mushroom",3,"cluster_b"],["mushroom",3,"cluster_c"],["mushroom",3,"pale"],["moss_patch",3,"a"],["moss_patch",2,"c"],["grass_tall",3,"dry"],["fallen_leaves",3,"autumn"]],0.12,None,("ground_hardpan","ground_rock")),
 litter("굴 버섯밭",[["mushroom",5,"cluster_a"],["mushroom",4,"cluster_b"],["mushroom",4,"cluster_c"],["mushroom",3,"pale"],["moss_patch",2,"d"],["bones",1,"scatter_a"]],0.16,C(wa,[[0,0],[46,0],[46,34],[0,34]]),()),
 litter("새끼방 버섯",[["mushroom",3,"pale"],["mushroom",2,"cluster_a"],["roots",2,"a"],["roots",2,"b"]],0.10,C(nu,[[0,0],[24,0],[24,18],[0,18]]),()),
 litter("어미 둘레",[["mushroom",3,"cluster_c"],["roots",3,"a"],["roots",3,"c"],["bones",2,"scatter_b"]],0.10,C(mo,[[0,0],[38,0],[38,32],[0,32]]),())]
# 갱도의 독 홀씨 웅덩이(숨구멍 = 마른 칸)
r.cave_layers+=[{"type":"region","note_ko":"[vent] 고인 홀씨","points":C(ve,p),"surface":"poison","wobble":0,"edge":"none"} for p in([[11,6],[14,5],[14,8],[11,9]],[[17,5],[20,7],[19,10],[16,8]],[[23,10],[26,10],[26,13],[23,13]],[[29,8],[32,8],[32,10],[29,10]],[[34,4],[37,4],[37,7],[34,7]])]
r.party(47,21); r.entry("fields_entry",48,21); r.entry("well_entry",*we(12,15))
r.exit([[50,y] for y in(20,21,22)],"amber_fields","greyear_warren_entry","호박 평원으로","To the Amber Fields")
r.link([30,11],wa(5,5),"cave",("옛 굴로 들어가기","Enter the old warren"),("버섯 숲으로 나가기","Out to the mushroom wood"),art_a="stairs_down.worn",art_b="stairs_up.worn")
r.link([12,26],ve(3,8),"rope",("무너진 숨구멍으로 내려가기","Climb down the collapsed vent"),("땅 위로 오르기","Climb back to the surface"),art_a="pit_trap.empty")
r.link([28,35],we(20,8),"cave",("지름길로 들어가기","Take the shortcut"),("지름길로 나가기","Out by the shortcut"),art_b="stairs_up.worn")
r.link(wa(4,29),we(3,10),"cave",("우물방으로","To the well room"),("버섯밭 계단으로","To the terraces"))
r.link(ve(42,11),we(12,3),"cave",("우물방 천장 틈으로 내려가기","Drop through the well room's roof"),("숨구멍 갱도로 오르기","Climb to the breathing gallery"))
r.link(we(11,16),nu(11,14),"cave",("새끼방으로","To the nursery"),("우물방으로","To the well room"))
r.link(nu(19,9),mo(18,28),"cave",("뿌리 굴을 따라가기","Follow the roots"),("새끼방으로 돌아가기","Back to the nursery"))
# ── 구역 ──
r.zone("cap_forest",r=(20,10,44,32),name=("버섯 숲","The Mushroom Wood"),size="small",reward="combat_close_booster")
r.zone("vent_sink",r=(8,18,19,31))
r.way("warren_road",[45,21],"옛 굴 들머리","Warren Road"); r.way("warren_well",we(13,14),"우물방","The Well Room")
# ── 장치·상자 ──
def knot(i,c):
    k=lever("root_knot_%s"%i,nu(*c),("뿌리 마디 끊기 — 새끼들에게서 떼어 낸다","Cut the root knot away from the children"),[{"count":"gw_knots","need":3,"flag":"gw_roots_cut"}],off="roots.knot",on="roots.c",check=["str","athletics",13]); return k
def gascap(i,c): return {"id":i,"cell":c,"material":"wood","hp":6,"ac":10,"blocks_movement":True,"art":"mushroom.big","burst":{"damage":"4d6","damage_type":"fire","radius":2,"save":"dex","dc":14,"note":"가스가 찬 버섯이 터진다"}}
r.add("objects",
 {"id":"shortcut_boulder","cell":[28,33],"material":"stone","hp":60,"ac":17,"blocks_movement":True,"art":"rock.large_a"},
 lever("shortcut_lever",[26,32],("바위를 지렛대로 밀기","Lever the boulder aside"),[{"flag":"gw_shortcut_open","do":"on","note":T("바위가 굴러 비탈 아래로 떨어진다. 찬 굴바람이 분다","The boulder rolls away down the slope. Cold air breathes out of the dark")}],off="mine_support.sagging",on="mine_support.collapsed",check=["str","athletics",17],requires=["!gw_shortcut_open"]),
 knot("a",(7,8)),knot("b",(12,11)),knot("c",(17,6)),
 lever("mother_root_a",mo(9,12),("어미의 큰 뿌리 끊기 — 내리치는 힘이 준다","Sever the great root — her blows weaken"),[{"dim":"mother_cap","action":"cap_slam","note":T("어미버섯이 휘청인다","The Mother Cap staggers")}],off="roots.knot",on="roots.c",check=["str","athletics",14]),
 lever("mother_root_b",mo(29,14),("어미의 큰 뿌리 끊기 — 내리치는 힘이 준다","Sever the great root — her blows weaken"),[{"dim":"mother_cap","action":"cap_slam","note":T("어미버섯이 휘청인다","The Mother Cap staggers")}],off="roots.knot",on="roots.c",check=["str","athletics",14]),
 gascap("gas_a",wa(24,9)),gascap("gas_b",wa(37,12)),gascap("gas_c",wa(29,24)),gascap("gas_d",mo(13,19)),gascap("gas_e",mo(26,20)),gascap("gas_f",mo(25,9)),
 chest("terrace_chest",wa(40,2),15,{"gold":140,"potion_of_greater_healing":2,"spore_flask":2}),
 crate("terrace_crate",wa(8,29),{"supply_pack":1,"white_bread":2,"gold":35}),
 chest("gallery_chest",ve(42,5),10,{"spore_mask":1,"gold":120,"spore_flask":2}),
 chest("well_box",we(18,14),15,{"gold":75,"greyear_charm":1}),
 crate("wood_crate",[41,16],{"supply_pack":1,"gold":22}))
trap=lambda i,c: {"id":"puff_%s"%i,"cell":ve(*c),"dc_find":14,"dc_disarm":14,"save":{"ability":"con","dc":14},"half_on_save":True,"radius":1,"art":"mushroom.pale","art_spent":"mushroom.cluster_c","effects":[{"type":"damage","dice":"3d6","damage_type":"poison"}]}
r.add("traps",*[trap(i,c) for i,c in(("a",(10,7)),("b",(18,8)),("c",(22,11)),("d",(30,11)),("e",(33,5)))])
r.add("flag_effects",{"flag":"gw_shortcut_open","effects":[{"type":"break","object":"shortcut_boulder"}]},
 {"flag":"gw_heard_mother","effects":[{"type":"mark","cell":mo(18,14),"text":T("어미버섯","The Mother Cap")}]},
 {"flag":"gw_know_kids","effects":[{"type":"mark","cell":nu(12,9),"text":T("굳은 새끼들","The frozen children")}]})
r.add("examines",
 ex("warren_sign",[44,19],"int","history",9,T("뼈로 만든 이정표","The Bone Marker"),
  T("고블린 이정표다. 귀 하나, 버섯 하나, 이빨 셋. 「우리 굴. 밥 있음. 물지 마.」 이빨 셋은 농담 표시다. 아래에 누가 덧새겼다. 「돌아온다.」","A goblin marker: one ear, one mushroom, three teeth. \"Our hole. Food inside. No biting.\" The three teeth mean it's a joke. Someone carved beneath it later: \"We'll be back.\""),
  T("귀 하나, 버섯 하나, 이빨 셋. 고블린 이정표다.","One ear, one mushroom, three teeth. A goblin marker.")),
 ex("vent_hole",[14,23],"wis","survival",12,T("숨 쉬는 구멍","The Breathing Hole"),
  T("구멍이 숨을 쉰다. 들이쉬고, 멈추고, 누런 홀씨를 내쉰다. 땅 밑에 이만큼 큰 허파가 있다는 뜻이다. 마른 땅만 밟으면 걸어갈 수 있겠다. 불은 켜지 않는 편이 낫다.","The hole breathes: in, a pause, then out in a plume of yellow spores. Something down there has lungs this big. Keep to the dry patches and you could walk it. Better not to light a fire."),
  T("구멍이 누런 홀씨를 내뿜는다. 박자가 있다.","The hole puffs out yellow spores. There's a rhythm to it."),unlock=["gw_vent_rhythm"]),
 ex("starved_camp",[24,27],"wis","medicine",11,T("굶어 쓰러진 자리","Where They Starved"),
  T("작은 몸 셋이 서로 기대어 있다. 굴 입구까지 스무 걸음. 집에 다 왔는데 들어가지 못했다. 발이 먼저 굳었다. 주머니마다 1막에서 본 것과 같은 회색 귀 부적이 있다.","Three small bodies lean on one another, twenty paces from the mouth of the warren. They had come all the way home and couldn't go in. Their feet froze first. Each carries a grey ear charm, like the ones the band at the watchtower wore."),
  T("작은 몸 셋이 서로 기대어 있다. 회색귀다.","Three small bodies lean on one another. Greyears."),unlock=["gw_starved"],requires=["goblins_scattered|goblins_slain"]),
 ex("niv_claw",we(6,12),"int","investigation",10,T("벽의 손톱 글씨","Claw-Marks on the Wall"),
  T("「돌아온다. 다정하게 저주하러.」 니브의 글씨다. 그 옆에 굴 그림이 있다. 이 굴이 아니다. 네모난 탑과 물길. 칼레단 하수로다. 할매는 젊어서 왕도까지 훔치러 다닌 모양이다.","\"We'll be back. To curse you, kindly.\" It's Niv's hand. Beside it is a drawing of tunnels, but not these: a square tower and waterways. The sewers of Calledan. In her youth, it seems, Gran Niv went thieving as far as the capital."),
  T("「돌아온다. 다정하게 저주하러.」 옆에 물길 그림이 있다. 네모난 탑 밑으로 이어진다. 베껴 둘 만하다.","\"We'll be back. To curse you, kindly.\" Beside it is a drawing of waterways running beneath a square tower. Worth copying."),unlock=["greyear_tunnel_map","gw_claw_read"]),
 ex("frozen_brother",we(13,8),"wis","insight",12,T("우물가의 늙은 고블린","The Old Goblin at the Well"),
  T("두레박을 끌어 올리다 굳었다. 물은 아직 두레박에 있다. 니브와 눈썹이 닮았다. 다른 굳은 이들은 손끝부터 바스라지는데, 이 노인은 손톱 하나 상하지 않았다. 발등에 실 같은 뿌리가 감겨 있다. 새끼방 쪽으로 이어진다.","He froze hauling up a bucket, and the water is still in it. He has Niv's eyebrows. Others who froze are crumbling at the fingertips, but not a nail on this old goblin has chipped. Threadlike roots wind about his feet and run off toward the nursery."),
  T("두레박을 든 채 굳은 늙은 고블린이다. 니브와 눈썹이 닮았다. 발등에 뿌리가 감겨 있다.","An old goblin frozen with a bucket in his hands. He has Niv's eyebrows. Roots wind about his feet."),unlock=["gw_brother_seen"]),
 ex("unworn_kids",nu(11,9),"int","nature",13,T("닳지 않은 새끼들","The Children Who Haven't Worn"),
  T("여덟이 술래잡기를 하다 멈췄다. 열다섯 해가 지났는데 솜털까지 그대로다. 버섯 뿌리가 발목마다 감겨 있고, 뿌리는 숨을 쉰다. 무엇인가 이 애들의 꿈을 먹는다. 그리고 먹는 동안은 닳지 않게 붙들어 둔다.","Eight of them stopped in the middle of a game of tag. Fifteen years have passed, and even the down on their ears is whole. Mushroom roots circle every ankle, and the roots breathe. Something is eating these children's dreams, and while it eats, it keeps them from wearing away."),
  T("여덟이 술래잡기를 하다 멈췄다. 상한 데가 없다. 발목마다 버섯 뿌리가 감겨 있다.","Eight of them stopped in the middle of a game of tag. There isn't a mark on them. Mushroom roots circle every ankle."),unlock=["gw_know_kids"]))
r.d["examines"][-1]["fail"]["unlock"]=["gw_know_kids"]; r.d["examines"][3]["fail"]["unlock"]=["greyear_tunnel_map"]
# ── 사람 ──
GOB=lambda t,h="#4a4238": look("#7a8a5a",h,t,None,(),extras=["ears_big"],anatomy={"skull":"goblin","hands":"claw","feet":"bare"})
GRU=GOB("#5a4a34"); GRU["outfit_parts"]=["scarf"]; GRU["accent"]="#8a5a3a"
r.npc("grushak",[34,18],"gw_grushak",("회색귀 두목 그루샥","Grushak of the Greyears"),GRU,"goblin_boss",story="grushak",when=["goblins_resettled","!gw_grushak_guides"],faction="greyears")
r.npc("grushak_well",we(15,10),"gw_grushak_well",("회색귀 두목 그루샥","Grushak of the Greyears"),GRU,"goblin_boss",story="grushak",when=["goblins_resettled","gw_grushak_guides"],faction="greyears")
r.npc("pib",nu(9,12),"gw_pib",("잠든 채 걷는 핍","Pib, Who Walks Asleep"),GOB("#7a6a8a","#8a7a5a"),"goblin_minion",story="pib",when=["!gw_kids_moved"],faction="greyears")
r.npc("pib_well",we(8,9),"gw_pib_after",("핍","Pib"),GOB("#7a6a8a","#8a7a5a"),"goblin_minion",story="pib",when=["gw_kids_moved"],faction="greyears")
KID=[((8,5),"walk",(1,0)),((11,4),"walk",(1,0)),((14,4),"idle",(0,1)),((15,8),"walk",(-1,0)),((13,8),"walk",(-1,0)),((8,10),"idle",(1,0)),((15,12),"cast_point",(-1,0)),((6,9),"idle",(1,0))]
for i,(c,p,f) in enumerate(KID):
    r.fig("kid_%d"%i,nu(*c),GOB(["#8a5a4a","#5a7a6a","#8a7a4a","#6a5a7a"][i%4]),f,(p,0.35),size=0.62,when=["!gw_kids_moved"])
    r.fig("kid_safe_%d"%i,we(5+i%4*2,(6 if i<4 else 15)),GOB(["#8a5a4a","#5a7a6a","#8a7a4a","#6a5a7a"][i%4]),(0,1),(p,0.35),size=0.62,when=["gw_kids_moved"])
r.fig("brother",we(12,8),GOB("#4a5a5a","#c8c0b0"),(-1,0),("cast_point",0.4),size=0.86)
# ── 적 ──
for i,(c,m) in enumerate((([27,16],"cap_walker"),([33,14],"cap_walker"),([29,13],"spore_piper"))): r.foe("wood_%d"%i,c,m,"gw_caps",(1,0))
for i,(c,m) in enumerate((((20,8),"cap_walker"),((34,9),"cap_walker"),((38,16),"spore_piper"),((26,26),"cap_walker"))): r.foe("terrace_%d"%i,wa(*c),m,"gw_warren",(-1,0))
for i,c in enumerate(((34,24),(24,20),(12,22),(9,26))): r.foe("shade_%d"%i,wa(*c),"warren_shade","gw_warren",(-1,0),when=["goblins_slain|goblins_scattered"])
r.foe("mother_cap",mo(18,10),"mother_cap","gw_mother",(0,1),dialogue="gw_mother",story_id="mother_cap",death_flags=["gw_mother_burned"],when=["!gw_mother_asleep"])
for i,(c,m) in enumerate((((11,16),"cap_walker"),((27,15),"cap_walker"))): r.foe("mother_guard_%d"%i,mo(*c),m,"gw_mother",(0,1),when=["!gw_mother_asleep","!gw_mother_spared"])
# ── 소품 ──
r.solid(("mushroom","big",40,13),("mushroom","big",44,14),("mushroom","big",36,27),("mushroom","big",22,20),("mushroom","big",31,24),("mushroom","big",10,16),("mushroom","big",38,30),("rock","large_b",24,18),("rock","mossy",41,24),("rock","slab_a",35,12),("mushroom_shelf","a",26,11),("skull","pike",33,12),("skull","pike",27,12),("cart","broken",45,24),("rock","mossy",16,28),("rock","medium_a",10,22),
 *[{"id":k,"v":v,"at":wa(*c)} for k,v,c in(("mushroom","big",(9,4)),("mushroom","big",(11,10)),("mushroom","big",(19,5)),("mushroom","big",(28,6)),("mushroom","big",(42,9)),("mushroom","big",(34,19)),("mushroom","big",(24,29)),("mushroom","big",(36,29)),("mushroom","big",(6,20)),("mushroom","big",(16,30)),("mine_support","intact",(16,8)),("mine_support","sagging",(32,12)),("cooking_pot","cold",(12,26)),("barrel","broken",(14,20)),("workbench","empty",(9,18)),("stalagmite","tall",(22,3)),("stalagmite","cluster",(43,19)))],
 *[{"id":k,"v":v,"at":we(*c)} for k,v,c in(("well","roofed",(14,7)),("cooking_pot","ground",(17,11)),("tent","hide",(6,5)),("crate","stack",(19,12)),("barrel","water",(20,11)),("stalagmite","small",(4,8)),("mushroom","big",(21,6)),("bench","broken",(9,13)))],
 *[{"id":k,"v":v,"at":ve(*c)} for k,v,c in(("mine_support","sagging",(8,5)),("mine_support","collapsed",(28,5)),("stalagmite","cluster",(39,12)),("mine_cart","tipped",(5,6)),("mushroom","big",(41,8)))],
 *[{"id":k,"v":v,"at":nu(*c)} for k,v,c in(("mushroom","big",(5,7)),("mushroom","big",(19,12)),("mushroom","big",(10,2)),("crate","broken",(18,14)))],
 *[{"id":k,"v":v,"at":mo(*c)} for k,v,c in(("mushroom","big",(8,9)),("mushroom","big",(31,10)),("mushroom","big",(6,17)),("mushroom","big",(32,20)),("mushroom","big",(16,5)),("stalagmite","tall",(12,25)),("stalagmite","cluster_b",(26,25)),("rock","mossy",(12,14)),("rock","slab_a",(24,17)))])
r.walk(("bones","scatter_a",34,20),("footprints","wet",40,21),("blanket","crumpled",25,27),("bones","crossed",25,28),
 *[{"id":k,"v":v,"at":wa(*c)} for k,v,c in(("bones","pile",(21,12)),("bones","ribcage",(33,26)),("blanket","crumpled",(6,26)),("abandoned_things","boot",(11,29)),("skull","pair",(25,18)))],
 *[{"id":k,"v":v,"at":we(*c)} for k,v,c in(("blanket","draped",(8,5)),("offerings","candles",(12,9)),("puddle","small",(13,9)),("pelt_rug","wolf",(15,13)))],
 *[{"id":k,"v":v,"at":mo(*c)} for k,v,c in(("roots","a",(16,12)),("roots","b",(21,12)),("roots","knot",(18,13)),("bones","pile",(11,20)),("skull","heap",(27,12)),("puddle","murky",(20,20)))])
r.add("light_sources",L("vent_breath",13,24,1,4),*[L("warren_glow_%d"%i,*wa(*c),2,6) for i,c in enumerate(((6,6),(24,7),(38,12),(30,25),(9,24)))],L("well_fire",*we(17,11),3,6),L("well_glow",*we(8,8),2,6),*[L("vent_glow_%d"%i,*ve(*c),1,5) for i,c in enumerate(((5,8),(17,6),(26,11),(35,5),(41,8)))],L("nursery_glow",*nu(11,8),2,7),L("mother_glow",*mo(18,11),3,9),L("mother_glow_b",*mo(9,20),1,5),L("mother_glow_c",*mo(29,20),1,5))
r.write()
# ── 호박 평원 이음(북서 숲) ──
TAG="[옛 굴 길]"
link_hub("amber_fields",{
 "layers":[road(TAG+" 북서 숲길",[[22,33],[16,30],[12,24],[7,19],[3,17]],2,"ground_hardpan",surface="")],
 "transitions":[{"cell":[3,y],"to":"greyear_warren","spawn":"fields_entry","name":T("회색귀 옛 굴로","To the Old Greyear Warren")} for y in(16,17,18)],
 "spawns":[{"id":"greyear_warren_entry","cell":[6,18]}],
 "waypoints":[{"id":"warren_path","cell":[13,26],"name":T("옛 굴 가는 숲길","The Warren Path")}],
 "examines":[ex("small_prints",[15,28],"wis","survival",10,T("작은 발자국","Small Footprints"),
   T("고블린 발자국이다. 나온 자국뿐이다. 열다섯 해 전 것이 굳은 흙에 그대로 남았다. 가운데 하나는 자꾸 돌아서서 북서쪽을 보았다.","Goblin tracks, all of them leaving. They're fifteen years old, kept whole in the hardened mud. One of them kept turning around to look northwest."),
   T("고블린 발자국이 북서쪽 숲에서 나왔다.","Goblin tracks lead out of the woods to the northwest."),unlock=["gw_prints"])]},
 lambda k,x: x.get("note_ko","").startswith(TAG) or x.get("to")=="greyear_warren" or x.get("id") in("greyear_warren_entry","warren_path","small_prints"))
