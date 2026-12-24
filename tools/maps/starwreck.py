"""별배 무덤(월드 확장 R3, 2막 7~8레벨). `python3 tools/maps/starwreck.py` → data/maps/starwreck.json + 호박 평원 북쪽 이음."""
from region import *
r=Region("starwreck",("별배 무덤","The Starwreck"),62,48,2714,8,7,0.8,
 "월드 확장 R3(62×48 + 배 세 층·뱃머리·분화구 굴) — 남쪽 벼랑 야영지(8) → 돌계단 턱(5)·밧줄 → 파편밭(2, 전투) → 갈라진 선체로 별심장 방(1층, 우두머리) → 선실(2층, 되풀이의 단서) → 기운 갑판(3층, 되풀이하는 선원들). 떠 있는 파편 다리(8, 끊긴 곳은 뛰어넘기) → 갑판 뒤쪽. 부러진 뱃머리(서쪽), 살아남은 이들의 분화구 굴(북서). 차례 맞추기 sw_hour: 별판 → 종 → 돛 → 심장 덮개.",
 {"air":{"motes":[["dust",1],["firefly",1]],"density":0.9,"haze":0.12,"mist_col":[0.5,0.54,0.8],"mist":[0.9,1.4,0.22,0.03]},
  "moods":[{"exposure":0.94,"tint":[0.98,0.94,1.08],"shadow":[0.7,0.68,0.98]},{"zone":"wreck_camp","exposure":1.02,"tint":[1.1,0.98,0.88],"shadow":[0.84,0.76,0.98]},{"zone":"heart_hold","exposure":0.96,"tint":[0.86,0.98,1.16],"shadow":[0.5,0.56,0.96]},{"zone":"ship_deck","exposure":0.98,"tint":[0.96,0.94,1.1],"shadow":[0.68,0.66,1.0]},{"zone":"first_camp","exposure":0.92,"tint":[0.9,0.94,1.12],"shadow":[0.56,0.58,0.92]}]})
LOOP=["!sw_loop_broken"]
# ── 살아남은 이들의 굴 ──
cv=r.cave("first_camp",("분화구 아래","Beneath the Crater"),[26,18],[[[2,9],[6,4],[14,3],[21,5],[23,11],[18,15],[8,15]]],[([[11,5],[20,6],[21,10],[13,11]],4,"ground_rock")],height=3,floor="ground_hardpan",rock=7,dark=False)
r.meta("first_camp",("분화구 아래","Beneath the Crater"),"small")
# ── 선체: 서쪽이 부러지고 동쪽(고물)이 좁아지는 꼴 ──
W_,H_=29,13; POLY=[[0.3,0.23],[21.5,0.23],[27.4,3.6],[28.75,6.5],[27.4,9.4],[21.5,12.77],[0.3,12.77]]
def inside(x,y):
    c=False; n=len(POLY)
    for i in range(n):
        (x1,y1),(x2,y2)=POLY[i],POLY[(i+1)%n]
        if (y1>y)!=(y2>y) and x<(x2-x1)*(y-y1)/(y2-y1)+x1: c=not c
    return c
FL={(x,y) for y in range(1,H_-1) for x in range(1,W_-1) if all(inside(x+.5+a,y+.5+b) for a,b in((0.8,0),(-0.8,0),(0,0.8),(0,-0.8)))}
def hull(*lines,**put):
    g=[["." if (x,y) in FL else "#" if any((x+a,y+b) in FL for a in(-1,0,1) for b in(-1,0,1)) else " " for x in range(W_)] for y in range(H_)]
    for x0,y0,x1,y1 in lines:
        for y in range(y0,y1+1):
            for x in range(x0,x1+1):
                if g[y][x]==".": g[y][x]="#"
    for k,cs in put.items():
        for x,y in cs: g[y][x]={"door":"d","open":"."}.get(k,k)
    return ["".join(q) for q in g]
