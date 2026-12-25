"""하루장터 콘텐츠(월드 확장 R4): 몬스터·아이템·대화·퀘스트·조우·상점. `python3 tools/maps/lent_market_story.py`"""
from content import *
R4="lent_market"
# ── 몬스터 ──
SLOWED=lambda n=1:{"type":"apply_condition","id":"slowed","turns":n}
SAND=dict(immunities=["poison"],condition_immunities=["charmed","frightened","paralyzed","petrified","poisoned"])
G={"skin":"#b88a68","hair":"#2e241c","tunic":"#4a4a6a","armor":"chain_shirt","weapon":"halberd","outfit_parts":["tabard"],"accent":"#c8a040"}
monster("hourglass_guard","bandit_captain",("모래시계 조합 경비","Hourglass Guard"),"자체(하루장터). 바탕 SRD 산적 두목 — CR 1로 낮춤. 미늘창으로 두 칸 밖을 친다.",G,
 cr=1,xp=200,level=3,xp_category="combatant",ac=15,hp=30,actions=[atk("halberd","미늘창","Halberd",5,"1d10+3 slashing",reach=2),atk("light_crossbow","경쇠뇌","Light Crossbow",5,"1d8+3 piercing","ranged",1,12)],drop=("multiattack",),ai={"style":"melee"})
monster("sand_weigher","dusk_mage",("모래 재는 이","Sand Weigher"),"자체(하루장터). 바탕 황혼 마법사 — CR 2로 낮추고 주문 대신 '덜어 내기'(건강 13, 반경 2, 1턴 느려짐, 재충전 5-6).",
 {"skin":"#d0a888","hair":"#8a8074","tunic":"#5a2e3a","armor":"sunwarmed_robe","weapon":"quarterstaff","outfit_parts":["stole"],"accent":"#c8a040","hair_style":"hair_bun"},drop=("spellcasting","multiattack"),
 cr=2,xp=450,level=4,xp_category="elite",ac=13,hp=36,actions=[atk("sand_dart","모래 바늘","Sand Needle",5,"2d8+3 necrotic","ranged",1,12),atk("staff","지팡이","Staff",4,"1d8+2 bludgeoning"),
  burst("shave_time","덜어 내기","Shave the Hour","con",13,"2d8 necrotic",{"shape":"sphere","radius_tiles":2},9,"5-6",[SLOWED()])],ai={"style":"skirmisher","role":"caster"})
monster("glass_hound","dusk_hound",("유리 사냥개","Glass Hound"),"자체(하루장터). 바탕 황혼 사냥개 — CR 1로 낮춤. 모래를 구워 만든 개. 천둥 취약, 무리 전술.",
 {"body":"quad","skin":"#b89a5a","skin2":"#e0c890","hair":"#7a5a2a","extras":["ears_pointed","fangs"],"shape":{"len":18,"girth":4,"leg":12,"head_r":4.0,"snout":4.5,"tail":9,"tail_tilt":-120},"skin_kind":"stone","eye_color":"#fff0b0","anatomy":{"skull":"canine","feet":"claw","tail":"whip","body":["plates"]}},drop=("multiattack",),
 creature_type="construct",cr=1,xp=200,level=3,xp_category="combatant",ac=13,hp=22,actions=[atk("bite","유리 이빨","Glass Teeth",5,"1d8+3 piercing, 1d4 slashing")],vulnerabilities=["thunder"],ai={"style":"melee","role":"assassin"},**SAND)
monster("pit_houndmaster","bandit_captain",("개 부리는 이 오슬로","Oslo the Houndmaster"),"자체(하루장터 투기장 첫 판). CR 2 — 채찍(세 칸)으로 묶어 개에게 넘긴다(근력 13, 넘어짐).",
 {"skin":"#a87850","hair":"#6a3a1e","tunic":"#7a3a2a","armor":"studded_leather_armor","weapon":"flail","outfit_parts":["muffler"],"accent":"#c8a040","beard":"beard_full"},
 hp=70,ac=15,actions=[atk("pit_whip","투기장 채찍","Pit Whip",5,"1d6+3 slashing",reach=3,on_hit=[{"type":"apply_condition","id":"prone","save":{"ability":"str","dc":13}}])],multiattack={"count":2,"actions":["pit_whip"]},ai={"style":"skirmisher"})
monster("sand_golem","king_golem",("저울 골렘","Scale Golem"),"자체(하루장터 금고·투기장 둘째 판). 바탕 왕의 골렘 — CR 5로 낮춤(HP 130·AC 16). 모래가 든 유리 몸 — 천둥 취약, 쏟아지는 모래(민첩 14, 원뿔 3, 1턴 느려짐, 재충전 5-6).",
 {"skin":"#8a7440","hair":"#00000000","skin_kind":"metal","bare":True,"body_mul":{"shoulder":1.35,"waist":0.8,"depth":1.2,"arm_r":1.4,"leg_r":1.4,"head_r":0.8},"eye_color":"#ffd070","eye_doll":{"white":False,"iris":[1.6,1.0]},"anatomy":{"skull":"helm","feet":"block","hands":"fist","body":["plates"],"stance":{"splay":8,"arms":12},"weight":"rigid"}},
 cr=5,xp=1800,level=6,xp_category="elite",ac=16,hp=130,actions=[atk("scale_arm","저울 팔","Scale Arm",7,"2d6+4 bludgeoning",reach=2),
  burst("spilled_sand","쏟아지는 모래","Spilled Sand","dex",14,"3d6 necrotic",{"shape":"cone","length_tiles":3},0,"5-6",[SLOWED()])],multiattack={"count":2,"actions":["scale_arm"]},drop=("traits",),vulnerabilities=["thunder"],**SAND)
monster("hadan_slowblade","ashcloak_veteran",("느린 칼 하단","Hadan Slowblade"),"자체 우두머리(하루장터 투기장 셋째 판). CR 5 — 등이 꺼진 모래 위에서도 느려지지 않는다(어려운 지형 무시). HP 1/4이면 칼을 거둔다.",
 {"skin":"#a87850","hair":"#d8d0c0","hair_style":"hair_long","beard":"beard_full","tunic":"#3a3a44","armor":"studded_leather_armor","weapon":"greatsword","outfit_parts":["scarf"],"accent":"#c88a3a","eye_color":"#ffd070"},
 cr=5,xp=1800,level=7,xp_category="miniboss",ac=17,hp=132,speed_tiles=6,abilities={"str":18,"dex":16,"con":16,"int":11,"wis":15,"cha":12},saves={"str":4,"dex":6,"con":3,"int":0,"wis":5,"cha":1},
 actions=[atk("late_cut","늦게 오는 칼","The Late Cut",8,"2d6+5 slashing",on_hit=[{"type":"apply_condition","id":"slowed","turns":1,"save":{"ability":"con","dc":13}}])],multiattack={"count":2,"actions":["late_cut"]},legendary={"count":2,"actions":["late_cut"]},
 traits=[{"id":"ignore_difficult_terrain","name":T("제 시간의 발","Feet in True Time")}],ai={"style":"melee"})
monster("salome_vayne","dusk_mage",("조합장 살로메 바인","Guildmaster Salome Vayne"),"자체 우두머리(하루장터). CR 5 — 시간을 덜어 낸다: 모래 바늘 둘, 체질(건강 14·반경 3·느려짐), 붙들기 1회. 한 번에 라운드당 전설 1회. HP 1/5이면 물러나겠다고 말한다(베면 죽는다).",
 {"skin":"#d8b090","hair":"#c8c0b0","hair_style":"hair_bun","tunic":"#5a2e3a","armor":"sunwarmed_robe","cloak":"cloak_of_protection","cloak_color":"#3a2430","weapon":"quarterstaff","outfit_parts":["stole"],"accent":"#c8a040","accent2":"#3a2430"},
 cr=5,xp=1800,level=7,xp_category="miniboss",ac=15,hp=118,abilities={"str":9,"dex":14,"con":14,"int":17,"wis":14,"cha":18},saves={"str":-1,"dex":2,"con":5,"int":6,"wis":5,"cha":4},
 actions=[atk("sand_needle","모래 바늘","Sand Needle",7,"2d10+3 necrotic","ranged",1,12),atk("cane","셈 지팡이","Reckoning Cane",7,"1d8+4 bludgeoning, 1d8 necrotic"),
  burst("great_sift","큰 체질","The Great Sifting","con",14,"3d8 necrotic",{"shape":"sphere","radius_tiles":3},9,"5-6",[SLOWED()])],multiattack={"count":2,"actions":["sand_needle","cane"]},legendary={"count":1,"actions":["sand_needle"]},
 spellcasting={"ability":"cha","dc":14,"attack":7,"at_will":["light"],"uses":[{"id":"hold_person","per_day":1,"spells":["hold_person"]},{"id":"misty_step","per_day":2,"spells":["misty_step"],"cost":"bonus_action"}]},ai={"style":"skirmisher","role":"caster"})
monster("broker_trick","bandit_captain",("거간꾼 트릭","Trick the Broker"),"자체(하루장터). CR 3 — 단검 셋. 반지를 두고 다툴 때만 싸운다.",{"skin":"#c8a080","hair":"#1e1a1a","hair_style":"hair_swept","tunic":"#3a4a3a","armor":"studded_leather_armor","weapon":"dagger","outfit_parts":["glove_left"],"accent":"#a84038"},
 cr=3,xp=700,level=5,xp_category="elite",ac=16,hp=78,actions=[atk("quick_knife","빠른 칼","Quick Knife",6,"1d6+4 piercing"),atk("thrown_knife","던지는 칼","Thrown Knife",6,"1d4+4 piercing","ranged",1,6)],multiattack={"count":3,"actions":["quick_knife","thrown_knife"]})
DB={"skin":"#a87850","hair":"#3a2a1e","tunic":"#8a5a3a","armor":"leather_armor","weapon":"spear","outfit_parts":["shawl"],"accent":"#c88a3a"}
monster("debtor_blade","bandit_captain",("일어선 빚꾼","Risen Debtor"),"자체(하루장터 아군). CR 1 — 도리깨 자루에 칼을 묶은 창.",DB,drop=("multiattack",),
 cr=1,xp=200,level=3,xp_category="combatant",ac=13,hp=32,actions=[atk("tied_spear","묶은 창","Tied Spear",5,"1d8+3 piercing"),atk("sling","돌팔매","Sling",5,"1d6+3 bludgeoning","ranged",1,8)],ai={"style":"melee"})
monster("dariya_blade","bandit_captain",("다리야","Dariya"),"자체(3막 칼레단에서 빚을 갚으러 온 아군). CR 4 — 빌린 하루를 한 번에 쓴다.",{**DB,"skin":"#b88860","hair":"#2e241c","hair_style":"hair_braid","tunic":"#6a4a5a","armor":"studded_leather_armor"},
 cr=4,xp=1100,level=7,xp_category="elite",ac=16,hp=78,actions=[atk("reaping_spear","추수 창","Reaping Spear",7,"1d8+5 piercing"),atk("sling","돌팔매","Sling",7,"1d6+5 bludgeoning","ranged",1,8)],multiattack={"count":3,"actions":["reaping_spear","sling"]},ai={"style":"melee"})
