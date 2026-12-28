"""별배 무덤 콘텐츠(월드 확장 R3): 몬스터·아이템·대화·퀘스트·조우. `python3 tools/maps/starwreck_story.py`"""
from content import *
R="starwreck"
ECHO=dict(resistances=["necrotic","psychic"],condition_immunities=["poisoned","exhaustion"],senses={"darkvision_tiles":12},creature_type="undead")
def crew(hair,weapon,parts=("sash",),**k): return {"skin":"#a8c0c8","hair":hair,"hair_style":"hair_long","eye_color":"#c8e8ff","eye_doll":{"white":False},"tunic":"#34466e","weapon":weapon,"outfit_parts":list(parts),"accent":"#8aa8d8","accent2":"#d8d0f0",**k}
monster("echo_sailor","bandit",("되풀이하는 선원","Looping Sailor"),"자체(별배). 마지막 한 시간을 되풀이하는 아스트란 선원. CR 3, 별빛 칼.",crew("#c8b8e0","scimitar"),drop=("traits","multiattack"),
 size="medium",cr=3,xp=700,level=5,xp_category="combatant",ac=15,hp=52,speed_tiles=6,actions=[atk("star_cutlass","별빛 칼","Star Cutlass",6,"1d8+4 slashing, 1d8 radiant")],multiattack={"count":2,"actions":["star_cutlass"]},ai={"style":"melee","role":"skirmisher"},**ECHO)
monster("echo_gunner","bandit",("되풀이하는 포수","Looping Gunner"),"자체(별배). 뒤에서 별빛 포를 쏜다. CR 3.",crew("#e8d8f0","light_crossbow",("sash","bandolier")),drop=("traits","multiattack"),
 size="medium",cr=3,xp=700,level=5,xp_category="combatant",ac=14,hp=44,speed_tiles=6,actions=[atk("star_shot","별빛 탄","Star Shot",6,"2d8+3 radiant","ranged",1,12),atk("gun_butt","개머리판","Gun Butt",5,"1d6+3 bludgeoning")],ai={"style":"skirmisher","role":"skirmisher"},**ECHO)
monster("echo_captain","bandit_captain",("선장 오르마","Captain Ormah"),"자체(별배). 되풀이 속의 선장. 순서를 틀린 것을 매 시간 다시 겪는다. CR 5, 마지막 구령(지혜 14, 겁먹음).",crew("#d8d8e8","longsword",("cape_collar","coat","sash"),armor="chain_shirt",body_type="body_f"),drop=("traits","multiattack","reactions"),
 size="medium",cr=5,xp=1800,level=7,xp_category="combatant",ac=16,hp=88,speed_tiles=6,actions=[atk("command_blade","지휘검","Command Blade",7,"1d10+4 slashing, 2d6 radiant"),
  burst("last_order","마지막 구령","The Last Order","wis",14,"3d6 psychic",{"shape":"sphere","radius_tiles":3},6,"5-6",[{"type":"apply_condition","id":"frightened","turns":1}])],multiattack={"count":2,"actions":["command_blade"]},ai={"style":"melee","role":"support"},**ECHO)
monster("star_mite","giant_spider",("별벌레","Star Mite"),"자체(별배). 별심장에서 새는 빛을 갉아 먹고 유리 껍질이 자란 벌레. CR 1, 약하지만 여럿. 물리면 빛이 튄다.",
 {"body":"spider","skin":"#4a5a8a","skin2":"#a8c8f0","hair":"#2a3458","eye_color":"#d8f0ff","skin_kind":"stone"},drop=("traits","multiattack","climb","web"),
 creature_type="monstrosity",size="small",cr=1,xp=200,level=3,xp_category="combatant",ac=14,hp=22,speed_tiles=7,actions=[atk("light_bite","빛 물기","Light Bite",5,"1d6+3 piercing, 1d6 radiant")],resistances=["radiant"],immunities=[],condition_immunities=[],ai={"style":"melee","role":"skirmisher"})
SENT={"skin":"#4a5068","hair":"#00000000","skin_kind":"metal","bare":True,"body_mul":{"shoulder":1.15,"waist":0.9,"depth":1.0,"arm_r":1.2,"leg_r":1.1,"head_r":0.8},"eye_color":"#90d0ff","eye_doll":{"white":False,"iris":[1.4,1.0]},"anatomy":{"skull":"helm","feet":"block","hands":"fist","body":["plates"],"stance":{"splay":6,"arms":12},"weight":"rigid"}}
CON=dict(creature_type="construct",immunities=["poison","psychic"],condition_immunities=["poisoned","charmed","frightened","exhaustion","paralyzed","petrified"],senses={"darkvision_tiles":12})
monster("star_sentry","king_golem",("별쇠 파수병","Star-Iron Sentry"),"자체(별배). 추락 뒤에도 배를 지키는 자동 인형. 번개 취약. CR 4, 한 줄 별빛(민첩 14, 재충전 5-6).",SENT,drop=("traits","multiattack","legendary","reactions","vulnerabilities","resistances"),
 size="medium",cr=4,xp=1100,level=6,xp_category="combatant",ac=17,hp=70,speed_tiles=5,vulnerabilities=["lightning"],actions=[atk("iron_palm","쇠 손바닥","Iron Palm",7,"2d6+4 bludgeoning"),burst("star_lance","별빛 창","Star Lance","dex",14,"5d6 radiant",{"shape":"line","length_tiles":8,"width_tiles":1},8)],multiattack={"count":2,"actions":["iron_palm"]},ai={"style":"melee","role":"defender"},**CON)
