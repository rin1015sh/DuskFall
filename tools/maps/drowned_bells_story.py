"""종골 콘텐츠(월드 확장 R1): 몬스터·아이템·대화·퀘스트·조우·상점. `python3 tools/maps/drowned_bells_story.py`"""
from content import *
R1="drowned_bells"
# ── 몬스터 ──
WET=dict(resistances=["cold"],vulnerabilities=["lightning"],immunities=["poison"],condition_immunities=["poisoned"],senses={"darkvision_tiles":12})
DROWN={"skin":"#7f9a92","hair":"#3a4a44","tunic":"#3c4a4a","eye_color":"#bfe8d8","eye_doll":{"white":False},"hunch":16,"arms_forward":True,"body_mul":{"waist":0.9,"arm":1.08},"anatomy":{"skull":"gaunt","hands":"claw","feet":"bare","body":["wounds"],"stance":{"crouch":12,"arms":10,"neck":14}}}
DROWN["anatomy"].pop("feet")
monster("drowned_villager","zombie",("물에 묻힌 사람","The Drowned"),"자체(종골). 바탕 SRD 좀비 — CR 1/2로 올림. 젖어 있어 번개에 약하고, 때리면 상대도 젖는다(전기·냉기 연쇄).",DROWN,drop=("traits","multiattack"),
 cr=0.5,xp=100,level=2,xp_category="combatant",ac=10,hp=19,speed_tiles=5,actions=[atk("cold_hands","찬 손","Cold Hands",4,"1d6+2 bludgeoning, 1d4 cold",on_hit=[{"type":"apply_condition","id":"wet"}])],ai={"style":"melee"},**WET)
monster("bell_crier","amber_wraith",("종 울리는 망자","The Knell-Ringer"),"자체(종골). 바탕 호박 망령 — CR 1로 낮춤. 울음은 범위 내성(지혜 12 — 겁먹음). 뒤에서 울려 앞줄을 묶는다.",
 {**DROWN,"tunic":"#2e3a44","outfit_parts":["shawl"],"accent":"#6a8a86","weapon":"mace","hunch":6},drop=("traits","multiattack"),
 cr=1,xp=200,level=3,xp_category="elite",ac=12,hp=27,actions=[atk("hand_bell","손종 내리치기","Hand Bell",4,"1d6+2 bludgeoning"),atk("toll","조종","Toll",4,"1d8+2 thunder","ranged",1,9),
  burst("knell","멎지 않는 울림","Unending Knell","wis",12,"1d8 thunder",{"shape":"sphere","radius_tiles":2},9,"5-6",[{"type":"apply_condition","id":"frightened","turns":1}])],ai={"style":"skirmisher","role":"caster"},**WET)
monster("hagen_rote","lamplighter",("물에 묻힌 종장이 하겐","Hagen Rote, the Drowned Bellfounder"),"자체 보스(종골, 3레벨 넷). 조율종 셋이 약점 — 망자 둘을 재우고 망치 피해 주사위를 하나 뺀다. 번개 취약, 우물 바닥은 젖어 있다. 큰 울림은 재충전 5-6.",
 {"skin":"#6f8c86","hair":"#cfd8d0","hair_style":"hair_long","beard":"beard_full","eye_color":"#d8fff0","eye_doll":{"white":False},"tunic":"#3a4644","outfit_parts":["tabard"],"accent":"#6a5a3a","accent2":"#a8864a","weapon":"maul","hunch":8,"body_mul":{"arm":1.2},"anatomy":{"skull":"gaunt","stance":{"arms":8}}},
 cr=3,xp=1100,level=5,xp_category="miniboss",proficiency_bonus=2,ac=14,hp=58,speed_tiles=5,abilities={"str":18,"dex":8,"con":18,"int":11,"wis":12,"cha":10},saves={"str":6,"dex":-1,"con":6,"int":0,"wis":3,"cha":0},
 actions=[atk("founders_hammer","종장이의 망치","Founder's Hammer",6,"1d8+4 bludgeoning, 1d4 thunder",on_hit=[{"type":"apply_condition","id":"wet"}]),
  burst("great_toll","큰 종의 울림","The Great Toll","con",13,"2d6 thunder",{"shape":"sphere","radius_tiles":3},3,"5-6",[{"type":"push","tiles":1}])],
 legendary={"count":1,"actions":["founders_hammer"]},multiattack={"count":2,"actions":["founders_hammer"]},drop=("traits",),ai={"style":"melee"},**WET)
MAN={"skin":"#a87850","hair":"#2e241c","tunic":"#5a5038","armor":"leather_armor","outfit_parts":["scarf"],"accent":"#7a5a3a"}
monster("salvage_diver","bandit",("인양꾼 잠수꾼","Salvage Diver"),"자체(종골). 바탕 SRD 산적 — CR 1/2. 갈고리 작살로 끌어당겨 넘어뜨린다(근력 11).",{**MAN,"weapon":"spear","ranged":"light_crossbow"},
 cr=0.5,xp=100,level=2,ac=13,hp=18,actions=[atk("gaff","갈고리 작살","Gaff",4,"1d6+2 piercing",reach=2),atk("light_crossbow","경쇠뇌","Light Crossbow",4,"1d8+2 piercing","ranged",1,12)],ai={"style":"skirmisher"})
monster("lasko_dunn","bandit_captain",("인양꾼 라스코 둔","Lasko Dunn"),"자체(종골). 바탕 SRD 산적 두목 — 같은 CR 2. 갈고리로 넘어뜨린다(근력 12).",{**MAN,"tunic":"#4a4232","hair_style":"hair_swept","weapon":"trident","cloak":"cloak_of_protection","cloak_color":"#5a3a26","outfit_parts":["glove_left"],"accent":"#8a4a2a"},
 hp=48,ac=14,actions=[atk("trident","갈고리창","Gaff-Trident",5,"1d8+3 piercing",on_hit=[{"type":"apply_condition","id":"prone","save":{"ability":"str","dc":12}}]),atk("light_crossbow","경쇠뇌","Light Crossbow",5,"1d8+3 piercing","ranged",1,12)],multiattack={"count":2,"actions":["trident","light_crossbow"]})
