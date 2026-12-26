"""거인의 돌계단(2026-12-26, docs/plan/CONTENT_IMMERSION.md 5절). `python3 tools/maps/giant_stair.py` → data/maps/giant_stair.json + 멈춘 들판 남쪽 이음.
이야기: 바위 거인 보룬은 멈춘 해까지 계단을 쌓는다. '해 뜨는 것을 한 번만 더 보고 싶다'던 폭풍 거인 베스나를 위해서. 베스나는 꼭대기에 숨어 쌓는 족족 위 세 단을 밀어 떨어뜨린다
 — 다 쌓으면 보룬이 맨손으로 해를 밀 것이고, 그러면 손이 탈 테니까. 둘은 열다섯 해째 서로를 못 보았다. 골렘 '하나 더'는 시킨 말을 글자 그대로만 듣는다. 대화 gs_*, 깃발 gs_*."""
from content import monster,atk,burst,quest,book,placed
from region import *
ID="giant_stair"
r=Region(ID,("거인의 돌계단","The Giant's Stair"),60,78,5219,10,9,0.8,
 "2막 곁 지역(60×78, 10레벨) — 남쪽 들머리(2)와 채석장(서) → 거인의 단 넷(4·6·8·10, 사람 계단이 좌우로 엇갈림) → 무너진 세 단(11·12·13, 깃발 gs_laid 전에는 못 지나감) → 꼭대기(14). 동쪽 벼랑의 줄(gs_rope)로 먼저 올라가 볼 수 있다.",
 {"air":{"motes":[["dust",3]],"density":0.9,"haze":0.22,"mist":[1.0,1.5,0.25,0.02]},
  "moods":[{"zone":"stair_top","exposure":1.1,"tint":[1.2,1.0,0.8],"shadow":[0.78,0.6,0.62]},{"zone":"stair_four","exposure":1.04,"tint":[1.12,0.99,0.86],"shadow":[0.7,0.58,0.64]}],
  "stories":[*[{"scene":"fallen_step","at":[x,y],"flip":f,"when":["!gs_laid"],"note_ko":"밀려 떨어진 단"} for x,y,f in((28,26,0),(31,25,1),(29,23,1),(32,22,0),(27,21,0))],
   {"scene":"sat_together","at":[31,13],"when":["gs_met"],"note_ko":"둘이 앉은 자리"}]})
GOLEM_ART={"skin":"#9a9484","hair":"#00000000","skin_kind":"stone","bare":True,"body_mul":{"shoulder":1.35,"waist":1.1,"depth":1.2,"arm_r":1.7,"leg_r":1.3,"head_r":0.55},"eye_color":"#e0b060","eye_doll":{"white":False},"weapon":"","hunch":10}
monster("half_carved","stone_golem",("깎다 만 것","Half-Carved Thing"),"자체 몬스터(거인의 돌계단 채석장). 바탕 SRD 돌 골렘 — 보룬이 깎다 만 일꾼. 시킨 말을 다 듣기 전에 일어났다. CR 6.",GOLEM_ART,drop=("traits",),
 cr=6,xp=2300,level=8,ac=16,hp=118,actions=[atk("stone_fist","돌주먹","Stone Fist",8,"2d10+5 bludgeoning"),burst("ground_pound","땅 내려찍기","Pound the Ground","dex",15,"4d8 bludgeoning",{"shape":"sphere","radius_tiles":2},extra=[{"type":"apply_condition","id":"prone"}])],multiattack={"count":2,"actions":["stone_fist","stone_fist"]})