shape={"type":"poly","points":POLY}
hold=S(hull(U=[(2,2)],open=[(12,12),(13,12),(14,12)]),("별심장 방","The Starheart Hold"),1,4.2,"paver",shape=shape,
 props=[["mana_residue","blue",18,6,W],["mana_residue","blue_b",21,8,W],["magic_circle","a_blue",20,6,W],["glow_crack","blue",16,4,W],["glow_crack","blue_b",10,8,W],["gear_pile","a",4,10],["gear_pile","b",8,2],["ancient_machine","dormant",25,6],["ancient_machine","wrecked",6,6],["rock_crystal","dim",15,2],["rock_crystal","a",22,3],["crystal","blue_large",22,9],["debris_wood","planks",11,9,W],["debris_wood","splinters",4,5,W],["rope_coil","stack",3,8]],
 zones=[{"id":"heart_hold","rect":[1,1,27,11]}],light_sources=[L("heart_glow",20,6,4,5),L("hold_a",9,5,1,5),L("hold_b",3,3,1,4),L("hold_c",13,10,1,4)],
 movers=[{"id":"heart_beam","kind":"shaft","cell":[20,6],"top":8.0,"w0":1.4,"w1":2.4,"col":[0.5,0.72,1.0,0.36],"when":["!sw_heart_broken","!sw_signal_off"]},{"kind":"gear","cell":[8,3],"y":2.4,"r":1.6,"teeth":14,"rpm":0.4,"col":"copper"}],
 objects=[{"id":"starheart","cell":[21,6],"material":"glass","hp":70,"ac":17,"blocks_movement":True,"art":"mana_orb.blue","loot":{"starheart_shard":1},"on_break":[{"flag":"sw_heart_broken","do":"on","note":T("별심장이 깨졌다. 배 전체가 긴 숨을 내쉰다","The starheart shatters. The whole ship lets out a long breath")},{"flag":"sw_loop_broken","do":"on"}]},
  *[lever("ward_pylon_%s"%i,c,("별빛 기둥 끄기","Shut down the light pylon"),[{"dim":"heart_warden","action":"warden_slam","note":T("파수의 주먹에서 빛이 빠진다","The light drains from the Warden's fists")},{"dim":"heart_warden","action":"star_ray"}],off="pillar_white.glowing",on="pillar_white.cracked",check=["int","arcana",14]) for i,c in(("a",[14,4]),("b",[14,9]))],
  chest("hold_locker",[25,4],20,{"star_powder":3,"gold":160})],
 examines=[ex("heart_look",[19,6],"int","arcana",14,T("별심장","The Starheart"),
  T("살아 있는 별의 씨앗이다. 배를 밀던 힘이 스무 해째 갇힌 채, 마지막 한 시간을 되감는다. 멈추는 길은 셋. 그날 하지 못한 일을 차례대로 해 주거나, 식을 고쳐 고리를 끊거나, 깨뜨리는 것이다. 깨면 신호를 보낼 힘도 사라진다.","The seed of a living star. Its strength once drove the ship. For twenty years it has had nowhere to go, and so it winds the last hour back again and again. There are three ways to stop it: do in order what the crew never managed to do, correct the equation and cut the loop, or shatter it. Shatter it, and nothing will be left to send a signal with."),
  T("푸른 구슬이 심장처럼 뛴다. 박자마다 배가 조금씩 흔들린다. 깨뜨릴 수는 있겠다. 무엇이 함께 깨질지는 모르겠다.","A blue orb beats like a heart, and the ship shudders with every beat. It could be broken. What would break with it is harder to say."),unlock=["sw_heart_seen"])])