monster("heart_warden","king_golem",("별심장 파수","Warden of the Starheart"),"자체 우두머리(별배, 8레벨 넷). 기둥 둘을 끄면 주먹(별빛 줄)과 별빛 줄기의 주사위가 준다. 번개 취약. 별 터짐 건강 15(재충전 5-6), 전설 1.",
 {**SENT,"skin":"#3a4262","skin2":"#90c8ff","eye_color":"#d0f0ff","body_mul":{"shoulder":1.4,"waist":1.1,"depth":1.3,"arm":1.2,"arm_r":1.7,"leg_r":1.5,"head_r":0.7},"anatomy":{"skull":"helm","feet":"block","hands":"fist","body":["plates","spines"],"stance":{"splay":12,"arms":20,"crouch":6},"weight":"rigid"}},drop=("traits","multiattack","legendary","reactions","vulnerabilities","resistances"),
 size="large",cr=8,xp=3900,level=10,xp_category="miniboss",proficiency_bonus=3,ac=17,hp=236,speed_tiles=5,vulnerabilities=["lightning"],abilities={"str":21,"dex":10,"con":20,"int":10,"wis":14,"cha":8},saves={"str":8,"dex":0,"con":8,"int":0,"wis":5,"cha":-1},
 actions=[atk("warden_slam","별쇠 주먹","Star-Iron Slam",8,"2d8+5 bludgeoning, 2d8 radiant",reach=2),atk("star_ray","별빛 줄기","Star Ray",7,"2d6+3 radiant, 1d8 force","ranged",1,12),
  burst("nova","별 터짐","Nova","con",15,"5d8 radiant",{"shape":"sphere","radius_tiles":3},0,"5-6",[{"type":"apply_condition","id":"blinded","turns":1}])],
 multiattack={"count":2,"actions":["warden_slam","star_ray"]},legendary={"count":1,"actions":["star_ray"]},ai={"style":"melee"},**CON)