# ── 아이템 ──
A=lambda **k:{"type":"advantage","side":"self","value":"advantage",**k}
M=lambda stat,add,**k:{"type":"modify","stat":stat,"add":add,**k}
SP=lambda i,r="long",n=1:{"id":i,"recharge":r,"uses":n}
book(R4,"items",[
 item("lent_day",("빌린 하루","A Lent Day"),"potion","rare",60,"old_gold_coin","쓰면 HP 8d4+8, 3턴 동안 속도 두 배·이니셔티브 +5(가속 물약의 속도 부분만 — AC·추가 행동 없음). 다리야가 갚은 하루.",0.1,"glass",stack="haste",effects=[{"type":"heal","dice":"8d4+8"},M("speed_tiles","base_speed"),M("initiative",5)],drink_cost="bonus_action",feed_cost="action",throwable=True,duration={"turns":3}),
 item("hourglass_sand",("시간 모래 한 줌","A Handful of Hour-Sand"),"gear","uncommon",40,"mine_powder_pouch","던지기: 반경 1칸, 지혜 DC 13 실패 시 2턴 느려짐(감속 주문과 같은 상태).",0.2,use={"throw":{"radius":1,"save":"wis","dc":13,"fail":[{"type":"apply_condition","id":"slowed","turns":2}]}}),
 item("first_hour",("첫 시간","The First Hour"),"magic","rare",420,"amber_ring","이니셔티브 +2, 가속을 긴 휴식마다 1회. 시간 금고에서 나온 반지.",slot="ring",equip={"modifiers":[M("initiative",2)],"spells":[SP("haste")]}),
 item("sifters_gloves",("체질꾼의 장갑","The Sifter's Gloves"),"magic","rare",260,"troll_hide_gloves","무기 타격에 괴사 1d4, 손재주 +1, 감속을 긴 휴식마다 1회. 장터가 조합 손을 떠나면 베른이 준다.",0.2,"leather",slot="hands",equip={"on_weapon_hit":[{"type":"damage","dice":"1d4","damage_type":"necrotic"}],"skill_bonus":{"sleight_of_hand":1},"spells":[SP("slow")]}),
 item("guild_seal",("모래시계 조합 인장","Seal of the Hourglass Guild"),"magic","rare",300,"tomb_seal_charm","설득·기만 +2, 인간형 붙들기를 긴 휴식마다 1회. 조합의 지분을 받은 값.",0.1,slot="amulet",equip={"skill_bonus":{"persuasion":2,"deception":2},"spells":[SP("hold_person")]}),
 item("vayne_cane",("조합장의 셈 지팡이","The Guildmaster's Cane"),"magic","rare",340,"ironwood_staff","육척봉 +1, 주문 DC +1, 타격에 괴사 1d4. 살로메가 두고 간 것(싸워서 이겼을 때만).",1.8,"wood",slot="weapon",base="quarterstaff",bonus=1,equip={"modifiers":[M("spell_dc",1)],"on_hit":[{"type":"damage","dice":"1d4","damage_type":"necrotic"}]}),
 item("pit_glass_scimitar",("투기장 유리 곡도","Pit-Glass Scimitar"),"magic","rare",330,"moonstone_sword","시미터 +1, 타격 시 건강 DC 13 실패하면 출혈 1턴(턴에 한 번). 모래 투기장 상품 셋 중 하나.",1.4,"glass",slot="weapon",base="scimitar",bonus=1,equip={"on_hit":[{"type":"save","ability":"con","dc":13,"on_fail":[{"type":"apply_condition","id":"bleeding","turns":1}]}],"once_per_turn":True}),
 item("slowblade_boots",("느린 칼의 장화","Slowblade Boots"),"magic","rare",300,"wyvern_boots","어려운 지형(느린 시간 자리 포함)에서 느려지지 않는다, 이니셔티브 +1. 모래 투기장 상품 셋 중 하나.",0.9,"leather",slot="feet",equip={"grants":{"caps":["ignore_difficult_terrain"]},"modifiers":[M("initiative",1)]}),
 item("houndmasters_hood",("개 부리는 이의 두건","Houndmaster's Hood"),"magic","rare",280,"wyvern_hood","지각 +2, 겁먹음·매혹 내성 유리. 모래 투기장 상품 셋 중 하나.",0.3,"leather",slot="head",equip={"skill_bonus":{"perception":2},"grants":{"save_advantage_vs":["frightened","charmed"]}}),
],"하루장터(월드 확장 R4) 아이템 — tools/maps/lent_market_story.py가 굽는다. 값·수치는 같은 희귀도의 기존 마법 물품에 맞춤.")
def shop(id,ko,en,stock,gold,n): return {"id":id,"community":"guild",**({"fence":True} if id=="shop_lent_folk" else {}),"name":T(ko,en),"source":"original","stock":[{"item":i,"count":c} for i,c in stock],"gold":gold,"magic":{"count":n,"rarity_by_level":{"1":["common","uncommon"],"5":["uncommon","rare"]}}}
BASE=[("potion_of_healing",4),("potion_of_greater_healing",3),("supply_pack",2),("white_bread",4),("thieves_tools",2)]
book(R4,"shops",[shop("shop_lent_guild","조합 가게","The Guild Stall",BASE+[("hourglass_sand",2),("potion_of_speed",1)],420,4),
 shop("shop_lent_partner","조합 가게(지분 가진 이)","The Guild Stall, Partner's Shelf",BASE+[("hourglass_sand",6),("potion_of_speed",3),("elixir_of_heroism",2),("lent_day",1)],900,7),
 shop("shop_lent_folk","빚꾼들의 장","The Debtors' Stall",BASE+[("potion_of_superior_healing",1),("elixir_of_guileful_movement",1),("antidote",2)],260,4)],"하루장터 가게 셋 — 조합 / 지분 / 빚꾼")
# ── 대화: 들어설 때·장종·끝 ──
ENTER=lambda z,rq:{"map":R4,"zone":z,"requires":rq}
talk("lm_arrive",("하루장터","The Lent Market"),"indifferent",[
 N("start","담장 안은 시끄럽다. 물건값을 깎는 소리, 망치 소리, 우는 아이. 이 평원에서 며칠 만에 듣는 제 빠르기의 소리다. 모래등 밑에서만 그렇다. 등과 등 사이를 지날 때마다 무릎이 조금 무거워진다.","It is loud inside the walls. Haggling, hammering, a crying child. In days on this plain, these are the first sounds at their proper speed. But only under the sand lamps. Between one lamp and the next, your knees grow a little heavy.",
  [O("등 밑의 사람들을 본다.","Watch the people under the lamps.","carry")]),
 N("carry","누군가 제 몸만 한 사람을 업고 등에서 등으로 걷는다. 업힌 이의 손이 떨어진다. 아주 천천히. 업은 이가 멈춰 서서 그 손을 어깨에 다시 올린다. 여인숙 쪽으로 간다.","Someone is carrying a grown man's weight from lamp to lamp. The passenger's hand slips, very slowly. The bearer stops, sets the hand back on their own shoulder, and walks on toward the inn.",
  [O("여인숙을 눈여겨봐 둔다.","Take note of the inn.",fx="flag:lm_seen_carry end")])],
 note="장마당에 들어서면 한 번 — 빚꾼 다리야를 먼저 보여 준다.",on_enter=ENTER("plaza",["!lm_market_freed","!lm_uprising","!lm_sand_burned","!lm_dariya_met"]),
 after=[("tis","「여기선 시간이 돈이라는 말이 농담이 아니네.」","\"So here, 'time is money' isn't a figure of speech.\"",""),("bruna","「등불을 이렇게 쓰는 곳은 처음 봤어요. 안 꺼지는 등불은 등불이 아니에요.」","\"I've never seen lamps used like this. A lamp you can't put out isn't a lamp.\"","")])
talk("lm_rally_talk",("장종","The Market Bell"),"indifferent",[
 N("start","종이 두 번 울리고, 장이 멎는다. 사람들이 등 밑에서 나와 등 밑으로 모인다. 저울 회관 문이 열리고 살로메 바인이 나온다. 뛰지 않는다. 「장종은 불이 났을 때 칩니다. 어디에 불이 났지요?」","The bell sounds twice, and the market stops. People step out from under one lamp to crowd beneath another. The doors of the Scale Hall open and Salome Vayne comes out, unhurried. \"That bell is for fires. Where is the fire?\"",[
  O("(베른이 앞으로 나온다)","(Bern steps forward)","witness",req="lm_bern_witness !dead_bern_sifter"),
  O("「체질장을 봤습니다. 상이 열두 개, 빈 상이 셋.」","\"We've seen the sifting hall. Twelve tables. Three of them empty.\"",ck="cha persuasion 12 crowd doubt",req="lm_sift_seen"),
  O("(손톱을 들어 보인다) 「모래에서 나왔습니다.」","(Hold up the fingernail) \"This came out of the sand.\"",ck="cha persuasion 14 crowd doubt",req="lm_nail"),
  O("「여러분이 산 시간은 굳은 사람을 깎은 겁니다.」","\"The hours you buy were filed off the stilled.\"",ck="cha persuasion 15 crowd doubt")]),
 N("witness","베른이 장갑을 벗는다. 손금마다 호박빛이 박혀 있다. 「내가 깎았습니다. 열네 해 동안. 하루 품삯이 세 시간이었어요.」 베른은 이름을 댄다. 추수꾼, 순례자, 우편 마차 몰던 이. 네 번째 이름에서 누군가 주저앉는다.","Bern takes off the gloves. Amber is ground into every line of both palms. \"I filed them down. Fourteen years. My wage was three hours a day.\" Then Bern gives names. A reaper. A pilgrim. The driver of the mail cart. At the fourth name, someone in the crowd sits down hard.",[
  O("살로메를 본다.","Look at Salome.","crowd")]),
 N("crowd","아무도 소리치지 않는다. 노인 하나가 품에서 모래 주머니를 꺼내 땅에 내려놓는다. 다음 사람도, 그다음 사람도. 살로메가 그 줄을 끝까지 본다. 「내려놓는 건 쉽지요. 내일 아침에 다리가 안 움직일 때도 그 표정이면 좋겠군요.」","No one shouts. An old man takes a pouch of sand from his coat and sets it on the ground. So does the next person, and the next. Salome watches the line to its end. \"Putting it down is easy. I hope you wear the same faces tomorrow, when your legs won't move.\"",[
  O("「계약서를 읽겠습니다. 갚을 날은 온 적이 없습니다.」","\"Let me read the contract. The debt has never come due.\"","peace",req="lm_loophole"),
  O("「빚 장부는 여기 있습니다. 조합이 받을 것은 이제 없어요.」","\"I have your ledger. There is nothing left for the Guild to collect.\"","peace",req="lm_ledger"),
  O("「경비들에게 묻겠습니다. 당신들 품삯은 누구였습니까?」","\"I'm asking the guards. Whose hours were you paid in?\"",ck="cha intimidation 16 peace fight"),
  O("(무기를 뽑는다)","(Draw your weapon)","fight")],fx="flag:lm_crowd_won"),
 N("doubt","사람들이 서로를 본다. 누군가 말한다. 「그래서 등을 끄자고?」 다른 누군가가 제 아이를 등 쪽으로 당긴다. 살로메가 고개를 끄덕인다. 「불은 없군요. 종 친 값은 받아야겠습니다.」","People look at one another. \"So you want the lamps out?\" someone says. Someone else pulls a child closer to the light. Salome nods. \"No fire, then. I'll have to charge you for the bell.\"",[
  O("(무기를 뽑는다)","(Draw your weapon)","fight")]),
 N("peace","미늘창 하나가 돌바닥에 눕는다. 그다음은 빠르다. 살로메는 저울추를 하나씩 떼어 주머니에 넣는다. 「이 모래로 이백 명이 열다섯 해를 걸었어요. 깎인 사람은 예순하나. 셈은 내가 맞습니다.」 「…맞는데, 하기 싫은 셈이었지요.」 살로메는 등 없는 길로 걸어간다. 걸음이 조금씩 늦어진다. 돌아보지 않는다.","A halberd goes down on the stones. After that it happens fast. Salome unhooks the weights from the scale and pockets them one by one. \"Two hundred people walked for fifteen years on this sand. Sixty-one were filed for it. My sum is correct.\" A pause. \"...Correct, and I always hated doing it.\" Salome takes the road with no lamps, a little slower at each step, and doesn't look back.",[
  O("보낸다.","Let the guildmaster go.",fx="flag:lm_salome_left flag:lm_market_freed xp:120 end")]),
 N("fight","「장부를 지켜라.」 살로메가 지팡이로 돌을 한 번 친다. 회관 문에서 미늘창들이 나온다.","\"Guard the books.\" Salome strikes the stones once with the cane. Halberds come out of the hall.",fx="flag:lm_uprising end")],
 note="장종(lm_rally)을 치면 열린다. 증인·장부·계약서를 모았으면 싸우지 않고 끝난다. 군중을 얻으면 빚꾼 셋이 함께 싸운다(lm_crowd_won).",
 on_flags={"map":R4,"requires":["lm_rally","!lm_market_freed","!lm_uprising"],"priority":30})
