"""한낮 수도원 콘텐츠(월드 확장 R6): 몬스터·아이템·대화·퀘스트·조우·상점. `python3 tools/maps/noonhold_story.py`"""
from content import *
R6="noonhold"
# ── 몬스터 ──
MONK={"skin":"#c09070","hair":"#4a3020","tunic":"#d8c48a","outfit_parts":["stole"],"accent":"#f0e0a8","accent2":"#a8742a"}
monster("noon_warden","priest_acolyte",("한낮의 파수 수사","Noon Warden"),"자체(한낮 수도원). 바탕 SRD 사제 시종 — CR 1로 올린 창잡이. 창끝의 빛은 광휘.",{**MONK,"armor":"chain_shirt","weapon":"spear"},drop=("spellcasting",),
 cr=1,xp=200,level=3,xp_category="combatant",ac=14,hp=24,abilities={"str":15,"dex":11,"con":14,"int":10,"wis":13,"cha":10},saves={"str":2,"dex":0,"con":2,"int":0,"wis":1,"cha":0},
 actions=[atk("sun_spear","해받이 창","Sun Spear",4,"1d8+2 piercing, 1d4 radiant",reach=2)],ai={"style":"melee","role":"defender"})
monster("noon_acolyte","priest_acolyte",("한낮의 수사","Brother of the Noon"),"자체(한낮 수도원). 바탕 SRD 사제 시종 — CR 1/2. 손거울로 광휘를 쏘고 동료를 북돋운다.",{**MONK,"weapon":"mace","hair_style":"hair_short"},
 cr=0.5,xp=100,level=2,ac=12,hp=17,actions=[atk("mace","철퇴","Mace",4,"1d6+2 bludgeoning"),atk("hand_mirror","손거울","Hand Mirror",4,"2d6 radiant","ranged",1,10)])
monster("abbot_harun","priest",("원장 하룬 벨","Harun Vell, the Abbot"),"자체 보스(한낮 수도원, 4레벨 넷). 정오의 빛줄기는 직선 민첩 내성에 실명. 벽의 거울을 하나 돌릴 때마다 철퇴와 달군 빛의 광휘 주사위가 하나씩 준다. 전설적 행동 1.",
 {"skin":"#c49a7a","hair":"#8a6a3a","hair_style":"hair_swept","beard":"beard_short","tunic":"#e8d8a0","outfit_parts":["stole","tabard"],"accent":"#f8ecb8","accent2":"#c88a3a","weapon":"mace","cloak":"cloak_of_protection","cloak_color":"#d8b04a"},drop=("spellcasting",),
 cr=4,xp=1100,level=6,xp_category="miniboss",ac=15,hp=74,abilities={"str":16,"dex":11,"con":15,"int":13,"wis":17,"cha":16},saves={"str":3,"dex":0,"con":4,"int":1,"wis":5,"cha":5},
 actions=[atk("noon_mace","정오의 철퇴","Noon Mace",6,"1d6+3 bludgeoning, 2d6 radiant"),atk("noon_brand","달군 빛","Searing Light",6,"1d6 fire, 2d6 radiant","ranged",1,12),
  burst("noon_ray","정오의 빛줄기","Ray of the Last Noon","dex",13,"4d6 radiant",{"shape":"line","length_tiles":10,"width_tiles":1},10,"5-6",[{"type":"apply_condition","id":"blinded","turns":1}])],
 multiattack={"count":2,"actions":["noon_mace","noon_brand"]},legendary={"count":1,"actions":["noon_mace","noon_brand"]},ai={"style":"skirmisher"})
monster("ash_pilgrim","zombie",("재가 된 순례자","Ash Pilgrim"),"자체(한낮 수도원). 바탕 SRD 좀비 — CR 1. 손이 하나 없다. 화염 면역, 광휘 취약, 빛 속에서는 불리하다(빛 민감 — 거울로 빛을 들이면 약해진다).",
 {"skin":"#8a8680","hair":"#5a5650","tunic":"#6a6660","eye_color":"#ffb060","eye_doll":{"white":False},"hunch":12,"arms_forward":True,"body_mul":{"waist":0.85},"anatomy":{"skull":"gaunt","hands":"claw","body":["wounds"],"stance":{"crouch":8,"arms":8}}},drop=("traits","multiattack"),
 cr=1,xp=200,level=3,xp_category="combatant",ac=11,hp=26,speed_tiles=5,actions=[atk("cinder_grip","불씨 움켜쥠","Cinder Grip",4,"1d8+2 bludgeoning, 1d4 fire"),burst("ash_cough","재 토하기","Ash Cough","con",12,"2d4 fire",{"shape":"cone","length_tiles":2},2,"6",[{"type":"apply_condition","id":"blinded","turns":1}])],
 traits=[{"id":"light_sensitivity","name":T("빛 민감","Light Sensitivity")}],immunities=["fire","poison"],condition_immunities=["poisoned"],vulnerabilities=["radiant"],senses={"darkvision_tiles":12},ai={"style":"melee"})
monster("noonhold_wyvern","wyvern",("벼랑의 푸른 어미","The Blue Mother of the Cliff"),"자체 우두머리(한낮 수도원, 4레벨 넷). 바탕 SRD 와이번 — CR 5로 낮춤. 전설적 행동 1. 날갯짓은 두 칸 밀친다(근력 14): 낭떠러지를 등지지 말 것. 배의 상처 때문에 알을 잃은 뒤로 더 사납다. 비행은 생략.",
 {"body":"quad","front_legs":"none","skin":"#4a6a8a","skin2":"#a8b8b0","hair":"#2e4660","extras":["wings","spines","fangs"],"shape":{"len":24,"girth":6,"leg":13,"neck":14,"neck_tilt":55,"head_r":4.8,"snout":6.6,"tail":25,"wing":32},"horn_color":"#d8d0b8","eye_color":"#f0c040","skin_kind":"leather","anatomy":{"skull":"dragon","feet":"claw","tail":"spike","body":["scutes"]}},drop=("traits",),
 cr=5,xp=1800,level=6,xp_category="miniboss",proficiency_bonus=3,ac=14,hp=126,abilities={"str":18,"dex":12,"con":15,"int":5,"wis":13,"cha":7},saves={"str":4,"dex":1,"con":2,"int":-3,"wis":1,"cha":-2},
 actions=[atk("bite","물기","Bite",7,"2d8+4 piercing"),atk("sting","독침","Sting",7,"1d8+4 piercing, 4d6 poison",reach=2),
  burst("wing_gale","벼랑 날갯짓","Cliff Gale","str",14,"3d6 bludgeoning",{"shape":"cone","length_tiles":4},4,"5-6",[{"type":"push","tiles":2}])],multiattack={"count":2,"actions":["bite","sting"]},legendary={"count":1,"actions":["sting"]},ai={"style":"melee"})