monster("three_mouths","chimera",("세 입","Threemouth"),"자체 우두머리(거인의 돌계단). 바탕 SRD 키메라 — 세 머리가 늘 다수결로 정한다. HP 220, 반피에서 의견이 하나로 모인다.",{'body': 'quad', 'skin': '#b08a4a', 'skin2': '#d8b880', 'hair': '#6a4a22', 'extras': ['mane', 'horns', 'wings', 'tail_tuft', 'fangs'], 'shape': {'len': 29.7, 'girth': 7.0, 'leg': 16.2, 'head_r': 6.1, 'snout': 3.5, 'tail': 17.6, 'wing': 29.7, 'neck': 9.5}, 'skin_kind': 'fur', 'eye_color': '#e04020', 'wing_color': '#6a4a32', 'horn_color': '#d8cbb0', 'anatomy': {'skull': 'lion', 'feet': 'claw', 'tail': 'tuft', 'body': ['shag'], 'side_heads': [{'skull': 'bovine', 'skin': '#d8d0c0', 'skin2': '#f0e8d8', 'horn_color': '#6a5a44', 'eye_color': '#d8b040', 'side': -1}, {'skull': 'dragon', 'skin': '#a03a28', 'skin2': '#d88a50', 'horn_color': '#3a2a24', 'eye_color': '#f0c030', 'side': 1}]}},cr=9,xp=5000,level=10,ac=16,hp=220,proficiency_bonus=4,xp_category="miniboss",
 actions=[atk("ram","염소의 들이받기","The Goat's Ram",9,"2d10+5 bludgeoning",on_hit=[{"type":"apply_condition","id":"prone","max_size":"medium"}]),atk("bite","용의 물기","The Dragon's Bite",9,"2d8+5 piercing, 1d8 fire"),atk("claw","사자의 발톱","The Lion's Claw",9,"2d6+5 slashing"),
  burst("fire_breath","화염 숨결","Fire Breath","dex",16,"9d8 fire",{"shape":"cone","length_tiles":4},rng=4)],multiattack={"count":3,"actions":["ram","bite","claw"]},
 phases=[{"at_hp":0.5,"name":T("세 입 — 만장일치","Threemouth — unanimous"),"say":T("찬성! 찬성! ……찬성.","Aye! Aye! ...Aye."),"cleanse":True}])
# ── 땅 ──
X0,X1=16,44
STEP=[("첫째 단",54,62,4),("둘째 단",45,53,6),("셋째 단",36,44,8),("넷째 단",21,35,10)]
CORNER=[[[15,55],[18,56.5],[17.4,59.5],[15,61]],[[42.8,57.5],[46,57],[46,63],[41.6,63.2]],[[15,47.5],[17.6,48],[18,51],[15,52]],[[43,39],[46,38],[46,43],[43.4,42.6]],[[15,24],[17,25],[16.6,28],[15,29]]]
r.pre=[{"type":"fill","material":"grass","floor":"ground_grass","height":2},
 reg("채석장",[[3,59],[13,58],[14.5,66],[13,73],[4,73]],1,"ground_rock","stone","slope",0.8,run=1),
 reg("채석장 벼랑",[[0,53],[12,52],[14,57],[9,59],[3,60],[3,74],[0,77]],6,"ground_rock","stone","cliff",0.7),
 reg("동쪽 바위",[[47,56],[59,54],[59,66],[52,64],[48,61]],5,"ground_grass","stone","cliff",0.8),
 *[rect(n,X0,y0,X1,y1,h,"floor_flag") for n,y0,y1,h in STEP],
 *[reg("무너진 모서리 %d"%i,p,2,"ground_grass","stone","cliff",0.6) for i,p in enumerate(CORNER)],
 *[reg("풀 덮인 단 %d"%i,p,h,"ground_grass","stone","none",1.2) for i,(p,h) in enumerate((([[21,57],[31,56],[34,59],[27,61.5],[20,61]],4),([[36,58],[41,55],[41,60]],4),([[19,38],[25,37],[23,41]],8)))],
 reg("둥지 흙",[[23,46],[35,45.6],[37,50],[31,53],[23,52]],6,"floor_dirt","stone","none",1.1),reg("묘비로 된 단",[[27,37.5],[37,37.5],[37,42],[27,42]],8,"floor_brick","stone","none",0.3),
 reg("돌가루 쌓인 일터",[[19,28],[36,29],[38,33],[21,34]],10,"ground_rock","stone","none",1.3),
 rect("꼭대기",X0+2,8,X1-2,20,14,"floor_flag"),
 *[rect("무너지는 세 단 %d"%h,26,y,34,y+1,h,"floor_flag") for h,y in((11,25),(12,23),(13,21))]]