cab=S(hull((9,1,9,11),(17,1,17,11),(9,5,17,5),(9,7,17,7),(22,1,22,5),(22,7,22,11),(17,5,21,5),(17,7,21,7),N=[(2,2)],door=[(9,6),(17,6),(12,5),(12,7),(20,5),(20,7),(22,6)],open=[]),("기운 선실","The Tilted Cabins"),4,3.4,"floorboard",shape=shape,
 props=[["bunk_bed","messy",10,1],["bunk_bed","made",13,1],["bunk_bed","messy",16,1],["chest","empty",11,4],["table","toppled",11,10],["stool","toppled",13,9,W],["dishes","dirty",14,10,W],["cooking_pot","cold",16,9],["storage_jar","crock",16,11],["bookshelf","half",19,1],["desk","cluttered",20,2],["armchair","worn",20,3],["dresser","open",18,10],["armor_stand","fallen",20,10],["blanket","crumpled",19,9,W],["candles","stubs",10,6,W],["item_map","unrolled",5,8,W],["scrolls","open",7,4,W],["great_mirror","broken",3,10],["lectern","open",6,2]],
 zones=[{"id":"ship_cabins","rect":[1,1,27,11]}],light_sources=[L("table_glow",5,6,3,3),L("cab_hall",13,6,1,5),L("cab_bunk",13,3,1,4),L("cab_mess",13,9,1,4),L("cab_cap",20,3,2,3),L("cab_stern",24,6,2,4),L("cab_store",20,9,1,3)],
 movers=[{"id":"star_table","kind":"orrery","cell":[5,6],"y":1.7,"r":1.7,"rpm":3.0}],
 objects=[lever("hour_table",[5,6],("별판을 내려온 하늘에 맞추기","Set the star table to the fallen sky"),[{"sequence":"sw_hour","step":1,"of":4,"flag":"sw_loop_broken","wrong":[]}],off="pedestal.orb",on="pedestal.orb",once=False,requires=LOOP),
  lever("hour_heart",[25,6],("심장 덮개 돌려 닫기","Turn the heart-cover shut"),[{"sequence":"sw_hour","step":4,"of":4,"flag":"sw_loop_broken","note":T("배가 처음으로 끝까지 떨어진다. 그리고 고요하다. 스무 해 만에 다음 순간이 온다","For the first time the ship falls all the way. Then there is quiet, and after twenty years the next moment comes"),"wrong":[]}],off="valve_wheel.idle",on="valve_wheel.turned",once=False,requires=LOOP),
  lever("loop_cut",[4,4],("고친 식을 별판에 새기기","Carve the corrected equation into the star table"),[{"flag":"sw_loop_broken","do":"on","note":T("고리가 풀린다. 별판의 바늘이 스무 해 만에 앞으로 간다","The loop comes undone. After twenty years the needle on the star table moves forward")}],off="stone_tablet.intact",on="stone_tablet.glowing",requires=["sw_loop_math","!sw_loop_broken"]),
  chest("captain_chest",[18,3],15,{"star_powder":2,"gold":95,"potion_of_superior_healing":1})],

 examines=[ex("ship_log",[20,3],"int","investigation",10,T("항해 일지","The Ship's Log"),
   T("마지막 쪽. 「하늘이 비틀렸다. 별판이 거짓말을 한다. 아인이 맞추겠다고 했으나 기다리지 못했다. 종도 없이 돛을 접었고, 갑판에서 셋이 날아갔다. 순서가 틀렸다. 모두 내 탓이다. 선장 오르마.」 같은 쪽이 스무 번쯤 겹쳐 적혀 있다.","The last page. \"The sky has bent, and the star table lies. Ain asked for time to set it. I did not wait. We furled without ringing the bell and lost three from the deck. The order was wrong, and the fault is mine. Ormah, Captain.\" The same page has been written over itself some twenty times."),
   T("「별판을 맞출 때까지 기다리지 못했다. 종도 없이 돛을 접었고, 셋이 날아갔다. 순서가 틀렸다. 선장 오르마.」","\"I did not wait for the star table to be set. We furled without ringing the bell, and three were lost. The order was wrong. Ormah, Captain.\""),unlock=["sw_log_read"]),
  ex("crew_rules",[11,6],"int","investigation",8,T("복도의 당직 수칙","The Watch Rules"),
   T("「하늘이 비틀리면: 하나, 별판부터. 어디로 떨어지는지 모르면 나머지는 소용없다. 둘, 종. 사람이 먼저 붙잡게. 셋, 돛. 넷, 심장은 맨 마지막에 덮는다.」 누가 밑에 적었다. 「외웠음. 진짜 외웠음. 피오.」","\"If the sky bends: One, the star table. If you don't know where you're falling, nothing else helps. Two, the bell, so folk can grab hold. Three, the sail. Four, cover the heart, and always last.\" Someone has added beneath: \"Learned it. Really learned it. Pio.\""),
   T("「하나, 별판. 둘, 종. 셋, 돛. 넷, 심장은 맨 마지막에.」 밑에 낙서. 「외웠음. 피오.」","\"One, the star table. Two, the bell. Three, the sail. Four, the heart, always last.\" Beneath it someone scrawled: \"Learned it. Pio.\""),unlock=["sw_order_known"]),
  ex("star_math",[7,6],"int","arcana",17,T("별판의 셈","The Star Table's Reckoning"),
   T("바늘이 한 시간을 가고 되돌아온다. 식 한 줄이 틀렸다. 해가 움직인다고 가정했다. 스무 해 전 이 하늘에서는 그 가정이 처음으로 깨졌다. 한 줄만 고치면 고리가 풀린다. 옆의 빈 석판에 새기면 된다.","The needle runs one hour and springs back. One line of the equation is wrong. It assumes the sun moves. Twenty years ago, in this sky, that stopped being safe to assume. Correct that line and the loop will come undone. The blank tablet beside the table is where it belongs."),
   T("바늘이 한 시간을 가고 되돌아온다. 식 어딘가가 틀렸다는 것까지는 알겠다.","The needle runs one hour and springs back. Something in the equation is wrong. That much is clear."),unlock=["sw_loop_math"])])