M=lambda stat,add,**k:{"type":"modify","stat":stat,"add":add,**k}
SP=lambda i,r="long",n=1:{"id":i,"recharge":r,"uses":n}
book(R,"items",[
 item("star_compass",("별빛 나침반","Starlight Compass"),"magic","rare",400,"goddess_tear","이니셔티브 +2, 지각 +2. 안개 걸음을 긴 휴식마다 1회. 바늘은 늘 집을 가리킨다 — 누구의 집인지는 말하지 않는다.",0.2,slot="amulet",equip={"skill_bonus":{"perception":2},"modifiers":[M("initiative",2)],"spells":[SP("misty_step")]}),
 item("navigators_coat",("항해사의 외투","The Navigator's Coat"),"magic","rare",440,"moon_silk_cloak","AC +1, 민첩 내성 +1, 광휘 저항. 스무 해 동안 떨어진 외투. 어깨에 별자리가 수놓여 있다.",1.2,"cloth",slot="cloak",equip={"ac":1,"grants":{"resistances":["radiant"]},"modifiers":[M("saving_throw_flat",1,ability="dex")]}),
 item("star_iron_blade",("별쇠 장검","Star-Iron Longsword"),"magic","rare",620,"moonstone_sword","장검 +1, 광휘 1d4 추가. 파수의 팔에서 벼린 것처럼 떨어져 나왔다. 어두운 곳에서 숨을 쉰다.",1.4,slot="weapon",base="longsword",bonus=1,equip={"modifiers":[M("weapon_damage_flat",1)]}),
 item("star_iron_bow",("별쇠 활","Star-Iron Bow"),"magic","rare",620,"moonstone_crossbow","장궁 +1, 피해 +1. 시위 대신 빛 한 가닥.",1.0,slot="weapon",base="longbow",bonus=1,equip={"modifiers":[M("weapon_damage_flat",1)]}),
 item("star_cutter",("별빛 갈고리칼","Star Cutter"),"magic","uncommon",240,"moonstone_dagger","단검 +1, 곡예 +1. 떠 있는 파편 위에서 줄을 끊던 칼.",0.5,slot="weapon",base="dagger",bonus=1,equip={"skill_bonus":{"acrobatics":1}}),
 item("starheart_shard",("별심장 조각","Starheart Shard"),"magic","rare",520,"magic_stone_8","주문 명중 +1, 주문 내성 DC +1. 빛의 화살을 짧은 휴식마다 1회. 아직 따뜻하다.",0.3,slot="ring",equip={"modifiers":[M("spell_attack",1),M("spell_save_dc",1)],"spells":[SP("guiding_bolt","short")]}),
 item("star_powder",("별가루","Star Powder"),"gear","uncommon",50,"mana_ice_shard","던지기: 반경 2칸, 민첩 DC 14 실패 시 광휘 3d6 + 실명 1턴.",0.1,use={"throw":{"radius":2,"save":"dex","dc":14,"fail":[{"type":"damage","dice":"3d6","damage_type":"radiant"},{"type":"apply_condition","id":"blinded","turns":1}]}}),
 item("kols_letter",("이렌 콜의 쪽지","Iren Kol's Note"),"misc","common",0,"loose_pages","「아인, 네가 배에 남아 있는 걸 안다. 못 데리러 가서 미안하다. 살아서 갚겠다. 이렌.」 스무 해 전 것이다.",0.0,"cloth"),
],"별배 무덤(월드 확장 R3) 아이템")
talk("sw_yug",("시계지기 유그","Yug the Timekeeper"),"friendly",[
 N("greet","노인이 지팡이로 땅에 금을 긋는다. 멀리서 쾅 소리가 난다. 「열둘. 점심때군.」 그가 솥을 불에 올린다. 해는 그대로다.","The old man scratches a line in the dirt with a staff. Somewhere below there is a crash. \"Twelve. That'll be noon.\" He sets a pot on the fire. The sun hasn't moved.",[
  O("「저 소리로 시간을 재?」","\"You tell time by that?\"","time"),O("「저 배는 뭐지?」","\"What is that ship?\"","ship"),O("「내려가는 길이 있나?」","\"Is there a way down?\"","way"),O("「식사 맛있게 하시오.」","\"Enjoy your meal.\"",fx="end")]),
 N("time","「해가 안 움직이는데 달리 뭘로 재나. 저 배는 한 시간에 한 번 떨어져. 하루 스물네 번. 이 경계 안에서 제시간 지키는 건 저거 하나야. 고요골 빵집도 내 금을 보고 불을 넣지.」","\"What else is there, when the sun won't budge? That ship comes down once an hour, twenty-four times a day. It's the only thing inside the border that's ever on time. The baker down in Stillvale lights the oven by my marks.\"",[
  O("「저걸 멈추면 곤란하겠군.」","\"So you'd be in trouble if it stopped.\"","stop"),O("「다른 걸 묻지.」","\"Something else.\"","greet")]),
 N("stop","유그는 오래 대답하지 않는다. 솥이 끓는다. 「처음 온 해에 밤마다 들었어. 비명을. 한 시간에 한 번. 똑같은 비명을.」 그가 뚜껑을 연다. 「멈춰 주게. 빵이야 냄새로 구우면 돼.」","Yug says nothing for a long time. The pot comes to a boil. \"My first year here I used to hear it at night. The screaming, once an hour. Always the same.\" The lid comes off. \"Stop it if you can. Bread can be baked by smell.\"",[
  O("「해 보겠소.」","\"I'll try.\"","way",fx="flag:sw_asked_by_yug")]),
 N("ship","「별에서 왔다더군. 해가 멈추기 다섯 해 전이야. 하늘이 한 번 접힌 것처럼 보이더니 저게 떨어졌어. 마을로 오다가 마지막에 홱 꺾었지. 누가 꺾었는지는 몰라. 고마운 사람이야.」","\"From the stars, they say. It was five years before the sun stopped. The sky looked as if someone had folded it, and then that came down. It was headed for the village, and at the last moment it swerved. I don't know who turned it, but I'm grateful.\"",[
  O("「살아남은 사람은?」","\"Did anyone survive?\"","alive",fx="flag:sw_heard_ship"),O("「내려가는 길이 있나?」","\"Is there a way down?\"","way",fx="flag:sw_heard_ship")]),
 N("alive","「몇은 걸어 나왔어. 북쪽 굴에서 한 달쯤 지내다 흩어졌지. 그중 하나가 유난히 젊었는데, 마지막까지 배에 대고 이름을 불렀어. 아인, 아인, 하고.」","\"A few walked out. They lived in a cave on the north side for a month or so, then scattered. One of them, very young, stayed to the last, calling a name at the ship. Ain. Ain.\"",[
  O("「내려가는 길은?」","\"Which way down?\"","way"),O("고개를 숙인다.","Bow your head.",fx="end")]),
 N("way","「셋이야. 동쪽 돌계단이 제일 무난해. 야영지 옆에 밧줄이 있고. 서쪽에 떠 있는 파편은 말리고 싶군. 밟을 수는 있는데 중간이 비었거든. 뛸 자신 있으면 갑판까지 바로야.」","\"Three. The stone steps to the east are easiest. There's a rope by the camp. I'd warn you off the floating wreckage to the west. It'll hold you, but there's a gap in the middle. If you trust your legs, it goes straight to the deck.\"",[
  O("「고맙소.」","\"Thank you.\"",fx="flag:sw_heard_ship end"),O("「배 이야기를 더 해 주시오.」","\"Tell me more about the ship.\"","ship")]),
 N("quiet","유그가 지팡이를 든 채 서 있다. 금은 열아홉에서 멈췄다. 「안 떨어지더군.」 그가 귀를 기울인다. 「…조용해. 이게 조용한 거였구나.」","Yug stands with the staff raised. The marks stop at nineteen. \"It didn't fall.\" The old head tilts, listening. \"...It's quiet. So this is what quiet is.\"",[
  O("「이제 시간은 어떻게 재지?」","\"How will you tell time now?\"","bread",fx="flag:sw_yug_thanked"),O("같이 듣는다.","Listen together.",fx="flag:sw_yug_thanked end")]),
 N("bread","「배고프면 점심이지.」 그가 솥에서 한 그릇을 떠 준다. 「이건 자네들 몫이야. 스무 해 치 금값이라 생각하게.」","\"When I'm hungry, it's noon.\" A bowl is ladled out for you. \"This is yours. Call it payment for twenty years of marks.\"",[
  O("받는다.","Accept it.",fx="give:supply_pack*2 xp:60 end")]),
 N("later","「배가 고프니 점심이군.」 유그가 솥을 젓는다.","\"I'm hungry, so it's noon.\" Yug stirs the pot.",[O("「맛있게 드시오.」","\"Enjoy it.\"",fx="end")])],
 starts=[("sw_yug_thanked","later"),("sw_loop_broken","quiet")],note="벼랑 야영지. 추락으로 시간을 재는 노인.")