# ── 아이템 ──
A=lambda **k:{"type":"advantage","side":"self","value":"advantage",**k}
M=lambda stat,add,**k:{"type":"modify","stat":stat,"add":add,**k}
SP=lambda i,r="long",n=1:{"id":i,"recharge":r,"uses":n}
book(R1,"items",[
 item("clapper_maul",("종추 망치","Clapper Maul"),"magic","rare",320,"mithril_warhammer","전투 망치 +1, 타격에 천둥 1d4. 산산조각을 긴 휴식마다 1회. 종골의 종을 깨뜨린 보상 — 떼어 낸 종추로 만들었다.",4.5,slot="weapon",base="maul",bonus=1,equip={"on_hit":[{"type":"damage","dice":"1d4","damage_type":"thunder"}],"spells":[SP("shatter")]}),
 item("evening_bell_pendant",("저녁 종 목걸이","Evening Bell Pendant"),"magic","rare",160,"bluestone_amulet","겁먹음에 면역. 감정 진정을 긴 휴식마다 1회. 종골의 종을 바로 세운 보상.",slot="amulet",equip={"grants":{"condition_immunities":["frightened"]},"spells":[SP("calm_emotions")]}),
 item("founders_apron",("종장이의 앞치마","Founder's Apron"),"magic","rare",310,"leather_armor","가죽 갑옷 +1, 화염 저항. 조율종 차례를 맞춘 금고.",5.0,"leather",slot="armor",base="leather_armor",bonus=1,equip={"grants":{"resistances":["fire"]}}),
 item("salvagers_gaff",("인양꾼의 갈고리","Salvager's Gaff"),"magic","uncommon",95,"steel_spear","삼지창 +1, 타격 시 근력 DC 12 실패하면 넘어진다(턴에 한 번). 라스코와 몫을 나누거나 쓰러뜨리면.",1.8,slot="weapon",base="trident",bonus=1,equip={"on_hit":[{"type":"save","ability":"str","dc":12,"on_fail":[{"type":"apply_condition","id":"prone","turns":1}]}],"once_per_turn":True}),
 item("floodgate_shield",("물막이 방패","Floodgate Shield"),"magic","rare",310,"ironwood_tower_shield","방패 +1, 냉기 저항, 근력 내성 유리. 종탑에서 버틴 보상.",2.7,"wood",slot="shield",base="shield",bonus=1,equip={"grants":{"resistances":["cold"]},"advantage":[A(type="advantage",roll="save",ability=["str"])]}),
 item("drowned_ring",("쉰두 번째 반지","The Fifty-Second Ring"),"magic","uncommon",60,"tomb_silver_ring","암시야 +8칸, 통찰 +1. 아랫마을 궤짝.",slot="ring",equip={"grants":{"darkvision_tiles":8},"skill_bonus":{"insight":1}}),
 item("dam_keepers_boots",("둑지기 장화","Dam-Keeper's Boots"),"magic","uncommon",70,"troll_hide_boots","운동 +2, 근력 내성 +1. 촌장의 비밀을 덮어 준 값.",0.9,"leather",slot="feet",equip={"skill_bonus":{"athletics":2},"modifiers":[M("saving_throw_flat",1,ability="str")]}),
 item("bell_dust",("종 가루","Bell Dust"),"gear","uncommon",30,"mine_powder_pouch","던지기: 반경 1칸, 건강 DC 13 실패 시 천둥 2d8. 종 구덩이의 청동 가루 — 부딪치면 운다.",0.2,use={"throw":{"radius":1,"save":"con","dc":13,"fail":[{"type":"damage","dice":"2d8","damage_type":"thunder"}]}}),
],"종골(월드 확장 R1) 아이템 — tools/maps/drowned_bells_story.py가 굽는다. 값·수치는 같은 희귀도의 기존 마법 물품에 맞춤.")
book(R1,"shops",[{"id":"shop_stilts","shelf":[{"bag": "bag_meal", "count": 3}, {"bag": "bag_arms_light", "count": 2}],"community":"stilts","name":T("레나의 베틀 가게","Renna's Loom"),"source":"original","stock":[{"item":i,"count":n} for i,n in(("potion_of_healing",3),("white_bread",4),("supply_pack",1),("bell_dust",2),("thieves_tools",1),("holy_water",1),("oil_flask",2))],"gold":260,"magic":{"count":3,"rarity_by_level":{"1":["common","uncommon"],"5":["uncommon","rare"]}}}],"종골 말뚝마을 가게")
# ── 대화 ──
talk("db_arrive",("종골 말뚝마을","Bellhollow"),"indifferent",[
 N("start","물 위에 말뚝을 박고 지은 마을이다. 사람들은 문을 닫고 등불을 켰다. 해는 기운 채 그대로인데, 다들 밤인 것처럼 군다.","A village on stilts above the water. The doors are shut and the lamps are lit. The sun hangs low where it always hangs, yet everyone behaves as if it were night.",
  [O("귀를 기울인다.","Listen.","bell")]),
 N("bell","물 밑에서 종이 울린다. 한 번. 물결이 부두 쪽으로 밀려온다. 빨래를 걷던 사람이 손을 멈추고 수를 센다. 「쉰둘.」 그러고는 다시 빨래를 걷는다.","A bell rings beneath the water. Once. The ripples roll in toward the pier. A villager taking down the washing stops and counts under their breath. \"Fifty-two.\" Then they go back to the washing.",
  [O("물 밑을 살펴보기로 한다.","Decide to look into what lies below.",fx="flag:db_bell_heard end")])],
 note="말뚝마을에 들어서면 한 번 — 의뢰 없이도 퀘스트가 시작된다(발견).",on_enter={"map":R1,"zone":"stilts","requires":["!db_hagen_done"]},
 after=[("bruna","「저건 하루 닫는 종이에요. 물속에서도 치는구나.」","\"That's the bell that closes the day. It rings even down there.\"",""),("torvan","「쉰둘이라. 세는 사람이 있으면, 묻은 사람도 있는 법이지.」","\"Fifty-two. Where someone's counting, someone did the burying.\"","")])