talk("lm_after",("하루장터","The Lent Market"),"indifferent",[
 N("fought","살로메의 셈 지팡이가 돌바닥에 굴러 있다. 빚꾼들이 회관에서 저울을 끌어내 엎어 놓는다. 그리고 등을 센다. 남은 모래로 얼마나 가는지. 답은 금방 나온다. 마흔 날. 「마흔 날이면 많은 걸 하지.」 누군가 말한다.","Salome's cane lies on the stones. The debtors drag the great scale out of the hall and turn it over. Then they count the lamps, and how long the sand will last. The answer comes quickly. Forty days. \"You can do a lot in forty days,\" someone says.",[
  O("지팡이를 집어 든다.","Pick up the cane.",fx="flag:lm_after_done give:vayne_cane xp:60 end")]),
 N("burned","올라와 보니 장이 어둡다. 등이 하나도 켜져 있지 않다. 사람들은 아직 움직인다. 느리게, 서로의 팔꿈치를 잡고. 누군가 밧줄을 가져와 집과 집을 잇는다. 느린 사람도 줄을 따라가면 길을 잃지 않는다. 체질장의 굳은 이들은 밀밭에 다시 세워졌다. 원래 서 있던 자리에.","You come up to a dark market. Not one lamp is lit. The people still move, slowly, holding each other by the elbow. Someone has fetched rope and is stringing it from house to house, so that the slow can follow it and not be lost. The stilled from the sifting hall have been carried back to the wheat, each to the place where they stood.",[
  O("살로메의 지팡이를 주워 든다.","Pick up Salome's cane.",fx="flag:lm_after_done give:vayne_cane xp:60 end")]),
 N("quiet","조합 깃발이 내려간 자리에 아무것도 걸리지 않는다. 빚꾼들이 회관 문을 열어 두고 등을 센다. 남은 모래는 마흔 날 치. 새로 깎는 모래는 없다. 체질장의 굳은 이들은 밀밭으로 돌아갔다.","Nothing goes up where the Guild's banner came down. The debtors leave the hall doors open and count the lamps. There is sand for forty days, and no one will file any more. The stilled from the sifting hall have gone back to the wheat.",[
  O("함께 등을 센다.","Help count the lamps.",fx="flag:lm_after_done xp:60 end")])],
 starts=[("lm_sand_burned","burned"),("lm_salome_left","quiet")],note="장터의 앞날(풀려난 장) — 태움 / 말로 끝냄 / 싸워 이김.",on_flags={"map":R4,"requires":["lm_market_freed"],"priority":20},
 after=[("iren","「마흔 날. 해가 지기에는 충분한 날이면 좋겠다.」","\"Forty days. I hope that's enough time for a sunset.\"","!lm_sand_burned"),("orso","「줄을 잇는다라. 사람들이 꼭 등불만 보고 사는 건 아니네.」","\"Rope, huh. Turns out people can live by more than lamps.\"","lm_sand_burned")])
talk("lm_ring_talk",("받침의 반지","The Ring on the Stand"),"indifferent",[
 N("start","반지는 따뜻하다. 끼지 않았는데도 손끝이 먼저 움직인다. 받침 밑에 새긴 글. 「처음 들어온 사람에게서.」 이 장터의 첫 모래는 누군가의 첫 한 시간이었다.","The ring is warm. You haven't put it on, yet your fingertips are moving ahead of you. Beneath the stand is carved: \"From the first who came in.\" The first sand in this market was somebody's first hour.",[
  O("챙긴다.","Take it.",fx="give:first_hour end")])],note="시간 금고의 받침 레버(lm_first_hour)를 당기면 열린다.",on_flags={"map":R4,"requires":["lm_first_hour"],"priority":40})
# ── 다리야·유스 ──
talk("lm_dariya",("빚꾼 다리야","Dariya, a Debtor"),"friendly",[
 N("greet","다리야가 동생의 발을 주무르고 있다. 「유스가 어제 '물'이라고 했어요. 그제 시작한 말이에요.」 물그릇이 입가에 닿아 있다. 물은 아직 안 넘어갔다. 「살 거 없어요. 팔 것도 없고.」","Dariya is rubbing a brother's feet. \"Yesterday Yus said 'water.' He started saying it the day before.\" A bowl rests against his lips. He hasn't swallowed yet. \"I'm not buying. And I've nothing left to sell.\"",[
  O("「무슨 일이 있었습니까?」","\"What happened?\"","debt"),
  O("(의학) 유스의 맥을 짚는다.","(Medicine) Take Yus's pulse.",ck="wis medicine 12 pulse debt"),
  O("「쉬게 두겠습니다.」","\"I'll let you rest.\"","bye")]),
 N("pulse","맥이 뛴다. 한참 있다가, 한 번 더. 죽은 것도 굳은 것도 아니다. 모래등 하나만 곁에 있으면 돌아올 빠르기다. 다리야가 손가락으로 세고 있다. 「스물둘이죠? 어제는 스물이었어요.」","There is a beat. A long while, then another. He isn't dead, and he isn't stilled. One sand lamp by the bed would bring him back. Dariya has been counting on their fingers. \"Twenty-two breaths? It was twenty yesterday.\"",[
  O("「어쩌다 이렇게 됐습니까?」","\"How did it come to this?\"","debt",fx="xp:20")]),
 N("debt","「유스가 밀밭에서 넘어졌어요. 업고 오느라 하루를 빌렸죠. 딱 하루요. 갚으러 갔더니 삼천 하루래요. 해가 안 져서 날짜를 자기들이 센다나.」 다리야가 이불을 고쳐 덮는다. 「못 갚으면 유스를 '맡아 준대요.' 맡아서 뭘 하는지는 아무도 말 안 해 주고요.」","\"Yus fell in the wheat. I borrowed a day to carry him here. One day. When I went to pay it back, they said three thousand. The sun doesn't set, so they do the counting.\" Dariya straightens the blanket. \"If I can't pay, they'll 'take him into care.' No one will tell me what that means.\"",[
  O("「조합장과 이야기해 보겠습니다.」","\"I'll talk to the guildmaster.\"","ways"),
  O("「계약서가 있습니까?」","\"Is there a contract?\"","ways"),
  O("「모래로 뭘 만드는지 압니다.」","\"I know what they make the sand from.\"","know",req="lm_nail|lm_sift_seen|lm_bern_told")],fx="flag:lm_dariya_met"),
 N("ways","「돈으로 갚으면 금화 삼백이요. 계약서는 회관 위층에 있대요. 빚 장부는 지하 금고에 있고. 투기장에서 세 판을 이기면 뭐든 하나 준다는데, 제가 이기겠어요?」 다리야가 웃는다. 「도와준 사람 이름은 적어 둘게요. 저는 빌린 건 갚아요.」","\"In coin it's three hundred gold. The contract's upstairs in the hall, they say. The ledger's in the vault below. And the pit gives any one thing to whoever wins three bouts, but look at me.\" Dariya almost laughs. \"I'll write down your name. I pay back what I borrow.\"",[
  O("「기다리세요.」","\"Wait here.\"","bye")]),
 N("know","다리야는 유스의 손을 본다. 손톱을 하나하나 만져 본다. 「…그럼 저는 뭘 빌린 거예요.」 대답을 기다리는 말이 아니다. 「갚을게요. 조합 말고, 그 사람들한테요.」","Dariya looks at Yus's hand and touches each fingernail in turn. \"...Then what was it I borrowed?\" It isn't a question for you. \"I'll pay it back. Not to the Guild. To them.\"",[
  O("「방법을 찾아보겠습니다.」","\"We'll find a way.\"","ways")]),
 N("again","「스물넷이에요.」 다리야가 고개를 들지 않고 말한다. 숨과 숨 사이를 세고 있다.","\"Twenty-four,\" Dariya says without looking up. It is the count between one breath and the next.",[
  O("(빚 장부를 건넨다)","(Hand over the ledger)","burn",req="lm_ledger !lm_dariya_free"),
  O("「방법이 뭐가 있다고 했지요?」","\"What were the ways again?\"","ways"),
  O("「곧 돌아오겠습니다.」","\"I'll be back soon.\"","bye")]),
 N("burn","다리야는 장부를 펴지 않는다. 통째로 난로에 넣는다. 여인숙이 조용해진다. 사람들이 하나씩 난롯가로 온다. 불은 조합의 글씨도 빚꾼의 글씨도 똑같이 태운다. 「모래등 하나 훔쳐 올게요.」 다리야가 일어선다. 「이제 도둑 소리 들어도 되니까.」","Dariya doesn't open the ledger. It goes into the hearth whole. The inn falls quiet. One by one, people come to stand by the fire. It burns the Guild's hand and the debtors' hand alike. \"I'm going to steal a lamp,\" Dariya says, standing up. \"They can call me a thief now.\"",[
  O("「망은 봐 드리지요.」","\"We'll keep watch.\"","thanks")],fx="flag:lm_dariya_free flag:lm_dariya_stolen"),
 N("void","「조합이 없으면 빚도 없대요.」 다리야가 말한다. 「삼천 하루가 없어졌어요. 하나도 안 가벼워요. 이상하죠. 그래도 하나는 진짜로 빌렸으니까.」","\"No Guild, no debt, they tell me,\" says Dariya. \"Three thousand days, gone. It doesn't feel any lighter. Strange, isn't it? But one of them I really did borrow.\"",[
  O("「하나면 갚을 만하지요.」","\"One is a debt you can pay.\"","thanks")],fx="flag:lm_dariya_free flag:lm_dariya_voided"),
 N("thanks","다리야가 유리병을 내민다. 안에 호박빛이 한 줌 들어 있다. 「제가 품삯으로 모은 거예요. 제 하루요. 아무한테서도 안 깎았어요.」 병은 가볍다. 「이걸로 다 갚은 건 아니에요. 어디로 가요? 칼레단? 알았어요. 거기로 갈게요.」","Dariya holds out a glass vial with a pinch of amber light in it. \"My wages. It's my own day. Nobody was filed for it.\" The vial weighs almost nothing. \"This doesn't make us even. Where are you headed? Calledan? All right. I'll come there.\"",[
  O("받는다.","Take it.",fx="flag:lm_day_repaid give:lent_day xp:75 end")]),
 N("later","유스가 앉아서 물을 마신다. 다리야는 그걸 보느라 제 물을 엎지른다. 「사흘만 더 있다 갈 거예요. 걷는 연습 시키고요.」","Yus is sitting up and drinking water. Dariya is so busy watching that their own cup tips over. \"Three more days, then we go. He has to practice walking.\"",[
  O("「서두르지 마세요.」","\"Take your time.\"",fx="end")]),
 N("still","유스가 물그릇을 든 채 멈춰 있다. 다리야는 곁에 앉아 있다. 「등이 꺼지고 나서 반나절은 버텼어요. 마지막 말이 '괜찮아'였어요. 하루 반 걸려서 했어요.」 한참 뒤에. 「원망 안 해요. …아니, 해요. 그래도 거기 있던 사람들이 밭으로 돌아가는 건 봤어요. 칼레단에는 갈 거예요. 해가 지면 애가 물을 마저 마실 테니까.」","Yus has stopped with the bowl in his hands. Dariya sits beside him. \"He lasted half a day after the lamps went out. The last thing he said was 'it's fine.' It took him a day and a half.\" A long silence. \"I don't blame you. ...No. I do. But I watched those people go back to their fields. I'll be in Calledan. If the sun sets, he'll finish his water.\"",[
  O("「반드시 지게 하겠습니다.」","\"It will set. I'll see to it.\"",fx="flag:lm_yus_promise end")]),
 N("bye","다리야는 다시 숨을 센다.","Dariya goes back to counting breaths.",fx="flag:lm_dariya_met")],
 starts=[("lm_dariya_free !lm_day_repaid","thanks"),("lm_dariya_free lm_sand_burned","still"),("lm_dariya_free","later"),("lm_market_freed","void"),("lm_dariya_met","again")],
 note="7 빌린 하루. 갚음(paid)·계약의 구멍(loophole)·장부(stolen)·투기장(won)·조합이 사라짐(voided) — 어느 길이든 lm_dariya_free. 3막 칼레단에 온다.",
 after=[("tis","「세 번 세고도 또 세는 사람은, 아직 안 진 사람이야.」","\"Someone who counts three times and counts again hasn't lost yet.\"","!lm_dariya_free"),("leonic","「이름을 적어 둔다고 했지. 우리 집에서는 갚는 쪽이 아니라 받는 쪽만 적었는데.」","\"They're writing down our names. In my house, we only ever wrote down who owed us.\"","lm_day_repaid")])