# ── 아이템 ──
SP=lambda i,r="long",n=1:{"id":i,"recharge":r,"uses":n}
book(R6,"items",[
 item("supper_mace",("저녁밥 전곤","The Supper Mace"),"magic","rare",330,"steel_relic","철퇴 +1, 타격에 광휘 1d4. 치유의 기도(생명의 말)를 짧은 휴식마다 1회. 옛 원장이 저녁밥 종을 치던 방망이.",1.8,slot="weapon",base="mace",bonus=1,equip={"on_hit":[{"type":"damage","dice":"1d4","damage_type":"radiant"}],"spells":[SP("healing_word","short")]}),
 item("shard_of_noon",("깨진 정오","Shard of Noon"),"magic","rare",330,"mithril_dagger","단검 +1, 타격에 광휘 1d6. 정오의 거울을 깨뜨린 조각.",0.4,"glass",slot="weapon",base="dagger",bonus=1,equip={"on_hit":[{"type":"damage","dice":"1d6","damage_type":"radiant"}]}),
 item("abbots_sun_gloves",("원장의 볕 장갑","The Abbot's Sun Gloves"),"magic","rare",300,"tomb_gauntlets","무기 타격에 화염 1d4, 타오르는 광선을 긴 휴식마다 1회. 하룬과 손잡은 값.",0.2,"leather",slot="hands",equip={"on_weapon_hit":[{"type":"damage","dice":"1d4","damage_type":"fire"}],"spells":[SP("scorching_ray")]}),
 item("blue_scale_cloak",("푸른 비늘 망토","Blue-Scale Cloak"),"magic","rare",300,"wyvern_cloak","독 저항, AC +1. 게르트가 벼랑의 어미 비늘로 지었다.",1.2,"leather",slot="cloak",equip={"ac":1,"grants":{"resistances":["poison"]}}),
 item("wing_charm",("날개의 부적","Charm of the Wing"),"magic","rare",280,"beast_bone_amulet","깃털 낙하를 짧은 휴식마다 1회, 근력 내성 +1. 와이번이 알 곁에 두고 간 앞니.",0.1,"bone",slot="amulet",equip={"spells":[SP("feather_fall","short")],"modifiers":[{"type":"modify","stat":"saving_throw_flat","ability":"str","add":1}]}),
 item("thousand_step_sandals",("천 계단 샌들","Thousand-Step Sandals"),"magic","uncommon",90,"leather_boots","이동 +1칸, 운동 +1. 헤스타가 욜 몫으로 지어 둔 것.",0.4,"leather",slot="feet",equip={"modifiers":[{"type":"modify","stat":"speed","add":1}],"skill_bonus":{"athletics":1}}),
 item("noon_lens",("해를 세 든 렌즈","The Rented Sun"),"magic","rare",310,"sun_disc","햇빛(주문)을 긴 휴식마다 1회, 지각 +1. 일곱 거울을 하루의 차례대로 맞춘 상.",0.2,"glass",slot="amulet",equip={"spells":[SP("daylight")],"skill_bonus":{"perception":1}}),
 item("noon_salve",("정오의 연고","Noon Salve"),"potion","uncommon",28,"mine_moss_salve","3d4+3 회복, 중독·실명·겁먹음을 푼다. 수사들이 덴 데 바르던 것.",0.1,"glass",effects=[{"type":"heal","dice":"3d4+3"},{"type":"remove_condition","ids":["poisoned","blinded","frightened"]}],drink_cost="bonus_action",feed_cost="action",throwable=True),
 item("ash_glass_beads",("재 유리구슬","Ash-Glass Beads"),"gear","uncommon",26,"quartz_ring","던지기: 반경 1칸, 건강 DC 13 실패 시 광휘 1d8과 실명 1턴. 반지가 녹아 굳은 유리다.",0.1,"glass",use={"throw":{"radius":1,"save":"con","dc":13,"fail":[{"type":"damage","dice":"1d8","damage_type":"radiant"},{"type":"apply_condition","id":"blinded","turns":1}]}}),
],"한낮 수도원(월드 확장 R6) 아이템 — tools/maps/noonhold_story.py가 굽는다. 값·수치는 같은 희귀도의 기존 마법 물품에 맞춤.")
book(R6,"shops",[{"id":"shop_eaves","shelf":[{"bag": "bag_snack", "count": 3}, {"bag": "bag_scroll_1", "count": 3}],"community":"eaves","name":T("처마 밑 보따리","The Bundle Under the Eaves"),"source":"original","stock":[{"item":i,"count":n} for i,n in(("potion_of_healing",3),("noon_salve",1),("white_bread",4),("supply_pack",1),("antidote",2),("ash_glass_beads",1),("oil_flask",2))],"gold":280,"magic":{"count":3,"rarity_by_level":{"1":["common","uncommon"],"5":["uncommon","rare"]}}}],"순례자 처마 가게")
DONE="nh_mirrors_dark|nh_mirror_broken"
# ── 대화 ──
talk("nh_hesta",("헤스타 하른","Hesta Harn"),"friendly",[
 N("greet","젊은 여자가 샌들을 깁고 있다. 한 켤레는 다 됐고, 한 켤레는 끈이 없다. 「올라가시려고요? 그럼 부탁 하나만요. 욜 하른이라는 사람이 있나 봐 주세요. 엿새 전에 올라갔어요. 손등에 그 해가 있어요. 정오에 태우면 없어진대서요.」","A young woman is mending sandals. One pair is finished. The other has no straps yet. \"Are you going up? Then let me ask one thing. See if there's a man called Yol Harn. He went up six days ago. He has that sun on his hand, and they told him noon would burn it off.\"",[
  O("「내려온 사람이 있습니까?」","\"Has anyone come back down?\"","down"),
  O("(손등을 보인다) 「이 표식 말입니까?」","(Show your hand) \"This mark?\"","mark"),
  O("「찾아보겠습니다.」","\"We'll look for him.\"","bye",fx="flag:nh_hesta_met")]),
 N("down","「노나 말로는 다들 산 너머로 내려간대요. 나은 사람은 좋은 데로 간다고.」 헤스타가 바늘을 멈춘다. 「근데 신발은 왜 두고 가요?」","\"Nona says they all go down the far side. The cured go on to better places.\" Hesta's needle stops. \"Then why do they leave their shoes?\"",[
  O("「찾아보겠습니다.」","\"We'll look for him.\"","bye",fx="flag:nh_hesta_met")]),
 N("mark","헤스타가 당신 손을 잡고 엄지로 표식을 문질러 본다. 지워지는지 보는 것이다. 「욜은 밤마다 이걸 씻었어요. 피가 나도록요. 나는 있어도 괜찮댔는데, 자기가 안 괜찮대요.」","Hesta takes your hand and rubs the mark with a thumb, to see if it will come off. \"Yol washed his every night until it bled. I told him I didn't mind it. He said he did.\"",[
  O("「찾아보겠습니다.」","\"We'll look for him.\"","bye",fx="flag:nh_hesta_met")]),
 N("again","끈 없는 샌들은 아직 그대로다. 「…있어요?」","The sandals still have no straps. \"...Is he there?\"",[
  O("「참회방에 있습니다. 살아 있어요.」","\"He's in the penance room. He's alive.\"","alive",req="nh_yol_met !nh_yol_free"),
  O("「아직 찾는 중입니다.」","\"We're still looking.\"","bye")]),
 N("alive","헤스타가 일어섰다가, 다시 앉는다. 「그럼 됐어요. 살아 있으면 돼요. 내가 못 올라가는 건 아시죠? 내가 가면 안 내려올 사람이라서 그래요. 데리러 온 줄 알면 고집부려요.」","Hesta stands, then sits again. \"Good. Alive is enough. You see why I can't go up, don't you? If I go he'll never come down. He digs in when he thinks he's being fetched.\"",[O("「데려오겠습니다.」","\"We'll bring him.\"","bye")]),
 N("home","욜이 헤스타 옆에 앉아 있다. 둘 사이에 한 뼘이 떠 있다. 헤스타가 그 손을 끌어다 제 무릎에 올린다. 표식 있는 쪽이다. 「이거 받으세요. 이이 몫으로 지은 건데, 발이 부어서 안 맞네요.」","Yol sits beside Hesta with a hand's breadth between them. She reaches over and pulls his hand onto her knee, the marked one. \"Take these. I made them for him, but his feet have swollen and they won't go on.\"",[
  O("샌들을 받는다.","Take the sandals.",fx="flag:nh_hesta_reunited give:thousand_step_sandals xp:75 end")]),
 N("ash","헤스타는 당신 얼굴을 먼저 본다. 묻기 전에 샌들을 내려놓는다. 「…산 너머로 갔어요?」","Hesta looks at your face first. The sandals are set down before the question comes. \"...Did he go down the far side?\"",[
  O("「정오에 들었습니다. 돌아온 사람은 없습니다.」","\"He entered noon. No one comes back from it.\"","truth"),
  O("「네. 나아서 동쪽으로 갔습니다.」","\"Yes. He was cured. He went east.\"",ck="cha deception 13 lie seen")]),
 N("truth","한참 말이 없다. 헤스타는 끈 없는 샌들에 끈을 꿴다. 다 꿰어서 계단 끝에 놓는다. 앞코를 아래로. 「…내려오는 길은 알아야 하니까요.」","For a long time there is nothing. Then Hesta laces straps into the unfinished pair and sets them on the stair, toes pointing down. \"...He should know which way is home.\"",[O("곁에 앉아 있는다.","Sit with her a while.",fx="flag:nh_hesta_truth xp:45 give:ash_glass_beads end")]),
 N("seen","「거짓말 못하시네요.」 화난 목소리가 아니다. 「고마워요. 그래도 들을게요. 진짜로.」","\"You're bad at that.\" There is no anger in it. \"Thank you. But I'll hear it. The real one.\"",[O("「정오에 들었습니다. 돌아온 사람은 없습니다.」","\"He entered noon. No one comes back from it.\"","truth")]),
 N("lie","「동쪽.」 헤스타가 그 말을 몇 번 입에 굴린다. 웃는다. 그날로 짐을 싸서 동쪽 길로 떠난다. 샌들 두 켤레를 들고. 처마 사람들은 아무도 그 등을 똑바로 보지 못한다.","\"East.\" Hesta tries the word a few times and smiles. That same day the bags are packed and she's on the east road with two pairs of sandals. None of the others under the eaves can quite look at her back.",[O("보낸다.","Let her go.",fx="flag:nh_hesta_lie xp:30 end")]),
 N("after","헤스타가 고개를 든다. 「계단이 조용하네요. 이제 신발 치워도 되겠어요.」","Hesta looks up. \"The stair's quiet. I suppose we can take the shoes in now.\"",[O("고개를 끄덕인다.","Nod.",fx="end")]),
 N("after_truth","계단 끝에 샌들 한 켤레가 놓여 있다. 헤스타는 날마다 먼지를 턴다.","A pair of sandals stands at the edge of the stair. Hesta dusts them every day.",[O("지나간다.","Move on.",fx="end")]),
 N("bye","바늘이 다시 가죽을 지난다.","The needle goes back into the leather.",fx="flag:nh_hesta_met")],
 starts=[("nh_hesta_reunited","after"),("nh_hesta_truth","after_truth"),("nh_yol_free","home"),("nh_yol_burned","ash"),("nh_hesta_met","again")],
 note="순례 수사의 의뢰인. 욜이 돌아오거나, 타 버린 사실을 말하거나 속인다.",
 after=[("sayra","「밤마다 씻었다고. …나도 그랬어.」","\"Every night, she said. ...So did I.\"","nh_hesta_met"),("tis","「거짓말치고 비쌌네. 저 사람 평생 동쪽으로 걸을걸.」","\"An expensive lie. She'll be walking east for the rest of her life.\"","nh_hesta_lie")])