talk("db_oda",("촌장 오다 벨름","Oda Belm, the Elder"),"indifferent",[
 N("greet","「손님이군요. 종소리 때문에 왔겠지. 다들 그래요. 십오 년 전 도둑이 수문을 망가뜨려 아랫마을이 잠겼습니다. 쉰둘을 잃었어요. 요즘 들어 그 사람들이 걸어 나옵니다.」","\"Visitors. The bell brought you, I expect. It always does. Fifteen years ago a thief broke the sluice and the lower village drowned. We lost fifty-two. Lately they have begun to walk out.\"",[
  O("「종을 멈추면 되겠군요.」","\"Then someone should stop the bell.\"","ask"),
  O("「도둑이 누구였습니까?」","\"Who was the thief?\"","thief"),
  O("(통찰) 오다의 손을 본다.","(Insight) Watch Oda's hands.",ck="wis insight 13 hands thief"),
  O("(장부를 내민다) 「이 글씨를 아십니까?」","(Hold out the ledger's words) \"Do you know this handwriting?\"","truth",req="db_ledger|db_letter !db_oda_done"),
  O("「가 보겠습니다.」","\"We'll be going.\"","bye")]),
 N("again","오다가 물을 보고 서 있다. 「아직 울리는군요.」","Oda stands watching the water. \"It's still ringing.\"",[
  O("「도둑이 누구였습니까?」","\"Who was the thief?\"","thief"),
  O("「이 글씨를 아십니까?」","\"Do you know this handwriting?\"","truth",req="db_ledger|db_letter !db_oda_done"),
  O("「수문은 어떻게 엽니까?」","\"How do we open the gate?\"","ask",req="!db_lower_dry"),
  O("「다녀오겠습니다.」","\"We'll be back.\"","bye")]),
 N("ask","「둑마루에 감개가 있어요. 손잡이는 인양꾼들이 훔쳐 갔고. 남쪽 물가의 라스코 둔. 물을 빼면 아랫마을이 드러납니다. 종은 그 밑, 구덩이에 있어요. 하겐이 부은 종이지.」 그가 잠깐 말을 고른다. 「하겐을 보거든… 아니. 됐어요.」","\"There's a winch on the dam. The salvagers stole the crank, Lasko Dunn's people on the south shore. Drain the water and the lower village will show itself. The bell is below that, in the pit. Hagen cast it.\" The elder searches for a word. \"If you see Hagen... no. Never mind.\"",[
  O("「손잡이부터 찾겠습니다.」","\"We'll find the crank first.\"","bye",fx="flag:db_bell_heard flag:db_salvage_known")]),
 N("thief","「바엘 둔. 물가에서 고철을 줍던 사내였어요. 마을에서 내쫓았습니다. 겨울을 못 넘겼다고 들었고.」 말이 매끄럽다. 여러 번 해 본 말이다.","\"Bael Dunn. He picked scrap along the shore. We drove him out. I heard he didn't last the winter.\" It comes out smooth, like something said many times.",[
  O("「라스코 둔의 아버지군요.」","\"Lasko Dunn's father, then.\"","ask",fx="flag:db_salvage_known"),
  O("「가 보겠습니다.」","\"We'll be going.\"","bye")]),
 N("hands","오다는 도둑 이야기를 하는 동안 오른손으로 허공을 쥐었다 놓는다. 무언가를 돌리는 손이다. 본인은 모르는 것 같다.","While speaking of the thief, Oda's right hand closes on empty air and turns. It is the motion of working a crank. The elder doesn't seem to notice.",[
  O("「수문에 대해 더 아시는 것 같은데요.」","\"You seem to know more about that gate.\"","thief",fx="flag:db_oda_suspect")]),
 N("truth","오다는 오래 읽는다. 읽을 것은 한 줄뿐인데도. 「…종소리가 둑까지 왔어요. 계단에 선 아이들이 느려졌습니다. 하겐이 못 멈추면 다음은 여기 백서른 명이었어요. 물이 닿으면 종이 멎을 줄 알았습니다. 멎더군요.」 「쉰둘은 아직 아래 있었고요.」","Oda reads for a long time, though there is only one line. \"...The sound had reached the dam. The children on the steps were slowing. If Hagen couldn't stop it, the hundred and thirty up here were next. I thought the water would silence it. It did.\" A breath. \"The fifty-two were still down there.\"",[
  O("「마을에 직접 말하십시오. 당신 입으로.」","\"Tell the village. In your own words.\"",ck="cha persuasion 13 confess refuse",fx=""),
  O("「내가 말하겠습니다. 오늘.」","\"I'll tell them. Today.\"","expose"),
  O("「이 일은 덮겠습니다.」","\"This stays between us.\"","cover"),
  O("「생각해 보고 다시 오겠습니다.」","\"I need to think about this.\"","bye")]),
 N("confess","오다가 공고문 앞으로 걸어간다. 종이를 떼고, 뒤집어 벽에 댄다. 「바엘 둔은 아무것도 훔치지 않았다. 수문은 내가 닫았다.」 다 쓰고 나니 등 뒤에 사람들이 서 있다. 아무도 소리치지 않는다. 누군가 등불을 하나 더 가져온다.","Oda walks to the notice, tears it down and turns it over against the wall. \"Bael Dunn stole nothing. I closed the gate.\" By the time the last word is written, people are standing behind. No one shouts. Someone brings another lamp.",[
  O("「하겐에게도 전하겠습니다.」","\"We'll tell Hagen, too.\"",fx="flag:db_oda_done flag:db_oda_confessed xp:60 give:dam_keepers_boots end")]),
 N("refuse","「그러면 저 백서른 명은 십오 년 동안 무엇을 믿고 산 겁니까?」 오다는 고개를 젓는다. 「말하려거든 당신들이 하세요. 나는 못 합니다.」","\"And what have those hundred and thirty been living on for fifteen years?\" Oda shakes their head. \"If it must be said, you say it. I can't.\"",[
  O("「그럼 내가 말하지요.」","\"Then I will.\"","expose"),O("「이 일은 덮겠습니다.」","\"This stays between us.\"","cover"),O("지금은 물러난다.","Leave it for now.","bye")]),
 N("expose","물가에 사람들이 모인다. 장부의 한 줄을 읽는 데는 숨 한 번이면 된다. 오다는 변명하지 않는다. 집에 들어가 등불을 끄고, 작은 보퉁이 하나를 들고 나와 큰길로 걸어간다. 아무도 막지 않는다. 아무도 배웅하지 않는다.","People gather on the shore. It takes one breath to read a single line from a ledger. Oda makes no excuses. The elder goes inside, puts out the lamp, and comes back with one small bundle, then walks to the road. No one stops them. No one sees them off.",[
  O("떠나는 뒷모습을 본다.","Watch them go.",fx="flag:db_oda_done flag:db_oda_exposed flag:db_oda_left xp:60 end")]),
 N("cover","「…고맙다고는 하지 않겠어요.」 오다가 신발장에서 장화 한 켤레와 돈주머니를 꺼낸다. 「둑지기가 신던 겁니다. 내가 신던 거요.」 그날 밤에도 마을 사람들은 쉰둘을 센다.","\"...I won't say thank you.\" Oda takes a pair of boots and a purse from the cupboard. \"The dam-keeper's. Mine.\" That night, the village counts to fifty-two as it always has.",[
  O("받는다.","Take them.",fx="flag:db_oda_done flag:db_oda_covered give:dam_keepers_boots gold:90 xp:60 end")]),
 N("quiet","종이 멎은 뒤로 오다는 둑에 올라가지 않는다. 「조용하군요. 조용한 게 이렇게 큰 소리인 줄 몰랐어요.」","Since the bell stopped, Oda no longer goes up on the dam. \"It's quiet. I never knew how loud quiet could be.\"",[
  O("「이 글씨를 아십니까?」","\"Do you know this handwriting?\"","truth",req="db_ledger|db_letter !db_oda_done"),O("고개를 끄덕인다.","Nod.",fx="end")]),
 N("bye","오다는 다시 물을 본다. 입술이 움직인다. 수를 세고 있다.","Oda turns back to the water. The lips move. Counting.",fx="flag:db_met_oda")],
 note="종골 촌장. 수문을 닫은 사람 — 셋 중 하나(자백·폭로·덮음). 표정이 아니라 손으로 드러난다.",
 starts=[("db_hagen_done","quiet"),("db_met_oda","again")],
 after=[("leonic","「마을을 살리려고 마을을 묻었다. …우리 집에도 그런 장부가 있을 거야.」","\"Buried a village to save a village. ...My family has a ledger like that somewhere.\"","db_oda_done"),("tis","「거짓말치고는 착한 거짓말이었는데. 착해서 더 나쁘네.」","\"As lies go, it was a kind one. That's what makes it worse.\"","db_oda_covered")])