talk("sw_madi",("유리 줍는 마디","Madi the Glass-Picker"),"indifferent",[
 N("greet","장갑 낀 손이 유리 조각을 햇빛에 비춘다. 「밟지 마. 그거 은화 석 닢이야.」 허리에 자루가 셋이다. 「살 거야, 팔 거야, 아니면 저 밑에서 죽을 거야?」","Gloved hands hold a shard of glass up to the light. \"Don't step on that. It's worth three silver.\" Three sacks hang at the picker's belt. \"Are you buying, selling, or going down there to die?\"",[
  O("물건을 본다.","Look at the wares.",fx="shop:madi_glass end"),O("「저 밑에 뭐가 있지?」","\"What's down there?\"","down"),O("「별심장이라는 걸 들어 봤나?」","\"Have you heard of a starheart?\"","heart",req="sw_heart_seen|sw_heard_ship"),
  O("별심장 조각을 판다. (금화 400)","Sell the starheart shard. (400 gold)","sold",req="sw_heart_broken !sw_shard_sold",fx="take:starheart_shard gold:400 flag:sw_shard_sold"),O("「됐어.」","\"Never mind.\"",fx="end")]),
 N("down","「별벌레. 빛을 먹어. 물리면 네 이가 다 빛나. 쇠 인형도 둘 돌아다니는데 번개를 싫어해. 비 오는 날 하나가 벼락 맞고 반나절 누워 있었거든. 비 오는 날이 있던 시절 얘기야.」","\"Star mites. They eat light. One bites you and your teeth glow. There are two iron dolls walking about as well, and they hate lightning. One took a bolt in a rainstorm and lay there half a day. That was back when it rained.\"",[
  O("「고마워.」","\"Thanks.\"","greet",fx="flag:sw_know_lightning")]),
 N("heart","마디가 처음으로 이쪽을 똑바로 본다. 「배 밑바닥에 있어. 푸른 거. 그거 한 조각이면 나는 여기를 뜬다. 깨서 가져와. 금화 사백.」 잠깐 뒤에 덧붙인다. 「깨면 그 비명도 멎을 거야. 둘 다 좋은 일이지. 안 그래?」","For the first time Madi looks straight at you. \"Bottom of the ship. Blue. With one piece of that I could leave this place. Break it and bring me some. Four hundred gold.\" After a moment: \"Break it and the screaming stops too. Good for everyone, right?\"",[
  O("「생각해 보지.」","\"I'll think about it.\"",fx="flag:sw_madi_offer end"),O("「조각 하나에 목숨 값이 들겠군.」","\"That shard might cost someone their life.\"","cost",fx="flag:sw_madi_offer")]),
 N("cost","「이미 떨어진 사람들이야.」 마디가 유리를 자루에 넣는다. 소리가 작다. 「…나도 알아. 한 시간마다 들으니까. 그러니까 얼른 뜨고 싶다고.」","\"They've already fallen.\" Madi slips the glass into a sack, quietly. \"...I know how it sounds. I hear them every hour. Why do you think I want to leave so badly?\"",[
  O("「알겠어.」","\"I see.\"",fx="end")]),
 N("sold","마디가 조각을 두 손으로 받는다. 얼굴이 파랗게 물든다. 「따뜻하네.」 한참 들여다보다 헝겊에 싼다. 「…이런 줄 알았으면 이백만 줬을 텐데.」 농담처럼 말하지만 웃지 않는다.","Madi takes the shard in both hands, and the blue light washes over the picker's face. \"It's warm.\" A long look, and then it goes into a cloth. \"...If I'd known it would be, I'd have offered two hundred.\" It's shaped like a joke, but Madi isn't laughing.",[
  O("돌아선다.","Turn away.",fx="end")])],note="유리 줍는 사람 겸 가게. 별심장을 깨서 팔라는 쪽.")