talk("nh_gert",("사냥꾼 게르트","Gert the Hunter"),"indifferent",[
 N("greet","한쪽 팔을 묶은 사냥꾼이 활줄을 이로 당겨 매고 있다. 「벼랑길로 갈 거면 유언부터 해 둬. 파란 와이번이야. 열흘째 염소고 사람이고 가리지 않아. 원래 그런 놈이 아니었는데.」","A hunter with one arm bound is stringing a bow with their teeth. \"If you're taking the cliff path, say your goodbyes first. There's a blue wyvern. Ten days now and she'll take a goat or a man, whichever's closer. She never used to.\"",[
  O("「원래는 어땠습니까?」","\"What was she like before?\"","before"),
  O("「어떻게 잡습니까?」","\"How would you bring her down?\"","how"),
  O("「조심하지요.」","\"We'll be careful.\"","bye")]),
 N("before","「십 년을 이웃으로 살았지. 그쪽은 위에서, 나는 아래서. 눈이 마주치면 서로 돌아갔어. 열흘 전부터 계단을 뒤져. 먹지도 않고 뒤져. 뭘 찾는 거야, 저건.」","\"Ten years we were neighbors. She had the top, I had the bottom. If our eyes met, we both went another way. Ten days ago she started searching the stairs. She doesn't even eat what she finds. She's looking for something.\"",[
  O("「둥지에서 알이 없어졌습니다. 샌들 자국이 있었고요.」","\"An egg is gone from her nest. There were sandal prints.\"","egg",req="nh_egg_stolen"),
  O("「어떻게 잡습니까?」","\"How would you bring her down?\"","how")]),
 N("egg","게르트가 활줄을 놓는다. 「샌들이면 수사들이지. 뭐 하러… 아. 정오에 알이 깨면 저녁을 모르는 짐승이 된다, 뭐 그런 소리겠지.」 묶은 팔을 내려다본다. 「내가 쏜 게 배였어. 새끼 찾는 놈 배를.」","Gert lets go of the string. \"Sandals means monks. What would they... ah. Hatch it at noon and you'd have a beast that never knew evening. Something like that.\" A look down at the bound arm. \"It was the belly I hit. She was looking for her young, and I shot her in the belly.\"",[
  O("「알을 돌려주겠습니다.」","\"We'll take the egg back.\"","bye",fx="flag:nh_egg_known"),O("「그래도 잡아야 합니다.」","\"She still has to be stopped.\"","how")]),
 N("how","「미끼지. 벼랑길 끝 말뚝에 염소를 매고 피를 뿌려. 위에 바위 둘을 괴어 놨어. 쐐기를 쏘면 굴러. 그 자리로 부르면 반은 이긴 거야. 둥지로 올라가면 날갯짓에 날아가. 나처럼.」","\"Bait. There's a stake at the end of the cliff path. Tie the goat and spill some blood. I've two boulders chocked up above. Shoot the wedges and they roll. Get her to come to you there and you've half won. Go up to the nest and her wings will throw you off. That's what she did to me.\"",[
  O("「염소를 쓰겠습니다.」","\"We'll take the goat.\"","bye",fx="flag:nh_bait_known")]),
 N("slain","게르트는 비늘을 한 장씩 뒤집어 본다. 배 쪽 비늘에서 손이 멎는다. 화살 자국이 있다. 「좋은 비늘이야. 십 년을 봤는데 이렇게 가까이서는 처음이네.」","Gert turns the scales over one by one, stopping at a belly scale with an arrow hole in it. \"Good scales. Ten years, and I never saw them this close.\"",[
  O("망토를 받는다.","Take the cloak.",fx="flag:nh_gert_paid give:blue_scale_cloak xp:45 end")]),
 N("left","「서쪽 능선 너머로 갔어. 발에 뭘 쥐고. 마주쳤는데 서로 돌아갔지.」 게르트가 빈 화살통을 내려놓는다. 「이건 이제 됐어. 자네 가져.」","\"She went over the west ridge with something in her claws. Our eyes met, and we both went another way.\" Gert sets the empty quiver down. \"Here. I won't be needing the rest of my kit.\"",[
  O("짐을 받는다.","Take it.",fx="flag:nh_gert_paid give:potion_of_healing*2 give:antidote gold:40 xp:45 end")]),
 N("calm","게르트가 염소에게 풀을 먹인다. 염소는 이제 제 이름이 있다.","Gert is feeding the goat. It has a name now.",[O("지나간다.","Move on.",fx="end")]),
 N("again","「아직 저 위에 있어.」","\"She's still up there.\"",[
  O("「둥지에서 알이 없어졌습니다. 샌들 자국이 있었고요.」","\"An egg is gone from her nest. There were sandal prints.\"","egg",req="nh_egg_stolen !nh_egg_known"),
  O("「미끼 이야기를 다시 해 주세요.」","\"Tell me about the bait again.\"","how"),O("「다녀오겠습니다.」","\"We'll be back.\"","bye")]),
 N("bye","게르트가 고개만 끄덕인다.","Gert only nods.",fx="flag:nh_gert_met")],
 starts=[("nh_gert_paid","calm"),("nh_wyvern_slain","slain"),("nh_wyvern_left","left"),("nh_gert_met","again")],note="와이번을 십 년 이웃으로 둔 사냥꾼. 미끼 방법을 알려 준다.",
 after=[("orso","「미안하면 미안하다고 하면 되는데, 저 사람은 활을 내려놓네.」","\"Some people say sorry. That one put down the bow.\"","nh_wyvern_left")])
talk("nh_nona",("처마지기 노나","Nona of the Eaves"),"friendly",[
 N("greet","노파가 바위 처마 밑에 앉아 빵을 굽는다. 「올라가는 사람은 빵이 반값, 내려오는 사람은 공짜. 스무 해를 그렇게 했는데, 요즘은 공짜로 나간 게 없어.」","An old woman bakes bread under the overhang. \"Half price going up, free coming down. Twenty years I've kept to that. Lately I haven't given a single one away.\"",[
  O("「물건을 보여 주십시오.」","\"Show me what you have.\"","shop"),
  O("「수도원은 어떤 곳입니까?」","\"What is the monastery like?\"","place"),
  O("「계단 말고 다른 길이 있습니까?」","\"Is there another way than the stair?\"","ways"),
  O("「잘 먹겠습니다.」","\"Thank you.\"",fx="end")]),
 N("shop","「빵은 식기 전에.」","\"Eat the bread while it's warm.\"",fx="shop:shop_eaves end"),
 N("place","「예전 원장은 저녁마다 저 위에서 밥 종을 쳤어. 아래까지 들렸지. 그 소리 듣고 나도 솥을 걸었고. 해가 흔들린 밤에 그 종이 그쳤어. 거울이 켜졌고. 이제 위는 늘 점심이야.」","\"The old abbot used to ring the supper bell up there. You could hear it from here, and I'd put my own pot on. The night the sun shook, the bell stopped and the mirrors came on. Now it's always midday up top.\"",[
  O("「예전 원장은 어디 있습니까?」","\"Where is the old abbot now?\"","old")]),
 N("old","「아프다더라. 문병은 안 된대.」 노나가 반죽을 친다. 「에드빈이 아픈 걸 스무 해 동안 한 번 봤어. 그날도 종은 쳤고.」","\"Ill, they say. No visitors.\" Nona slaps the dough. \"In twenty years I've seen Edwin ill once. He rang the bell that day, too.\"",[O("「고맙습니다.」","\"Thank you.\"","greet2")]),
 N("ways","「서쪽 마른 폭포. 옛날 순례자들이 밧줄로 오르던 데야. 요즘은 위에서 뭘 버려. 재야. 밤에 그 재가 걸어 다닌다는 소리도 있고. 동쪽 벼랑길은 와이번한테 물어보고 가.」","\"The dry falls, to the west. Pilgrims used to climb it by rope. These days they tip something down it from above. Ash. Some say the ash gets up at night and walks. The cliff path's to the east, but ask the wyvern first.\"",[O("「고맙습니다.」","\"Thank you.\"","greet2")]),
 N("greet2","노나가 빵을 뒤집는다.","Nona turns the bread.",[O("「물건을 보여 주십시오.」","\"Show me what you have.\"","shop"),O("「수도원은 어떤 곳입니까?」","\"What is the monastery like?\"","place"),O("「계단 말고 다른 길이 있습니까?」","\"Is there another way than the stair?\"","ways"),O("「가 보겠습니다.」","\"We'll be going.\"",fx="end")]),
 N("bell","위에서 종이 울린다. 밥 종이다. 노나가 솥뚜껑을 열다 말고 듣는다. 「…늦었네, 저 영감.」 그러고는 빵을 있는 대로 꺼내 놓는다. 「오늘은 다 공짜야.」","A bell rings above. It's the supper bell. Nona stops with the lid in one hand and listens. \"...You're late, old man.\" Then every loaf in the oven comes out. \"All free today.\"",[
  O("「물건을 보여 주십시오.」","\"Show me what you have.\"","shop"),O("빵을 받는다.","Take a loaf.",fx="end")]),
 N("dark","「거울이 깨졌다며. 어제는 샘에 물이 한 뼘 올랐어. 수사들이 내려와서 빵을 사 갔지. 어디로 가냐니까 모른대. 모르는 얼굴이 훨씬 낫더라.」","\"I hear the mirror broke. The spring came up a hand's breadth yesterday. The monks came down and bought bread. I asked where they were going and they didn't know. They looked better for it.\"",[
  O("「물건을 보여 주십시오.」","\"Show me what you have.\"","shop"),O("「잘 지내십시오.」","\"Be well.\"",fx="end")])],
 starts=[("nh_mirrors_dark","bell"),("nh_mirror_broken","dark")],note="처마의 가게. 길 셋과 옛 원장 이야기를 준다. 거울이 밝아지면 샘이 말라 떠난다.")