talk("lm_yus",("유스","Yus"),"friendly",[
 N("a","「물.」 유스가 말한다. 말이 제때 끝난다. 스스로도 놀란 얼굴이다. 「…맛있다. 이 말 한 달 전부터 하고 싶었어요.」","\"Water,\" says Yus. The word ends when it should. Yus looks as surprised as you are. \"...It's good. I've been wanting to say that for a month.\"",[
  O("「무엇이 보였습니까, 느린 동안?」","\"What did you see while you were slow?\"","b"),O("「천천히 드세요.」","\"Take your time with it.\"",fx="end")]),
 N("b","「다리야가요. 번개처럼 왔다 갔다 했어요. 울다가 웃다가 자다가. 저는 '물' 하나 말하는 동안 다 봤어요.」","\"Dariya. Back and forth like lightning. Crying, laughing, sleeping. I saw all of it in the time it took me to say one word.\"",[O("고개를 끄덕인다.","Nod.",fx="end")])],note="다리야의 동생 — 빚이 풀리면 제 빠르기로 돌아온다. 등을 태우면 멈춘다(그림).")
# ── 조합 ──
DEBT="lm_dariya_met !lm_dariya_free !lm_dariya_lost"
talk("lm_salome",("조합장 살로메 바인","Guildmaster Salome Vayne"),"indifferent",[
 N("greet","살로메 바인이 저울 접시에 모래를 한 알 얹는다. 바늘이 움직인다. 「한 알이 숨 한 번입니다. 당신은 지금 내 숨을 쓰고 있어요. 용건은요?」","Salome Vayne lays a single grain of sand on the scale. The needle moves. \"One grain, one breath. You are spending mine. What do you want?\"",[
  O("「다리야의 빚에 대해 이야기하고 싶습니다.」","\"I want to talk about Dariya's debt.\"","debt",req=DEBT),
  O("「모래가 어디서 나는지 압니다.」","\"I know where the sand comes from.\"","truth",req="lm_nail|lm_sift_seen|lm_bern_told !lm_share"),
  O("「누가 금고를 노리고 있습니다. 거간꾼 트릭이요.」","\"Someone is after your vault. A broker named Trick.\"","inform",req="lm_heist_known !lm_heist_returned !lm_heist_kept !lm_heist_sold !lm_first_hour"),
  O("(첫 시간 반지를 내려놓는다)","(Set the First Hour on the desk)","giveback",req="lm_first_hour !lm_heist_returned !lm_heist_sold"),
  O("「조합은 무슨 일을 합니까?」","\"What does the Guild do?\"","guild"),
  O("「다시 오지요.」","\"Another time.\"","bye")]),
 N("guild","「느려지는 사람에게 시간을 팝니다. 안 사면 느려지다 굳지요. 열다섯 해 동안 이 담장 안에서 굳은 사람은 열셋입니다. 담장 밖에서는 세지도 못했고요. 나쁜 장사라고 생각하면, 등이 없는 쪽으로 걸어 보세요.」","\"We sell time to people who are running out of it. Without it they slow, and then they still. In fifteen years, thirteen have gone still inside these walls. Outside, no one could count them. If you think it a wicked trade, take a walk where there are no lamps.\"",[
  O("「다른 이야기를 하지요.」","\"Something else.\"","greet"),O("「가 보겠습니다.」","\"I'll be going.\"","bye")]),
 N("debt","「하루를 빌렸고, 하루에 하루씩 붙었습니다. 삼천 하루. 돈으로는 삼백으로 쳐 드리지요. 아니면 동생 쪽을 저희가 맡습니다.」 손가락이 저울 테두리를 돈다.","\"One day lent, one day added for each day since. Three thousand. In coin, I'll call it three hundred. Otherwise we take the brother into our care.\" A finger circles the rim of the scale.",[
  O("금화 300을 낸다.","Pay 300 gold.","paid",cost=300,fx="gold:-300"),
  O("「계약서에는 '그 하루가 저물 때'라고 적혀 있습니다.」","\"The contract says 'when that day ends.'\"","loophole",req="lm_loophole"),
  O("「삼백은 갚을 수 없는 값입니다. 반만 받으시지요.」","\"Three hundred is a price no one can pay. Take half.\"",ck="cha persuasion 15 half nohalf"),
  O("「동생은 여인숙 안쪽 방에 있습니다. 데려가십시오.」","\"The brother is in the back room of the inn. Take him.\"","sold"),
  O("「생각해 보겠습니다.」","\"I'll think on it.\"","bye")]),
 N("half","「…백오십. 내가 깎아 준 건 다섯 해 만입니다. 소문내지 마세요.」","\"...One hundred and fifty. I haven't come down on a price in five years. Don't spread it around.\"",[
  O("금화 150을 낸다.","Pay 150 gold.","paid",cost=150,fx="gold:-150"),O("「돈을 마련해 오지요.」","\"I'll find the money.\"","bye")],fx="flag:lm_half_price"),
 N("nohalf","「깎아 주면 다음 사람도 깎아 달라고 합니다. 그다음 사람은 그냥 달라고 하고요.」","\"If I come down for you, the next one asks as well. The one after that just asks to have it.\"",[
  O("금화 300을 낸다.","Pay 300 gold.","paid",cost=300,fx="gold:-300"),O("「다른 길을 찾지요.」","\"I'll find another way.\"","bye")]),
 N("paid","살로메가 금화를 세지 않고 단다. 장부 한 줄에 줄이 그어진다. 「정산했습니다. 하나 충고하지요. 그 사람은 또 빌리러 옵니다. 다들 그래요.」 그러고는 작은 모래등 하나를 내민다. 「이건 덤입니다. 동생 몫.」","Salome weighs the gold without counting it, and draws a line through one entry. \"Settled. A word of advice: that one will be back to borrow again. They always are.\" Then the guildmaster slides a small sand lamp across the desk. \"Thrown in. For the brother.\"",[
  O("등을 받아 다리야에게 보낸다.","Send the lamp to Dariya.",fx="flag:lm_dariya_free flag:lm_dariya_paid end")]),
 N("loophole","살로메가 계약서를 두 번 읽는다. 두 번째는 천천히. 「…저물지 않았으니 갚을 날이 온 적이 없다. 이자도 없다.」 저울 바늘이 떨린다. 살로메의 손이 떨려서다. 「누구에게 보여 줬습니까? 아무에게도요? 다리야의 빚은 없던 일로 하지요. 조용히 하는 값으로.」","Salome reads the contract twice, the second time slowly. \"...The day never ended, so the debt never came due. No interest.\" The needle of the scale trembles, because the hand beside it does. \"Who have you shown this to? No one? Then Dariya's debt never existed. That is the price of your silence.\"",[
  O("받아들인다.","Accept.",fx="flag:lm_dariya_free flag:lm_dariya_loophole xp:40 end"),
  O("「조용히 있겠다고는 안 했습니다.」","\"I never said I'd be silent.\"",fx="flag:lm_dariya_free flag:lm_dariya_loophole flag:lm_salome_warned xp:40 end")]),
 N("sold","살로메가 처음으로 당신을 제대로 본다. 「빚 주인도 아닌 사람이 그런 말을 하는군요.」 금화가 책상 위로 밀려온다. 백오십. 창밖으로 미늘창 둘이 여인숙 쪽으로 간다. 한참 뒤에 누군가의 목소리가 들린다. 이름을 부르는 소리다. 끊기지 않고 길게 늘어진다.","Salome looks at you properly for the first time. \"And it isn't even your debt.\" Gold slides across the desk. A hundred and fifty. Outside the window, two halberds head for the inn. After a while there is a voice, calling a name. It isn't cut off. It just stretches, longer and longer.",[
  O("금화를 챙긴다.","Take the gold.",fx="flag:lm_dariya_lost gold:150 end")]),
 N("inform","「트릭.」 살로메가 이름을 적는다. 「조합을 도운 사람에게는 문을 열어 둡니다. 위층도 아래층도 보고 가세요. 만지지는 말고.」 금화 이백과 통행패가 나온다.","\"Trick.\" Salome writes the name down. \"The Guild leaves its doors open for those who help it. Look around, upstairs and down. Don't touch.\" Out come two hundred gold and a pass.",[
  O("받는다.","Take them.",fx="flag:lm_heist_sold flag:lm_trick_gone flag:lm_hall_pass gold:200 end")]),
 N("giveback","살로메는 반지를 오래 본다. 「이건 물건이 아니라 사람입니다. 이 장터에 처음 걸어 들어온 이의 한 시간. 내가 직접 받았지요. 무섭지 않다고 하더군요.」 「돌려준 사람은 당신이 처음입니다.」 통행패와 금화 이백오십이 나온다.","Salome looks at the ring for a long time. \"This isn't a thing. It's a person. An hour from the first who walked in here. I took it myself. They said they weren't afraid.\" Then: \"You're the first who ever brought it back.\" Out come a pass and two hundred and fifty gold.",[
  O("받는다.","Take them.",fx="take:first_hour flag:lm_heist_sold flag:lm_trick_gone flag:lm_hall_pass gold:250 xp:40 end"),
  O("(반지를 다시 집는다) 「그럼 내가 지니겠습니다.」","(Pick the ring back up) \"Then I'll carry it.\"","bye")]),
 N("truth","살로메는 부정하지 않는다. 「굳은 사람은 아픈 줄 모릅니다. 산 사람은 알지요. 예순하나를 깎아서 이백 명이 걷습니다. 셈을 다시 해 보시겠어요? 나는 매일 밤 하는데, 매번 같은 답이 나와요.」 서랍에서 인장이 나온다. 「지분 이 할. 셈을 같이 할 사람이 필요했어요.」","Salome doesn't deny it. \"The stilled feel nothing. The living do. Sixty-one were filed, and two hundred walk. Would you like to check the sum? I do it every night, and it always comes out the same.\" A seal appears from the drawer. \"One fifth share. I have been wanting someone to do the sum with me.\"",[
  O("인장을 받는다.","Take the seal.","share"),
  O("「예순하나에게는 물어봤습니까?」","\"Did you ask the sixty-one?\"","asked"),
  O("「장에 알리겠습니다.」","\"I'm going to tell the market.\"","warned")]),
 N("asked","바늘이 멎는다. 「…한 사람에게는요.」 살로메는 더 말하지 않는다. 책상 위 저울 접시에 닳은 약혼반지가 하나 놓여 있다. 추로 쓰는 모양이다.","The needle goes still. \"...One of them.\" Salome says no more. On the pan of the desk scale sits a worn betrothal ring. It seems to serve as a weight.",[
  O("인장을 받는다.","Take the seal.","share"),O("「장에 알리겠습니다.」","\"I'm going to tell the market.\"","warned")]),
 N("share","「좋습니다. 이제 당신 셈이기도 해요.」 인장은 차갑고, 생각보다 무겁다. 첫 몫으로 금화 삼백이 따라온다. 「체질장은 보지 않는 게 좋아요. 나도 안 갑니다.」","\"Good. It is your sum now, too.\" The seal is cold, and heavier than it looks. Three hundred gold comes with it, the first dividend. \"Stay away from the sifting hall. I never go myself.\"",[
  O("인장을 목에 건다.","Hang the seal around your neck.",fx="flag:lm_share flag:lm_hall_pass give:guild_seal gold:300 xp:75 end")]),
 N("warned","「장종은 장마당에 있습니다. 치면 다들 모이지요. 모인 사람들이 등 밑에 서 있다는 것만 기억하세요.」","\"The market bell is in the square. Ring it and they'll all come. Just remember that they'll be standing under my lamps.\"",[
  O("돌아선다.","Turn away.",fx="flag:lm_salome_warned end")]),
 N("partner","살로메가 장부를 당신 쪽으로 돌려놓는다. 「이번 달 셈입니다. 확인하시겠어요?」 숫자는 맞다. 언제나 맞다.","Salome turns the ledger to face you. \"This month's sum. Would you care to check it?\" The figures are right. They are always right.",[
  O("「다리야의 빚은 지워 주시지요. 지분에서.」","\"Strike Dariya's debt. Take it out of my share.\"","paid",req=DEBT),
  O("(첫 시간 반지를 내려놓는다)","(Set the First Hour on the desk)","giveback",req="lm_first_hour !lm_heist_returned !lm_heist_sold"),
  O("장부를 덮는다.","Close the ledger.",fx="end")]),
 N("bye","살로메는 접시에서 모래 한 알을 덜어 낸다.","Salome lifts one grain from the scale.")],starts=[("lm_share","partner")],
 note="모래시계 조합장. 굳은 이를 깎아 산 이를 걷게 한다 — 셈은 맞다고 믿는다. 악의가 아니라 산수로 드러난다.",
 after=[("torvan","「셈이 맞는 것과 옳은 건 다르다. 내가 비싸게 배운 거야.」","\"Correct and right aren't the same. I paid a lot to learn that.\"","lm_share"),("tis","「미래를 팔아 본 사람 눈이야. 나도 아는 눈이고.」","\"Those are the eyes of someone who's sold the future. I know them.\"","!lm_share")])