RAMP=[rect("사람 계단 %d"%h,x,y,x+2,y,h,"floor_flag") for x,y,h in((18,63,3),(40,54,5),(18,45,7),(40,36,9))]
r.layers=[*RAMP,road("들머리 길",[[30,77],[30,71],[24,67],[19.5,64.5]],2.6),road("채석장 길",[[26,69],[18,68],[12,66]],2.2),
 woods("동쪽 숲",[[40,66],[57,67],[57,76],[36,76]],AUT,0.24),woods("서남 숲",[[4,74],[24,74],[24,77],[4,77]],AUT,0.2),
 noway("계단 서쪽",R(0,0,15,57)),noway("계단 동쪽",R(45,0,59,55)),noway("꼭대기 북쪽",R(0,0,59,7)),noway("꼭대기 좌우",R(15,8,17,20)),noway("꼭대기 좌우 동",R(43,8,45,20)),
 *[noway("무너진 모서리",p) for p in CORNER],
 noway("가장자리",R(0,53,2,77)),noway("가장자리 동",R(57,56,59,77)),noway("채석장 벼랑 위",[[0,53],[12,52],[14,57],[9,59],[3,60],[3,74],[0,77]]),noway("동쪽 바위 위",[[47,56],[59,54],[59,66],[52,64],[48,61]]),
 woods("서쪽 비탈 숲",[[1,2],[13,2],[13,50],[1,50]],PINE,0.3),woods("동쪽 비탈 숲",[[47,2],[58,2],[58,52],[47,52]],PINE,0.3),
 litter("깨진 돌",[["rock",4,"small_a"],["rock",4,"small_b"],["rubble",3,"small"],["rubble",2,"scatter"],["weeds",2,"dead_bush"]],0.05,None,("floor_dirt",)),
 litter("채석장 돌가루",[["rubble",4,"scatter"],["rock",3,"small_b"],["ground_crack",2,"b"]],0.1,[[4,60],[13,59],[13,72],[4,72]],())]
r.party(30,74); r.entry("amber_entry",30,74); r.entry("top_entry",38,17)
r.exit([[x,77] for x in(29,30,31)],"amber_fields","stair_entry","멈춘 들판으로","To the Amber Fields")
r.zone("stair_foot",r=(16,63,44,77),name=("계단 발치","The Foot of the Stair"),size="small")
r.zone("quarry",r=(3,57,15,74),name=("깎다 만 채석장","The Unfinished Quarry"),size="small",reward="combat_close_booster")
r.zone("nest",r=(X0,45,X1,53),name=("세 입의 둥지","Threemouth's Nest"),size="medium",reward="combat_close_main")
r.zone("stair_three",r=(X0,36,X1,44))
r.zone("stair_four",r=(X0,21,X1,35),name=("거인의 일터","Where the Giant Works"),size="medium",reward="combat_close_booster")
r.zone("stair_top",r=(X0+2,8,X1-2,20),name=("마지막 단","The Last Step"),size="big",reward="combat_close_main")
r.way("stair_foot",[27,69],"계단 발치","The Foot of the Stair"); r.way("stair_work",[36,32],"거인의 일터","Where the Giant Works")
r.add("floods",{"id":"last_three","dry":["gs_laid"],"points":R(26,21,34,26),"surface":"none"})
r.link([42,22],[40,18],"rope",("줄을 잡고 꼭대기로 오르기","Climb the line to the top"),("줄을 타고 내려가기","Climb down the line"),art_a="ladder.wall",art_b="ladder.hatch",
 bar={"flag":"gs_rope","end":"a","text":T("벼랑에 쇠못만 박혀 있다. 튼튼한 줄이 있어야 오른다.","There are iron spikes in the cliff, but nothing to hold on to. You'd need a good strong line."),"open":T("줄이 걸려 있다","A line is hanging here")})