talk("nh_gav",("문지기 수사 가브","Brother Gav, Keeper of the Stair"),"indifferent",[
 N("greet","창을 든 수사가 계단 끝에 서 있다. 그림자가 없다. 뜰에서 쏟아지는 빛이 사방에서 비춘다. 「멈추시오. 표식 든 이만 오르오. 나머지는 처마에서 기다리시오.」","A monk with a spear stands at the head of the stair. He casts no shadow, because the light pouring from the court comes from every side. \"Halt. Only the marked may climb. The rest wait at the eaves.\"",[
  O("(손등을 보인다)","(Show the back of your hand)","mark"),
  O("「원장님께 볼일이 있습니다.」","\"I have business with the abbot.\"",ck="cha persuasion 13 pass stay"),
  O("「계단에 신발을 놓은 사람을 압니까?」","\"Do you know who set out the shoes on the stair?\"","shoes",req="nh_shoes_stair"),
  O("(위협) 「비키시오.」","(Intimidation) \"Move.\"",ck="cha intimidation 14 pass fight"),
  O("칼을 뽑는다.","Draw your weapon.","fight"),
  O("물러난다.","Step back.",fx="end")]),
 N("mark","가브의 얼굴이 풀린다. 손님을 맞는 얼굴이다. 「잘 오셨소. 원장님은 꼭대기에 계시오. 신은 벗고, 이름은 명부에. 금방이오. 다들 금방이었소.」","Gav's face eases into a welcome. \"You've come to the right place. The abbot is at the top. Leave your shoes and give your name for the register. It's quick. It has been quick for everyone.\"",[
  O("「모두 나았습니까?」","\"And they were all cured?\"","cured"),O("안으로 든다.","Go in.",fx="flag:nh_admitted flag:nh_gate_open end")]),
 N("cured","「표식은 하나도 남지 않았소.」 가브는 그 말을 외운 대로 한다. 눈은 계단 아래를 보고 있다.","\"Not one mark was left.\" Gav says it as he learned it, but his eyes are on the stair below.",[O("안으로 든다.","Go in.",fx="flag:nh_admitted flag:nh_gate_open end")]),
 N("shoes","가브가 창을 고쳐 쥔다. 「견습 유니요. 참회방에 있소.」 잠깐 뒤에 덧붙인다. 「…나는 그 신을 치우지 않았소. 치우라고 했는데.」","Gav shifts his grip on the spear. \"The novice, Yuni. In the penance room now.\" After a moment: \"...I never took those shoes away. I was told to.\"",[
  O("「그러면 우리도 못 본 겁니다.」","\"Then you haven't seen us, either.\"","pass"),O("물러난다.","Step back.",fx="end")]),
 N("pass","가브가 옆으로 한 걸음 비킨다. 「본당까지요. 숙사는 안 되오.」","Gav takes one step aside. \"As far as the nave. Not the dormitory.\"",[O("지나간다.","Go through.",fx="flag:nh_gate_open xp:30 end")]),
 N("stay","「원장님은 부르신 적이 없소.」","\"The abbot sent for no one.\"",fx="end"),
 N("fight","「한낮을 더럽히지 마시오!」 창끝에 빛이 고인다.","\"Do not foul the noon!\" Light gathers at the tip of the spear.",fx="hostile:noon_gate end"),
 N("again","가브는 계단 아래를 보고 있다. 창을 쥔 손에 샌들 끈 한 가닥이 감겨 있다.","Gav is watching the stair below. A strand of sandal strap is wound around the hand that holds the spear.",[O("지나간다.","Go through.",fx="end")])],
 starts=[("nh_gate_open","again")],on_enter={"map":R6,"zone":"broken_stairs","npc":"gav","requires":["!nh_gate_open"]},note="정문의 문지기. 표식을 보이면 '환자'로 들어간다(nh_admitted). 협곡·벼랑으로 돌아가면 만나지 않는다.")
talk("nh_monk",("한낮의 수사","Brother of the Noon"),"indifferent",[
 N("greet","수사가 눈을 가늘게 뜨고 있다. 여기서는 다들 그렇다. 「한낮의 평화를. 눈이 아프면 익숙해집니다.」","The monk is squinting. Everyone here does. \"Noon's peace to you. Your eyes will stop hurting. You get used to it.\"",[
  O("「명부에 나간 날이 하나도 없습니다. 재 속에는 단추가 있었고요.」","\"There isn't one date of leaving in the register. There were buttons in the ash.\"",ck="cha persuasion 12 told silent",req="nh_register nh_ash_seen"),
  O("(재 속의 단추를 손에 쥐여 준다)","(Put the buttons from the ash in his hand)","told",req="nh_register nh_ash_seen nh_altar_hands"),
  O("「순례자들은 어디로 갑니까?」","\"Where do the pilgrims go?\"","where"),O("지나간다.","Move on.",fx="end")]),
 N("where","「정오로요.」 수사는 천장을 가리킨다. 「내려오는 걸 못 봤으니, 산 너머로 갔겠지요.」 그 말을 하고 나서 스스로 고개를 갸웃한다.","\"Into noon.\" He points at the ceiling. \"I've never seen one come down, so they must go over the mountain.\" Having said it, he tilts his head at his own words.",[O("지나간다.","Move on.",fx="end")]),
 N("silent","「원장님께 여쭤 보겠습니다.」 수사는 여쭤 보러 가지 않는다. 등을 돌리고 이미 깨끗한 바닥을 쓴다.","\"I'll ask the abbot.\" He doesn't go to ask. He turns his back and sweeps a floor that is already clean.",fx="end"),
 N("told","수사가 단추를 받아 든다. 나무 단추다. 제 옷에 달린 것과 같다. 처마에서 누구나 사는 것이다. 그가 빗자루를 놓는다. 회중석에서 하나가 더 일어선다. 아무도 소리치지 않는데, 위층에서 창을 내려놓는 소리가 차례로 들린다.","He takes the button. It is wood, the same as those on his own robe, the kind everyone buys at the eaves. The broom is set down. Another monk rises from the pews. No one shouts, but from the floors above comes the sound of spears being laid down, one after another.",[
  O("「문을 열어 주십시오. 갇힌 사람들이 있습니다.」","\"Open the doors. There are people locked in.\"",fx="flag:nh_monks_told flag:nh_brand_truth xp:75 end")]),
 N("after","「원장님은 아직 위에 계십니다. 우리는… 올라갈 수가 없어요. 올라가면 그분이 옳다고 할까 봐요.」","\"The abbot is still up there. We... can't go up. We're afraid we'd tell him he's right.\"",[O("「우리가 가겠습니다.」","\"We'll go.\"",fx="end")]),
 N("dusk","수사가 뜰 끝에서 하늘을 본다. 거울이 꺼진 하늘은 붉다. 「저게 저녁입니까?」 스물이 넘은 사람이 처음 보는 얼굴로 묻는다. 「…생각보다 안 무섭네요.」","At the edge of the court the monk is watching the sky. Without the mirrors it is red. \"Is that evening?\" The question comes from a grown man seeing it as if for the first time. \"...It's not as frightening as I thought.\"",[O("함께 본다.","Watch it with him.",fx="end")]),
 N("bright","「원장님께서 거울을 더 닦으라 하셨습니다. 밤에도요. 밤이 없으니까요.」 눈가가 짓물렀다.","\"The abbot says to keep polishing the mirrors. Through the night, too. Since there is no night.\" The skin around his eyes is raw.",[O("지나간다.","Move on.",fx="end")])],
 starts=[(DONE,"dusk"),("nh_mirrors_bright","bright"),("nh_monks_told","after")],note="수사들. 명부와 재를 보여 주면 창을 내린다(nh_monks_told — 문이 열리고 하룬의 호위가 사라진다).")