talk("db_renna",("베 짜는 레나","Renna the Weaver"),"friendly",[
 N("greet","베틀이 부두 끝에 나와 있다. 레나는 물을 보며 북을 던진다. 「물건 보러 왔어요, 이야기 들으러 왔어요? 둘 다 싸게 드려요.」","The loom stands at the end of the pier, and Renna throws the shuttle with their eyes on the water. \"Here for goods or for stories? I sell both cheap.\"",[
  O("「물건을 보여 주세요.」","\"Show me the goods.\"","shop"),
  O("「그날 밤 이야기를 듣고 싶습니다.」","\"Tell me about that night.\"","night"),
  O("(문패를 건넨다) 「종탑에 있던 것입니다.」","(Hand over the nameplates) \"These were in the bell tower.\"","plates",req="db_nameplates !db_plates_given"),
  O("「다음에 오지요.」","\"Another time.\"","bye")]),
 N("shop","「젖은 건 반값, 마른 건 제값.」","\"Half price if it's wet, full price if it's dry.\"",fx="shop:shop_stilts end"),
 N("night","「종이 안 멎던 밤요. 난 언덕으로 뛰었어요. 뒤를 한 번 돌아봤지. 둑 위에 등불이 하나 있더라고.」 북이 멈춘다. 「도둑은 등불 안 들고 다니잖아요? 십오 년 동안 그 생각을 했어요. 말은 안 했고.」","\"The night the bell wouldn't stop. I ran for the hill. I looked back once, and there was a lantern on the dam.\" The shuttle stops. \"Thieves don't carry lanterns, do they? Fifteen years I've been thinking that. I never said it.\"",[
  O("「왜 말하지 않았습니까?」","\"Why didn't you say so?\"","why"),O("「들려줘서 고맙습니다.」","\"Thank you for telling me.\"","bye",fx="flag:db_renna_witness")]),
 N("why","「말하면 누군지 알게 되잖아요. 알면 미워해야 하고. 여긴 백서른 명이 말뚝 위에 사는 데예요. 하나를 빼면 다 기울어요.」","\"Because then we'd know who. And once you know, you have to hate. A hundred and thirty of us live on stilts here. Pull one out and everything tilts.\"",[
  O("「기억해 두겠습니다.」","\"I'll remember that.\"","bye",fx="flag:db_renna_witness")]),
 N("plates","레나는 문패를 한 장씩 무릎에 올린다. 열두 번째에서 손이 멎는다. 뒤집어서 가슴에 댄다. 「…우리 집 거예요. 이거 찾으러 물에 세 번 들어갔는데.」 한참 뒤에 그가 베틀 밑에서 천에 싼 것을 꺼낸다. 「짜 두고 못 팔던 거예요. 가져가요.」","Renna lays the plates on their lap one by one. At the twelfth, the hands stop. They turn it over and hold it to their chest. \"...This one's ours. I went into the water three times looking for it.\" After a long while, Renna takes a wrapped bundle from under the loom. \"I wove these and could never sell them. Take them.\"",[
  O("받는다.","Take them.",fx="flag:db_plates_given give:potion_of_healing*2 give:elixir_of_fire_resistance xp:30 end")]),
 N("calm","레나가 베틀을 물가에서 안쪽으로 돌려놓았다. 「이제 등지고 앉아도 되겠더라고요.」","Renna has turned the loom away from the water. \"Turns out I can sit with my back to it now.\"",[
  O("「물건을 보여 주세요.」","\"Show me the goods.\"","shop"),O("(문패를 건넨다)","(Hand over the nameplates)","plates",req="db_nameplates !db_plates_given"),O("「잘 지내십시오.」","\"Be well.\"",fx="end")]),
 N("bye","북이 다시 오간다.","The shuttle starts up again.")],starts=[("db_bell_right|db_bell_broken","calm")],note="베 짜는 사람 겸 가게. 둑 위의 등불을 본 증인, 문패를 받는 사람.")
talk("db_pim",("뱃사공 핌","Pim the Ferrier"),"friendly",[
 N("greet","열두어 살쯤 된 아이가 부두에 매달려 물속을 들여다본다. 「들려요? 한 번씩 칠 때 간격이 똑같아요. 사람이 치는 거예요.」","A child of about twelve hangs over the pier, staring into the water. \"Hear that? The gaps between are always the same. A person's ringing it.\"",[
  O("「누가 친다고 생각해?」","\"Who do you think it is?\"","who"),
  O("「아래로 내려가는 길이 있니?」","\"Is there a way down?\"","way"),
  O("「인양꾼들은 어떤 사람들이야?」","\"What are the salvagers like?\"","lasko"),
  O("「조심해.」","\"Be careful.\"","bye")]),
 N("who","「하겐 할아버지요. 나는 못 봤는데 다들 그래요. 추를 떼러 내려갔다고. 떼러 간 사람이 왜 치겠어요? 못 떼서 그러는 거예요. 아직도 하고 있는 거예요.」","\"Old Hagen. I never met him, but everyone says he went down to pull the clapper out. So why would he be ringing it? Because he never got it out. He's still trying.\"",[
  O("「그럴지도 모르겠구나.」","\"You may be right.\"","greet2",fx="flag:db_bell_heard")]),
 N("way","「비밀인데요. 북서쪽 벼랑 위에 옛날 채석장이 있어요. 거기 돌 고리에 내가 밧줄을 매 놨어요. 종루까지 가요. 꼭대기에서 치면 아래서 대답해요. …대답만 하는 건 아니지만.」","\"It's a secret. There's an old quarry on the cliff to the northwest. I tied a rope to the stone ring up there, and it goes all the way to the belfry. If you ring from the top, they answer from below. ...They don't only answer, though.\"",[
  O("「부두에서 공방으로 가는 밧줄은?」","\"And the rope from the pier to the foundry?\"","greet2",fx="flag:db_pim_rope"),O("「위험한 짓이야.」","\"That's dangerous.\"","greet2",fx="flag:db_pim_rope")]),
 N("lasko","「라스코는 나쁜 사람 아니에요. 화난 사람이에요. 아버지가 도둑이라고 여기서 쫓겨났거든요. 수문 손잡이 가져간 것도 그래서예요. 물 빠지면 다 볼 거 아니냐고. 근데 막상 겁나서 못 돌려요. 궤짝에 넣어 놨어요. 그물 밑에.」","\"Lasko isn't bad, just angry. They threw his father out of here for a thief. That's why he took the crank. He says once the water's gone everyone will see. But he's too scared to turn it himself. It's in his locker. Under the nets.\"",[
  O("「고맙다. 큰 도움이 됐어.」","\"Thanks. That helps a lot.\"","greet2",fx="flag:db_salvage_known")]),
 N("greet2","핌은 발끝으로 물을 톡 찬다. 파문이 종소리 난 데로 간다.","Pim flicks the water with a toe. The ripple travels toward the place where the bell sounded.",[
  O("「누가 친다고 생각해?」","\"Who do you think is ringing it?\"","who",req="!db_bell_heard"),
  O("「아래로 내려가는 길이 있니?」","\"Is there a way down?\"","way"),
  O("「인양꾼들은 어떤 사람들이야?」","\"What are the salvagers like?\"","lasko"),
  O("「또 올게.」","\"I'll be back.\"","bye")]),
 N("bye","「물 빠지면 나도 부르세요. 노는 내가 잘 저어요.」","\"Call me when the water's gone. I'm good with an oar.\"")],note="뱃사공 아이(열두 살). 2막 하루장터·3막에 다시 나온다. 숨은 길 둘을 알려 준다.")