deck=S(hull(),("기운 갑판","The Tilted Deck"),4,1.0,"floorboard",shape=shape,open=True,deck={"kind":"planks","tone":0.9,"legs":2.0},
 props=[],zones=[{"id":"ship_deck","rect":[1,1,27,11]}],flags=[{"rect":[0,0,29,13],"flags":["no_camp"]}],light_sources=[L("deck_a",6,6,3,5),L("deck_b",15,6,3,5),L("deck_c",24,6,3,4)],
 objects=[lever("hour_bell",[9,3],("당직종 울리기","Ring the watch bell"),[{"sequence":"sw_hour","step":2,"of":4,"flag":"sw_loop_broken","wrong":[]}],off="temple_bell.rope",on="temple_bell.rope",once=False,requires=LOOP),
  lever("hour_sail",[15,9],("돛줄 감아 별돛 접기","Wind in the lines and furl the star-sail"),[{"sequence":"sw_hour","step":3,"of":4,"flag":"sw_loop_broken","wrong":[]}],off="winch.idle",on="winch.turned",once=False,requires=LOOP)],
 examines=[ex("lost_three",[13,2],"wis","perception",11,T("난간의 세 자리","Three Places at the Rail"),
  T("난간이 세 군데 바깥으로 휘었다. 손자국 셋. 한 시간마다 손자국이 생기고, 한 시간마다 하나씩 놓친다. 종이 먼저 울렸다면 붙잡았을 것이다.","The rail is bent outward in three places, a handprint at each. Every hour the prints appear, and every hour, one after another, they let go. If the bell had rung first they would have held on."),
  T("난간이 세 군데 바깥으로 휘었다. 손자국이 하나씩 있다.","The rail is bent outward in three places, a handprint at each."))])
r.house("starship",[22,14],2,[hold,cab,deck],"shed","wood",{"type":"deck","masts":[[8,6.5,4.2,-0.25],[17,6.5,2.6,0.12]]},None,"별배 — 1층 별심장 방(부러진 옆구리로 들어감), 2층 선실, 3층 기운 갑판",shape=shape,
 links=[{"a":[1,7,10],"b":[2,7,10],"kind":"ladder","name":T("갑판으로 오르기","Climb to the deck"),"name_b":T("선실로 내려가기","Climb down to the cabins")}])