talk("lm_vello",("저울지기 벨로","Vello, the Weigher"),"indifferent",[
 N("greet","「다음 분. 한 시간은 은화 여덟, 하루는 금화 스물. 만지지 마시고, 숨은 옆으로 쉬세요. 저울이 흔들려요.」","\"Next. An hour is eight silver, a day is twenty gold. Don't touch, and breathe to the side. It sways the scale.\"",[
  O("(기만) 「왕도에서 온 저울 검사관입니다. 위아래층을 봐야겠군요.」","(Deception) \"Inspector of weights, from the capital. I need to see upstairs and down.\"",ck="cha deception 14 pass nopass",req="!lm_hall_pass"),
  O("(설득) 「당신 추가 가벼운 걸 알고 있습니다. 조용히 보고만 나오지요.」","(Persuasion) \"Your weights run light, and we both know it. I'll look around and say nothing.\"",ck="cha persuasion 14 pass nopass",req="!lm_hall_pass"),
  O("「위층에는 뭐가 있습니까?」","\"What's upstairs?\"","up"),O("「다음에요.」","\"Another time.\"",fx="end")]),
 N("up","「문서고요. 아래는 금고. 조합 사람만 다녀요. 금고는 모래시계 셋을 차례대로 뒤집어야 열리는데, 차례는 위층 벽에 떡하니 걸려 있죠. 조합장님 신조라나. 아무도 안 읽어요.」 벨로가 입을 다문다. 「…방금 건 못 들은 걸로 해 주세요.」","\"The archive. Below is the vault. Guild folk only. You turn three hourglasses in order to open it, and the order hangs framed on the wall upstairs, plain as day. The guildmaster's creed. Nobody reads it.\" Vello stops. \"...You didn't hear that.\"",[
  O("「못 들었습니다.」","\"Hear what?\"",fx="flag:lm_heist_known end")]),
 N("pass","벨로가 추를 소매로 가리고 통행패를 민다. 「저는 점심 먹으러 간 겁니다. 이 땅에는 점심밖에 없으니까, 오래 걸려요.」","Vello covers the weights with a sleeve and slides a pass across. \"I've gone to lunch. It's always lunchtime in this land, so I'll be a while.\"",[O("통행패를 챙긴다.","Take the pass.",fx="flag:lm_hall_pass xp:30 end")]),
 N("nopass","「검사관은 지난 열다섯 해 동안 한 번도 안 왔어요. 앞으로도 안 올 거고요. 다음 분.」","\"No inspector has come in fifteen years. None will. Next.\"")],note="회관 창구. 위아래층 통행패(lm_hall_pass)를 말로 얻는 길 — 금고 '말' 갈래.")
talk("lm_guard",("모래시계 조합 경비","Hourglass Guard"),"indifferent",[
 N("a","「등 밑으로 다니십시오. 등 밖에서 쓰러지면 저희 책임이 아닙니다.」 경비의 허리춤에 작은 모래 주머니가 달려 있다. 품삯이다.","\"Stay under the lamps. If you drop outside them, that's no concern of ours.\" A small pouch of sand hangs at the guard's belt. Wages.",[O("지나간다.","Move on.",fx="end")]),
 N("p","경비가 인장을 보고 발을 모은다. 「지분 가진 분이시군요. 편히 다니십시오.」","The guard sees the seal and stands straighter. \"A partner. Go where you please.\"",[O("지나간다.","Move on.",fx="end")])],starts=[("lm_share","p")])
talk("lm_stall",("조합 가게 점원","Guild Stallkeeper"),"friendly",[
 N("a","「모래는 한 사람에 두 줌까지예요. 빵은 얼마든지.」","\"Two handfuls of sand to a customer. Bread, as much as you like.\"",[O("「물건을 봅시다.」","\"Let me see the goods.\"",fx="shop:shop_lent_guild end"),O("「됐습니다.」","\"No, thank you.\"",fx="end")]),
 N("p","「인장 가지신 분은 안쪽 선반도 보여 드려요. 병에 든 하루도 있고요. 어디 하루인지는 묻지 마시고.」","\"For the seal, there's the shelf in back. I've even a bottled day. Don't ask whose.\"",[O("「물건을 봅시다.」","\"Let me see the goods.\"",fx="shop:shop_lent_partner end"),O("「됐습니다.」","\"No, thank you.\"",fx="end")])],starts=[("lm_share","p")])
talk("lm_stall_folk",("빚꾼 장사꾼","Debtor Stallkeeper"),"friendly",[
 N("a","「모래는 안 팔아요. 나머지는 다 팔고. 외상도 돼요. 이자는 없고, 이름만 적어요.」","\"No sand here. Everything else is for sale, and on credit if you like. No interest. We just write down your name.\"",[O("「물건을 봅시다.」","\"Let me see the goods.\"",fx="shop:shop_lent_folk end"),O("「장사 잘되십시오.」","\"Good trading.\"",fx="end")])])
# ── 금고 ──
talk("lm_trick",("거간꾼 트릭","Trick the Broker"),"indifferent",[
 N("greet","등이 꺼진 골목인데 트릭의 손은 제 빠르기로 움직인다. 동전 하나가 손가락 위를 걷는다. 「조합 모래를 제일 많이 훔친 사람을 만나셨네. 자랑이 아니라 이력서야. 큰 걸 같이 할 사람을 찾거든.」","The alley's lamp is dead, but Trick's hands move at their proper speed. A coin walks across the knuckles. \"You're looking at the one who's stolen the most Guild sand. I'm not bragging, that's my résumé. I need partners for something bigger.\"",[
  O("「큰 거라면?」","\"How big?\"","offer"),O("「관심 없습니다.」","\"Not interested.\"","bye")]),
 N("offer","「지하 금고에 반지가 하나 있어. '첫 시간.' 이 장터에서 처음 깎은 모래로 만든 거. 가져오면 사백.」 트릭이 손가락을 셋 편다. 「길은 셋. 창구의 벨로를 말로 녹이든가, 창고 지붕을 타고 문서고 창으로 들어가든가, 야적장 밑에서 기어 올라가든가. 모래시계 차례를 틀리면 골렘이 일어나니까 읽고 뒤집어.」","\"There's a ring in the vault. The First Hour, made from the first sand ever filed in this market. Bring it to me for four hundred.\" Trick holds up three fingers. \"Three ways in. Sweet-talk Vello at the counter. Take the warehouse roof to the archive window. Or crawl up from under the yard. Get the hourglasses in the wrong order and the golem gets up, so read before you turn.\"",[
  O("「하지요.」","\"We're in.\"","bye",fx="flag:lm_heist_known flag:lm_roof_known"),
  O("「처음 깎았다니, 무엇을?」","\"Filed? Filed from what?\"","filed")]),
 N("filed","동전이 멈춘다. 「…모르고 온 거야? 골목 깨진 등 밑을 봐. 나는 그걸 보고 나서 이 일을 시작했어. 그 전에는 그냥 도둑이었고.」","The coin stops. \"...You don't know? Look under the broken lamp in this alley. That's what got me into this. Before that I was only a thief.\"",[
  O("「금고 일은 하지요.」","\"We'll do the vault.\"","bye",fx="flag:lm_heist_known flag:lm_roof_known"),O("「생각해 보겠습니다.」","\"I'll think about it.\"","bye")]),
 N("again","「빈손이네. 서두를 건 없어. 이 땅에서 제일 흔한 게 낮이니까.」","\"Empty hands. No rush. Daylight's the cheapest thing in this country.\"",[
  O("「길을 다시 알려 주십시오.」","\"Tell me the ways in again.\"","offer"),O("「다녀오지요.」","\"We'll be back.\"","bye")]),
 N("ring","트릭의 동전이 떨어진다. 줍지 않는다. 「…정말 가져왔네.」 손이 나왔다가 도로 들어간다. 「그거 우리 할머니 거야. 처음 들어온 사람. 묻어 주려고. 믿든 안 믿든 사백은 사백이고.」","Trick's coin falls, and stays where it fell. \"...You really got it.\" A hand comes out, then draws back. \"It's my grandmother's. She was the first who came in. I want to bury it. Believe me or don't, four hundred is four hundred.\"",[
  O("(통찰) 거짓말인가?","(Insight) Is that a lie?",ck="wis insight 13 true unsure"),
  O("반지를 건넨다.","Hand over the ring.","given"),
  O("「내가 갖겠습니다.」","\"I'm keeping it.\"","keep")]),
 N("true","트릭은 반지를 보지 않으려고 애쓰고 있다. 값을 매기는 눈이 아니다.","Trick is trying hard not to look at the ring. Those aren't the eyes of someone naming a price.",[
  O("반지를 건넨다. 「돈은 됐습니다.」","Hand it over. \"Keep your money.\"","gift"),O("반지를 건네고 값을 받는다.","Hand it over and take the pay.","given"),O("「내가 갖겠습니다.」","\"I'm keeping it.\"","keep")]),
 N("unsure","표정을 읽을 수 없다. 손만 떨린다. 욕심 때문인지 다른 것 때문인지.","You can't read the face. Only the hands shake, from greed or from something else.",[
  O("반지를 건넨다.","Hand over the ring.","given"),O("「내가 갖겠습니다.」","\"I'm keeping it.\"","keep")]),
 N("given","돈주머니는 정확히 사백이다. 트릭은 세어 보라는 말도 하지 않는다. 골목 벽돌 하나를 빼고 그 안에 반지를 넣고, 다시 막는다. 「가게 하나 차릴까 했는데. 오늘은 그냥 쉬련다.」","The purse holds exactly four hundred. Trick doesn't even tell you to count it. A brick comes out of the alley wall, the ring goes in, and the brick goes back. \"I was going to open a shop. Today I think I'll just rest.\"",[
  O("골목을 떠난다.","Leave the alley.",fx="take:first_hour flag:lm_heist_returned gold:400 xp:75 end")]),
 N("gift","트릭이 한참 말을 못 한다. 돈주머니 대신 허리띠에서 작은 병 셋을 푼다. 「도둑 물건이지만 깨끗한 거야.」 벽돌 하나가 빠졌다가, 반지를 품고 제자리로 돌아간다.","Trick can't speak for a while. Instead of the purse, three small bottles come off the belt. \"Stolen, but clean.\" A brick slides out of the wall, takes the ring, and goes back where it was.",[
  O("받는다.","Take them.",fx="take:first_hour flag:lm_heist_returned flag:lm_heist_gift give:potion_of_speed*3 give:potion_of_superior_healing*2 xp:100 end")]),
 N("keep","칼잡이 둘이 벽에서 등을 뗀다. 트릭은 웃지 않는다. 「그건 안 돼.」","Two knives come away from the wall. Trick isn't smiling. \"No. You're not.\"",[
  O("「조합이 이 골목을 알면 곤란할 텐데요.」","\"It would be a shame if the Guild learned about this alley.\"",ck="cha intimidation 15 backed fight"),
  O("반지를 건넨다.","Hand over the ring.","given"),
  O("(무기를 뽑는다)","(Draw your weapon)","fight")]),
 N("backed","트릭이 손을 든다. 칼들이 내려간다. 「끼고 다녀. 대신 낄 때마다 생각해. 누구 한 시간인지.」","Trick raises a hand, and the knives go down. \"Wear it, then. And every time you do, think about whose hour it is.\"",[O("골목을 떠난다.","Leave the alley.",fx="flag:lm_heist_kept xp:60 end")]),
 N("fight","「할머니, 미안.」 트릭이 중얼거린다. 칼이 먼저 온다.","\"Sorry, Grandmother,\" Trick mutters. The knife arrives first.",fx="flag:lm_heist_kept hostile"),
 N("kept","트릭은 당신 손의 반지를 보고 고개를 돌린다. 「…잘 맞네.」","Trick sees the ring on your hand and looks away. \"...It fits.\"",[O("지나간다.","Move on.",fx="end")]),
 N("bye","동전이 다시 손가락 위를 걷는다.","The coin goes back to walking the knuckles.")],
 starts=[("lm_heist_kept","kept"),("lm_first_hour !lm_heist_sold","ring"),("lm_heist_known","again")],
 note="8 시간 금고의 의뢰인. 반지: 건넴(returned — 값 400 또는 물약)·가짐(kept — 위협 또는 싸움)·조합에 돌려줌(sold, 살로메).",
 after=[("tis","「도둑이 거짓말 못 하는 순간이 딱 하나 있어. 방금 그거.」","\"There's exactly one moment when a thief can't lie. That was it.\"","lm_heist_returned"),("bruna","「벽돌 무덤이네요. …저는 저것보다 못한 것도 봤어요.」","\"A brick for a grave. ...I've seen worse ones.\"","lm_heist_returned")])