r.add("objects",crate("wida_crate",[34,69],{"supply_pack":2,"gold":25}),
 chest("nest_hoard",[31,46],20,{"gold":380,"owlbear_egg":1,"potion_of_superior_healing":1,"serpent_fang_toxin":1,"spell_scroll_chain_lightning":1}),
 crate("quarry_box",[5,71],{"gold":70,"potion_of_greater_healing":2,"arrow_of_arcane_interference":2}),
 crate("top_bundle",[22,10],{"gold":120,"spell_scroll_sunbeam":1,"potion_of_superior_healing":1}))
r.add("examines",
 ex("step_marks",[24,65],"int","investigation",12,T("단에 새긴 끌 자국","Chisel Marks on the Step"),
  T("단마다 거인의 손으로 같은 글을 새겼습니다. 「[b]아래부터. 빈자리부터.[/b] 급하면 무너진다.」 글씨 옆에는 해를 그린 동그라미가 있고, 동그라미 옆에 작은 사람 모양이 하나 앉아 있습니다. 거인치고 작은 것입니다.","The same words are carved into every step in a giant's hand: \"[b]From the bottom. Fill the gaps first.[/b] Hurry, and it falls.\" Beside them is a circle for the sun, and beside the circle, a small seated figure. Small for a giant, that is."),
  T("단마다 거인의 손으로 글을 새겼습니다. 해를 그린 동그라미가 옆에 있습니다.","Every step has words carved into it in a giant's hand, with a circle for the sun."),unlock=["gs_order"]),
 ex("grave_step",[30,40],"wis","perception",12,T("이름이 있는 단","A Step with Names in It"),
  T("이 단의 돌에는 글씨가 있습니다. [slow]이름과 두 개의 날짜.[/slow] 스무 개쯤 되는 묘비가 반듯하게 맞물려 있습니다. 골렘은 '돌을 가져와라'는 말을 들었고, 이것도 돌입니다.","The stones in this step have writing on them. [slow]A name and two dates.[/slow] There must be twenty headstones here, fitted together as neatly as tiles. The golem was told to fetch stone. These are stone."),
  T("다른 단보다 돌이 작고 얇습니다. 어디선가 가져온 돌입니다.","The stones in this step are smaller and thinner than the others. They came from somewhere else."),unlock=["gs_graves"]),
 ex("pushed_steps",[30,28],"wis","survival",14,T("떨어진 세 단","The Three Fallen Steps"),
  T("바람에 무너진 돌은 옆으로 흩어집니다. 이 돌들은 모두 [b]앞으로[/b] 떨어졌습니다. 가장 큰 조각에 손자국이 둘 남아 있습니다. 젖은 손이 짚었고, 그 물기가 [slow]아직 따끔거립니다.[/slow]","Stones brought down by wind scatter to the side. These all fell [b]forward.[/b] There are two handprints on the biggest piece. The hands were wet, and the water [slow]still stings a little[/slow] when you touch it."),
  T("맨 위의 세 단이 무너져 있습니다. 돌은 새것인데 깨진 자리는 오래된 것도, 어제 것도 있습니다.","The top three steps have come down. The stones are new, but some of the breaks are years old, and some look like yesterday's."),unlock=["gs_pushed"]),
 ex("sun_shadow",[30,9],"int","history",13,T("해의 발치","The Foot of the Sun"),
  T("여기서도 해는 똑같이 멉니다. 그 대신 다른 것이 보입니다. 해에서 가늘고 검은 금 하나가 [slow]곧게[/slow] 내려와 칼레단의 가장 높은 지붕에 닿아 있습니다. 바늘 같습니다. 해를 붙든 것은 [b]하늘에 있지 않습니다.[/b]","The sun is just as far away from here. But you can see something else. A thin black line comes down from it, [slow]perfectly straight,[/slow] and touches the highest roof in Calledan. It looks like a needle. Whatever is holding the sun, [b]it isn't in the sky.[/b]"),
  T("여기서도 해는 똑같이 멉니다. 이만큼 올라왔는데, 한 뼘도 가까워지지 않았습니다.","The sun is just as far away from here. You climbed all this way, and it isn't an inch closer."),unlock=["gs_needle"]),
 ex("wida_sums",[35,70],"int","investigation",11,T("위다의 셈","Wida's Sums"),
  T("계단의 높이, 하루에 쌓는 단, 하루에 무너지는 단. 종이 수십 장에 같은 셈이 되풀이됩니다. 답은 늘 같습니다. 「사천백 년.」 마지막 장에는 숫자가 없습니다. 「[slow]뭐라고 말하지.[/slow]」","The height of the stair, the steps laid in a day, the steps lost in a day. The same sum fills dozens of pages, and the answer never changes: \"Four thousand one hundred years.\" There are no numbers on the last page. It just says, \"[slow]How do I tell him?\"[/slow]"),
  T("계단을 재고 또 잰 종이들입니다. 답에 밑줄이 여러 번 그어져 있습니다.","Page after page of measurements of the stair. The answer has been underlined again and again."),unlock=["gs_sums"]))