talk("sw_captain",("선장 오르마","Captain Ormah"),"hostile",[
 N("greet","갑판이 기운다. 바람이 분다. 이 골짜기에는 없는 바람이다. 선장이 난간을 붙잡고 소리친다. 「거기! 당직이 아니면 붙잡아라! 떨어진다!」 선원들이 이쪽을 본다. 그들의 눈에는 하늘이 비친다.","The deck lurches. A wind is blowing, though there is no wind in this ravine. The captain grips the rail and shouts, \"You there! If you're not on watch, hold on! We're falling!\" The crew turn toward you, and their eyes reflect a sky that isn't here.",[
  O("「당직 교대하러 왔습니다. 별판, 종, 돛, 심장 순서로.」","\"Reporting for watch. Star table, bell, sail, heart, in that order.\"","watch",req="sw_order_known"),
  O("(설득) 「명령을 내려 주십시오, 선장님.」","(Persuasion) \"Your orders, Captain.\"",ck="cha persuasion 15 orders fight"),
  O("(통찰) 「선장님. 이 시간을 전에도 겪지 않으셨습니까?」","(Insight) \"Captain. Haven't you lived this hour before?\"",ck="wis insight 15 again fight"),
  O("「당신들은 스무 해 전에 죽었소.」","\"You died twenty years ago.\"","dead"),
  O("무기를 든다.","Draw your weapons.","fight")]),
 N("watch","선장이 숨을 멈춘다. 「…별판부터.」 입술이 그 말을 따라 움직인다. 「별판부터였지. 그래. 피오가 외우던 거다.」 그녀가 옆으로 비켜선다. 「교대를 허가한다. 이번에는 기다리겠다.」","The captain's breath catches. \"...The star table first.\" Her lips shape the words again. \"The star table first. Yes. That's what Pio was always reciting.\" She steps aside. \"Relief granted. This time I'll wait.\"",[
  O("「감사합니다.」","\"Thank you, Captain.\"",fx="pacify:sw_crew flag:sw_aboard xp:120 end")]),
 N("orders","「명령?」 그 말이 닻처럼 그녀를 붙든다. 「그래. 명령. …종을 쳐라. 아니, 돛을. 아니.」 손이 떨린다. 「순서가 있었는데. 자네는 아나?」","\"Orders?\" The word holds her like an anchor. \"Yes. Orders. ...Ring the bell. No, the sail. No.\" Her hands shake. \"There was an order to it. Do you know it?\"",[
  O("「알아 오겠습니다.」","\"I'll find out.\"",fx="pacify:sw_crew flag:sw_aboard xp:120 end")]),
 N("again","바람이 멎는다. 아주 잠깐. 「…매번 셋을 잃어.」 그녀가 난간의 휜 자리를 본다. 「매번 이번에는 다르리라 생각하지. 자네는 처음 보는 얼굴이군. 그럼 이번에는 다를지도 모르겠다.」","The wind stops, only for a moment. \"...Every time, I lose three.\" She looks at the bent places in the rail. \"Every time I think this one will be different. I've never seen your face before. So perhaps it will.\"",[
  O("「이번에는 다를 겁니다.」","\"It will be.\"",fx="pacify:sw_crew flag:sw_aboard xp:120 end")]),
 N("dead","선원 하나가 웃다가 멈춘다. 선장의 얼굴에서 핏기가 가신다. 원래 없던 핏기다. 「반란이다.」 그녀가 조용히 말한다. 「내 배에서 그런 말을 하는 자는 없다.」","One of the sailors starts to laugh and stops. The color drains from the captain's face, though there was none to begin with. \"Mutiny,\" she says quietly. \"No one says such things on my ship.\"",[
  O("무기를 든다.","Draw your weapons.",fx="hostile:sw_crew end")]),
 N("fight","「침입자다! 갑판을 지켜라!」 스무 해 동안 십만 번도 더 떨어진 이들이 칼을 뽑는다.","\"Boarders! Hold the deck!\" Sailors who have fallen a hundred thousand times draw their blades.",fx="hostile:sw_crew end"),
 N("wait","「별판. 종. 돛. 심장.」 선장이 난간을 붙잡고 중얼거린다. 「이번에는 기다린다.」","\"Star table. Bell. Sail. Heart.\" The captain grips the rail, murmuring. \"This time I'll wait.\"",[O("움직인다.","Get moving.",fx="end")])],
 starts=[("sw_aboard","wait")],note="되풀이하는 갑판. 순서(당직 수칙)를 알면 판정 없이 지나간다.",on_enter={"map":R,"zone":"ship_deck","npc":"echo_0","requires":["!sw_loop_broken","!sw_aboard"]},
 after=[("isern","「자기 계산이 틀린 걸 매 시간 다시 보는 거네. …그거 진짜 싫다.」","\"So she has to watch her own mistake every hour. ...I'd hate that. I'd really hate that.\"","sw_aboard"),("sayra","「피오라는 애, 외웠대. 진짜로. 아무도 안 물어봤을 뿐이지.」","\"That kid Pio really did learn it. Nobody asked, that's all.\"","sw_aboard sw_order_known")])
talk("sw_warden",("별심장 파수","Warden of the Starheart"),"hostile",[
 N("greet","쇠로 된 거인이 푸른 구슬 앞에 서 있다. 가슴에서 녹슨 목소리가 나온다. 「심장실. 승무원만. 암호.」","An iron giant stands before the blue orb. A rusted voice grinds out of its chest. \"Heart room. Crew only. Watchword.\"",[
  O("「하늘이 부르면, 우리가 간다.」","\"When the sky calls, we go.\"","stand",req="sw_watchword"),
  O("(기만) 「암호는 오늘 바뀌었다. 확인해 봐.」","(Deception) \"The watchword changed today. Check your orders.\"",ck="cha deception 18 stand fight"),
  O("물러난다.","Step back.",fx="end"),O("「비켜라.」","\"Stand aside.\"","fight")]),
 N("stand","눈의 빛이 두 번 깜박인다. 「승무원 확인. 스무 해. 늦은 교대.」 거인이 무릎을 꿇고 팔을 내린다. 한쪽 팔이 어깨에서 떨어져 바닥에 꽂힌다. 스무 해를 버틴 이음매다. 날처럼 갈려 있다.","The light in its eyes blinks twice. \"Crew confirmed. Twenty years. Relief is late.\" The giant kneels and lowers its arms. One comes away at the shoulder and stands upright in the floor. Twenty years of strain have ground its edge as keen as a blade.",[
  O("별쇠를 뽑아 든다.","Pull the star-iron free.",fx="pacify:sw_heart flag:sw_warden_stood give:star_iron_blade xp:150 end")]),
 N("idle","거인은 무릎을 꿇은 채다. 남은 팔이 구슬을 가리듯 떠 있다. 「교대. 확인. 쉬어.」 자기에게 하는 말인 것 같다.","The giant is still kneeling, its remaining arm held before the orb as if to shade it. \"Relief. Confirmed. At ease.\" It seems to be talking to itself.",[O("지나간다.","Walk past.",fx="end")]),
 N("fight","「침입자. 심장을 지킨다. 심장을 지킨다. 심장을.」 기둥 둘이 밝아진다.","\"Intruder. Guard the heart. Guard the heart. Guard the.\" Two pillars blaze with light.",fx="hostile:sw_heart end")],
 starts=[("sw_warden_stood","idle")],note="우두머리. 암호(아인)·속임수로 물러나거나 싸움. 기둥 둘 = 비전 14.",on_enter={"map":R,"zone":"heart_hold","npc":"heart_warden","requires":["!sw_warden_stood","!sw_warden_down"]})