talk("db_lasko",("인양꾼 라스코 둔","Lasko Dunn, Salvager"),"indifferent",[
 N("greet","찢어진 깃발 아래 사내가 갈고리창을 무릎에 올려놓고 앉아 있다. 「마을에서 왔나? 손잡이 얘기면 돌아가. 저 물은 내가 연다. 때가 되면.」","A man sits beneath a torn flag, a gaff across his knees. \"From the village? If it's about the crank, go home. I'll be the one to open that water. When it's time.\"",[
  O("「그 때가 언제입니까?」","\"And when is that?\"","when"),
  O("「건진 것을 셋으로 나눕시다. 마을, 당신들, 우리.」","\"Split what comes up three ways. The village, you, us.\"",ck="cha persuasion 13 deal nodeal"),
  O("「당신 아버지는 아무것도 훔치지 않았습니다. 여기 적혀 있어요.」","\"Your father stole nothing. It's written here.\"","father",req="db_ledger|db_letter"),
  O("「손잡이를 60골드에 사겠습니다.」","\"I'll buy the crank for 60 gold.\"","buy",cost=60),
  O("(위협) 「내놓으시오.」","(Intimidation) \"Hand it over.\"",ck="cha intimidation 14 scared fight"),
  O("칼을 뽑는다.","Draw your weapon.","fight"),
  O("물러난다.","Step away.","bye")]),
 N("again","「또 왔군.」 라스코는 궤짝 쪽을 보지 않으려고 애쓴다. 그래서 어디 있는지 알 수 있다.","\"You again.\" Lasko tries hard not to look at the locker, which tells you exactly where it is.",[
  O("「당신 아버지는 아무것도 훔치지 않았습니다. 여기 적혀 있어요.」","\"Your father stole nothing. It's written here.\"","father",req="db_ledger|db_letter"),
  O("「손잡이를 60골드에 사겠습니다.」","\"I'll buy the crank for 60 gold.\"","buy",cost=60),
  O("칼을 뽑는다.","Draw your weapon.","fight"),O("물러난다.","Step away.","bye")]),
 N("when","「모르지. 석 달째 손잡이만 닦고 있어.」 그가 웃는데 소리가 없다. 「물이 빠지면 아버지가 도둑인지 아닌지 드러날 거 아냐. 아니면 좋겠지. 맞으면 어쩌고.」","\"Couldn't tell you. Three months I've done nothing but polish it.\" He laughs without a sound. \"Once the water's gone we'll know whether my father was a thief. I hope he wasn't. And if he was?\"",[
  O("「건진 것을 셋으로 나눕시다.」","\"Split what comes up three ways.\"",ck="cha persuasion 11 deal nodeal"),
  O("「당신 아버지는 아무것도 훔치지 않았습니다.」","\"Your father stole nothing.\"","father",req="db_ledger|db_letter"),O("물러난다.","Step away.","bye")]),
 N("deal","「셋이라. 우리 몫에 종은 넣지 마. 재수 없어.」 라스코가 그물 밑에서 쇠 손잡이를 꺼내 던진다. 「열거든 불러. 끌어 올릴 건 우리가 끌어 올릴 테니.」","\"Three ways. Leave the bell out of our share, it's bad luck.\" Lasko digs an iron crank out from under the nets and tosses it over. \"Call us when it's open. If there's hauling to be done, we'll haul.\"",[
  O("악수한다.","Shake on it.",fx="flag:db_handle flag:db_salvage_deal xp:45 give:salvagers_gaff end")]),
 N("nodeal","「마을 놈들 말투군. 나누자고 해 놓고 이름은 우리 이름만 적더라.」","\"You talk like the village. They say 'share', and then the only name they write down is ours.\"",fx="flag:db_lasko_met end"),
 N("father","라스코는 글을 천천히 읽는다. 입으로 한 글자씩 만들어 본다. 두 번째 읽을 때 갈고리창이 무릎에서 미끄러져 떨어진다. 아무도 줍지 않는다. 「…석 달을 닦았는데. 돌릴 수 있었네.」","Lasko reads slowly, shaping each word with his mouth. On the second pass the gaff slides from his knees and falls. No one picks it up. \"...Three months I polished it. I could have turned it all along.\"",[
  O("「손잡이를 주십시오. 같이 엽시다.」","\"Give me the crank. We'll open it together.\"",fx="flag:db_handle flag:db_lasko_cleared flag:db_salvage_deal xp:60 give:salvagers_gaff end")]),
 N("buy","「육십이라. 석 달 품삯은 되네.」 라스코는 돈을 세지 않는다. 손잡이를 건네는 손이 오히려 가벼워 보인다.","\"Sixty. That covers three months.\" Lasko doesn't count the coin. The hand that gives up the crank looks lighter for it.",[
  O("손잡이를 받는다.","Take the crank.",fx="flag:db_handle flag:db_salvage_bought xp:30 end")]),
 N("scared","잠수꾼 하나가 뒤로 물러선다. 라스코가 그걸 본다. 「…그래. 가져가. 대신 저 깃발은 건드리지 마.」","One of the divers takes a step back, and Lasko sees it. \"...Fine. Take it. But leave the flag alone.\"",[
  O("손잡이를 챙긴다.","Take the crank.",fx="flag:db_handle flag:db_salvage_cowed xp:45 end")]),
 N("fight","「그래. 마을에서 온 게 맞네.」 라스코가 일어선다. 물가의 잠수꾼들이 작살을 든다.","\"So you are from the village.\" Lasko gets to his feet. Along the shore, the divers lift their gaffs.",fx="hostile:salvagers flag:db_salvage_fight end"),
 N("sold","「정말 가져왔네.」 라스코의 배 위에 종이 누워 있다. 천으로 덮었는데도 가끔 운다. 「녹이면 이름이 안 남겠지. 그게 우리 장사야.」","\"You really brought it.\" The bell lies on Lasko's raft. Even under the canvas it hums now and then. \"Melt it down and no name stays on it. That's the trade.\"",[O("돌아선다.","Turn away.",fx="end")]),
 N("friend","깃발이 새것으로 바뀌었다. 글자는 그대로다. 둔. 「오다가 뭐라든 상관없어. 물 빠진 데서 아버지 갈고리를 찾았거든. 수문 옆이 아니라 아이들 있던 문간에서.」","The flag is new, though the name on it is the same. Dunn. \"I don't care what Oda says. We found my father's gaff when the water went down. Not by the gate. In the doorway where the children were.\"",[
  O("「좋은 사람이었군요.」","\"He was a good man.\"",fx="end")]),
 N("after","「손잡이도 없는데 볼일이 남았나?」 라스코가 그물을 턴다.","\"The crank's gone. What else do you want?\" Lasko shakes out a net.",[
  O("「당신 아버지 일입니다.」 (글을 보여 준다)","\"It's about your father.\" (Show the writing)","father2",req="db_ledger|db_letter !db_lasko_cleared"),O("돌아선다.","Turn away.",fx="end")]),
 N("father2","라스코는 두 번 읽고, 종이를 접어 돌려준다. 깃발을 내려 이름 있는 데를 소매로 닦고 다시 올린다.","Lasko reads it twice, folds it and hands it back. He lowers the flag, wipes the name with his sleeve and raises it again.",fx="flag:db_lasko_cleared xp:30 give:salvagers_gaff end"),
 N("bye","라스코는 다시 창끝을 간다.","Lasko goes back to whetting the gaff.",fx="flag:db_lasko_met")],
 starts=[("db_bell_sold","sold"),("db_lasko_cleared","friend"),("db_handle","after"),("db_lasko_met","again")],
 note="인양꾼 두목 — 아버지가 누명을 썼다. 협상·증거·돈·위협·싸움(훔치기는 궤짝 조사).",
 after=[("sayra","「깃발 하나 지키겠다고 석 달을 앉아 있었군. …이해는 해.」","\"Three months sitting there to guard one flag. ...I understand it.\"","db_lasko_cleared")])