PW=[[10.77,0.4],[10.77,8.6],[5.0,8.6],[0.4,4.5],[5.0,0.4]]
prow=S(["     ######","   ###....#","  ##......#"," ##.......#"," #........#"," ##.......#","  ##......#","   ###....#","     ##..##"],("부러진 뱃머리","The Broken Prow"),1,3.4,"floorboard",shape={"type":"poly","points":PW},
 props=[["statue","broken",2,4],["debris_wood","planks",7,5,W],["crate","broken",8,2,W],["rope_coil","single",9,6],["bedroll","out",6,3,W],["candles","stubs",5,5,W]],zones=[{"id":"broken_prow","rect":[1,1,9,7]}],light_sources=[L("prow_glim",6,4,2,4)],
 objects=[chest("prow_chest",[9,1],15,{"star_powder":2,"gold":70,"potion_of_greater_healing":2})],
 examines=[ex("figurehead",[4,4],"int","history",11,T("뱃머리 조각","The Figurehead"),
  T("눈을 가린 사람이 두 팔을 벌린 모양이다. 밑판에 배 이름과 뜻이 있다. 「<대답하는 이>. 하늘이 부르면 간다.」 스무 해 전에 이 하늘이 불렀다. 배 한 척이 대답했다.","A blindfolded figure with arms spread wide. The ship's name and motto are on the plate below. \"The Answerer. When the sky calls, we go.\" Twenty years ago this sky called, and one ship answered."),
  T("눈을 가린 사람이 두 팔을 벌리고 있다. 밑판에 배 이름이 있다. 「<대답하는 이>」.","A blindfolded figure with arms spread wide. The plate bears the ship's name: \"The Answerer.\""))])
r.house("prow",[5,22],2,[prow],"shed","wood",{"type":"deck"},None,"부러진 뱃머리 — 안쪽 상자·배 이름",shape={"type":"poly","points":PW})
A=r.at; sh=lambda k,x,y: A("starship",k,[x,y])
# ── 땅 ──
r.pre=[{"type":"fill","material":"stone","floor":"ground_hardpan","height":2},
 reg("북쪽 벼랑",[[0,0],[62,0],[62,11],[50,9],[36,11],[22,9],[10,11],[0,10]],11,"ground_rock","stone","cliff",1.2),
 reg("서쪽 벼랑",[[0,8],[4,12],[3,24],[4,34],[0,36]],11,"ground_rock","stone","cliff",1.0),
 reg("동쪽 벼랑",[[62,8],[57,13],[58,22],[56.5,30],[62,33]],11,"ground_rock","stone","cliff",1.0),
 reg("남쪽 벼랑 위",[[0,36],[10,34],[22,35.5],[34,34],[45,35],[62,31],[62,48],[0,48]],8,"ground_meadow","stone","cliff",1.0),
 reg("파편밭 둔덕",[[8,14],[18,13],[19,18],[10,19]],4,"ground_rock","stone","slope",0.7,run=1),
 reg("떨어진 별 자리",[[6,31.5],[14,30.5],[17,32],[12,33.6],[6,33.6]],1,"ground_ash","stone","slope",0.6,run=1),
 rect("돌계단 아래 턱",50,26,55,29,4,"ground_rock"),rect("돌계단 위 턱",50,30,55,32,6,"ground_rock"),rect("돌계단 끝",50,33,55,35,8,"ground_rock"),
 rect("돌계단 a",48,27,49,28,3,"ground_rock"),rect("돌계단 b",52,29,53,29,5,"ground_rock"),rect("돌계단 c",52,32,53,33,7,"ground_rock"),
 rect("떠 있는 파편 1",19,31,21,34,8,"floorboard","wood"),rect("떠 있는 파편 2",18,27,20,30,8,"ground_rock"),rect("떠 있는 파편 3",17,21,20,24,8,"floorboard","wood")]