# ── 사람들 ──
WIDA=look("#b07a58","#5a4030","#6a6a4a","hair_bun",("belt","rolled_sleeves","satchel"),"#c09a4a","#3a3630",weapon="",body_type="body_f")
VESNA={"skin":"#7a9aa8","hair":"#d8e0e8","hair_style":"hair_long","tunic":"#2e4a5a","armor":"breastplate","weapon":"","body_mul":{"head_r":0.85,"shoulder":1.05,"leg":1.08},"anatomy":{"skull":"giant","weight":"heavy"},"body_type":"body_f"}
r.npc("wida",[33,71],"gs_wida",("측량사 위다","Wida the Surveyor"),WIDA,story="gs_wida",faction="gs_folk",f=(-1,0))
r.npc("borun",[31,31],"gs_borun",("보룬","Borun"),monster="stone_giant",story="gs_borun",faction="gs_giants",when=["!gs_met"],f=(0,1),story_id="gs_borun")
r.npc("borun_top",[27,13],"gs_borun",("보룬","Borun"),monster="stone_giant",story="gs_borun",faction="gs_giants",when=["gs_met"],f=(1,0),story_id="gs_borun")
r.npc("vesna",[31,12],"gs_vesna",("베스나","Vesna"),VESNA,monster="storm_giant",story="gs_vesna",faction="gs_giants",f=(0,1))
r.npc("one_more",[23,40],"gs_golem",("하나 더","One More"),monster="stone_golem",story="gs_golem",faction="gs_giants",when=["!gs_laid"],f=(0,1),story_id="gs_golem")
r.npc("one_more_top",[37,30],"gs_golem",("하나 더","One More"),monster="stone_golem",story="gs_golem",faction="gs_giants",when=["gs_laid"],f=(0,1),story_id="gs_golem")
r.npc("three_mouths",[29,49],"gs_chimera",("세 입","Threemouth"),monster="three_mouths",story="gs_three",faction="gs_nest",f=(0,1),death_flags=["gs_rope"])
for i,c in enumerate(((9,62),(7,67),(11,69))): r.foe("gs_half_%d"%i,c,"half_carved","gs_quarry",(1,0))
# ── 소품 ──
r.solid(("tent","hide",36,68),("desk","cluttered",35,71),("signpost","leaning",27,72),("firepit","embers",31,69),
 ("statue","ruined",6,60),("rock","slab_a",10,60),("rock","slab_b",12,64),("rock","large_a",5,65),("rock","large_b",8,71),("cart","broken",12,72),("winch","idle",13,61),("statue","broken",10,66),
 ("rock","large_a",22,56),("pillar","broken",36,57),("pillar","stump",26,60),("rock","slab_a",42,60),
 ("straw_pile","b" if "b" in kit["straw_pile"]["variants"] else "a",26,47),("bones","ribcage",35,48),("giant_bone","rib_arch",22,47),("rock","large_b",38,46),("bones","pile",24,51),
 ("headstone","broken",36,42),("headstone","leaning",38,42),("pillar","cracked",18,41),("pillar","broken",43,40),
 ("winch","turned",21,33),("rock","slab_a",18,31),("rock","slab_b",18,29),("rock","slab_a",19,27),("rock","large_a",40,28),("rubble","large",38,24),("rubble","large_b",22,24),("anvil","hammer",36,34),("rubble","large",24,22),("rubble","brick_large",36,26),
 ("pillar","stump",20,18),("rock","large_b",40,10),("statue","mossy",21,14))