talk("lm_knife",("트릭의 칼잡이","Trick's Knife"),"indifferent",[N("a","「나한테 말 걸지 마. 나는 벽이야.」","\"Don't talk to me. I'm a wall.\"")])
# ── 모래의 출처 ──
talk("lm_bern",("체질꾼 베른","Bern the Sifter"),"indifferent",[
 N("greet","베른이 야적장 상자에 앉아 장갑 낀 손을 무릎에 놓고 있다. 손을 벌리고 있다. 서로 닿지 않게. 「창고 일꾼입니다. 별것 안 옮겨요.」","Bern sits on a crate in the yard, gloved hands on knees and fingers spread so that they don't touch. \"I work the warehouse. Nothing much to carry.\"",[
  O("(손톱을 보인다) 「이걸 옮기시지요.」","(Show the fingernail) \"This is what you carry.\"","told",req="lm_nail"),
  O("「체질장에서 상을 봤습니다.」","\"We've seen the tables.\"","told",req="lm_sift_seen"),
  O("(통찰) 「손을 왜 그렇게 두십니까?」","(Insight) \"Why do you hold your hands like that?\"",ck="wis insight 14 told shut"),
  O("「방해했군요.」","\"Sorry to bother you.\"","bye")]),
 N("shut","「거칠어서요.」 베른이 손을 겨드랑이에 넣는다.","\"They're rough,\" says Bern, and tucks them under both arms.",[O("물러난다.","Step away.","bye")]),
 N("told","「…지난달에 아는 손이 올라왔어요.」 베른이 말한다. 「우리 동네 우편 마차 몰던 이. 손등에 덴 자국이 있어서 알았습니다. 상에 올라온 걸 보고도 줄을 들었어요. 왼손부터 하는 게 규칙이라, 오른손은 아직 있습니다.」 열쇠 소리가 난다. 「문은 열어 두겠습니다. 가서 보세요. 저는 못 내려가요.」","\"...Last month I knew the hand,\" says Bern. \"The mail driver from my village. There was a burn on the back of it. I saw it come up on the table, and I picked up the file anyway. The rule is to start with the left, so the right one is still there.\" Keys clink. \"I'll leave the door open. Go and see. I can't go down there.\"",[
  O("「장마당에서 직접 말해 주십시오.」","\"Say it yourself. In the square.\"",ck="cha persuasion 13 witness afraid"),
  O("「알겠습니다.」","\"Understood.\"","bye")],fx="flag:lm_bern_told flag:lm_sift_known"),
 N("witness","베른이 장갑을 본다. 「벗어야겠지요. 보여 주려면.」 한참 뒤에 고개를 끄덕인다. 「종을 치세요. 가겠습니다.」","Bern looks at the gloves. \"I'd have to take them off. For people to see.\" It takes a long time, but the nod comes. \"Ring the bell. I'll be there.\"",[O("「고맙습니다.」","\"Thank you.\"",fx="flag:lm_bern_witness end")]),
 N("afraid","「사람들이 제 손을 보면… 아니. 못 합니다. 문은 열어 뒀어요. 그건 할 수 있었습니다.」","\"If they saw my hands... no. I can't. I left the door open. That much I could do.\"",[O("「그걸로 됐습니다.」","\"That's enough.\"","bye")]),
 N("again","「문은 열려 있습니다.」 베른은 야적장 쪽을 보지 않는다.","\"The door is open.\" Bern doesn't look toward the yard.",[
  O("「장마당에서 말해 주십시오.」","\"Say it in the square.\"",ck="cha persuasion 13 witness afraid",req="!lm_bern_witness !lm_share"),O("고개를 끄덕인다.","Nod.",fx="end")]),
 N("signed","베른이 당신 목의 인장을 본다. 「…그렇군요.」 장갑을 다시 낀다. 「내일도 내려가야겠네요.」","Bern sees the seal at your neck. \"...I see.\" The gloves go back on. \"Then I go down again tomorrow.\"",[O("지나간다.","Move on.",fx="end")]),
 N("gloves","베른이 맨손이다. 손금마다 호박빛이 박혀 있다. 「이제 필요 없습니다.」 장갑은 깨끗이 빨려 있다. 「저는 밀밭에 가 있으려고요. 세워 놓은 사람들 어깨에 먼지가 앉아서. 털어 줄 사람은 있어야지요.」","Bern's hands are bare, with amber ground into every line. \"I don't need these now.\" The gloves have been washed clean. \"I'm going out to the wheat. Dust settles on their shoulders, out there. Someone ought to brush it off.\"",[
  O("장갑을 받는다.","Take the gloves.",fx="flag:lm_gloves_given give:sifters_gloves xp:40 end")]),
 N("done","베른은 밀밭에서 돌아온 참이다. 소매에 먼지가 묻어 있다. 「예순하나, 다 털었습니다. 내일 또 합니다.」","Bern is just back from the wheat, dust on both sleeves. \"Sixty-one, all brushed. I'll do it again tomorrow.\"",[O("고개를 끄덕인다.","Nod.",fx="end")]),
 N("bye","베른은 손을 벌린 채 앉아 있다.","Bern sits with fingers spread.")],
 starts=[("lm_gloves_given","done"),("lm_market_freed","gloves"),("lm_share","signed"),("lm_bern_told","again")],note="9 모래의 출처. 깎은 사람. 문을 열어 주고(lm_sift_known), 설득하면 장종 때 증인이 된다. 장터가 풀려나면 장갑.",
 after=[("bruna","「저도 손을 씻고 또 씻던 때가 있어요. 안 지워져요. 다른 데 쓰는 수밖에 없어요.」","\"I used to wash my hands over and over. It doesn't come off. You can only put them to other use.\"","lm_gloves_given")])
talk("lm_pim",("심부름꾼 핌","Pim the Runner"),"friendly",[
 N("greet","「어, 손님들! 저 여기서 심부름해요. 하루에 스무 번쯤 뛰어요. 등에서 등까지가 몇 걸음인지 다 셌고요.」 핌이 목소리를 낮춘다. 「근데 이상한 거 하나 있어요. 셀래요?」","\"Hey, it's you! I run errands here. Twenty runs a day. I've counted the steps between every lamp.\" Pim's voice drops. \"There's one thing that doesn't add up, though. Want to count it?\"",[
  O("「뭔데?」","\"What is it?\"","cart"),O("「잘 지내니?」","\"Are you doing all right?\"","well"),O("「나중에 들을게.」","\"Tell me later.\"",fx="end")]),
 N("well","「네. 노는 두고 왔는데 손이 자꾸 젓고 있어요. 자다가도요.」 핌이 허공을 두 번 젓는다.","\"Yes. I left the oar behind, but my hands keep rowing. Even asleep.\" Pim rows twice at the air.",[O("「이상한 거라는 건?」","\"And the thing that doesn't add up?\"","cart"),O("「몸조심해.」","\"Take care.\"",fx="end")]),
 N("cart","「야적장에 수레가 들어와요. 북쪽에서요. 들어올 때는 바퀴가 이만큼 빠지는데 나갈 때는 안 빠져요. 그럼 안에 뭐가 남은 거잖아요. 근데 창고는 텅 비었어요. 베른한테 물어보면 손만 봐요.」 「그리고 지붕으로 가면 문서고까지 서른한 걸음이에요. 이건 그냥 셌어요.」","\"Carts come into the yard, from the north. The wheels sink this deep coming in, and hardly at all going out. So something stays, right? But the warehouse is empty. When I ask Bern, Bern just looks at those hands.\" Pim adds, \"And it's thirty-one steps to the archive if you go by the roof. I just counted that one.\"",[
  O("「잘 셌어.」","\"Good counting.\"",fx="flag:lm_pim_told flag:lm_roof_known xp:20 end")]),
 N("freed","핌이 빈 저울 위에 앉아 다리를 흔든다. 「이제 심부름값 안 받아요. 받을 데가 없거든요. 근데 다들 밥은 줘요.」 손가락을 편다. 「마흔 날 남았대요. 저 마흔까지는 엄청 빨리 세요. 그러니까 빨리 해 주세요.」","Pim sits on the upturned scale, swinging both legs. \"I don't get paid for runs now. There's nobody to pay me. They all feed me, though.\" Pim spreads some fingers. \"They say there's forty days left. I count to forty really fast. So please hurry.\"",[
  O("「그럴게.」","\"We will.\"",fx="end")]),
 N("dark","핌은 밧줄을 잡고 천천히 걸어온다. 「등이 없으니까… 걸음 수가… 안 바뀌어요. 느린 것뿐이에요.」 말과 말 사이가 길다. 그래도 끝까지 한다. 「줄은 제가… 묶었어요.」","Pim comes along the rope, slowly. \"Without the lamps... the number of steps... is the same. They're just slow.\" There are long gaps between the words, but Pim finishes them all. \"I tied... the ropes.\"",[O("줄을 함께 당겨 본다.","Give the rope a tug together.",fx="end")]),
 N("seal","핌이 인장을 본다. 한참 본다. 「…저 오늘은 바빠요.」 뛰어간다. 돌아보지 않는다. 종골에서는 늘 돌아봤다.","Pim sees the seal and looks at it for a long time. \"...I'm busy today.\" And runs off without looking back. In Bellhollow, Pim always looked back.",[O("보낸다.","Let Pim go.",fx="end")])],
 starts=[("lm_sand_burned","dark"),("lm_market_freed","freed"),("lm_share","seal")],note="종골의 뱃사공 핌(db_pim_leaves). 수레 이야기(9번 실마리)와 지붕길.",
 after=[("iren","「쉰둘까지 세던 애가 이제 걸음을 세네.」","\"The one who counted to fifty-two is counting footsteps now.\"","!lm_share")])
talk("lm_orven",("여인숙 주인 오르벤","Orven, the Innkeeper"),"friendly",[
 N("greet","「방은 외상, 죽도 외상. 여기 묵는 사람은 다 빚꾼이라 현금 달라는 말을 잊어버렸어요.」 오르벤이 그릇을 넷 내려놓는다. 묻지도 않고.","\"Rooms on credit, porridge on credit. Everyone here's in debt. I've forgotten how to ask for coin.\" Orven sets down four bowls without asking.",[
  O("「요즘 어떻습니까?」","\"How are things?\"","news"),O("그릇을 받는다.","Take the bowls.",fx="flag:lm_orven_fed give:supply_pack end"),O("「괜찮습니다.」","\"We're fine.\"",fx="end")]),
 N("news","「방이 자꾸 비어요. 다 갚고 나간 거라고 조합은 그러는데, 짐을 두고 나갔거든요. 신발까지요. 안쪽 방 다리야네도 곧이에요. 누가 좀 봐 주면 좋겠는데.」","\"The rooms keep emptying. The Guild says those folk paid up and left. But they left their things. Even their shoes. Dariya in the back room is next. I wish someone would look in on them.\"",[
  O("「가 보지요.」","\"I'll look in.\"",fx="flag:lm_seen_carry end")]),
 N("later","「죽은 그대로 외상입니다.」 오르벤이 그릇을 닦는다.","\"Porridge is still on credit.\" Orven wipes a bowl.",[O("「요즘 어떻습니까?」","\"How are things?\"","news",req="!lm_market_freed !lm_dariya_met"),O("「고맙습니다.」","\"Thank you.\"",fx="end")]),
 N("lost","오르벤은 안쪽 방 문을 닫아 두었다. 그릇을 내려놓지 않는다. 「방 없습니다.」","Orven has shut the door of the back room. No bowls are set down. \"No rooms.\"",[O("나간다.","Leave.",fx="end")])],
 starts=[("lm_dariya_lost","lost"),("lm_orven_fed","later")],note="빚꾼 여인숙 — 비어 가는 방(9번 실마리).")