talk("nh_yuni",("견습 수사 유니","Yuni the Novice"),"friendly",[
 N("greet","좁은 방에 둘이 갇혀 있다. 어린 수사가 먼저 입에 손가락을 댄다. 「큰 소리 내면 숙사 지기가 와요. 계단에 신발 보셨어요? 그거 보고도 올라오셨어요?」","Two people are locked in the small room. The young monk puts a finger to their lips first. \"If you're loud, the keeper comes. Did you see the shoes on the stair? You saw them and still came up?\"",[
  O("「네가 놓은 거구나.」","\"You put them there.\"","shoes"),
  O("「정오의 방에서 무슨 일이 있는 거지?」","\"What happens in the Noon Chamber?\"","noon")]),
 N("shoes","「말로 하면 안 믿으니까요. 다들 낫고 싶어서 오는데, 내가 '가지 마세요' 하면 원장님께 일러요. 신발은 이르지 못하잖아요.」 유니가 욜을 본다. 욜은 벽을 본다.","\"They don't believe it if I say it. They come because they want to be cured. If I tell them 'don't go', they tell the abbot. Nobody can tell on a shoe.\" Yuni looks at Yol. Yol looks at the wall.",[
  O("「정오의 방에서 무슨 일이 있는 거지?」","\"What happens in the Noon Chamber?\"","noon")]),
 N("noon","「거울 일곱을 손등에 모아요. 표식은 정말 없어져요. 근데 빛이 표식에서 안 멈춰요. 원장님은 멈출 거라고 했어요. 스물두 번을요.」 유니가 소매를 내린다. 팔에 덴 자국이 있다. 「내가 거울을 잡고 있었어요. 표식만 태우는 법은 없어요. 이제 알아요.」","\"They bring seven mirrors to bear on your hand. The mark really does go. But the light doesn't stop at the mark. The abbot said it would. Twenty-two times he said it.\" Yuni pulls down a sleeve over burned skin. \"I was holding one of the mirrors. There's no way to burn only the mark. I know that now.\"",[
  O("「나가자. 문은 열려 있다.」","\"Let's go. The door's open.\"","free",fx="flag:nh_brand_truth"),
  O("「조금만 더 기다려.」","\"Wait here a little longer.\"","wait",fx="flag:nh_brand_truth")]),
 N("again","「갔나요? 숙사 지기요.」","\"Is the keeper gone?\"",[O("「나가자.」","\"Let's go.\"","free"),O("「조금만 더 기다려.」","\"A little longer.\"","wait")]),
 N("wait","「기다리는 건 잘해요. 여기선 시간이 안 가니까.」","\"I'm good at waiting. Time doesn't pass here.\"",fx="flag:nh_yuni_met end"),
 N("free","「지하에 재 버리는 구멍이 있어요. 협곡으로 나가요. 재 내리는 게 내 일이었어요.」 문간에서 유니가 신발장을 본다. 스물두 켤레다. 「…저건 나중에 가지러 올게요. 꼭요.」","\"There's a chute in the cellar where the ash goes out, down to the gorge. Tipping the ash was my job.\" At the door, Yuni looks at the shelf with its twenty-two pairs of shoes. \"...I'll come back for those. I will.\"",[
  O("「처마에서 보자.」","\"Meet us at the eaves.\"",fx="flag:nh_yuni_free flag:nh_yuni_met xp:60 end")]),
 N("eaves","유니가 처마 끝에 신발을 늘어놓고 있다. 「이름을 외우고 있었어요. 명부는 원장님 거지만 이름은 아니잖아요. 이거 드릴게요. 덴 데 바르는 건데, 내가 만들었어요.」","Yuni is lining up shoes along the eaves. \"I've been learning the names. The register is the abbot's, but the names aren't. Here, for you. It's for burns. I made it.\"",[
  O("연고를 받는다.","Take the salve.",fx="flag:nh_yuni_salve give:noon_salve*2 end")]),
 N("eaves2","「동쪽에 아픈 사람이 많대요. 느려지는 병이요. 나는 빛으로 고치는 건 이제 안 해요. 손으로 할 거예요.」","\"They say there are many sick people in the east. A sickness that makes you slow. I'm done healing with light. I'll use my hands.\"",[O("「조심해서 가.」","\"Go carefully.\"",fx="end")])],
 starts=[("nh_yuni_salve","eaves2"),("nh_yuni_free","eaves"),("nh_yuni_met","again")],note="신발을 놓은 견습. '표식만 태우는 법은 없다'(nh_brand_truth). 풀려나면 2막 호박 평원 물방앗간의 치유사.",
 after=[("bruna","「스물두 번 틀린 걸 스물세 번째에 말한 거예요. 그게 늦은 건 아니에요.」","\"Wrong twenty-two times, and said so before the twenty-third. That isn't too late.\"","nh_yuni_free"),("isern","「빛이 표식에서 멈출 이유가 없지. 살에 박힌 게 아니라 사람에 박힌 거니까.」","\"There's no reason the light would stop at the mark. It isn't lodged in the skin. It's lodged in the person.\"","nh_brand_truth")])
talk("nh_yol",("욜 하른","Yol Harn"),"indifferent",[
 N("greet","남자는 벽을 보고 앉아 있다. 손등이 헐었다. 「난 갇힌 게 아니오. 차례를 기다리는 거요. 내일 정오라오. 여긴 늘 정오지만.」","The man sits facing the wall. The back of his hand is raw. \"I'm not locked in. I'm waiting my turn. Tomorrow at noon, they said. Though it's always noon here.\"",[
  O("「헤스타가 샌들을 깁고 있습니다. 두 켤레요.」","\"Hesta is mending sandals. Two pairs.\"","hesta",req="nh_hesta_met"),
  O("「명부에 나간 사람이 없습니다. 재 속에 단추가 있었고요.」","\"No one in the register ever left. There were buttons in the ash.\"","proof",req="nh_register nh_ash_seen"),
  O("「거기서 나온 사람은 없습니다. 같이 내려가지요.」","\"No one has come out of there. Come down with us.\"",ck="cha persuasion 13 proof no"),
  O("「원장은 이제 없습니다. 차례도 없고요.」","\"The abbot is gone. There are no more turns.\"","proof",req="nh_harun_down"),
  O("「그대 뜻대로 하시오.」","\"As you wish.\"","leave")]),
 N("hesta","욜이 처음으로 고개를 돌린다. 「…끈은 달았소?」 대답을 듣고 고개를 끄덕인다. 「그 사람은 끈을 맨 나중에 달아. 내가 온 다음에 길이를 재려고.」 그가 일어선다. 무릎이 한 번에 펴지지 않는다.","For the first time Yol turns his head. \"...Did she put the straps on?\" He nods at the answer. \"She always leaves them for last. So she can measure when I'm there.\" He gets up. It takes his knees two tries.",[
  O("「지하의 재 구멍으로 나가면 됩니다.」","\"There's an ash chute in the cellar. Go out that way.\"",fx="flag:nh_yol_free flag:nh_yol_met xp:60 end")]),
 N("proof","욜은 오래 제 손등을 본다. 「나 하나 타는 건 괜찮다고 생각했소. 이게 없어지기만 하면. 그런데 재를 그 사람이 받게 되겠군.」 그가 소매를 내린다. 「…내려가겠소.」","Yol looks at the back of his hand for a long time. \"I thought I didn't mind burning, as long as this was gone. But she'd be the one they'd hand the ash to.\" He pulls down his sleeve. \"...I'll go down.\"",[
  O("「지하의 재 구멍으로 나가면 됩니다.」","\"There's an ash chute in the cellar. Go out that way.\"",fx="flag:nh_yol_free flag:nh_yol_met xp:60 end")]),
 N("no","「나온 사람이 없는 건, 다 나아서 갔기 때문이오.」 그는 다시 벽을 본다.","\"No one comes out because they're cured, and gone.\" He goes back to the wall.",fx="flag:nh_yol_met end"),
 N("leave","「고맙소. 그 말을 해 준 사람은 처음이오.」 고맙다는 얼굴이 아니다.","\"Thank you. You're the first to say so.\" He doesn't look thankful.",fx="flag:nh_yol_met end"),
 N("home","「손은 그대로요.」 욜이 손등을 펴 보인다. 「이 사람이 이쪽 손을 잡고 자오. 바꿔 달라고 했더니 싫다는구려.」","\"The hand's the same.\" Yol holds it out. \"She sleeps holding this one. I asked her to take the other, and she said no.\"",[O("고개를 끄덕인다.","Nod.",fx="end")])],
 starts=[("nh_yol_free","home")],note="스스로 타러 온 사람. 헤스타의 샌들, 증거, 설득 가운데 하나로 마음을 돌린다. 하룬과 손잡으면 정오에 든다(nh_yol_burned).")