talk("sw_ain",("항해사 아인","Ain the Navigator"),"indifferent",[
 N("greet","키를 잡은 사람이 천천히 손가락을 편다. 스무 해 동안 쥐고 있던 손가락이다. 「…돌렸나요. 마을 쪽이었어요. 돌렸는데.」","The figure at the helm slowly uncurls fingers that have been clenched for twenty years. \"...Did I turn it? We were heading for the village. I turned the helm.\"",[
  O("「돌렸습니다. 마을은 무사해요.」","\"You did. The village is safe.\"","safe"),
  O("「스무 해가 지났습니다.」","\"It's been twenty years.\"","years")]),
 N("safe","아인이 웃는다. 그러다 갑판을 본다. 아무도 없다. 웃음이 천천히 내려온다. 「다들 어디 있죠?」","Ain smiles, and then looks at the deck. There is no one there. The smile slowly fades. \"Where is everyone?\"",[
  O("「떨어졌습니다. 이번에는 끝까지요.」","\"They fell. This time, all the way.\"","crew")]),
 N("years","「스무 해.」 아인은 그 말을 별자리 이름처럼 되풀이한다. 「그럼 베크도, 리사도, 이렌도. 다 스무 살을 더 먹었겠네요. 아니면.」 말을 맺지 않는다.","\"Twenty years.\" Ain repeats it like the name of a constellation. \"Then Beck and Lisa and Iren are all twenty years older. Or else.\" The sentence goes unfinished.",[
  O("「북쪽 굴에 돌무더기 여덟이 있습니다.」","\"There are eight cairns in the cave to the north.\"","crew",req="sw_survivors"),
  O("「선장님은 마지막까지 배에 있었습니다.」","\"The captain stayed with the ship to the end.\"","crew")]),
 N("crew","아인은 키에 이마를 댄다. 오래. 「…우리는 하늘이 비틀려서 온 거예요. 누가 해를 잡아당기고 있었어요. 막으려고 왔는데 별판이 해가 움직인다고 믿었죠.」 고개를 든다. 「해는 지금 어떤가요?」","Ain rests a forehead against the helm for a long time. \"...We came because the sky was bending. Someone was pulling at the sun. We came to stop it, but the star table took it for granted that the sun moves.\" Ain looks up. \"How is the sun now?\"",[
  O("「멈췄습니다. 열다섯 해째.」","\"Stopped. Fifteen years now.\"","choice"),
  O("(이렌) 「아인. 나야. 못 데리러 가서 미안하다.」","(Iren) \"Ain. It's me. I'm sorry I never came back for you.\"","iren",req="iren_in_party")]),
 N("iren","아인이 이렌의 얼굴에 손을 댄다. 「늙었네. 하사.」 이렌이 웃는다. 소리 없이. 「대위였어. 마지막엔.」 「거짓말.」 「응. 거짓말이야.」 두 사람은 한참 그대로 있다.","Ain touches Iren's face. \"You got old, Sergeant.\" Iren laughs without a sound. \"I made captain, in the end.\" \"Liar.\" \"Yes. I'm lying.\" They stay like that for a while.",[
  O("기다린다.","Wait.","choice",fx="flag:sw_iren_met_ain xp:80")]),
 N("choice","「심장은 한 번 더 쓸 수 있어요. 별계에 줄을 던질 수 있죠. 그 줄은 비틀린 하늘을 반대쪽에서 당겨요. 해를 쥔 손이 힘을 잃을 거예요. 대신 누가 키를 잡고 있어야 해요. 끝날 때까지.」 아인은 자기 손을 본다. 「저는 잡는 건 잘해요.」","\"The heart has one more use in it. I can cast a line to the astral. It would pull on the bent sky from the other side, and whoever is holding the sun would lose their grip a little. But someone has to hold the helm until it's over.\" Ain looks down at both hands. \"I'm good at holding on.\"",[
  O("「줄을 던져 주세요. 우리가 끝내겠습니다.」","\"Cast the line. We'll finish it.\"","signal",req="!sw_heart_broken"),
  O("「충분히 했습니다. 내려오세요.」","\"You've done enough. Come down.\"","ashore"),
  O("(이세른) 「별판의 기록을 내게 주오. 같은 가정이 틀린 사람이오.」","(Isern) \"Give me the star table's records. I made the same wrong assumption.\"","isern",req="isern_in_party !sw_heart_broken"),
  O("「심장실의 파수가 길을 막고 있어요.」","\"The warden in the heart room is in the way.\"","word",req="!sw_warden_down !sw_warden_stood !sw_watchword")]),
 N("word","「아, 그 애. 암호가 있어요. '하늘이 부르면, 우리가 간다.' 배 이름이 '대답하는 이'거든요.」 아인이 덧붙인다. 「상냥하게 말해 주세요. 스무 해를 혼자 서 있었으니까.」","\"Oh, that one. There's a watchword. 'When the sky calls, we go.' The ship is called the Answerer, you see.\" Ain adds, \"Say it kindly. It's been standing there alone for twenty years.\"",[
  O("「그러죠.」","\"I will.\"","choice",fx="flag:sw_watchword")]),
 N("signal","아인이 키를 돌린다. 배 밑에서 심장이 한 번 크게 뛴다. 빛 한 가닥이 하늘로 올라간다. 멈춘 해 옆을 지나, 보이지 않는 곳까지. 「걸렸어요.」 손등에 힘줄이 선다. 「가세요. 저는 여기 있을게요.」 그녀가 외투를 벗어 던져 준다. 「키를 잡을 땐 거추장스러워서요.」","Ain turns the helm. Beneath the ship the heart gives one great beat, and a thread of light climbs the sky, past the stopped sun and on out of sight. \"It's caught.\" The tendons stand out on Ain's hands. \"Go. I'll be here.\" A coat comes flying toward you. \"It gets in the way at the helm.\"",[
  O("외투를 받아 든다.","Catch the coat.",fx="flag:sw_line_lit give:navigators_coat give:star_compass xp:200 end")]),
 N("ashore","아인은 키에서 손을 떼지 못한다. 한 손가락씩 떼어 주어야 한다. 열 번째 손가락이 떨어지자 빛이 꺼진다. 배가 그냥 부서진 배가 된다. 「…가볍네요.」 자기 손을 들여다보며 말한다.","Ain can't let go of the helm. You have to loosen the fingers one at a time. When the tenth comes free, the light goes out, and the ship is only a broken ship. \"...They're so light,\" Ain says, looking at those hands.",[
  O("같이 사다리를 내려간다.","Go down the ladder together.",fx="flag:sw_signal_off flag:sw_ain_ashore give:star_compass xp:200 end")]),
 N("isern","아인이 이세른을 오래 본다. 「그쪽 식에도 사람이 죽었군요.」 「일곱이오.」 이세른이 대답한다. 「아직은.」 아인이 별판에서 얇은 결정판을 뽑아 건넨다. 「그럼 이번에는 해가 안 움직인다고 놓고 푸세요.」 배의 빛이 천천히 꺼진다.","Ain looks at Isern for a long time. \"People died of your equation, too.\" \"Seven,\" Isern answers. \"So far.\" Ain draws a thin crystal plate from the star table and holds it out. \"Then this time, solve it for a sun that doesn't move.\" The ship's light slowly goes out.",[
  O("이세른이 두 손으로 받는다.","Isern takes it in both hands.",fx="flag:sw_to_isern flag:sw_signal_off flag:sw_ain_ashore give:starheart_shard give:star_compass xp:200 end")]),
 N("hold","「아직 잡고 있어요.」 아인은 뒤를 돌아보지 않는다. 빛 한 가닥이 손 사이에서 떨린다. 「얼른 다녀오세요. 팔이 저리네요.」","\"Still holding.\" Ain doesn't look round. The thread of light trembles between two hands. \"Hurry back. My arms are going numb.\"",[O("「금방 끝내겠습니다.」","\"It won't be long.\"",fx="end")])],
 starts=[("sw_line_lit","hold")],note="되풀이가 풀린 뒤 깨어난 항해사. 신호·내려오기·이세른.",
 after=[("leonic","「남을 위해 키를 꺾은 손이다. 내 아버지가 저런 손을 가졌으면 좋았을 텐데.」","\"Those hands turned the helm for strangers. I wish my father had had hands like that.\"","sw_line_lit|sw_ain_ashore")])