# ── 투기장 ──
talk("lm_berge",("투기장 주인 베르게","Berge, Master of the Pit"),"friendly",[
 N("greet","「세 판이야. 판마다 규칙이 달라. 첫 판은 개, 둘째 판은 시간, 셋째 판은 어둠. 다 이기면 저 궤짝에서 하나 가져가. 아무거나. 진짜로 아무거나.」 베르게가 모래를 한 줌 쥐었다 놓는다. 「지면? 누워 있으면 끌어내 줘. 나는 장사꾼이지 백정이 아니야.」","\"Three bouts, each with its own rule. First the hounds, then the clock, then the dark. Win them all and take one thing from that chest. Anything. I mean anything.\" Berge lets a fistful of sand run out. \"And if you lose? Stay down, and we drag you out. I'm a showman, not a butcher.\"",[
  O("「첫 판을 하지요.」","\"We'll take the first bout.\"","one"),O("「규칙을 더 말해 주십시오.」","\"Tell me more about the rules.\"","rules"),O("「구경만 하겠습니다.」","\"Just watching.\"","bye")]),
 N("rules","「개는 유리야. 큰 소리에 깨져. 둘째 판은 이기지 않아도 돼. 네 라운드만 서 있으면 돼. 셋째 판은 내가 등을 다 깨. 모래가 발을 잡지. 하단만 빼고. 그 사람 발은 아무것도 못 잡아.」","\"The hounds are glass. Loud noises crack them. You don't have to win the second bout, only stay standing for four rounds. For the third I smash the lamps, and the sand takes hold of your feet. Everyone's but Hadan's. Nothing takes hold of Hadan.\"",[
  O("「첫 판을 하지요.」","\"We'll take the first bout.\"","one"),O("「나중에요.」","\"Later.\"","bye")]),
 N("one","「좋아. 내려가서 첫째 징을 쳐. 치면 문이 올라간다.」","\"Good. Go down and strike the first gong. When it sounds, the gate goes up.\"",fx="flag:lm_pit_one end"),
 N("wait1","「징은 저 아래 있어. 내가 대신 쳐 줄 수는 없지.」","\"The gong's down there. I can't strike it for you.\"",[O("「규칙이 뭐였지요?」","\"What were the rules?\"","rules2"),O("내려간다.","Head down.",fx="end")]),
 N("rules2","「개는 큰 소리. 시계는 네 라운드. 어둠은 발밑. 외워 둬.」","\"Hounds, loud noise. Clock, four rounds. Dark, mind your feet. Learn it.\"",[O("내려간다.","Head down.",fx="end")]),
 N("two","「오슬로가 개를 안고 울더군. 잘했어. 육십.」 금화가 온다. 「둘째 판. 저울 골렘이야. 부수려고 들지 마. 큰 모래시계가 다 떨어질 때까지만 서 있어.」","\"Oslo's hugging the hounds and crying. Well done. Sixty.\" Gold changes hands. \"Second bout: the scale golem. Don't try to break it. Just be on your feet when the great glass runs out.\"",[
  O("「하지요.」","\"We'll do it.\"",fx="flag:lm_pit_two gold:60 end")]),
 N("three","「…서 있네. 내기에서 졌어. 백이십.」 베르게가 관중석을 한 번 본다. 「셋째 판은 하단이야. 이 바닥에서 열다섯 해를 살았는데 안 느려졌어. 아무도 왜인지 몰라. 징을 치면 내가 등을 깬다.」","\"...Still standing. I lost my own wager. A hundred and twenty.\" Berge glances up at the stands. \"The third is Hadan. Fifteen years on that sand and never slowed. Nobody knows why. Strike the gong, and I break the lamps.\"",[
  O("「깨십시오.」","\"Break them.\"",fx="flag:lm_pit_three gold:120 end")]),
 N("prize","관중석이 조용하다. 하단이 칼을 모래에 꽂아 두고 간 자리에 아무도 발을 들이지 않는다. 베르게가 궤짝을 연다. 「약속은 약속이지. 하나. 유리 곡도, 하단이 신던 장화, 오슬로네 두건. 아니면 다른 거라도. 말했잖아, 아무거나라고.」","The stands are silent. Hadan has left the sword standing in the sand, and no one will step near it. Berge opens the chest. \"A promise is a promise. One thing. The glass scimitar, Hadan's old boots, Oslo's hood. Or something else. I did say anything.\"",[
  O("유리 곡도를 고른다.","Take the glass scimitar.",fx="flag:lm_pit_champion flag:lm_prize_blade give:pit_glass_scimitar xp:100 end"),
  O("느린 칼의 장화를 고른다.","Take the Slowblade boots.",fx="flag:lm_pit_champion flag:lm_prize_boots give:slowblade_boots xp:100 end"),
  O("개 부리는 이의 두건을 고른다.","Take the Houndmaster's hood.",fx="flag:lm_pit_champion flag:lm_prize_hood give:houndmasters_hood xp:100 end"),
  O("「다리야의 빚. 그걸 가져가겠습니다.」","\"Dariya's debt. That's what I'll take.\"","debt",req="lm_dariya_met !lm_dariya_free !lm_dariya_lost !lm_market_freed")]),
 N("debt","베르게가 궤짝 뚜껑을 닫는다. 천천히. 「아무거나라고 한 내가 바보지.」 그러고는 웃는다. 크게, 관중석까지 들리게. 「들었지? 오늘 상품은 삼천 하루다! 조합장한테는 내가 간다. 그 사람이 나한테 진 빚이 더 많거든.」","Berge closes the lid, slowly. \"That's what I get for saying anything.\" Then comes a laugh, loud enough to reach the back of the stands. \"You hear that? Today's prize is three thousand days! I'll go to the guildmaster myself. They owe me more than that.\"",[
  O("「약속한 겁니다.」","\"I'll hold you to it.\"",fx="flag:lm_pit_champion flag:lm_prize_debt flag:lm_dariya_free flag:lm_dariya_won gold:100 xp:120 end")]),
 N("champ","「챔피언 오셨네! 저 모래 봐. 아직 아무도 안 쓸었어. 하단이 쓸지 말라더라고.」","\"The champion! Look at that sand. Nobody's swept it. Hadan said not to.\"",[O("「하단은요?」","\"And Hadan?\"","hadan"),O("손을 들어 보인다.","Raise a hand.",fx="end")]),
 N("hadan","「갔어. 남쪽으로. 등도 없이. 처음으로 졌으니까 이제 늙어 볼 거래.」","\"Gone. South, without a lamp. Said that now there's been a loss, it's time to try growing old.\"",[O("고개를 끄덕인다.","Nod.",fx="end")]),
 N("bye","「징은 어디 안 가.」","\"The gongs aren't going anywhere.\"")],
 starts=[("lm_pit_champion","champ"),("lm_bout3_won","prize"),("lm_bout2_won !lm_pit_three","three"),("lm_bout1_won !lm_pit_two","two"),("lm_pit_one","wait1")],
 note="도전 '모래 투기장 세 판'. 판마다 징 하나. 상품 셋 중 하나 — 또는 다리야의 빚(상품을 포기).")
# ── 장터 사람들 ──
FOLK=[("밀을 파는 사람","Grain-Seller",
  ("「이 밀은 열다섯 해째 익어 있어요. 베어도 베어도 익어 있죠. 배는 부른데 추수한 기분은 안 나요.」","\"This wheat's been ripe for fifteen years. Cut it and it's still ripe. It fills your belly, but it never feels like harvest.\""),
  ("「오늘은 값을 안 매겨요. 다들 손이 떨려서 저울을 못 보거든요.」","\"I'm not setting prices today. Everyone's hands shake too much to read the scale.\""),
  ("「밀을… 베는데… 한나절. 그래도… 내 한나절이에요.」","\"Takes me... half a day... to cut a sheaf. But it's... my half day.\""),
  ("「지분 가진 분이죠? 밀값은 안 받을게요.」 눈을 마주치지 않는다.","\"You have a share, don't you? No charge for the wheat.\" The seller won't meet your eye.")),
 ("하루를 사는 노인","Old Man Buying a Day",
  ("「손주가 온다고 했어. 편지에 그랬지. 그래서 하루씩 사 두는 거야. 오는 날 굳어 있으면 안 되잖아.」 편지는 접힌 자리가 닳아 갈라졌다.","\"My grandchild is coming. The letter said so. That's why I buy a day at a time. I can't be standing here stilled when they arrive.\" The letter has worn through at the folds."),
  ("노인이 빈 주머니를 만진다. 「내가 산 게 삼천 날이야. 그게 다 누구 거였는지, 이름이라도 알면 좋겠는데.」","The old man fingers an empty pouch. \"I bought three thousand days. I wish I at least knew the names.\""),
  ("노인은 북문 쪽을 보고 앉아 있다. 아주 천천히 웃는다. 「…굳어도… 이쪽을 보고… 굳을 거야.」","The old man sits facing the north gate, and very slowly smiles. \"...If I go still... I'll do it... facing this way.\""),
  ("「조합에 말 좀 전해 주게. 하루 값이 또 올랐어.」","\"Put in a word with the Guild, would you? The price of a day's gone up again.\"")),
 ("짐꾼","Porter",
  ("「야적장 짐은 내가 안 져요. 져 본 적이 있는데, 따뜻하더라고.」 짐꾼은 더 말하지 않는다.","\"I don't carry for the yard. I did once. It was warm.\" The porter says no more."),
  ("「예순하나, 다 옮겼어요. 하나씩, 업어서. 수레는 안 썼습니다.」","\"I carried all sixty-one back. One at a time, on my back. I didn't use the cart.\""),
  ("「업고… 갔어요. 느려서… 하나에 반나절. 떨어뜨린 사람은… 없어요.」","\"I carried them... Half a day... for each. I didn't drop... a single one.\""),
  ("짐꾼이 인장을 보고 짐을 반대쪽 어깨로 옮긴다. 당신과 그 사이에.","The porter sees the seal and shifts the load to the other shoulder, so that it sits between you.")),
 ("줄 선 여행자","Traveler in Line",
  ("「저 앞에 마흔 명이에요. 한 시간 사려고 두 시간 섰어요. 웃기죠? 웃을 시간도 아까운데.」","\"Forty people ahead of me. I've stood two hours to buy one. Funny, isn't it? I can't even spare the time to laugh.\""),
  ("「줄이 없어졌어요. 저도 모르게 그 자리에 계속 서 있었네.」","\"The line's gone. I've just been standing where it was.\""),
  ("「줄을… 서 있어요. 이번엔… 밧줄이요.」 여행자가 줄을 흔들어 보인다.","\"I'm standing... in line. This time... it's a rope.\" The traveler gives it a shake."),
  ("「먼저 가세요. 인장 있는 분은 줄 안 서잖아요.」","\"After you. People with a seal don't wait in line.\""))]
for i,(ko,en,a,f,b,p) in enumerate(FOLK):
    talk("lm_folk_%d"%i,(ko,en),"friendly",[N("a",*a),N("freed",*f),N("dark",*b),N("share",*p)],starts=[("lm_sand_burned","dark"),("lm_market_freed","freed"),("lm_share","share")])