talk("nh_edwin",("옛 원장 에드빈","Edwin, the Old Abbot"),"friendly",[
 N("greet","늙은 수사가 촛토막 하나를 켜 놓고 벽에 비친 제 그림자를 보고 있다. 「이리 오게. 앉아. 여기가 이 집에서 그늘이 드는 마지막 방이야.」","An old monk has a candle stub burning and is looking at his own shadow on the wall. \"Come in. Sit. This is the last room in the house with any shade.\"",[
  O("「왜 갇히셨습니까?」","\"Why are you locked in here?\"","why"),O("「하룬 원장은 어떤 사람입니까?」","\"What is Abbot Harun like?\"","harun")]),
 N("why","「해가 흔들린 밤에 거울에 담요를 덮었어. 그냥 추워 보여서. 하룬이 울더군. 브란을 죽이는 거라고.」 에드빈이 촛농을 떼어 낸다. 「브란은 농사꾼 신이야. 일 끝나면 밥 먹고 자라는 신이지. 하루가 안 끝나면 그 양반이 제일 힘들어.」","\"The night the sun shook, I put a blanket over the mirror. It just looked cold. Harun wept. He said I was killing Bran.\" Edwin picks at the wax. \"Bran's a farmer's god. Work, supper, bed. If the day never ends, he's the one who suffers most.\"",[
  O("「하룬 원장은 어떤 사람입니까?」","\"What is Abbot Harun like?\"","harun")]),
 N("harun","「황혼 때 애들을 잃었어. 밭에 있다가. 저녁 먹으러 들어오라고 부른 참이었지. 저녁이라는 말을 그 뒤로 안 써.」 한참 있다가 말한다. 「나쁜 사람이면 쉬웠을 텐데. 그 방 거울 둘을 벽으로 돌려 놓게. 빛이 줄면 말이 들릴지도 몰라.」","\"He lost his children at the dusk. They were out in the field, and he'd just called them in for supper. He's never said the word evening since.\" A long pause. \"It'd be easier if he were wicked. There are two mirrors in that room. Turn them to the wall. With less light, he might hear you.\"",[
  O("「나가시지요.」","\"Come out of here.\"","free"),O("「조금 더 계십시오.」","\"Stay a little longer.\"",fx="end")]),
 N("free","「거울 앞에서 기다리지. 그 사람이 조용해지면.」 에드빈이 초를 불어 끄고, 남은 토막을 소매에 넣는다.","\"I'll wait by the mirror. Once he's quiet.\" Edwin blows out the candle and puts the stub in his sleeve.",[
  O("「정오의 방에서 뵙겠습니다.」","\"We'll see you in the Noon Chamber.\"",fx="flag:nh_edwin_free flag:nh_brand_truth xp:45 end")])],
 note="지하에 갇힌 옛 원장. 하룬의 사정과 거울 둘을 알려 준다.")
talk("nh_harun",("원장 하룬 벨","Harun Vell, the Abbot"),"hostile",[
 N("greet","방 한가운데로 빛이 쏟아진다. 돌판 앞에 선 사람은 웃고 있다. 지친 웃음이다. 「왔군요. 손을 여기 올리세요. 왼손입니다. 이번에는 멈출 겁니다. 이번에는 거울을 반 뼘 뒤로 물렸어요.」","Light pours into the middle of the room. The man at the slab is smiling, and he looks worn out. \"You came. Put your hand here. The left. It will stop this time. I've moved the mirrors back half a hand.\"",[
  O("「스물두 번 다 그렇게 말했습니까?」","\"Did you say that all twenty-two times?\"","count"),
  O("「돌판에 손이 스물두 개 탔습니다. 나간 사람은 없고요. 그만두십시오.」","\"There are twenty-two hands burned into that slab. No one ever left. Stop this.\"",ck="cha persuasion 14 yield rage",req="nh_altar_hands nh_register"),
  O("「아래 수사들이 창을 내려놓았습니다. 다 압니다.」","\"Your monks have laid down their spears. They all know.\"",ck="cha persuasion 11 yield rage",req="nh_monks_told"),
  O("「욜 하른을 올려보내지요. 우리는 상관하지 않겠습니다.」","\"Send for Yol Harn. We won't interfere.\"","deal_yol",req="!nh_yol_free nh_yol_met"),
  O("「수도원 일에는 상관하지 않겠습니다. 대신 값을 주십시오.」","\"The monastery's business is its own. For a price.\"","deal",req="nh_yol_free"),
  O("칼을 뽑는다.","Draw your weapon.","rage"),
  O("물러난다.","Step back.","back")]),
 N("count","하룬의 웃음이 그대로 멎는다. 「…세고 있었습니까? 나도 셉니다. 자려고 누우면요. 그런데 여기선 아무도 못 자요. 밝아서.」","The smile stays where it was. \"...You counted? So do I. When I lie down to sleep. But no one can sleep here. It's too bright.\"",[
  O("「그만둘 수 있습니다. 지금.」","\"You can stop. Now.\"",ck="cha persuasion 14 yield rage",req="nh_altar_hands|nh_register|nh_monks_told"),
  O("「아이들이 저녁을 못 먹었지요.」","\"Your children never had their supper.\"","supper",req="nh_edwin_free"),
  O("칼을 뽑는다.","Draw your weapon.","rage"),O("물러난다.","Step back.","back")]),
 N("supper","하룬이 돌판을 짚는다. 「내가 불렀어요. 들어오라고. 저녁이라고.」 빛줄기 속으로 먼지가 떨어진다. 「그 말만 안 했으면 아직 낮이었을 겁니다.」","Harun puts a hand on the slab. \"I called them. Come in, I said. It's evening.\" Dust falls through the beam. \"If I hadn't said the word, it would still be day.\"",[
  O("「당신이 불러서 해가 진 게 아닙니다.」","\"The sun didn't set because you called.\"","yield"),O("「그래서 스물둘을 태웠습니까?」","\"And so you burned twenty-two people?\"","rage")]),
 N("yield","하룬이 거울 끈을 놓는다. 빛이 반 뼘 비껴 벽을 데운다. 그는 돌판 앞에 무릎을 꿇고 손자국 하나에 제 손을 맞춰 본다. 크기가 다르다. 다음 것도 맞춰 본다.","Harun lets go of the mirror cord. The beam slips half a hand and warms the wall instead. He kneels at the slab and lays his own hand over one of the prints. It doesn't fit. He tries the next one.",[
  O("일으켜 세워 데리고 나간다.","Help him up and lead him out.",fx="pacify:noon_abbot flag:nh_harun_down flag:nh_harun_yielded flag:nh_brand_truth xp:110 end")]),
 N("deal_yol","하룬이 종을 한 번 친다. 욜이 올라온다. 제 발로 걸어서, 신을 벗고. 이쪽을 보고 고개를 숙인다. 고맙다는 뜻이다. 당신은 문 쪽을 보고 서 있다. 빛은 이번에도 표식에서 멈추지 않는다. 하룬이 거울을 반 뼘 더 물린다. 「다음에는.」","Harun rings a bell once. Yol comes up on his own two feet, his shoes already off. He bows his head to you. It is meant as thanks. You stand facing the door. The light does not stop at the mark this time, either. Harun moves the mirror back another half hand. \"Next time.\"",[
  O("값을 받는다.","Take your payment.",fx="flag:nh_harun_kept flag:nh_mirrors_bright flag:nh_yol_burned give:abbots_sun_gloves gold:150 xp:60 end")]),
 N("deal","「값이라.」 하룬은 서랍을 통째로 뺀다. 안을 보지도 않는다. 「가져가세요. 여기선 돈 쓸 저녁이 없으니까. 거울을 여섯 장 더 주문할 겁니다. 산 아래까지 비치게.」","\"A price.\" Harun pulls out the whole drawer without looking inside. \"Take it. There's no evening here to spend it in. I'll be ordering six more mirrors. Enough to reach the foot of the mountain.\"",[
  O("서랍을 비운다.","Empty the drawer.",fx="flag:nh_harun_kept flag:nh_mirrors_bright give:abbots_sun_gloves gold:150 xp:60 end")]),
 N("rage","「눈을 돌리지 마세요. 보고 있으면 지지 않습니다!」 거울 일곱이 한꺼번에 돈다.","\"Don't look away! It can't set while we're looking!\" Seven mirrors turn at once.",fx="hostile:noon_abbot end"),
 N("back","「기다리겠습니다. 나는 여기 있어요. 늘 낮이니까.」","\"I'll wait. I'll be here. It's always day.\"",fx="end"),
 N("after","하룬은 거울을 닦고 있다. 그림자 하나 없는 방에서 그 사람만 흐릿하다.","Harun is polishing a mirror. In a room without a single shadow, he is the only thing that looks faded.",[O("돌아선다.","Turn away.",fx="end")])],
 starts=[("nh_harun_kept","after")],on_enter={"map":R6,"zone":"noon_room","npc":"abbot_harun","requires":["!nh_harun_down","!nh_harun_kept"]},
 note="보스. 증거·수사들의 침묵·아이들 이야기로 멈추게 하거나, 손잡거나, 싸운다. 아이들 이야기(에드빈을 풀어 준 뒤)는 판정이 없다.",
 after=[("leonic","「나쁜 사람인 줄 알고 올라왔는데. …그냥 무서운 사람이었어.」","\"I came up here for a wicked man. ...He was only a frightened one.\"","nh_harun_yielded"),("torvan","「값은 받았고. 이제 그 돈 쓰는 데마다 재 냄새가 나겠군.」","\"Well, we're paid. And everything we buy with it will smell of ash.\"","nh_harun_kept"),("iren","「끝나지 않게 하려고 끝을 스물두 번 낸 사람이네.」","\"To keep one thing from ending, he ended twenty-two.\"","nh_harun_down")])