talk("db_diver",("인양꾼","Salvager"),"indifferent",[N("a","「물 밑에서 손을 잡혔어. 놓아 달라니까 놓아 주더라고. 그게 더 무서워.」","\"Something took my hand down there. I asked it to let go, and it did. That's worse.\"",[O("지나간다.","Move on.",fx="end")]),
 N("b","「라스코가 요즘 밥을 먹어. 석 달 만이야.」","\"Lasko's eating again. First time in three months.\"",[O("지나간다.","Move on.",fx="end")])],starts=[("db_lasko_cleared|db_salvage_deal","b")])
talk("db_folk",("종골 사람","Bellhollow Villager"),"indifferent",[
 N("a","「쉰둘 세고 나면 자도 돼요. 여긴 그래요.」","\"Once you've counted to fifty-two, you're allowed to sleep. That's how it is here.\"",[O("「쉰둘이 누굽니까?」","\"Who are the fifty-two?\"","a2"),O("지나간다.","Move on.",fx="end")]),
 N("a2","「아래 있는 사람들요. 이름을 부르면 울까 봐 수로 세요.」","\"The ones below. We're afraid we'll cry if we say the names, so we count.\"",[O("고개를 끄덕인다.","Nod.",fx="flag:db_bell_heard end")]),
 N("b","「어제는 아무도 안 셌어요. 자다가 깼는데 조용해서. 다시 잤어요.」","\"No one counted last night. I woke up and it was quiet. So I went back to sleep.\"",[O("「잘됐군요.」","\"I'm glad.\"",fx="end")]),
 N("c","「오다가 갔어요. 욕하려고 밤새 말을 골랐는데, 아침에 보니 없네요. 말만 남았어요.」","\"Oda's gone. I stayed up all night choosing what to call them, and in the morning they weren't there. Now I'm just stuck with the words.\"",[O("지나간다.","Move on.",fx="end")])],
 starts=[("db_oda_exposed","c"),("db_bell_right|db_bell_broken","b")])
talk("db_hagen",("물에 묻힌 종장이 하겐","Hagen Rote, the Drowned Bellfounder"),"hostile",[
 N("greet","구덩이 바닥에 기울어진 종이 있다. 물에 불은 노인이 두 손으로 추를 붙들고 당긴다. 놓칠 때마다 종이 운다. 십오 년째 그러고 있다. 「…오다? 수문, 아직인가? 조금만. 조금만 더 붙들어.」","A great bell lies tilted at the bottom of the pit. An old man, swollen with water, grips the clapper in both hands and pulls. Each time it slips, the bell rings. He has been at it for fifteen years. \"...Oda? The gate, is it holding? A little longer. Hold it a little longer.\"",[
  O("「오다가 마을에 제 입으로 말했습니다. 수문을 닫은 건 자기라고.」","\"Oda told the village with their own mouth. Oda closed the gate.\"","peace",req="db_oda_confessed"),
  O("(편지를 읽어 준다) 「답장이 있습니다. '미안해요.'」","(Read the letter) \"There's an answer. 'I'm sorry.'\"",ck="cha persuasion 13 peace rage",req="db_letter !db_oda_confessed"),
  O("(종교) 하루 닫는 말을 왼다.","(Religion) Speak the words that close the day.",ck="int religion 14 peace rage"),
  O("「백서른 명이 살았습니다. 당신이 시간을 번 겁니다.」","\"A hundred and thirty lived. You bought them the time.\"",ck="wis insight 14 peace rage",req="db_doorways"),
  O("함께 추를 붙든다.","Take hold of the clapper beside him.","pull"),
  O("「비켜라, 망자여.」","\"Stand aside, dead man.\"","rage")]),
 N("pull","쇠가 얼음처럼 차다. 둘이 당기자 추가 한 뼘 움직인다. 노인이 처음으로 당신을 본다. 오다가 아니라는 것을 안다. 「…그럼, 오다는? 물은? 저 물은 누가—」 그가 천장을 본다. 물이 있던 자리를 본다.","The iron is cold as ice. With two of you pulling, the clapper shifts a hand's breadth. For the first time the old man looks at you, and sees that you aren't Oda. \"...Then where is Oda? The water. Who let in the—\" He looks up at where the water used to be.",[
  O("「오다가 닫았습니다. 백서른 명을 살리려고.」","\"Oda closed it. To save a hundred and thirty.\"",ck="cha persuasion 12 peace rage"),O("아무 말도 하지 않는다.","Say nothing.","rage")]),
 N("peace","노인의 손이 추에서 떨어진다. 손가락이 펴지는 데 오래 걸린다. 「…그럼 다 올라갔나.」 대답을 기다리지 않는다. 구덩이 안에 서 있던 이들이 하나씩 앉는다. 하겐은 마지막에 앉는다. 종에 등을 대고, 일을 마친 사람처럼.","His hands come away from the clapper. The fingers take a long time to open. \"...Then everyone's up?\" He doesn't wait for an answer. One by one, those standing in the pit sit down. Hagen is the last, his back against the bell, like a man who has finished his work.",[
  O("눈을 감겨 준다.","Close his eyes.",fx="pacify:db_pit flag:db_hagen_rests flag:db_hagen_done xp:110 end")]),
 N("rage","「거짓말. 수문은 아직 열려 있어. 아직 시간이 있어!」 추가 벽을 친다. 물이 없는 구덩이에 물소리가 찬다. 망자들이 고개를 든다.","\"Liar. The gate's still open. There's still time!\" The clapper slams the wall, and the dry pit fills with the sound of water. The drowned lift their heads.",fx="hostile:db_pit end")],
 note="보스. 증거나 말로 재우거나 싸운다. 바닥의 종이 그의 십오 년이다.",on_enter={"map":R1,"zone":"bell_pit","npc":"hagen_rote","requires":["!db_hagen_done"]},
 after=[("torvan","「일을 끝내지 못한 대장장이만큼 무거운 망령도 없지.」","\"No ghost is heavier than a smith with a job unfinished.\"","db_hagen_rests"),("bruna","「앉아서 잠든 거예요. 오늘은 아무도 깨우지 마요.」","\"He's only sleeping sitting up. Nobody wake him today.\"","db_hagen_rests")])