r.walk(("bones","scatter_a",31,51),("coin_piles","heap",32,47),("coin_piles","silver",30,47),("scrolls","open",36,70),("blanket","folded",37,69),("weeds","dead_bush",20,50),("rubble","small",28,30),("rubble","scatter",32,29),("rubble","small_b",25,30),("scorch","a",35,16),("scorch","blast",26,18),("puddle","medium",29,17),("offerings","flowers",31,40))
r.add("light_sources",L("gs_fire",31,69,3,5),L("gs_nest",31,47,2,4),L("gs_work",33,33,3,6),L("gs_top",30,10,6,10))
r.add("movers",{"kind":"scaffold","cell":[19.5,24],"w":3,"d":2,"tiers":[1.6,3.2]},{"kind":"banner","cell":[16.6,34.5],"w":0.7,"len":2.0,"col":"#8a5a3a","y":4})
r.write()
# ── 멈춘 들판 이음(고요골 남쪽) ──
TAG="[거인의 돌계단]"
link_hub("amber_fields",{"layers":[{"type":"flags","note_ko":TAG+" 길 치움","points":[[77,124],[83,124],[83,139],[77,139]],"flags":["impassable"],"remove":True},road(TAG+" 남쪽 길",[[79,124],[79.5,130],[80.5,139]],2.2)],
 "transitions":[{"cell":[x,138],"to":ID,"spawn":"amber_entry","name":T("거인의 돌계단으로","To the Giant's Stair")} for x in(79,80,81)],"spawns":[{"id":"stair_entry","cell":[80,134]}],
 "waypoints":[{"id":"stair_path","cell":[79,130],"name":T("돌 끄는 길","The Stone-Drag Road")}],
 "examines":[ex("drag_road",[81,127],"wis","survival",12,T("파인 길","The Rutted Road"),
   T("무거운 돌을 끌고 간 자국이 남쪽으로 나 있습니다. 발자국은 네모나고, 보폭이 [slow]한 치도 다르지 않습니다.[/slow] 같은 길을 수천 번 오간 자국입니다. 고요골의 묘지에서 빈자리가 난 것도 이 길가입니다.","Something heavy was dragged south along here. The footprints are square, and [slow]no two strides differ by so much as an inch.[/slow] It has walked this road thousands of times. The empty places in Stillvale's graveyard are along it, too."),
   T("무거운 돌을 끌고 간 자국이 남쪽으로 나 있습니다. 그 끝에, 하늘 쪽으로 올라가다 만 무언가가 보입니다.","Something heavy was dragged south along here. In the distance you can see something that starts to climb into the sky, and stops."),unlock=["gs_track_seen"])]},
 lambda k,x: x.get("note_ko","").startswith(TAG) or x.get("to")==ID or x.get("id") in("stair_entry","stair_path","drag_road"))