talk("nh_edwin_noon",("옛 원장 에드빈","Edwin, the Old Abbot"),"friendly",[
 N("greet","에드빈이 큰 거울 앞에 서 있다. 팔에 담요를 걸쳤다. 「덮으면 저녁이 와. 이 집 애들은 겁을 낼 거야. 나도 좀 무섭고. 깨면 다시는 켤 수 없지. 켤 마음도 없어지고. 나는 늙어서 어느 쪽이 나은지 모르겠네.」","Edwin stands before the great mirror with a blanket over his arm. \"If I cover it, evening comes. The boys will be frightened. So am I, a little. If you break it, no one can ever light it again, or want to. I'm too old to know which is better.\"",[
  O("담요를 같이 덮는다. 수도원은 에드빈에게 맡긴다.","Help him with the blanket. Leave the monastery to Edwin.","cover"),
  O("거울을 깨뜨린다. 다음 하룬이 켜지 못하게.","Break the mirror, so the next Harun can't light it.","smash"),
  O("좀 더 생각한다.","Think it over.",fx="end")]),
 N("cover","담요가 거울을 덮는다. 창이 붉어진다. 아래층에서 누가 비명을 지르다 만다. 에드빈은 종 방망이를 찾아 들고, 녹슨 밥 종을 친다. 세 번. 그러고는 방망이를 당신에게 준다. 「나는 숟가락으로 쳐도 돼.」","The blanket goes over the mirror and the windows turn red. Someone downstairs starts to scream, then doesn't. Edwin finds the striker and rings the rusted supper bell three times. Then the striker is held out to you. \"I can use a spoon.\"",[
  O("받아 든다.","Take it.",fx="flag:nh_mirrors_dark give:supper_mace xp:75 end")]),
 N("smash","유리가 아니라 물이 깨지는 소리가 난다. 빛이 바닥에 쏟아졌다가 스민다. 수사들이 하나씩 올라와 맨 벽을 본다. 그날로 짐을 싼다. 유니가 셌다던 이름만 돌판에 새겨 두고 간다. 에드빈은 맨 나중에 내려간다. 담요를 두르고.","It doesn't sound like glass. It sounds like water breaking. The light spills across the floor and soaks away. One by one the monks come up and look at the bare wall. They pack that same day, leaving nothing but the names carved into the slab. Edwin is the last one down, with the blanket around his shoulders.",[
  O("조각 하나를 집는다.","Pick up a shard.",fx="flag:nh_mirror_broken give:shard_of_noon xp:75 end")])],
 note="두 원장의 끝 — 거울을 덮거나(수도원에 저녁) 깨뜨린다(수도원이 빈다).",
 after=[("bruna","「저 종, 음이 틀렸어요. …고치지 마요. 저게 맞아요.」","\"That bell's out of tune. ...Don't fix it. It's right the way it is.\"","nh_mirrors_dark")])
talk("nh_edwin_after",("원장 에드빈","Abbot Edwin"),"friendly",[
 N("a","에드빈이 뜰 계단에 앉아 국을 먹는다. 수사들이 띄엄띄엄 앉아 같은 하늘을 본다. 「하룬은 부엌에 있어. 그릇을 씻네. 스물두 개. 날마다 스물두 개를 더 씻어.」","Edwin sits on the court steps with a bowl of soup. The monks sit here and there, looking at the same sky. \"Harun's in the kitchen, washing bowls. Twenty-two. Every day he washes twenty-two more.\"",[O("곁에 앉는다.","Sit beside him.",fx="end")]),
 N("b","에드빈이 뜰 계단에 앉아 국을 먹는다. 옆에 그릇이 하나 더 있다. 「하룬 거야. 묻기는 저 솔밭에 묻었는데, 저녁은 줘야지.」","Edwin sits on the court steps with a bowl of soup, and there is another beside him. \"Harun's. We buried him in the pines. But he ought to have his supper.\"",[O("곁에 앉는다.","Sit beside him.",fx="end")])],starts=[("nh_harun_slain","b")])
talk("nh_wyvern",("벼랑의 푸른 어미","The Blue Mother of the Cliff"),"hostile",[
 N("greet","날개가 해를 가린다. 와이번이 빈 알자리를 감싸고 앉아 있다. 배에 부러진 화살대가 박혔다. 머리를 낮춘다. 아직 뛰어들지는 않는다.","Wings cover the sun. The wyvern is curled around an empty hollow in the nest, a broken arrow shaft in the belly. The head goes low. She has not lunged yet.",[
  O("(알을 꺼내 바닥에 내려놓고 물러선다)","(Set the egg on the ground and back away)",ck="wis animal_handling 11 calm startle",req="nh_has_egg"),
  O("(알을 앞으로 든 채 눈을 맞추지 않는다)","(Hold the egg out and keep your eyes down)","calm",req="nh_has_egg nh_egg_known"),
  O("무기를 든다.","Raise your weapon.","fight")]),
 N("startle","알이 돌에 부딪쳐 소리를 낸다. 어미의 눈이 뒤집힌다. 알을 뒷발로 채어 등 뒤에 놓고, 당신에게 온다.","The egg clicks against stone. The mother's eyes go white. She hooks it behind her with one claw and comes for you.",fx="end"),
 N("calm","와이번이 알 냄새를 맡는다. 오래 맡는다. 그러다 목 안쪽에서 낮은 소리를 낸다. 알 속에서 같은 소리가 대답한다. 어미는 알을 발에 쥐고, 벼랑 끝으로 걸어가, 뛴다. 둥지에는 빠진 앞니 하나가 남았다.","The wyvern smells the egg. She smells it for a long time. Then a low sound starts deep in her throat, and from inside the shell the same sound answers. She takes the egg in one claw, walks to the edge and jumps. A single shed fang is left in the nest.",[
  O("앞니를 집는다.","Pick up the fang.",fx="pacify:nh_wyvern flag:nh_wyvern_left give:wing_charm xp:110 end")]),
 N("fight","와이번이 날개를 편다. 자갈이 벼랑 아래로 굴러 떨어진다. 떨어지는 소리가 오래 들리지 않는다.","The wyvern spreads her wings. Pebbles skitter off the edge, and it is a long time before you hear them land.",fx="end")],
 on_enter={"map":R6,"zone":"wyvern_nest","npc":"wyvern_mother","requires":["!nh_wyvern_slain","!nh_wyvern_left"]},note="알을 돌려주면 떠난다(게르트에게 알 이야기를 했으면 판정 없이). 아니면 낭떠러지 위의 싸움.",
 after=[("orso","「봤어? 대답했어. 껍데기 안에서.」","\"Did you hear it? It answered. From inside the shell.\"","nh_wyvern_left")])