r.layers=[wallrow("맵 테두리",[[0,0],[61,0],[61,47],[0,47],[0,0]]),
 road("벼랑길: 남쪽 → 야영지 → 돌계단",[[30,46],[31,41],[40,39],[49,38],[52.5,35]],2.2,"ground_hardpan"),road("벼랑길 → 파편 다리",[[31,41],[24,38],[20.5,35]],1.6,"ground_hardpan"),rect("파편 다리 어귀",17,35,25,38,8,"ground_meadow"),rect("떠 있는 파편 1 다시",19,31,21,34,8,"floorboard","wood"),
 noway("북쪽 벼랑",R(0,0,61,8)),noway("서쪽 벼랑",R(0,9,2,34)),noway("동쪽 벼랑",R(59,9,61,31)),
 woods("벼랑 위 숲",[[3,38],[18,40],[18,46],[3,46]],PINE,0.2),woods("벼랑 위 동쪽",[[42,42],[59,40],[59,46],[42,46]],AUT,0.2),
 litter("파편",[["meteorite",2,"shards"],["debris_wood",4,"splinters"],["debris_wood",3,"planks"],["window_shards",2,"few"],["ground_crack",2,"a"],["scorch",2,"b"]],0.07,[[4,12],[56,12],[56,30],[44,33],[4,33]]),
 litter("벼랑 풀",[["grass_tall",4,"dry"],["flowers",2,"violet"],["weeds",3,"tuft_dry"]],0.08,[[0,36],[62,34],[62,47],[0,47]],("ground_hardpan","ground_rock","floorboard"))]
r.party(30,43); r.entry("fields_entry",30,43)
r.exit([[x,46] for x in(29,30,31)],"amber_fields","starwreck_entry","호박 평원으로","To the Amber Fields")
r.link([40,36],[40,31],"rope",("밧줄로 골짜기에 내려가기","Rope down into the ravine"),("벼랑 위로 오르기","Climb to the clifftop"))
r.link([19,21],sh(2,1,6),"rope",("부러진 갑판으로 건너가기","Cross to the broken deck"),("떠 있는 파편으로 건너가기","Cross to the floating wreckage")) 
r.link([12,12],cv(8,12),"cave",("갈라진 바위틈으로","Into the split rock"),("파편밭으로","Out to the wreck field"),art_a="pit_trap.empty")
r.zone("wreck_camp",r=(24,36,44,45),name=("벼랑 야영지","The Clifftop Camp"),size="small")
r.zone("wreck_field",r=(4,11,21,33),name=("파편밭","The Wreck Field"),size="medium",reward="combat_close_booster")
r.zone("wreck_field_east",r=(22,27,49,33)); r.zone("debris_bridge",r=(17,21,21,34))
r.meta("heart_hold",("별심장 방","The Starheart Hold"),"medium","combat_close_main"); r.meta("ship_cabins",("기운 선실","The Tilted Cabins"),"small"); r.meta("ship_deck",("기운 갑판","The Tilted Deck"),"small","combat_close_major"); r.meta("broken_prow",("부러진 뱃머리","The Broken Prow"),"small")
r.way("wreck_camp",[33,43],"벼랑 야영지","Clifftop Camp"); r.way("wreck_breach",[35,29],"갈라진 선체","The Broken Hull")
r.add("objects",crate("camp_crate",[40,42],{"supply_pack":2,"gold":18}),crate("field_crate",[9,17],{"star_powder":1,"gold":45}),
 {"id":"bridge_pack","cell":[17,23],"material":"wood","hp":12,"ac":15,"blocks_movement":True,"art":"chest.locked","art_open":"chest.open","lock":{"dc":15,"key":"","locked":True},"loot":{"star_cutter":1,"gold":60}},
 chest("camp_cache",cv(19,8),15,{"kols_letter":1,"star_powder":2,"gold":80}))