talk("lm_riser",("일어선 빚꾼","Risen Debtor"),"friendly",[
 N("a","「도리깨는 쳐 봤어도 창은 처음이에요. 끝이 뾰족한 도리깨라고 생각하려고요.」","\"I've swung a flail, but never a spear. I'm telling myself it's a flail with a point.\""),
 N("b","「이겼는데 배가 고파요. 이기면 안 고플 줄 알았어요.」","\"We won, and I'm hungry. I thought winning would fix that.\"")],starts=[("lm_market_freed","b")])
# ── 3막 칼레단 ──
talk("lm_dariya_calledan",("다리야","Dariya"),"friendly",[
 N("greet","군중 끝에서 누군가 손을 든다. 하루장터의 다리야다. 등에 업은 사람은 없다. 대신 창이 있다. 「제가 온다고 했잖아요. 빌린 건 갚는다고요.」","Someone at the edge of the crowd raises a hand. It is Dariya, of the Lent Market. No one is on that back now. There is a spear instead. \"I said I'd come. I pay back what I borrow.\"",[
  O("「유스는요?」","\"How is Yus?\"","yus",req="!lm_sand_burned"),O("「유스는요?」","\"How is Yus?\"","yus_still",req="lm_sand_burned"),O("「돌아가세요. 여긴 위험합니다.」","\"Go home. It's dangerous here.\"","home"),O("「곁에 서 주십시오.」","\"Stand with us.\"","stand")]),
 N("yus","「뛰어요. 뛰다가 넘어지고 또 뛰어요. 넘어지는 것도 빨라서 웃겨요.」 다리야가 창을 고쳐 쥔다.","\"Running. He runs and falls and runs again. He even falls fast now. It makes me laugh.\" Dariya shifts their grip on the spear.",[O("「곁에 서 주십시오.」","\"Stand with us.\"","stand")]),
 N("yus_still","「아직 물그릇을 들고 있어요. 밀밭이 보이는 창가에 앉혀 놨고요.」 다리야가 해를 본다. 「그러니까 저건 져야 해요. 오늘이든 내일이든.」","\"Still holding the bowl. I sat him by a window where he can see the wheat.\" Dariya looks at the sun. \"So that thing has to set. Today or tomorrow, I don't care.\"",[O("「곁에 서 주십시오.」","\"Stand with us.\"","stand")]),
 N("home","「이건 제 하루예요. 어디에 쓸지는 제가 정해요.」 다리야는 자리를 옮기지 않는다.","\"This is my day. I decide where it goes.\" Dariya doesn't move.",[O("「…그럼 곁에 서 주십시오.」","\"...Then stand with us.\"","stand")]),
 N("stand","「하루어치요.」 다리야가 창끝으로 돌바닥을 두드린다. 뒤에 선 이도 따라 두드린다. 「싸움이 나면 우리는 이쪽입니다. 끝나면 정산하죠.」","\"One day's worth.\" Dariya taps the stones with the butt of the spear, and the debtor behind does the same. \"If it comes to a fight, we're on your side. We'll settle up after.\"",[O("고개를 끄덕인다.","Nod.",fx="flag:lm_dariya_stands end")]),
 N("after","「아직 하루가 안 끝났어요.」 다리야가 해를 가리킨다. 「그러니까 아직 여기 있어요.」","\"The day isn't over,\" says Dariya, pointing at the sun. \"So I'm still here.\"",[O("「고맙습니다.」","\"Thank you.\"",fx="end")])],
 starts=[("lm_dariya_stands","after")],
 note="다리야를 도왔으면(lm_dariya_free) 칼레단 광장·정문에 와서 함께 싸운다(allies.gd). 말을 걸지 않아도 돕는다.",
 after=[("orso","「하루 빌려주고 창 두 자루. 이자 한번 후하네.」","\"One day lent, two spears back. That's generous interest.\"","")])
# ── 퀘스트 ──
book(R4,"quests",[
 quest("sq_borrowed_day",("빌린 하루","The Borrowed Day"),("하루를 빌린 빚꾼 다리야가 삼천 하루를 갚으라는 말을 들었다. 동생 유스는 숨 한 번이 점점 길어지고 있다.","Dariya borrowed one day and was told to repay three thousand. Each breath the brother Yus takes is longer than the last."),["flag lm_seen_carry","flag lm_dariya_met","tag lm_ledger"],[
  ("carry","flag lm_seen_carry","등에서 등으로 사람을 업고 가는 이를 보았다. 빚꾼 여인숙으로 갔다.","We saw someone carrying a grown man from lamp to lamp, toward the Debtors' Inn."),
  ("met","flag lm_dariya_met","다리야의 빚을 풀 길: 금화 삼백, 회관 위층의 계약서, 지하 금고의 장부, 투기장 세 판의 상품.","Ways to clear Dariya's debt: three hundred gold, the contract upstairs in the hall, the ledger in the vault, or the prize for three bouts in the pit."),
  ("loop","tag lm_loophole","계약서에는 「그 하루가 저물 때 갚는다」고 적혀 있다. 이 땅에서는 아무 하루도 저물지 않았다.","The contract says the debt is due \"when that day ends.\" In this land, no day has ended."),
  ("ledger","tag lm_ledger","빚 장부를 손에 넣었다. 다리야에게 가져가면 된다.","We have the ledger of debts. Dariya should see it."),
  ("paid","flag lm_dariya_paid","빚을 돈으로 갚았다.","We paid the debt in coin.",1),
  ("loophole","flag lm_dariya_loophole","조합장이 제 계약서를 두 번 읽고 빚을 지웠다.","The guildmaster read the contract twice and struck the debt.",1),
  ("stolen","flag lm_dariya_stolen","장부는 여인숙 난로에서 탔다. 빚꾼들의 빚이 함께 탔다.","The ledger burned in the inn's hearth, and every debtor's debt burned with it.",1),
  ("won","flag lm_dariya_won","투기장의 상품으로 삼천 하루를 받아 냈다.","We took three thousand days as our prize from the pit.",1),
  ("voided","flag lm_dariya_voided","조합이 사라지자 빚도 사라졌다. 다리야는 하루만은 갚겠다고 한다.","With the Guild gone, so is the debt. Dariya still means to repay the one day.",1),
  ("lost","flag lm_dariya_lost","유스가 있는 방을 조합에 알려 주었다. 여인숙의 그 방은 비었다.","We told the Guild where to find Yus. That room at the inn is empty now.",1),
  ("dead_dariya","flag dead_dariya","다리야가 죽었다. 빚은 동생 유스에게 넘어갔다.","Dariya is dead. The debt has passed to Yus.","fail")]),
 quest("sq_vault",("시간 금고","The Vault of Hours"),("저울 회관 지하에 이 장터의 첫 모래로 만든 반지가 있다.","Beneath the Scale Hall lies a ring made from the market's first sand."),["flag lm_heist_known","flag lm_vault_open","flag lm_alarm","flag lm_first_hour"],[
  ("ways","flag lm_heist_known","금고로 가는 길은 셋. 창구의 말, 창고 지붕에서 문서고 창, 야적장 밑의 기어오르는 구멍. 모래시계 차례는 위층 액자에 있다.","Three ways to the vault: talk past the counter, take the warehouse roof to the archive window, or crawl up from under the yard. The order of the hourglasses is in a frame upstairs."),
  ("alarm","flag lm_alarm","모래시계 차례를 틀렸다. 저울 골렘이 일어났다.","We turned the hourglasses out of order. The scale golem is awake."),
  ("golem","flag lm_golem_down","저울 골렘을 쓰러뜨렸다.","We brought down the scale golem."),
  ("open","flag lm_vault_open","모래시계 셋을 차례대로 뒤집어 금고를 열었다.","We turned the three hourglasses in order, and the vault opened."),
  ("ring","flag lm_first_hour","첫 시간 반지를 손에 넣었다.","We have the First Hour."),
  ("returned","flag lm_heist_returned","반지를 트릭에게 건넸다. 골목 벽돌 뒤에 묻혔다.","We gave the ring to Trick. It is buried behind a brick in the alley.",1),
  ("kept","flag lm_first_hour & flag lm_heist_kept","반지를 우리가 갖기로 했다.","We decided to keep the ring.",1),
  ("sold","flag lm_heist_sold","조합 편에 섰다. 트릭은 장터에서 사라졌다.","We sided with the Guild. Trick is gone from the market.",1),
  ("gone","flag lm_market_freed & flag lm_first_hour & flag lm_trick_gone","반지를 찾던 이도, 지키던 이도 이제 없다.","No one is left to want the ring or to guard it.",1)]),
 quest("sq_sand_source",("모래의 출처","Where the Sand Comes From"),("시간 모래는 어디서도 나지 않는다. 그런데 조합의 창고에서는 떨어지지 않는다.","Hour-sand is found nowhere, yet the Guild never runs out."),["tag lm_nail","tag lm_sift_seen","flag lm_bern_told","flag lm_pim_told","flag lm_sand_burned","flag lm_rally","flag lm_share"],[
  ("carts","flag lm_pim_told","야적장에 들어올 때 무겁던 수레가 나갈 때는 가볍다. 창고는 비어 있다.","Carts come into the yard heavy and leave light, yet the warehouse is empty."),
  ("nail","tag lm_nail","깨진 모래등 밑에서 손톱이 나왔다. 모래는 캔 것이 아니다.","There was a fingernail under the broken sand lamp. The sand was never mined."),
  ("bern","flag lm_bern_told","체질꾼 베른이 털어놓았다. 야적장 문을 열어 두었다.","Bern the sifter told us everything, and left the yard door open."),
  ("seen","tag lm_sift_seen","체질장을 보았다. 굳은 사람을 깎아 모래를 만든다. 장종을 쳐 알리거나, 가마에 다 부을 수 있다.","We saw the sifting hall. They file the stilled down to sand. We can ring the market bell and tell everyone, or pour it all into the furnace."),
  ("witness","flag lm_bern_witness","베른이 장마당에서 말하기로 했다. 장종을 치면 온다.","Bern has agreed to speak in the square. Ring the market bell."),
  ("crowd","flag lm_crowd_won","장터 사람들이 모래를 내려놓았다.","The market folk set down their sand."),
  ("exposed","flag lm_market_freed & !flag lm_sand_burned","조합이 물러났다. 남은 모래는 마흔 날 치. 빚꾼들이 스스로 장을 꾸린다.","The Guild is gone. There is sand for forty days, and the debtors run the market themselves.",1),
  ("burned","flag lm_market_freed & flag lm_sand_burned","모래를 모두 태웠다. 등이 꺼졌고, 사람들은 밧줄을 잡고 느리게 산다.","We burned all the sand. The lamps are out, and the people live slowly, hand over hand along the ropes.",1),
  ("share","flag lm_share","조합의 인장을 받았다. 셈은 이제 우리 것이기도 하다.","We took the Guild's seal. The sum is ours now, too.",1)])],"하루장터 서브퀘스트 셋")
# ── 조우 ──
book(R4,"encounters",[
 {"id":"lm_plaza","map":R4,"zone":"plaza","source":"original","waves":[{"round":3,"min":"hard","caller":"salome_plaza","sign":T("북문 쪽에서 미늘창 부딪는 소리가 난다","Halberds clatter at the north gate"),"text":T("북문을 지키던 경비가 달려온다","The guard from the north gate comes running"),"foes":[{"monster":"hourglass_guard","cell":[40,26]}]}]},
 {"id":"lm_sift","map":R4,"zone":"sift_hall","source":"original"},{"id":"lm_vault","map":R4,"zone":"vault_front","source":"original"},
 {"id":"lm_hall","map":R4,"zone":"hall_upper","source":"original","waves":[
  {"round":2,"min":"normal","sign":T("계단 밑에서 호루라기가 울린다","A whistle shrills at the foot of the stairs"),"text":T("아래층 경비 둘이 계단을 뛰어 올라온다","Two guards from below come pounding up the stairs"),"foes":[{"monster":"hourglass_guard","cell":[192,3]},{"monster":"hourglass_guard","cell":[191,2]}]},
  {"round":3,"min":"hard","sign":T("계단에서 모래 쏟아지는 소리가 난다","Sand hisses on the stairs"),"text":T("저울꾼이 자루를 끌고 올라온다","A weigher hauls a sack up into the room"),"foes":[{"monster":"sand_weigher","cell":[192,4]}]}]},
 {"id":"lm_pit","map":R4,"zone":"arena","source":"original"}],"하루장터 조우 보탬")