talk("sw_ain_camp",("항해사 아인","Ain the Navigator"),"friendly",[
 N("greet","아인이 불가에서 그릇을 두 손으로 감싸고 있다. 유그가 무어라 투덜거리며 더 퍼 준다. 「여기 하늘은 안 움직이네요. 항해사한테는 쉬운 하늘이에요. 재미는 없고요.」","Ain sits by the fire with both hands wrapped around a bowl. Yug grumbles and ladles in more. \"The sky here doesn't move. For a navigator it's an easy one. Dull, though.\"",[
  O("「이제 어디로 가시겠습니까?」","\"Where will you go now?\"","where"),O("이렌의 쪽지를 건넨다.","Hand over Iren's note.","note",req="sw_survivors !sw_note_given",fx="take:kols_letter flag:sw_note_given"),O("「쉬세요.」","\"Rest well.\"",fx="end")]),
 N("where","「북쪽 굴에요. 돌무더기에 이름을 새로 새겨야 해요. 피오 자리가 비었거든요.」 아인이 나침반이 있던 자리를 만진다. 「그다음은 해가 지면 정할래요. 밤하늘을 보고 정하는 게 버릇이라.」","\"To the cave in the north. The names on the cairns want recutting, and Pio's place is empty.\" Ain touches the spot where the compass used to hang. \"After that I'll decide when the sun goes down. I'm used to choosing by the night sky.\"",[
  O("「곧 보게 될 겁니다.」","\"You'll see one soon.\"",fx="end")]),
 N("note","아인은 쪽지를 두 번 읽는다. 접는다. 다시 펴서 한 번 더 읽는다. 「글씨는 여전히 못 쓰네.」 그러고는 외투를 벗어 당신 어깨에 걸쳐 준다. 「심부름 값이에요. 저는 이제 불이 있으니까요.」","Ain reads the note twice, folds it, then unfolds it and reads it again. \"That handwriting never got any better.\" Then the coat comes off and settles around your shoulders. \"For the delivery. I've got a fire now.\"",[
  O("「고맙습니다.」","\"Thank you.\"",fx="give:navigators_coat xp:80 end")])],note="내려온 아인. 이렌의 쪽지 → 외투.")