r.add("flag_effects",{"flag":"sw_loop_broken","effects":[{"type":"mark","cell":sh(2,24,6),"text":T("항해사 아인","Ain the Navigator")}]})
r.add("examines",
 ex("falling_light",[33,38],"wis","perception",8,T("떨어지는 불빛","The Falling Light"),
  T("하늘에서 불빛 하나가 떨어진다. 배에 닿기 직전에 멈칫하고, 사라지고, 다시 맨 위에서 떨어진다. 같은 자리에서 같은 모양으로 쪼개진다. 소리는 한 박자 늦다.","A light falls out of the sky. Just before it reaches the wreck it hesitates, vanishes, and begins again from the top. It breaks apart in the same place, in the same shape, every time. The sound comes a beat late."),unlock=["sw_fall_seen"]),
 ex("eleven_stones",cv(14,8),"int","religion",10,T("돌무더기 여덟","Eight Cairns"),
  T("별계 글자로 적은 이름이 여덟. 아홉째 자리는 파다 말았다. 나무 표지에 이렇게 적혀 있다. 「피오는 못 찾음. 아인은 아직 배에 있음. 부르면 대답하지 않음.」 마지막 줄은 다른 손이다. 「북쪽 불빛으로 간다. 이렌 콜.」","Eight names in astral script. A ninth grave was begun and left. The marker reads: \"Pio not found. Ain is still aboard. She does not answer when called.\" The last line is in another hand: \"Going north, toward the light. Iren Kol.\""),
  T("별계 글자로 적은 돌무더기 여덟. 맨 아래 한 줄은 공용어다. 「북쪽 불빛으로 간다. 이렌 콜.」","Eight cairns marked in astral script. The last line is in Common: \"Going north, toward the light. Iren Kol.\""),unlock=["sw_survivors"]),
 ex("crash_scar",[24,28],"int","nature",12,T("그을린 골","The Scorched Furrow"),
  T("배가 땅을 긁은 자국이 동쪽에서 왔다. 마지막 순간에 누가 키를 꺾었다. 그러지 않았으면 고요골에 떨어졌을 것이다.","The furrow runs in from the east. At the last moment someone wrenched the helm over. If they hadn't, the ship would have come down on Stillvale."),unlock=["sw_ain_turned"]))
# ── 사람 ──
r.npc("yug",[35,39],"sw_yug",("시계지기 유그","Yug the Timekeeper"),look("#c89878","#c8c4bc","#6a5a48","hair_short_curly",("scarf","satchel","belt"),"#8a4a3a","#4a3a2a",weapon="quarterstaff",beard="beard_full",body_type="body_m"),story="yug",f=(0,-1))
r.npc("madi",[29,38],"sw_madi",("유리 줍는 마디","Madi the Glass-Picker"),look("#a87858","#3a2a24","#4a5a6a","hair_ponytail",("apron","rolled_sleeves","satchel"),"#7a6a4a","#3a3a4a",weapon="",body_type="body_f"),story="madi")
AIN=look("#9ab0a8","#e8e0f0","#2e3a5e","hair_long",("cape_collar","sash","coat"),"#8aa8d8","#c8c0e0",weapon="",armor="sunwarmed_robe",body_type="body_f")
r.fig("ain_frozen",sh(2,24,6),AIN,(-1,0),("cast_point",0.5),when=["!sw_loop_broken"])
r.npc("ain",sh(2,24,6),"sw_ain",("항해사 아인","Ain the Navigator"),AIN,story="ain",when=["sw_loop_broken","!sw_ain_ashore"],f=(-1,0))
r.npc("ain_camp",[37,41],"sw_ain_camp",("항해사 아인","Ain the Navigator"),AIN,story="ain",when=["sw_ain_ashore"],f=(-1,0))
for i,c in enumerate(((14,6),(17,6),(12,9),(16,10),(11,6),(18,10),(9,9),(20,8))): r.walk(("mound","a",*cv(*c)))
r.fig("pio",sh(1,24,9),look("#a8b8b0","#c8a8d8","#3a4a6e","hair_short_curly",("sash",),"#8aa8d8"),(-1,0),("idle",0.3),size=0.82,when=["!sw_loop_broken"])
# ── 적 ──
for i,c in enumerate(([13,24],[17,17],[13,28],[26,29],[44,28])): r.foe("mite_%d"%i,c,"star_mite","sw_field",(1,0))
r.foe("sentry_a",[18,19],"star_sentry","sw_field",(0,1)); r.foe("sentry_b",[30,30],"star_sentry","sw_field",(0,1))
for i,(c,m) in enumerate((((13,6),"echo_captain"),((9,8),"echo_sailor"),((11,9),"echo_sailor"),((18,4),"echo_gunner"),((20,8),"echo_gunner"))):
    r.foe("echo_%d"%i,sh(2,*c),m,"sw_crew",(-1,0),when=LOOP,**({"dialogue":"sw_captain"} if i==0 else {}))