# ── 일지·조우·이름 있는 물건 ──
book(ID,"quests",[quest("sq_last_step",("마지막 단","The Last Step"),("바위 거인이 멈춘 해까지 계단을 쌓는다. 맨 위의 세 단은 쌓을 때마다 무너진다.","A stone giant is building a stair to the stopped sun. Every time he lays the top three steps, they come down."),["flag gs_borun_met","flag gs_wida_met","flag gs_vesna_met"],[
  ("borun","flag gs_borun_met","보룬은 해를 밀어서 다시 뜨게 하려 한다. 바람이 자꾸 위 세 단을 무너뜨린다고 믿는다.","Borun means to push the sun until it rises again. He believes the wind keeps knocking down the top three steps."),
  ("pushed","tag gs_pushed","바람이 아니다. 누군가 위에서 두 손으로 밀었다.","It isn't the wind. Someone pushed them from above, with both hands."),
  ("rope","flag gs_rope","동쪽 벼랑에 줄이 걸렸다. 꼭대기로 오를 수 있다.","There's a line on the eastern cliff now. You can climb to the top."),
  ("vesna","flag gs_vesna_met","꼭대기에 폭풍 거인 베스나가 숨어 있다. 단을 민 것은 베스나다.","Vesna, a storm giant, is hiding at the top. She's the one who pushes the steps down."),
  ("vesna_yes","flag gs_vesna_yes","베스나가 이번 한 번은 단을 밀지 않기로 했다. 골렘에게 제대로 된 말로 시킨다.","Vesna has agreed to leave the steps alone, just this once. Now to give the golem the right order."),
  ("laid","flag gs_laid","세 단이 놓였다. 보룬에게 알린다.","The three steps are in place. Tell Borun."),
  ("met","flag gs_met & !flag dead_gs_vesna","보룬과 베스나가 마지막 단에 나란히 앉았다.","Borun and Vesna are sitting side by side on the last step.",1),
  ("alone","flag gs_met & flag dead_gs_vesna","보룬이 꼭대기에 올랐다. 거기에는 아무도 없었다.","Borun reached the top. There was no one there.",1),
  ("stopped","flag gs_stopped","보룬이 끌을 내려놓았다. 계단은 여기까지다.","Borun has put down his chisel. The stair ends here.",1),
  ("lost","flag dead_gs_borun","보룬이 죽었다. 골렘은 아직 돌을 나른다.","Borun is dead. The golem is still hauling stone.","fail")]),
 quest("sq_three_mouths",("다수결","Majority Rule"),("둘째 단의 괴물은 머리가 셋이고, 무엇이든 다수결로 정한다.","The creature on the second step has three heads and settles everything by a vote."),["flag gs_rope_asked","flag gs_three_met"],[
  ("rope","flag gs_rope_asked","위다의 측량 줄을 세 입이 둥지로 물고 갔다.","Threemouth carried Wida's measuring line off to its nest."),
  ("met","flag gs_three_met","세 머리 가운데 둘을 내 편으로 만들면 된다.","Win over two heads out of three."),
  ("voted","flag gs_nest_ok & !flag dead_gs_three","표결이 끝났다. 둥지를 지나도 된다.","The vote is in. You may pass through the nest.",1),
  ("dead","flag dead_gs_three","세 입이 죽었다. 둥지가 조용하다.","Threemouth is dead. The nest is quiet.",1)])],"거인의 돌계단 서브퀘스트")
book(ID,"encounters",[{"id":"gs_quarry","map":ID,"zone":"quarry","source":"original"},{"id":"gs_nest","map":ID,"zone":"nest","source":"original"},{"id":"gs_work","map":ID,"zone":"stair_four","source":"original"},{"id":"gs_top","map":ID,"zone":"stair_top","source":"original"}],"거인의 돌계단 조우 보탬")
placed(ID,on={"vesna":"stormcaller_trident","borun":"returning_stonehammer"},at={"nest_hoard":"gauntlets_of_titan_grip"})