book(R,"shops",[{"id":"madi_glass","shelf":[{"bag": "bag_vial", "count": 3}, {"bag": "bag_core", "count": 2}, {"bag": "bag_scroll_3", "count": 2}],"community":"starwreck","name":T("마디의 유리 자루","Madi's Sacks"),"source":"original","stock":[{"item":"potion_of_greater_healing","count":3},{"item":"star_powder","count":4},{"item":"supply_pack","count":2},{"item":"oil_flask","count":3},{"item":"thieves_tools","count":1}],"gold":520,"magic":{"count":4,"rarity_by_level":{"1":["uncommon"],"7":["uncommon","rare"]}}}],"별배 야영지 가게")
book(R,"quests",[
 quest("sq_long_fall",("스무 해째 추락","Twenty Years Falling"),("북쪽 벼랑 너머에서 별배 한 척이 한 시간마다 떨어진다. 스무 해째 같은 추락이다.","Beyond the northern cliffs a star-ship falls once an hour. It has been the same fall for twenty years."),["map starwreck","tag sw_fall_seen"],[
  ("yug","flag sw_asked_by_yug","시계지기 유그가 그 비명을 멈춰 달라고 했다.","Yug the timekeeper asked us to stop the screaming."),
  ("log","tag sw_log_read","항해 일지: 순서가 틀려 셋을 잃었다.","The ship's log: the order was wrong, and three were lost."),
  ("order","tag sw_order_known","당직 수칙: 별판, 종, 돛, 심장.","The watch rules: star table, bell, sail, heart."),
  ("math","tag sw_loop_math","별판의 식에서 틀린 줄을 찾았다. 빈 석판에 고쳐 새기면 고리가 풀린다.","We found the wrong line in the star table's equation. Carving the correction into the blank tablet will undo the loop."),
  ("aboard","flag sw_aboard","선장 오르마가 우리를 당직으로 받아들였다.","Captain Ormah accepted us as the relief watch."),
  ("landed","flag sw_loop_broken & !flag sw_heart_broken","배가 끝까지 떨어졌다. 되풀이가 풀렸다.","The ship fell all the way. The loop is undone.",1),
  ("shattered","flag sw_heart_broken","별심장을 깨뜨렸다. 비명은 멎었다. 신호를 보낼 힘도 함께 사라졌다.","We shattered the starheart. The screaming stopped, and any hope of a signal went with it.",1)]),
 quest("sq_navigator",("마지막 항해사","The Last Navigator"),("키를 잡은 채 스무 해를 떨어진 항해사 아인이 깨어났다.","Ain, the navigator who fell for twenty years with both hands on the helm, is awake."),["flag sw_loop_broken"],[
  ("survivors","tag sw_survivors","북쪽 굴에 살아남은 이들의 돌무더기와 이렌 콜의 글씨가 있다.","In the northern cave are the survivors' cairns, and Iren Kol's handwriting."),
  ("word","flag sw_watchword","파수의 암호: 「하늘이 부르면, 우리가 간다.」","The Warden's watchword: \"When the sky calls, we go.\""),
  ("iren","flag sw_iren_met_ain","이렌과 아인이 스무 해 만에 만났다.","Iren and Ain met again after twenty years."),
  ("line","flag sw_line_lit","아인이 하늘에 별빛 닻줄을 걸었다. 해를 쥔 손이 약해질 것이다.","Ain has cast a line of starlight into the sky. It will loosen the grip on the sun.",1),
  ("isern","flag sw_to_isern","별판의 기록을 이세른이 맡았다. 아인은 배에서 내려왔다.","Isern took the star table's records. Ain has come ashore.",1),
  ("ashore","flag sw_ain_ashore & !flag sw_to_isern","아인이 키를 놓고 배에서 내려왔다.","Ain let go of the helm and came ashore.",1),
  ("dead_ain","flag dead_ain","아인이 죽었다. 별판을 읽을 수 있던 마지막 사람이었다.","Ain is dead, the last who could read the star table.","fail")])],"별배 서브퀘스트 둘")
book(R,"encounters",[{"id":"sw_heart","map":R,"zone":"heart_hold","source":"original","spoils":[{"on":"heart_warden","item":"star_iron_blade"},{"on":"heart_warden","item":"star_iron_bow"}],"waves":[
  {"round":3,"min":"hard","caller":"heart_warden","sign":T("벽 속에서 유리 긁는 소리가 난다","Something scratches at the glass inside the walls"),"text":T("별벌레가 빛을 따라 나온다","Star mites crawl out toward the light"),"foes":[{"monster":"star_mite","cell":[27,20]},{"monster":"star_mite","cell":[28,22]}]}]},
 {"id":"sw_deck","map":R,"zone":"ship_deck","source":"original","waves":[{"round":2,"min":"hard","caller":"echo_0","sign":T("난간 너머에서 손이 올라온다","A hand reaches up over the rail"),"text":T("떨어졌던 선원 둘이 다시 갑판에 선다","Two sailors who fell stand on the deck again"),"foes":[{"monster":"echo_sailor","cell":[158,28]},{"monster":"echo_gunner","cell":[162,29]}]}]}],"별배 조우 보탬 — 별쇠 무기·증원")