talk("nh_yuni_mill",("치유사 유니","Yuni the Healer"),"friendly",[
 N("greet","유니가 느려진 사람의 손을 주무르고 있다. 물 대야와 헝겊뿐이다. 거울은 없다. 「왔어요? 여기 사람들은 빛을 쐬면 오히려 더 느려져요. 그래서 그늘에서 해요. 손으로요.」","Yuni is rubbing the hands of someone who has gone slow. There's a basin and some cloth, and no mirror. \"You came! Light only makes people here slower. So I do it in the shade. By hand.\"",[
  O("「도움이 되니?」","\"Does it help?\"","help"),O("「가진 연고가 있니?」","\"Do you have any of that salve?\"","salve",req="!nh_yuni_mill_gift")]),
 N("help","「낫게는 못 해요. 덜 무섭게는 해요. 옆에 누가 있으면 느려지는 게 덜 무섭대요.」 유니가 이름을 하나 적는다. 이번 명부에는 나간 날을 적는 칸이 채워지고 있다.","\"I can't cure it. I can make it less frightening. They say it's less frightening to slow down with someone beside you.\" Yuni writes down a name. In this register, the column for the day of leaving is filling up.",[
  O("「가진 연고가 있니?」","\"Do you have any of that salve?\"","salve",req="!nh_yuni_mill_gift"),O("「잘하고 있다.」","\"You're doing well.\"",fx="end")]),
 N("salve","「많이 만들었어요. 덴 데 말고 다른 데도 들어요. 원장님 솜씨보다 내 게 나아요.」","\"I've made plenty. It works on more than burns. Mine's better than the abbot's.\"",[
  O("받는다.","Take it.",fx="flag:nh_yuni_mill_gift give:noon_salve*3 give:potion_of_greater_healing end")])],
 note="2막 물방앗간 — 유니를 풀어 주었을 때만(nh_yuni_free).",after=[("bruna","「저 애, 손이 따뜻해요. 사제보다 나아요. 나보다도요.」","\"That child has warm hands. Better than a priest's. Better than mine.\"","")])
# ── 퀘스트 ──
book(R6,"quests",[
 quest("sq_pilgrims",("사라진 순례자","The Missing Pilgrims"),("표식을 태우러 한낮 수도원에 오른 사람들이 내려오지 않는다.","Those who climb to Noonhold to have their marks burned away do not come down."),["flag nh_hesta_met","tag nh_shoes_stair","tag nh_ash_seen","tag nh_register","tag nh_heard_road","flag nh_yuni_met","flag nh_yuni_free","flag nh_yol_met"],[
  ("shoes","tag nh_shoes_stair","계단에 놓인 신발은 앞코가 아래를 본다. 누가 돌아가라고 놓았다.","The shoes on the stair point down. Someone set them there to say: go back."),
  ("yol","flag nh_hesta_met","헤스타의 짝 욜 하른이 엿새 전에 올라갔다.","Hesta's partner, Yol Harn, went up six days ago."),
  ("register","tag nh_register","명부에 스물둘이 「정오에 듦」. 나간 사람은 없다.","Twenty-two in the register \"entered noon.\" No one ever left."),
  ("ash","tag nh_ash_seen","재 속에 단추와 죔쇠가 있다.","There are buttons and buckles in the ash."),
  ("truth","flag nh_brand_truth","표식만 태우는 법은 없다. 빛은 표식에서 멈추지 않는다.","There is no way to burn only the mark. The light doesn't stop there."),
  ("told","flag nh_monks_told","수사들에게 알렸다. 창을 내려놓고 문을 열었다.","We told the monks. They laid down their spears and opened the doors."),
  ("yuni","flag nh_yuni_free","신발을 놓은 견습 유니를 풀어 주었다.","We freed Yuni, the novice who set out the shoes."),
  ("yol_free","flag nh_yol_free","욜이 마음을 돌렸다. 처마로 내려갔다.","Yol changed his mind and went down to the eaves."),
  ("reunited","flag nh_hesta_reunited","헤스타가 욜의 손을 잡았다. 표식 있는 손을.","Hesta took Yol's hand, the one with the mark.",1),
  ("told_truth","flag nh_hesta_truth","욜은 정오에 들었다. 헤스타에게 사실대로 말했다.","Yol entered noon. We told Hesta the truth.",1),
  ("lied","flag nh_hesta_lie","욜은 정오에 들었다. 헤스타에게는 나아서 동쪽으로 갔다고 했다.","Yol entered noon. We told Hesta he was cured and had gone east.",1),
  ("dead_hesta","flag dead_hesta_harn","헤스타가 죽었다. 욜의 소식을 기다릴 사람이 없다.","Hesta is dead. There is no one left waiting for word of Yol.","fail")]),
 quest("sq_wyvern",("벼랑의 그림자","The Shadow on the Cliff"),("푸른 와이번이 열흘째 계단을 뒤진다.","For ten days a blue wyvern has been searching the stairs."),["flag nh_gert_met","tag nh_blood_seen","tag nh_egg_stolen","flag nh_bait_known","flag nh_has_egg","flag nh_wyvern_slain"],[
  ("trail","tag nh_blood_seen","벼랑길에 염소를 끌고 간 자국과 부러진 활이 있다.","There are drag marks and a broken bow on the cliff path."),
  ("bait","flag nh_bait_known","게르트가 미끼 말뚝과 괴어 놓은 바위 둘을 알려 주었다.","Gert told us about the bait stake and the two boulders chocked above it."),
  ("stolen","tag nh_egg_stolen","둥지의 알이 없어졌다. 샌들 자국이 있다.","An egg is missing from the nest. There are sandal prints."),
  ("egg","flag nh_has_egg","수도원 숙사에서 알을 찾았다. 살아 있다.","We found the egg in the monks' dormitory. It's alive."),
  ("lured","flag nh_bait_set","미끼로 와이번을 불러냈다.","We lured the wyvern down with bait."),
  ("slain_nest","flag nh_wyvern_slain & !flag nh_bait_set","둥지에서 와이번을 쓰러뜨렸다.","We brought the wyvern down in her nest.",1),
  ("slain_bait","flag nh_wyvern_slain & flag nh_bait_set","미끼 터에서 와이번을 쓰러뜨렸다.","We brought the wyvern down at the bait stake.",1),
  ("left","flag nh_wyvern_left","알을 돌려주었다. 어미는 알을 쥐고 능선을 넘어갔다.","We gave back the egg. The mother carried it over the ridge.",1)]),
 quest("sq_two_abbots",("두 원장","Two Abbots"),("한낮 수도원의 거울은 해가 지는 것을 막으려고 켜져 있다.","The mirrors of Noonhold burn to keep the sun from setting."),["tag nh_old_sermon","flag nh_edwin_free","flag nh_harun_down","flag nh_harun_kept"],[
  ("sermon","tag nh_old_sermon","새 원장의 강론 밑에 옛 강론이 지워져 있다.","An older sermon lies scraped away beneath the new abbot's."),
  ("edwin","flag nh_edwin_free","지하에 갇힌 옛 원장 에드빈을 풀어 주었다.","We freed Edwin, the old abbot, from the cellar."),
  ("yielded","flag nh_harun_yielded","하룬이 거울 끈을 놓았다.","Harun let go of the mirror cord."),
  ("slain","flag nh_harun_slain","하룬을 쓰러뜨렸다.","We struck Harun down."),
  ("choose","flag nh_harun_down & !flag nh_mirrors_dark & !flag nh_mirror_broken","거울이 아직 켜져 있다. 에드빈이 정오의 방에서 기다린다(갇혀 있다면 풀어 주어야 한다).","The mirror still burns. Edwin will wait in the Noon Chamber, if he's been freed."),
  ("dark","flag nh_mirrors_dark","거울을 덮었다. 수사들이 저녁을 처음 보았다.","We covered the mirror. The monks saw evening for the first time.",1),
  ("broken","flag nh_mirror_broken","거울을 깨뜨렸다. 수도원은 비었다.","We broke the mirror. The monastery stands empty.",1),
  ("bright","flag nh_harun_kept","하룬과 손을 잡았다. 거울은 더 밝아지고, 처마의 샘은 말랐다.","We came to terms with Harun. The mirrors burn brighter, and the spring at the eaves has run dry.",1)])],"한낮 수도원 서브퀘스트 셋")
# ── 조우 ──
book(R6,"encounters",[
 {"id":"nh_gorge","map":R6,"zone":"dry_gorge","source":"original","waves":[{"round":3,"min":"hard","sign":T("위쪽 구멍에서 재가 쏟아진다","Ash pours from the hole above"),"text":T("쏟아진 재가 일어선다","The fallen ash gets to its feet"),"foes":[{"monster":"ash_pilgrim","cell":[12,59]}]}]},
 {"id":"nh_cellar","map":R6,"zone":"ash_cellar","source":"original"},
 {"id":"nh_nest","map":R6,"zone":"wyvern_nest","source":"original"},{"id":"nh_bait","map":R6,"zone":"bait_shelf","source":"original"},
 {"id":"nh_noon","map":R6,"zone":"noon_room","source":"original"}],"한낮 수도원 조우 보탬")