talk("db_pim_bell",("뱃사공 핌","Pim the Ferrier"),"friendly",[
 N("greet","핌이 노를 지팡이처럼 짚고 내려와 있다. 종 앞에 쪼그리고 앉는다. 「안에 이름이 있어요. 거꾸로 부어서 안쪽에 새긴 거예요. '하루 닫음.' 이거, 어떻게 할 거예요?」","Pim has come down, leaning on an oar like a staff, and squats before the bell. \"There are words inside. They cut them backwards so they'd come out right when it was poured. 'The day is closed.' What are you going to do with it?\"",[
  O("바로 세워 한 번 울린다. 쉰둘을 위해서.","Set it upright and ring it once. For the fifty-two.","right"),
  O("깨뜨린다. 다시는 울리지 않게.","Break it, so it never rings again.","broken"),
  O("라스코에게 넘긴다. 청동값은 제대로 받는다.","Hand it over to Lasko, at a fair price for the bronze.","sell",req="db_salvage_deal|db_salvage_bought|db_salvage_cowed"),
  O("좀 더 생각한다.","Think it over.",fx="end")]),
 N("right","밧줄을 걸고 다 같이 당긴다. 종이 천천히 일어선다. 핌이 노 끝으로 친다. 딱 한 번. 소리는 둑을 넘어 골짜기 아래까지 간다. 아무도 느려지지 않는다. 위에서 사람들이 문패를 들고 내려오기 시작한다. 이름을 부르면서.","Ropes are thrown and everyone pulls. Slowly the bell stands. Pim strikes it with the oar, exactly once. The sound goes over the dam and all the way down the valley. No one slows. From above, people begin to come down with nameplates in their hands. This time they are calling the names.",[
  O("이름을 듣는다.","Listen to the names.",fx="flag:db_bell_right give:evening_bell_pendant xp:75 end")]),
 N("broken","세 번째 망치질에 금이 간다. 다섯 번째에 종이 갈라진다. 소리는 나지 않는다. 핌이 조각 하나를 주워 주머니에 넣고, 바닥에 떨어진 추를 발로 민다. 「이건 가져가요. 하겐 할아버지가 십오 년 동안 떼려던 거잖아요. 드디어 뗐네요.」","It cracks on the third blow and splits on the fifth, and makes no sound at all. Pim pockets one shard and nudges the fallen clapper with a foot. \"You take that. Old Hagen spent fifteen years trying to get it out. It's finally out.\"",[
  O("종추를 집어 든다.","Pick up the clapper.",fx="flag:db_bell_broken give:clapper_maul xp:75 end")]),
 N("sell","인양꾼들이 도르래를 메고 내려온다. 종을 천으로 싸고, 이름이 새겨진 안쪽부터 묶는다. 핌은 끝까지 보고 있다가 노를 어깨에 메고 먼저 올라간다. 인사는 하지 않는다. 이틀 뒤 말뚝마을은 비고, 그 자리에 인양꾼 장이 선다.","The salvagers come down with a block and tackle. They wrap the bell, tying off the side with the words first. Pim watches to the end, then shoulders the oar and goes up ahead of you without a goodbye. Two days later the stilt village stands empty, and the salvagers hold their market there.",[
  O("돈을 받는다.","Take the money.",fx="flag:db_bell_sold gold:260 give:bell_dust*3 xp:75 end")])],
 note="종의 앞날 셋 — 마을의 두 상태가 갈린다.",
 after=[("iren","「끝난 일을 끝났다고 말해 주는 소리였구나.」","\"So it was a sound for telling the finished that they are finished.\"","db_bell_right"),("orso","「파는 건 그렇다 쳐. 애 앞에서 팔 건 아니었어.」","\"Selling it is one thing. Not in front of the kid.\"","db_bell_sold")])
talk("db_pim_after",("뱃사공 핌","Pim the Ferrier"),"friendly",[
 N("a","「나 떠나요. 물이 없으니까 뱃사공도 없잖아요. 동쪽에 시간을 파는 장이 있대요. 거긴 심부름꾼이 필요하대요.」 핌이 노를 내민다. 「이건 마을에 두고 갈 거예요. 돌아올 거니까.」","\"I'm leaving. No water, no ferrier. They say there's a market to the east that sells time. They need runners.\" Pim holds up the oar. \"I'm leaving this here. Because I'm coming back.\"",[
  O("「길 조심해.」","\"Mind the road.\"","b"),O("「거긴 위험한 곳이야.」","\"That's a dangerous place.\"","b")]),
 N("b","「쉰둘까지 셀 줄 알잖아요. 웬만한 건 다 셀 수 있어요.」","\"I can count to fifty-two. I can count most things.\"",[O("손을 흔든다.","Wave.",fx="flag:db_pim_leaves end")])],note="핌은 2막 하루장터로 간다(db_pim_leaves).")