r.foe("heart_warden",sh(0,19,4),"heart_warden","sw_heart",(-1,0),dialogue="sw_warden",story_id="heart_warden",death_flags=["sw_warden_down"])
# ── 소품 ──
r.solid(("tent","canvas",38,38),("firepit","lit",34,41),("log","a",32,42),("cart","hay",26,43),("signpost","one",31,37),("hay_bale","bale",42,38),("wood_fence","rail",36,36),("wood_fence","rail",37,36),
 ("meteorite","cold",11,28),("meteorite","glowing",10,32),("rock_crystal","large",8,20),("rock_crystal","b",15,15),("rock_basalt","scorched",16,26),("rock_basalt","columns_low",46,30),("gear_pile","a",7,15),("gear_pile","b",28,31),("drone_wreck","a",16,20),("drone_wreck","b",42,30),("rubble","large_b",22,30),("boat","mast",25,32),("rock","large_b",54,18),("rock","slab_a",54,24),("crystal","violet_large",53,14),("rock_crystal","dim",56,27),("collapsed_timber","rafters",20,12),("rock","medium_a",45,11),
 *[{"id":k,"v":v,"at":cv(*c)} for k,v,c in(("firepit","cold",(9,8)),("tent","collapsed",(6,9)),("crate","open",(8,6)),("rock_crystal","a",(20,12)),("crystal","blue_large",(16,4)),("stalagmite","tall",(12,14)))])
r.walk(("scorch","blast",12,30),("crater","cold",11,31),("rope_coil","single",39,37),("blanket","draped",37,40),("bedroll","used",40,40),("mana_residue","blue",32,28),("debris_wood","planks",33,29),
 *[{"id":k,"v":v,"at":cv(*c)} for k,v,c in(("bedroll","used",(7,11)),("bedroll","out",(9,12)),("abandoned_things","bundle",(10,6)),("candles","stubs",(13,9)))],
 *[{"id":k,"v":v,"at":sh(2,*c)} for k,v,c in(("rope_coil","spool",(6,3)),("debris_wood","planks",(3,8)),("rope_coil","stack",(17,10)))])
r.add("movers",{"kind":"isle","cell":[15,29],"y":6.0,"r":0.8,"col":[0.2,0.19,0.2],"bob":0.3},{"kind":"isle","cell":[23.5,29.5],"y":5.4,"r":0.6,"col":[0.2,0.19,0.2],"bob":0.25},
 {"id":"star_line","kind":"shaft","cell":[46,20],"top":22.0,"w0":0.5,"w1":0.8,"col":[0.6,0.8,1.0,0.5],"when":["sw_line_lit"]},{"kind":"lantern","cell":[34,38],"n":3,"w":4,"h":1.5,"sz":0.16,"col":[1.0,0.8,0.5]})
r.add("light_sources",L("camp_fire",34,40,4,6),L("star_glow",10,31,2,5),L("field_a",14,21,1,6),L("field_b",36,30,2,5),L("field_c",51,22,1,6),L("bridge_glow",19,28,2,4),L("cave_fire",*cv(9,9),2,5),L("cave_glow",*cv(17,6),2,5))
r.write()
TAG="[별배 길]"
link_hub("amber_fields",{
 "layers":[road(TAG+" 북동 골짜기길",[[107,24],[107,16],[108,8],[108,1]],2,"ground_hardpan",surface="")],
 "transitions":[{"cell":[x,1],"to":"starwreck","spawn":"fields_entry","name":T("별배 무덤으로","To the Starwreck")} for x in(107,108,109)],
 "spawns":[{"id":"starwreck_entry","cell":[108,4]}],
 "waypoints":[{"id":"starwreck_path","cell":[107,14],"name":T("별배 가는 골짜기길","The Starwreck Path")}],
 "examines":[ex("far_fall",[106,20],"wis","perception",9,T("북쪽의 불빛","The Light to the North"),
   T("북쪽 하늘에서 불빛 하나가 떨어진다. 잠시 뒤, 똑같은 불빛이 똑같은 자리에서 또 떨어진다.","To the north a light falls from the sky. A little later the same light falls again, from the same place."),unlock=["sw_fall_seen"])]},
 lambda k,x: x.get("note_ko","").startswith(TAG) or x.get("to")=="starwreck" or x.get("id") in("starwreck_entry","starwreck_path","far_fall"))