# ── 퀘스트 ──
book(R1,"quests",[
 quest("sq_bell_below",("물 밑의 종","The Bell Below"),("종골의 아랫마을은 십오 년 전에 잠겼다. 물 밑에서 아직 종이 울린다.","The lower village of Bellhollow drowned fifteen years ago. A bell still rings beneath the water."),["flag db_bell_heard","map drowned_bells & flag db_met_oda"],[
  ("heard","flag db_bell_heard","물 밑의 종소리를 들었다. 둑의 수문을 열면 아랫마을이 드러난다.","We heard the bell beneath the water. Opening the sluice on the dam will bare the lower village."),
  ("rope","flag db_pim_rope | tag db_pim_rope","북서 채석장의 밧줄이 종루로 이어진다. 물을 빼지 않아도 위에서 들어갈 수 있다.","The rope from the old quarry leads to the belfry. There's a way in from above without draining the water."),
  ("dry","flag db_lower_dry","아랫마을의 물이 빠졌다. 종 구덩이는 아직 잠겨 있다. 물길은 공방 지하로 이어진다.","The lower village is drained. The bell pit is still flooded. Its culvert runs from the foundry cellar."),
  ("order","flag db_vault_open","조율종 넷을 차례대로 울려 공방 지하의 금고를 열었다.","We rang the four tuning bells in order and opened the vault beneath the foundry."),
  ("held","flag db_tower_held","종루에서 종을 울리고 물속의 것들을 버텨 냈다.","We rang the bell from the belfry and held against what came."),
  ("pit","flag db_pit_dry","종 구덩이의 물이 빠졌다.","The bell pit is drained."),
  ("rests","flag db_hagen_rests","하겐이 종에 등을 대고 잠들었다. 싸우지 않았다.","Hagen fell asleep with his back to the bell. There was no fight."),
  ("fought","flag db_hagen_done & !flag db_hagen_rests","하겐을 쓰러뜨렸다. 종은 멎었다.","We struck Hagen down. The bell has stopped."),
  ("right","flag db_bell_right","종을 바로 세워 한 번 울렸다. 마을 사람들이 쉰둘의 이름을 불렀다.","We righted the bell and rang it once. The village called out fifty-two names.",1),
  ("broken","flag db_bell_broken","종을 깨뜨렸다. 하겐이 떼려던 추를 가져왔다.","We broke the bell and carried off the clapper Hagen had tried to pull.",1),
  ("sold","flag db_bell_sold","종을 인양꾼에게 넘겼다. 말뚝마을은 비었다.","We sold the bell to the salvagers. The stilt village stands empty.",1)]),
 quest("sq_who_closed",("수문을 닫은 손","The Hand on the Gate"),("도둑이 수문을 망가뜨렸다고들 한다. 앞뒤가 맞지 않는다.","They say a thief broke the sluice. It doesn't add up."),["tag db_ledger","tag db_letter","flag db_renna_witness","flag db_oda_suspect","flag db_oda_done"],[
  ("hands","flag db_oda_suspect","촌장 오다는 도둑 이야기를 하며 감개 돌리는 손짓을 한다.","The elder's hand turns an invisible crank whenever the thief is mentioned."),
  ("lantern","flag db_renna_witness","레나가 그날 밤 둑 위의 등불을 보았다.","Renna saw a lantern on the dam that night."),
  ("ledger","tag db_ledger","수문 장부의 마지막 줄 「저녁 종 뒤. 닫음.」 촌장의 글씨다.","The last line of the sluice ledger, \"After the evening bell. Closed,\" is in the elder's hand."),
  ("letter","tag db_letter","하겐은 오다에게 우리가 올라올 때까지 수문을 붙들어 달라고 썼다. 뒷면의 답은 「미안해요」였다.","Hagen asked Oda to hold the gate until they came up. The answer on the back was \"I'm sorry.\""),
  ("confessed","flag db_oda_confessed","오다가 제 손으로 공고문을 고쳐 썼다.","Oda rewrote the notice in their own hand.",1),
  ("exposed","flag db_oda_exposed","마을에 알렸다. 오다는 보퉁이 하나를 들고 떠났다.","We told the village. Oda left with a single bundle.",1),
  ("covered","flag db_oda_covered","덮어 두었다. 종골은 여전히 도둑을 미워한다.","We buried it. Bellhollow still hates its thief.",1),
  ("dead_oda","flag dead_oda_belm","오다가 죽었다. 그날 밤 수문을 닫은 손이 누구였는지 제 입으로 말할 사람은 이제 없다.","Oda is dead. No one is left who could say, in their own words, whose hand closed the gate that night.","fail")]),
 quest("sq_salvage",("건져 올린 몫","The Salvagers' Share"),("수문 감개의 손잡이를 남쪽 물가의 인양꾼들이 가져갔다.","The salvagers on the south shore took the crank of the sluice winch."),["flag db_salvage_known","tag db_notice","flag db_lasko_met","flag db_handle","tag db_handle","flag db_salvage_fight"],[
  ("dunn","tag db_notice","마을은 바엘 둔이 수문을 망가뜨렸다고 한다. 라스코 둔은 그의 아들이다.","The village blames Bael Dunn for the gate. Lasko Dunn is his child."),
  ("handle","flag db_handle | tag db_handle","수문 손잡이를 손에 넣었다.","We have the crank."),
  ("fought","flag db_salvage_fight","인양꾼들과 싸웠다.","It came to blows with the salvagers."),
  ("cleared","flag db_lasko_cleared","라스코에게 아버지의 누명을 벗겨 주었다. 인양꾼들은 이제 이웃이다.","We cleared the name of Lasko's father. The salvagers are neighbors now.",1),
  ("dealt","flag db_lower_dry & flag db_salvage_deal","몫을 나누기로 했다. 인양꾼들이 아랫마을에서 짐을 끌어 올린다.","We agreed on shares. The salvagers are hauling goods out of the lower village.",1),
  ("dead","flag db_lasko_dead","라스코 둔이 죽었다. 깃발은 그대로 걸려 있다.","Lasko Dunn is dead. The flag still hangs.",1),
  ("done","flag db_lower_dry","손잡이가 감개에 맞았다. 물이 빠졌다.","The crank fit the winch, and the water went out.",1)])],"종골 서브퀘스트 셋")
# ── 조우 ──
book(R1,"encounters",[
 {"id":"db_street","map":R1,"zone":"lower_town","source":"original","waves":[{"round":3,"min":"normal","caller":"drowned_4","sign":T("손종 소리에 문간의 물웅덩이가 흔들린다","The puddles in the doorways shiver at the hand bell"),"text":T("문간에서 하나가 더 걸어 나온다","One more steps out of a doorway"),"foes":[{"monster":"drowned_villager","cell":[27,51]}]},
   {"round":3,"min":"hard","caller":"drowned_4","sign":T("손종 소리에 문간의 물웅덩이가 흔들린다","The puddles in the doorways shiver at the hand bell"),"text":T("종탑 쪽에서도 하나가 온다","Another comes from the tower side"),"foes":[{"monster":"drowned_villager","cell":[29,42]}]}]},
 {"id":"db_salvage","map":R1,"zone":"salvage","source":"original","spoils":[{"on":"lasko","item":"salvagers_gaff","count":1}]},
 {"id":"db_belfry","map":R1,"zone":"belfry","source":"original","waves":[{"round":2,"min":"normal","sign":T("계단 밑에서 젖은 발소리가 더 올라온다","More wet footsteps on the stairs below"),"text":T("둘이 더 올라온다","Two more reach the top"),"foes":[{"monster":"drowned_villager","cell":[215,3]},{"monster":"drowned_villager","cell":[214,3]}]},
   {"round":3,"min":"normal","sign":T("계단 밑에서 젖은 발소리가 더 올라온다","More wet footsteps on the stairs below"),"text":T("종 울리는 망자가 올라온다","A knell-ringer reaches the top"),"foes":[{"monster":"bell_crier","cell":[214,4]}]}]},
 {"id":"db_pit","map":R1,"zone":"bell_pit","source":"original"}],"종골 조우 보탬 — 증원·전리품")
