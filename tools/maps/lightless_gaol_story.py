"""빛 없는 옥 콘텐츠(월드 확장 R5): 몬스터·아이템·대화·퀘스트·조우 + 왕 앞의 새 말 둘. `python3 tools/maps/lightless_gaol_story.py`"""
from content import *
R5="lightless_gaol"
# ── 몬스터 ── 간수는 암시야가 없다(지역 규칙: 등불을 든 자는 들키고, 어둠 속 자는 보이지 않는다)
GUARD={"skin":"#8a8478","hair":"#4a4640","eye_color":"#ffcf70","eye_doll":{"white":False},"tunic":"#33323c","armor":"chain_mail","helmet":"#4c4a4e","weapon":"mace","anatomy":{"skull":"gaunt","stance":{"neck":10}}}
monster("lg_turnkey","wight",("등불 간수","Lamplit Turnkey"),"자체(빛 없는 옥, 3막 9레벨). 바탕 SRD 와이트 — 암시야를 뺐다(등불이 닿는 곳만 본다). 철퇴 + 등불 광휘. 밤의 반만 들어온 옥에서 굳다 만 몸.",GUARD,drop=("traits","senses","multiattack"),
 cr=4,xp=1100,level=6,xp_category="combatant",ac=15,hp=76,creature_type="undead",actions=[atk("turnkey_mace","간수의 철퇴","Turnkey's Mace",7,"2d6+4 bludgeoning, 1d6 radiant"),atk("lamp_throw","불티 뿌리기","Fling Embers",6,"2d6+2 fire","ranged",1,8)],multiattack={"count":2,"actions":["turnkey_mace","lamp_throw"]},ai={"style":"melee"})
monster("lg_chainman","wight",("사슬잡이 간수","Chain-Warder"),"자체(빛 없는 옥). 바탕 SRD 와이트 — 암시야 없음. 사슬은 3칸까지 닿고 근력 14에 실패하면 넘어뜨린다. 앞줄 뒤에서 후려 도망을 막는다.",{**GUARD,"tunic":"#3e2c28","helmet":"#5a3a30","weapon":"flail"},drop=("traits","senses","multiattack"),
 cr=5,xp=1800,level=7,xp_category="elite",ac=15,hp=90,creature_type="undead",actions=[atk("gaol_chain","옥 사슬","Gaol Chain",7,"1d10+4 bludgeoning",reach=3,on_hit=[{"type":"apply_condition","id":"prone","save":{"ability":"str","dc":14}}]),atk("chain_cast","사슬 던지기","Cast Chain",6,"1d8+4 bludgeoning","ranged",1,6)],multiattack={"count":2,"actions":["gaol_chain","chain_cast"]},ai={"style":"melee"})
monster("lg_drowned_convict","deep_shadow",("물 밑의 죄수","Drowned Convict"),"자체(빛 없는 옥 물 감옥). 바탕 깊은 그림자 — 물에서 오래 식어 냉기, 번개에 약하다. 빛 민감 그대로: 여기서는 등불이 무기다.",
 {"skin":"#46605c","hair":"#1c2826","tunic":"#22302e","eye_color":"#bfe8d8","eye_doll":{"white":False},"hunch":14,"arms_forward":True,"body_mul":{"waist":0.88,"arm":1.2},"anatomy":{"skull":"gaunt","hands":"claw","body":["wounds"],"stance":{"crouch":10,"arms":10}}},
 hp=58,vulnerabilities=["lightning"],actions=[atk("drag_under","끌어당기는 손","Drag Under",6,"1d8+4 bludgeoning, 1d6 cold",on_hit=[{"type":"apply_condition","id":"wet"}])],multiattack={"count":2,"actions":["drag_under"]})
monster("lg_bask","lamplighter",("간수장 바스크","Warden Bask"),"자체 보스(빛 없는 옥, 9레벨 넷). 바탕 점등인 카일렌 모르(같은 이가 등불을 맡겼다) — 큰 등으로 후려치고, 등을 터뜨려 눈멀게 한다(건강 15). 암시야 없음.",
 {"skin":"#8a7a68","hair":"#5a544c","beard":"beard_full","eye_color":"#ffb040","eye_doll":{"white":False},"tunic":"#2a2630","armor":"plate_armor","cloak":"cloak_of_protection","cloak_color":"#4a2a22","weapon":"maul","outfit_parts":["tabard"],"accent":"#6a3a26","accent2":"#c8903a","body_mul":{"arm":1.15,"chest":1.1},"anatomy":{"stance":{"neck":6}}},drop=("legendary",),
 cr=8,xp=3900,level=10,xp_category="boss",ac=17,hp=150,legendary={"count":1,"actions":["great_lamp"]},
 actions=[atk("great_lamp","큰 등 내리치기","Great Lamp",9,"2d8+5 bludgeoning, 1d8 radiant"),atk("warden_hook","간수장의 갈고리","Warden's Hook",9,"2d6+5 piercing","ranged",1,6),
  burst("lamp_burst","등불 터뜨리기","Burst the Lamp","con",16,"6d6 radiant",{"shape":"sphere","radius_tiles":2},4,"5-6",[{"type":"apply_condition","id":"blinded","turns":1}])],multiattack={"count":2,"actions":["great_lamp","warden_hook"]},ai={"style":"melee"})
monster("lg_taul","wight",("형리 타울","Taul the Headsman"),"자체(빛 없는 옥). 왕의 마지막 형리 — 사람이다. 맹세를 받아 풀면 배수로에서 함께 싸우고, 그냥 풀면 하던 일을 마치러 온다.",
 {"skin":"#7a5a40","hair":"#2a2420","tunic":"#3a2a26","armor":"leather_armor","weapon":"greataxe","outfit_parts":["glove_left"],"accent":"#5a2a22","body_mul":{"arm":1.2,"chest":1.12}},drop=("traits","senses","multiattack","resistances","immunities","condition_immunities","skills"),
 cr=5,xp=1800,level=8,xp_category="miniboss",ac=14,hp=112,creature_type="humanoid",abilities={"str":20,"dex":12,"con":18,"int":10,"wis":14,"cha":10},saves={"str":8,"dex":1,"con":7,"int":0,"wis":2,"cha":0},
 actions=[atk("headsmans_axe","형리의 도끼","Headsman's Axe",8,"1d12+5 slashing"),atk("thrown_hatchet","손도끼 던지기","Thrown Hatchet",7,"1d6+5 slashing","ranged",1,6)],multiattack={"count":2,"actions":["headsmans_axe","thrown_hatchet"]},ai={"style":"melee"})
# ── 아이템 ──
M=lambda stat,add,**k:{"type":"modify","stat":stat,"add":add,**k}
SV=lambda ab,add=1:M("saving_throw_flat",add,ability=ab)
SP=lambda i,r="long",n=1:{"id":i,"recharge":r,"uses":n}
book(R5,"items",[
 item("day_counter",("낮을 세던 검","The Day-Counter"),"magic","very_rare",960,"moonstone_sword","장검 +2, 타격에 광휘 1d4. 햇빛을 긴 휴식마다 1회. 아홉 자물쇠 안쪽 — 해 뜬 날수를 칼등에 새기던 기사의 것. 왕이 빼앗았다.",1.4,slot="weapon",base="longsword",bonus=2,equip={"on_hit":[{"type":"damage","dice":"1d4","damage_type":"radiant"}],"spells":[SP("daylight")]}),
 item("gaolers_ring",("간수의 고리","The Gaoler's Ring"),"magic","rare",310,"steel_ring","은신 +2, 암흑을 긴 휴식마다 1회. 열쇠를 꿰던 고리를 줄인 것 — 등불을 끄는 쪽이 끼게 되었다. 셋 이상 구한 보답.",slot="ring",equip={"skill_bonus":{"stealth":2},"spells":[SP("darkness")]}),
 item("patched_cloak",("여섯 번 기운 망토","The Six-Patched Cloak"),"magic","rare",420,"tanned_cloak","모든 내성 +1, 흔적 없이 걷기를 긴 휴식마다 1회. 여섯 사람이 제 죄수복에서 한 조각씩 뗐다. 여섯을 모두 데려온 보답.",1.2,"cloth",slot="cloak",equip={"saves":1,"spells":[SP("pass_without_trace")]}),
 item("roens_verdict",("로엔의 판결문","Judge Roen's Verdict"),"magic","very_rare",300,"tomb_ritual_amulet","품에 지니는 판결문. 지혜 내성 +1, 설득 +2, 명령을 긴 휴식마다 1회. 왕 앞에서 읽을 수 있다.",0.2,"paper",slot="amulet",equip={"modifiers":[SV("wis")],"skill_bonus":{"persuasion":2},"spells":[SP("command")]}),
 item("judges_gavel",("하스트의 판사봉","Hast's Gavel"),"magic","rare",330,"moonstone_mace","철퇴 +1, 타격에 역장 1d4. 진실의 구역을 긴 휴식마다 1회. 판사가 제 입으로 읽겠다며 손에서 내려놓은 것.",1.8,slot="weapon",base="mace",bonus=1,equip={"on_hit":[{"type":"damage","dice":"1d4","damage_type":"force"}],"spells":[SP("zone_of_truth")]}),
 item("condemned_hood",("사형수의 두건","The Condemned's Hood"),"magic","rare",260,"troll_hide_hood","겁먹음에 면역, 위협 +2. 눈구멍이 없는 두건인데, 쓰면 보인다.",0.4,"cloth",slot="head",equip={"grants":{"condition_immunities":["frightened"]},"skill_bonus":{"intimidation":2}}),
 item("lantern_glass",("간수장의 등유리","Warden's Lamp-Glass"),"gear","uncommon",60,"ice_crystal","던지기: 반경 2칸, 건강 DC 15 실패 시 광휘 2d6과 1턴 눈멂. 십오 년 치 빛이 유리에 배었다.",0.3,"glass",use={"throw":{"radius":2,"save":"con","dc":15,"fail":[{"type":"damage","dice":"2d6","damage_type":"radiant"},{"type":"apply_condition","id":"blinded","turns":1}]}}),
 item("lg_cell_keys",("감방 열쇠 뭉치","The Cell Keys"),"misc","common",1,"crypt_key","빛 없는 옥의 감방·창고·쪽문 열쇠. 초소 열쇠판에 걸려 있다.",0.5),
],"빛 없는 옥(월드 확장 R5) 아이템 — tools/maps/lightless_gaol_story.py가 굽는다. 값·수치는 같은 희귀도의 기존 마법 물품에 맞춤.")
# ── 칼레단: 우물 ──
talk("lg_well",("마른 우물","The Dry Well"),"indifferent",[
 N("start","탑 마당 한쪽에 우물이 있다. 두레박은 없고 밧줄만 새것이다. 가까이 서자 발밑에서 소리가 올라온다. 똑똑똑. 쉬고, 똑똑똑.","A well stands at one side of the tower yard. The bucket is gone, but the rope is new. As you come near, a sound rises from beneath your feet. Knock, knock, knock. A pause. Knock, knock, knock.",[
  O("돌을 세 번 두드려 답한다.","Knock back, three times.","answer"),O("귀만 기울인다.","Only listen.","listen")]),
 N("answer","소리가 뚝 멎는다. 한참 뒤, 한 번. 아주 살살. 누가 우는 것을 참으면서 두드린 것 같다.","The knocking stops dead. After a long while it comes once more, very softly, as if whoever it is were trying not to cry.",[O("밧줄을 살핀다.","Look at the rope.",fx="flag:lg_knock flag:lg_answered end")]),
 N("listen","소리는 지치지 않는다. 박자가 고르다. 이런 박자는 하루 이틀에 생기지 않는다.","The knocking doesn't tire. The rhythm is even, the kind that takes more than a day or two to learn.",[O("밧줄을 살핀다.","Look at the rope.",fx="flag:lg_knock end")])],
 note="서문 탑 마당에 처음 들어서면 한 번 — sq_gaolbreak의 발견.",on_enter={"map":"calledan","zone":"west_gate_tower_yard","requires":["!lg_gate_up"]},
 after=[("torvan","「저 두드림은 전장에서 쓰는 거다. 생존자 있음, 이라는 뜻이지.」","\"Soldiers knock like that. It means: survivors here.\"",""),("sayra","「왕이 우물을 말린 게 아니에요. 우물에 뭘 넣었다가, 덮어 둔 거지.」","\"The king didn't dry this well out. He put something in it and covered it over.\"","")])
talk("lg_descend",("우물 바닥","The Bottom of the Well"),"indifferent",[
 N("start","물은 없다. 벽에 난 굴을 지나자 돌로 지은 옥이 어둠 속에 서 있다. 멀리서 등불이 하나 지나간다. 사람이 등불을 든 것이 아니라, 등불이 사람을 끌고 가는 걸음이다.","There is no water. Beyond a tunnel in the wall, a gaol of dressed stone stands in the dark. A lamp goes by in the distance. The figure doesn't seem to carry it. The lamp leads, and the figure follows.",[
  O("지켜본다.","Watch.","watch")]),
 N("watch","간수가 돌부리를 스치고, 물웅덩이를 밟고, 쓰러진 수레를 돌아간다. 고개는 한 번도 빛 밖으로 나가지 않는다. 빛이 닿은 것만 있는 것이다. 이쪽이 등불을 들면, 있는 것이 된다.","The turnkey brushes a stone, treads through a puddle and walks around an overturned cart. Not once do the eyes leave the lamplight. Only what the light touches is there. Raise a light of your own, and you will be there too.",[
  O("불을 낮춘다.","Lower your light.",fx="flag:lg_rule end")])],
 note="우물 바닥에 처음 서면 한 번 — 지역 규칙(등불·어둠)을 보여 준다. 규칙은 무단 침입·은신 그대로.",on_enter={"map":R5,"zone":"well_bottom","requires":["!lg_gate_up"]},
 after=[("tis","「등만 끄면 우린 없는 사람이네. 익숙한 일이야.」","\"Put out the lamps and we don't exist. I've had practice at that.\"",""),("bruna","「해가 한 번도 안 든 데라 저녁도 반밖에 못 들어왔나 봐요. 그래서 걷는 거예요. 자지도 깨지도 못하고.」","\"No sun ever got in, so the evening only half did. That's why they walk. They can't sleep and they can't wake.\"","")])
# ── 간수 ──
talk("lg_turnkey",("등불 간수","A Turnkey"),"indifferent",[
 N("greet","간수는 당신의 얼굴을 보지 않는다. 당신 손에 등불이 있는지를 본다. 「…교대인가.」","The turnkey doesn't look at your face, only at your hand, to see whether there is a lamp in it. \"...Relief?\"",[
  O("(기만) 「교대다. 네 등은 기름이 다 됐어.」","(Deception) \"Relief. Your lamp's nearly dry.\"",ck="cha deception 16 relief caught",req="!lg_pass"),
  O("(통찰) 등불을 든 손을 본다.","(Insight) Watch the hand that holds the lamp.",ck="wis insight 13 hand blank"),
  O("「누구 명으로 여기를 지킵니까?」","\"Whose orders keep you here?\"","orders"),
  O("칼을 뽑는다.","Draw your weapon.","caught"),
  O("소리 없이 물러선다.","Step back without a sound.",fx="end")]),
 N("orders","「등을 맡긴 분이 있다. 꺼지기 전에는 온다고 하셨다.」 말과 말 사이가 길다. 「…안 꺼지더군.」","\"Someone left us the lamps, and said they'd be back before the lamps went out.\" The words come slowly. \"...They haven't gone out.\"",[
  O("「점등인이군요.」","\"The Lamplighter.\"","greet2",fx="flag:lg_lamp_origin"),O("물러선다.","Step away.",fx="end")]),
 N("greet2","등불이 조금 흔들린다. 「그 이름을 아는구나. 그럼 묻자. 밖은 밤이 되었나?」","The lamp shivers a little. \"You know that name. Then tell me. Has night come, up there?\"",[
  O("「아직입니다.」","\"Not yet.\"","notyet"),O("「되었습니다. 이제 쉬어도 됩니다.」","\"It has. You can rest now.\"",ck="cha deception 13 relief caught",req="!lg_pass")]),
 N("notyet","「그럼 계속 걸어야겠군.」 간수가 등을 고쳐 든다. 원망도 없는 목소리다.","\"Then I'd better keep walking.\" The turnkey shifts the lamp to the other hand. There is no complaint in the voice.",fx="end"),
 N("hand","손가락이 등자루에 감긴 채 굳었다. 놓지 못하는 것이다. 등불이 꺼지면 이 사람은 그 자리에 멈출 것이다. 벽의 등을 끄면 이들은 그쪽을 모른다.","The fingers have set around the handle and can't let go. If that lamp goes out, this one will stop where they stand. Put out the lamps on the walls, and they won't know those places are there.",[
  O("「교대다.」 (손을 등자루 밑에 받쳐 준다)","\"Relief.\" (Put a hand beneath the lamp to take its weight)",ck="cha deception 12 relief caught",req="!lg_pass"),O("물러선다.","Step away.",fx="end")]),
 N("blank","등불에 눈이 부셔 아무것도 보이지 않는다. 그쪽도 마찬가지인 모양이다.","The lamp dazzles you, and you can make out nothing. It seems to be the same for the one holding it.",[O("물러선다.","Step away.",fx="end")]),
 N("relief","「…교대.」 간수가 그 말을 오래 입에 넣고 있다. 「십오 년 만이군. 스무 밤이었나.」 허리에서 표찰을 떼어 건넨다. 이걸 달면 다른 등불들도 고개를 돌리지 않는다.","\"...Relief.\" The turnkey holds the word in their mouth a while. \"First in fifteen years. Or was it twenty nights?\" They unhook a tag from their belt and hand it over. Wear it, and the other lamps will not turn toward you.",[
  O("표찰을 단다.","Pin on the tag.",fx="flag:lg_pass xp:120 end")]),
 N("caught","등불이 눈높이까지 올라온다. 「얼굴이 없다. 표찰도 없다.」 다른 등불들이 한꺼번에 이쪽으로 돈다.","The lamp rises to eye level. \"No face. No tag.\" All at once, the other lamps turn your way.",fx="hostile end")],
 note="중립 간수 모두가 쓴다. 교대인 척하면 lg_pass(온 옥을 걸어 다닌다) — 간수장 대화가 그것을 알아본다.")
# ── 죄수 여섯 ── met 깃발이 서야 족쇄를 푼다(누구인지 알고 푼다)
def prisoner(who,nodes,**k): talk("lg_"+who,NAME[who],"friendly",nodes,**k)
NAME={"havel":("재망토 하벨","Havel of the Ashcloaks"),"siena":("노래꾼 시에나","Siena the Singer"),"pavel":("빵장수 파벨","Pavel the Baker"),"miro":("심부름꾼 미로","Miro the Runner"),"dorna":("서기 도르나","Dorna the Clerk"),"vera":("등지기 베라","Vera the Lamp-Keeper")}
prisoner("havel",[
 N("greet","기사가 벽에 기대앉아 있다. 발목에 쇠고랑, 어깨에 재 묻은 망토. 「등불 없이 왔군. 그럼 간수는 아니고. 밖은 며칠이나 지났소? 스무 밤 세고 그만뒀는데.」","A knight sits against the wall, a shackle on one ankle and an ash-stained cloak over the shoulders. \"No lamp. Then you're not a turnkey. How long has it been, outside? I counted twenty nights and gave up.\"",[
  O("「십오 년입니다.」","\"Fifteen years.\"","years"),O("「지금 나갈 겁니다. 싸울 수 있습니까?」","\"We're leaving now. Can you fight?\"","fight")]),
 N("years","하벨은 아무 말이 없다. 손가락을 하나씩 접다가 만다. 「딸이 여섯 살이었소.」 그리고 한참 뒤에. 「…나보다 나이가 많겠군.」","Havel says nothing. The fingers fold down one by one, then stop. \"My daughter was six.\" And after a long while: \"...She'll be nearly my age.\"",[
  O("「만나러 갑시다. 싸울 수 있습니까?」","\"Then let's go and find her. Can you fight?\"","fight")]),
 N("fight","「성문을 닫으라는 명을 받았소. 밖에 피난민이 삼백이었지. 안 닫았소. 그래서 여기요. 칼만 주면 어느 문이든 다시 막아서겠소.」","\"They ordered me to shut the city gate with three hundred refugees outside it. I didn't. So here I am. Give me a sword and I'll stand in any gate you like.\"",[
  O("「배수로에서 만납시다. 족쇄부터 풀겠습니다.」","\"Meet us at the storm drain. Let's get that shackle off.\"",fx="flag:lg_met_havel end")]),
 N("again","「족쇄는 저 고리에 걸려 있소. 조용히 하시오. 사슬은 소리가 크니까.」","\"The shackle's fixed to that ring. Go quietly. Chains carry.\"",[O("고개를 끄덕인다.","Nod.",fx="end")])],
 starts=[("lg_met_havel","again")],note="풀어 주면 배수로 싸움에 함께 선다(allies).",after=[("leonic","「삼백 명을 위해 문 하나를 안 닫았다. 그런 명을 받으면 나도 그럴 수 있을까.」","\"One gate left open for three hundred. I wonder if I'd have the nerve.\"","")])
prisoner("siena",[
 N("greet","노랫소리가 난다. 입을 다물고 부르는 노래다. 당신을 보자 노래가 먼저 멎고, 그다음에 사람이 놀란다. 「…이 노래, 들렸어요? 큰일이네. 안 들리게 부르는 연습만 했는데.」","Someone is singing with their mouth closed. When you appear, the song stops first and the singer startles second. \"...Could you hear that? Oh no. All I've practised is not being heard.\"",[
  O("「무슨 노래입니까?」","\"What song is it?\"","song"),O("「걸을 수 있겠습니까?」","\"Can you walk?\"","walk")]),
 N("song","「자장가예요. 끝에 '아침에 보자'가 나와서 금지됐어요. 왕이 아침이라는 말을 싫어해서. 아이들이 물으니까요. 아침이 뭐냐고.」","\"A lullaby. It ends with 'see you in the morning', so they banned it. The king didn't care for the word. Children kept asking what a morning was.\"",[
  O("「밖에서 끝까지 불러 주세요.」","\"Sing it to the end for us, outside.\"","walk")]),
 N("walk","「걷는 건 돼요. 달리는 건 모르겠어요.」 시에나가 발목을 들어 보인다. 쇠가 닿은 자리가 하얗다. 「복도에서 큰 소리가 나면 나는 못 버텨요. 그건 알아 둬요. 다들 밀고 나갈 거고, 난 밀리는 쪽이에요.」","\"Walk, yes. Run, I don't know.\" Siena lifts an ankle. The skin beneath the iron is white. \"If things get loud in that corridor, I won't make it. You should know that. Everyone will push, and I'm the kind who gets pushed.\"",[
  O("「조용히 나갈 겁니다. 배수로에서 봅시다.」","\"We'll do it quietly. Meet us at the drain.\"",fx="flag:lg_met_siena end")]),
 N("again","「조용히요. 난 조용한 건 잘해요.」","\"Quietly. I'm good at quietly.\"",[O("고개를 끄덕인다.","Nod.",fx="end")])],
 starts=[("lg_met_siena","again")],note="큰 빗장(폭동)을 돌리면 복도에서 밀려 죽는다 — 미리 말해 준다.")
prisoner("pavel",[
 N("greet","얼굴이 둥근 사람이 벌떡 일어난다. 「살려 주러 왔습니까? 나, 나부터요. 나부터 풀어 줘요. 말은 나가서 합시다.」 다른 죄수들보다 뺨이 붉다. 물그릇도 차 있다.","A round-faced prisoner springs up. \"Are you here to save us? Me, me first. Let me out first, we can talk outside.\" The cheeks have more colour than the others' did. The water bowl is full.",[
  O("「왜 갇혔습니까?」","\"Why are you in here?\"","why"),
  O("(통찰) 물그릇을 본다.","(Insight) Look at the water bowl.",ck="wis insight 15 bowl why"),
  O("「명부에 당신 이름만 잉크 색이 다르더군요.」","\"In the register, your name is in a different ink.\"","bowl",req="lg_pavel_ink"),
  O("「배수로로 가세요. 풀어 드리죠.」","\"Go to the drain. I'll get you out.\"","go")]),
 N("why","「저녁이 길다고 했지요. 가게 앞에서. 농담이었어요. 빵이 안 식는다고.」 파벨이 웃는다. 눈은 문 쪽 복도를 보고 있다.","\"I said the evening was a long one. In front of my shop. It was a joke, the bread never cools.\" Pavel laughs. The eyes stay on the corridor behind you.",[
  O("(통찰) 그 눈이 가는 데를 본다.","(Insight) Follow the eyes.",ck="wis insight 15 bowl go"),O("「배수로에서 만납시다.」","\"Meet us at the drain.\"","go")]),
 N("bowl","파벨의 웃음이 그대로 굳는다. 「…이름을 다섯 대면 보내 준다고 했어요. 다섯을 댔어요. 하벨, 시에나, 미로, 도르나, 베라.」 목소리가 작아진다. 「그런데 아직 여깁니다. 누가 나가면 신호를 하래요. 물통을 두 번 치라고.」","The smile sets on Pavel's face. \"...They said five names and I could go home. I gave them five. Havel, Siena, Miro, Dorna, Vera.\" The voice shrinks. \"And I'm still here. If anyone gets out, I'm to signal. Two knocks on the pail.\"",[
  O("「이번엔 거꾸로 해요. 간수들을 반대편으로 부르세요.」","\"This time, do it backwards. Send them the wrong way.\"",ck="cha persuasion 14 turned shame"),
  O("「나가서 다섯 사람에게 직접 말하세요. 그게 조건입니다.」","\"You'll tell those five yourself, outside. That's my condition.\"","turned"),
  O("「당신은 여기 두고 가겠습니다.」","\"You're staying here.\"","leave")]),
 N("turned","파벨이 물통을 뒤집어 놓는다. 한 번 만져 보고 발로 밀어낸다. 「…말할게요. 미로한테 먼저. 그 애가 제일 작았으니까.」","Pavel turns the pail upside down, touches it once, and pushes it away with a foot. \"...I'll tell them. Miro first. Miro was the smallest.\"",[
  O("「족쇄를 풀겠습니다.」","\"Then let's get that shackle off.\"",fx="flag:lg_met_pavel flag:lg_pavel_turned flag:lg_pavel_known xp:120 end")]),
 N("shame","「못 해요. 들키면…」 파벨은 물통을 끌어안는다. 「그래도 풀어는 줄 거지요?」","\"I can't. If they catch me...\" Pavel hugs the pail. \"You'll still let me out, though?\"",[
  O("「나가서 다섯 사람에게 직접 말하세요.」","\"You'll tell those five yourself, outside.\"","turned"),O("「당신은 여기 두고 가겠습니다.」","\"You're staying here.\"","leave")]),
 N("leave","파벨은 붙잡지 않는다. 「…그래요. 그게 맞지요.」 등 뒤에서 물통을 치는 소리는 끝까지 나지 않았다.","Pavel doesn't beg. \"...Yes. That's fair.\" You listen for the pail as you go. The knock never comes.",fx="flag:lg_pavel_left flag:lg_pavel_known end"),
 N("go","「고마워요. 정말 고마워요.」 파벨은 물통을 품에 안는다. 빈손으로 나가는 사람은 물통을 챙기지 않는다.","\"Thank you. Oh, thank you.\" Pavel gathers up the pail. People who are leaving for good don't take the pail.",[
  O("족쇄를 살핀다.","See to the shackle.",fx="flag:lg_met_pavel end")]),
 N("again","「족쇄는요? 풀리겠지요?」","\"The shackle? It'll come off, won't it?\"",[
  O("(통찰) 왜 물통을 안고 있는지 본다.","(Insight) Consider why Pavel is holding the pail.",ck="wis insight 15 bowl stay",req="!lg_pavel_known"),
  O("「명부에 당신 이름만 잉크 색이 다르더군요.」","\"In the register, your name is in a different ink.\"","bowl",req="lg_pavel_ink !lg_pavel_known"),O("고개를 끄덕인다.","Nod.",fx="end")]),
 N("stay","파벨이 얼른 물통을 내려놓는다. 「그냥, 버릇이에요.」","Pavel sets the pail down quickly. \"Just habit.\"",[O("돌아선다.","Turn away.",fx="end")]),
 N("left","파벨은 벽을 보고 앉아 있다. 물통은 문밖에 나와 있다.","Pavel sits facing the wall. The pail has been put outside the door.",[
  O("「마음이 바뀌었습니다. 다섯 사람에게 직접 말하세요.」","\"I've changed my mind. You'll tell those five yourself.\"","turned"),O("지나친다.","Walk on.",fx="end")])],
 starts=[("lg_met_pavel","again"),("lg_pavel_left","left")],note="밀고한 사람. 모르고 풀면 배수로에서 간수 둘이 앞을 막는다. 알고 설득하면 광장에 선다. 단서: 명부의 잉크, 물그릇.")
prisoner("miro",[
 N("greet","열여섯쯤 된 심부름꾼이 창살에 이마를 대고 있다. 「똑똑똑, 들었죠? 내가 쳤어요. 사슬이 우물까지는 닿거든요. 거기서 딱 멈춰요. 더럽게 딱.」","A runner of about sixteen has their forehead against the bars. \"Knock, knock, knock. You heard it? That was me. The chain used to reach as far as the well, and not one step further.\"",[
  O("「들었다. 그래서 왔어.」","\"We heard. That's why we came.\"","heard"),O("「왜 잡혔니?」","\"What did they take you for?\"","why")]),
 N("heard","미로가 창살에서 이마를 뗀다. 자국이 두 줄 남았다. 「…진짜요? 나 그거 셌는데. 만 번 넘어서 그만 셌는데.」","Miro lifts away from the bars, and there are two lines pressed into the skin. \"...Really? I kept count, you know. I stopped after ten thousand.\"",[O("「배수로 길을 아니?」","\"Do you know the way to the drain?\"","way")]),
 N("why","「편지요. 도르나 누나, 아니 서기님이 판결문을 베껴서 줬어요. 여덟 통. 일곱은 돌렸어요. 마지막 집에서 빵장수 아저씨를 만났고요.」","\"Letters. Dorna the clerk copied out the verdict and gave me eight. I delivered seven. At the last house I ran into the baker.\"",[
  O("「빵장수 파벨?」","\"Pavel, the baker?\"","way",fx="flag:lg_pavel_ink"),O("「배수로 길을 아니?」","\"Do you know the way to the drain?\"","way")]),
 N("way","「마당 동쪽 쪽문이요. 열쇠는 초소 열쇠판에 있고요. 아니면 물 감옥 뒤 토사 물길. 수문은 물 건너 감개로 올리는데, 엄청 시끄러워요. 돌리는 사람은 뒤에 남고. 그래서 아무도 못 나갔어요.」","\"The wicket on the east side of the yard. The key's on the board in the guard post. Or there's a silt pipe behind the water gaol. You raise the gate with a winch across the water, and it screams. And whoever turns it stays behind. That's why nobody ever got out.\"",[
  O("「이번엔 우리가 남아서 돌리마.」","\"This time we'll stay and turn it.\"",fx="flag:lg_met_miro flag:lg_drain_known end")]),
 N("again","「여섯이에요. 셋은 이 층, 도르나 님은 위, 베라 할머… 베라 님은 아래. 파벨 아저씨까지.」","\"There are six of us. Dorna's upstairs, Vera's below, and the rest are on this floor. With Pavel.\"",[O("고개를 끄덕인다.","Nod.",fx="end")])],
 starts=[("lg_met_miro","again")],note="우물을 두드린 사람. 길 셋(쪽문·토사 물길·감개)을 알려 준다.")
prisoner("dorna",[
 N("greet","의자에 묶인 서기가 눈을 뜨지 않고 말한다. 「열두 번째 묻는 거라면 열두 번째 대답하지요. 베꼈습니다. 여덟 부. 잘 썼어요.」","The clerk is tied to a chair, eyes shut. \"If you're here to ask a twelfth time, I'll answer a twelfth time. I copied it. Eight copies. In a good clear hand.\"",[
  O("「우리는 묻는 사람이 아닙니다.」","\"We're not here to ask.\"","free"),O("「판결문을 말하는 겁니까?」","\"The verdict?\"","verdict",fx="flag:lg_judge_known")]),
 N("free","도르나가 눈을 뜬다. 한참 당신을 보고, 그다음 당신 손을 본다. 등불이 없다. 「…아.」","Dorna's eyes open. They rest on you for some time, and then on your hands. No lamp. \"...Oh.\"",[O("「판결문이 뭡니까?」","\"What is this verdict?\"","verdict",fx="flag:lg_judge_known"),O("「배수로에서 만납시다.」","\"Meet us at the storm drain.\"","mold")]),
 N("verdict","「로엔 하스트 판사가 의식 전날 썼지요. 왕을 피고로 놓고. 원본은 간수장이 태우다 말았어요. 반쪽이 저 화로에 있을 겁니다. 나머지 반은 판사님 머릿속에 있고. 판사님은 물 감옥보다 더 아래 계십니다.」","\"Judge Roen Hast wrote it the day before the ritual. With the king as the accused. The warden began to burn the original and couldn't finish. Half of it should be in that brazier. The other half is in the judge's head, and the judge is deeper than the water gaol.\"",[
  O("「가져가겠습니다.」","\"We'll take it down.\"","mold")]),
 N("mold","「하나 더.」 도르나가 혀 밑에서 밀랍 조각을 꺼낸다. 「증거 보관실 아홉 자물쇠 가운데 여덟째. 본을 떠 두었어요. 서기는 뭐든 베끼니까요.」","\"One more thing.\" Dorna takes a scrap of wax from beneath the tongue. \"The evidence room has nine locks. This is the eighth. I took a mould of it. Clerks copy everything.\"",[
  O("밀랍 본을 받는다.","Take the mould.",fx="flag:lg_met_dorna flag:lg_wax_mold end")]),
 N("again","「손목이 저려요. 그 말은 심문 기록에 꼭 적으라고 했는데 안 적더군요.」","\"My wrists have gone numb. I asked them to put that in the record. They didn't.\"",[O("고개를 끄덕인다.","Nod.",fx="end")])],
 starts=[("lg_met_dorna","again")],note="판결문을 베낀 서기. 여덟째 자물쇠의 밀랍 본을 준다.")
prisoner("vera",[
 N("greet","물이 빠진 바닥에 늙은 등지기가 서 있다. 젖은 옷이 벽에 붙은 이끼 같다. 「물을 뺐구려. 저것들도 같이 일어났을 텐데. 불 있소? 저것들은 불을 싫어해. 위에 있는 것들은 불만 좋아하고.」","An old lamp-keeper stands on the drained floor, clothes clinging like moss to a wall. \"So you let the water out. That'll have woken the others. Have you a light? The ones down here hate it. The ones upstairs love nothing else.\"",[
  O("「왜 여기 갇혔습니까?」","\"Why did they put you down here?\"","why"),O("「나갑시다. 족쇄를 풀겠습니다.」","\"We're leaving. Let me get that shackle.\"","go")]),
 N("why","「등 하나를 껐지. 우물 옆 등. 어린것이 밖으로 두드리러 가는데 훤하잖소. 그래서 껐어. 간수가 등을 끄면 물에 넣는 게 여기 법이오.」","\"I put out a lamp. The one by the well. That child was creeping out to knock, lit up like a feast day. So I put it out. When a turnkey puts out a lamp, they go in the water. That's the rule here.\"",[
  O("「간수였군요.」","\"You were a turnkey.\"","was")]),
 N("was","「마흔 해. 문을 잠그는 일을 마흔 해 했는데, 연 건 하나도 없네.」 베라가 젖은 손을 들여다본다. 「이제 하나 열어 봅시다.」","\"Forty years. Forty years of locking doors, and I never opened one.\" Vera looks down at wet hands. \"Let's open one now.\"",[
  O("「배수로에서 만납시다.」","\"Meet us at the drain.\"","go")]),
 N("go","「일이 틀어지면 달리시오. 수문 줄은 내가 잡고 있을 테니. 늙은이는 달리기보다 버티기를 잘해.」","\"If it goes wrong, run. I'll hold the gate rope. Old folk are better at holding on than running.\"",[
  O("「아무도 안 남습니다.」","\"Nobody stays behind.\"",fx="flag:lg_met_vera end")]),
 N("again","「불을 낮추지 마시오. 여기서만은.」","\"Keep your light up. Here and nowhere else.\"",[O("고개를 끄덕인다.","Nod.",fx="end")])],
 starts=[("lg_met_vera","again")],note="등을 끈 간수. 파티가 배수로에서 달아나면(lg_fled) 수문 줄을 잡고 남는다 — 미리 말해 준다.")
talk("lg_waiting",("배수로에 모인 사람들","Those Waiting at the Drain"),"friendly",[
 N("greet","물소리 옆에 사람들이 등을 맞대고 앉아 있다. 등불은 없다. 서로의 숨소리로 수를 센다.","They sit back to back beside the running water, with no lamp between them, and count themselves by the sound of breathing.",[
  O("「수문을 올리면 온 옥이 듣습니다. 우리가 네 라운드는 막겠습니다.」","\"When the gate goes up, the whole gaol will hear. We'll hold them while you crawl out.\"","plan"),
  O("「조금만 더 기다려요.」","\"A little longer.\"",fx="end")]),
 N("plan","누군가 고개를 끄덕인다. 어두워서 누군지는 모른다. 「감개는 물 건너예요. 우리는 문 앞에 붙어 있을게요.」","Someone nods. It's too dark to see who. \"The winch is across the water. We'll be right up against the gate.\"",[O("감개 쪽을 본다.","Look toward the winch.",fx="flag:lg_drain_known end")])],
 note="풀려난 이들이 배수로에서 함께 쓰는 말.")
# ── 형리 타울(마지막 문) ──
talk("lg_taul",("형리 타울","Taul the Headsman"),"indifferent",[
 N("greet","문은 잠겨 있지 않았다. 안에 큰 사람이 무릎을 꿇고 앉아 있다. 무릎 앞에 두건이 개켜 있다. 「글을 못 읽나. 열지 말라고 새겼는데.」","The door wasn't locked. A big figure kneels inside, a folded hood on the floor before their knees. \"Can't you read? I cut it deep enough. Do not open.\"",[
  O("「잠겨 있지도 않았습니다. 왜 안 나갑니까?」","\"It wasn't even locked. Why haven't you left?\"","why"),O("「누구십니까?」","\"Who are you?\"","who")]),
 N("who","「왕의 형리. 마지막 형리. 서른한 명을 쳤다. 서른두 번째가 판사였지. 도끼를 들었다가 내려놓았다. 그래서 나도 판결을 받았다. 새벽에 사형.」 그가 어깨를 으쓱한다. 「새벽이 안 오더군.」","\"The king's headsman. The last one. I took thirty-one heads. The thirty-second was to be the judge's. I raised the axe and put it down again, so they sentenced me too. Execution at dawn.\" A shrug. \"Dawn never came.\"",[
  O("「그럼 이제 나가도 되겠군요.」","\"Then you're free to go.\"","why")]),
 N("why","「명은 아직 살아 있다. 왕이 거두지 않았어. 이 문을 나가면 나는 하던 일을 마치러 간다. 그게 몸에 뱄다. 그래서 안 나간다.」 옆에 놓인 도끼날에는 먼지가 없다.","\"The order still stands. The king never took it back. If I walk out of here, I go and finish the job. It's in my bones by now. So I don't walk out.\" There is no dust on the axe beside them.",[
  O("「판결문에 적혀 있습니다. '이에 모든 형을 멈춘다.'」","\"It's in the verdict. 'All sentences are hereby stayed.'\"","oath",req="lg_verdict|lg_judge_free|lg_roen_stay"),
  O("「명을 거둘 사람이 없으면, 당신이 거두세요.」","\"If no one will withdraw the order, withdraw it yourself.\"",ck="cha persuasion 17 oath wild_warn"),
  O("「나오세요. 뒷일은 우리가 감당합니다.」","\"Come out. We'll deal with what follows.\"","wild"),
  O("「원하는 게 뭡니까?」","\"What do you want?\"","want"),
  O("「여기 계십시오.」","\"Then stay.\"","left")]),
 N("want","「판결대로. 깨끗하게. 새벽은 못 기다리겠고.」 그가 두건을 당신 쪽으로 민다. 「서른한 명한테 내가 해 준 만큼만.」","\"What I was sentenced to. Done clean. I can't wait for dawn any more.\" The hood is pushed toward you. \"No worse than I did for the thirty-one.\"",[
  O("두건을 씌운다. 끝내 준다.","Put the hood on, and end it.","ended"),
  O("「판결문에 적혀 있습니다. '이에 모든 형을 멈춘다.'」","\"It's in the verdict. 'All sentences are hereby stayed.'\"","oath",req="lg_verdict|lg_judge_free|lg_roen_stay"),
  O("「명을 거둘 사람이 없으면, 당신이 거두세요.」","\"If no one will withdraw the order, withdraw it yourself.\"",ck="cha persuasion 17 oath wild_warn"),
  O("「나는 못 합니다. 여기 계십시오.」","\"I can't do that. Stay here.\"","left")]),
 N("wild_warn","「말은 좋군. 도끼는 말을 안 들어.」 그의 손이 저절로 자루를 찾는다. 「문을 닫고 가라. 아니면 열어 두든지. 그건 네가 정해라.」","\"Fine words. The axe doesn't listen to words.\" A hand finds the haft on its own. \"Shut the door when you go. Or leave it open. That's for you to say.\"",[
  O("열어 둔다.","Leave it open.","wild"),O("닫는다.","Shut it.","left"),O("두건을 씌운다. 끝내 준다.","Put the hood on, and end it.","ended")]),
 N("oath","타울은 그 말을 입으로 따라 한다. 모든 형을. 멈춘다. 형리가 평생 한 번도 들어 본 적 없는 문장이다. 그가 일어선다. 천장이 낮다. 「…배수로라고 했지. 문 하나쯤은 막아 주마. 서른한 명 몫으로.」","Taul shapes the words one at a time. All sentences. Stayed. In a lifetime of this work, no one ever said that sentence aloud. The headsman stands, and the ceiling is suddenly low. \"...The drain, you said. I'll hold a door for you. On behalf of the thirty-one.\"",[
  O("「거기서 봅시다.」","\"We'll see you there.\"",fx="flag:lg_met_taul flag:lg_taul_oath flag:lg_taul_wire xp:180 give:condemned_hood end")]),
 N("wild","타울은 오래 앉아 있다가 도끼를 짚고 일어선다. 고맙다고도 하지 않는다. 「나는 말했다.」 발소리가 어둠 속으로 들어간다. 배수로 쪽이다. 두건은 바닥에 남지 않았다.","Taul sits a long time, then rises, leaning on the axe. There is no thank-you. \"I told you.\" The footsteps go off into the dark, toward the drain. The hood is not on the floor any more.",[
  O("빈 방을 본다.","Look at the empty room.",fx="flag:lg_met_taul flag:lg_taul_wild flag:lg_taul_wire end")]),
 N("ended","그는 떨지 않는다. 당신 손이 떨리자 한 번 고쳐 잡아 준다. 끝난 뒤 방은 아까보다 넓다. 벽에 서른한 개의 이름이 새겨져 있다. 서른두 번째 자리는 비워 두었는데, 거기에 이제 막 판 글자가 있다. 타울.","There is no trembling. When your own hand shakes, Taul steadies it for you. Afterward the room is larger than it was. Thirty-one names are cut into the wall. The thirty-second place has been left empty, but for letters freshly carved: Taul.",[
  O("두건을 챙긴다.","Take the hood.",fx="flag:lg_met_taul flag:lg_taul_ended flag:lg_taul_wire xp:120 give:condemned_hood end")]),
 N("left","「그래. 그게 제일 힘든 거다.」 그가 창살에서 뽑아낸 철사를 내민다. 아홉째 자물쇠에 맞게 굽어 있다. 「심심해서 만들었다. 가져가라. 문은 닫고.」","\"Good. That's the hardest one.\" Taul holds out a wire drawn from the window bars and bent to fit the ninth lock. \"I made it to pass the time. Take it. And shut the door.\"",[
  O("문을 닫는다.","Shut the door.",fx="flag:lg_met_taul flag:lg_taul_left flag:lg_taul_wire xp:90 end")]),
 N("again","타울은 아까 그대로다. 「마음이 바뀌었나.」","Taul hasn't moved. \"Changed your mind?\"",[
  O("「판결문에 적혀 있습니다. '이에 모든 형을 멈춘다.'」","\"It's in the verdict. 'All sentences are hereby stayed.'\"","oath",req="lg_verdict|lg_judge_free|lg_roen_stay"),
  O("두건을 씌운다. 끝내 준다.","Put the hood on, and end it.","ended"),O("「나오세요.」","\"Come out.\"","wild"),O("문을 닫는다.","Shut the door.",fx="end")])],
 starts=[("lg_taul_left","again")],note="sq_last_sentence. 맹세(판결문의 '모든 형을 멈춘다' 또는 설득 17) → 배수로에서 함께 싸움 / 그냥 엶 → 배수로에서 뒤를 침 / 끝내 줌 / 남겨 둠(철사 = 아홉째 자물쇠).",
 after=[("orso","「서른한 명 이름을 다 외우고 있더라. 나는 몇이나 외우지.」","\"Thirty-one, and every name known by heart. How many of mine do I remember?\"",""),("isern","「명령이 몸에 밴다는 말, 그건 핑계가 아니에요. 나도 그 문장으로 밤을 샌 적이 있으니까.」","\"'It's in my bones.' That's no excuse, and it's no lie. I've lost nights to that sentence.\"","")])
talk("lg_taul_oath",("형리 타울","Taul the Headsman"),"friendly",[
 N("greet","타울이 도낏자루로 바닥에 금을 긋는다. 「여기까지. 이 금을 넘는 건 등불이든 사람이든 내가 맡는다.」","Taul draws a line on the stone with the haft of the axe. \"This far. Whatever crosses it, lamp or man, is mine.\"",[O("고개를 끄덕인다.","Nod.",fx="end")])],note="배수로의 타울(맹세).")
# ── 판사 로엔 ──
talk("lg_roen",("판사 로엔 하스트","Judge Roen Hast"),"friendly",[
 N("greet","촛불이 하나 있다. 이 옥에서 유일하게 책을 읽으려고 켠 불이다. 판사는 고개를 들지 않고 말한다. 「앉으시오. 의자가 하나뿐이니 누가 앉을지는 그쪽에서 정하시고. 방청인은 오랜만이라.」","A single candle burns, the only light in this gaol lit for reading. The judge speaks without looking up. \"Do sit. There's one chair, so you'll have to settle among yourselves who gets it. I haven't had an audience in some time.\"",[
  O("「왕을 재판했다고 들었습니다.」","\"They say you put the king on trial.\"","trial"),O("「모시러 왔습니다.」","\"We've come to take you out.\"","out")]),
 N("trial","「피고 베스페론. 죄목은 하나였소. 백성의 끝을 세금으로 거두려 한 죄. 왕은 '내가 아니면 누가 갚느냐'고 물었지. 좋은 질문이오. 하지만 묻지 않고 거둔 순간, 그건 갚는 게 아니라 빼앗는 거요. 의식 전날 그렇게 썼소. 그리고 여기.」","\"The accused, Vesperon. There was one charge: that he meant to levy his people's endings as a tax. The king asked me, 'If I don't pay, who will?' It's a good question. But the moment you collect without asking, you aren't paying a debt. You're taking. I wrote that down the day before the ritual. And here I am.\"",[
  O("「판결문의 나머지는 어디 있습니까?」","\"Where is the rest of the verdict?\"","rest"),O("「모시러 왔습니다.」","\"We've come to take you out.\"","out")],fx="flag:lg_judge_known"),
 N("rest","판사가 이마를 두드린다. 「여기. 하지만 종이가 있어야 판결이오. 머릿속에 있으면 의견이고. 앞 반쪽이 있으면 뒤는 지금이라도 쓰겠소.」","The judge taps their forehead. \"In here. But it takes paper to make a verdict. In my head it's only an opinion. Bring me the first half and I'll write the second now.\"",[
  O("(타다 만 반쪽을 내민다) 「여기 있습니다.」","(Hold out the charred half) \"Here.\"","write",req="lg_half"),
  O("「종이 말고, 직접 읽어 주십시오. 광장에서.」","\"Not on paper. Read it yourself, in the square.\"","ask"),
  O("「찾아오겠습니다.」","\"We'll find it.\"","bye")]),
 N("out","「나가서 무엇을 하라고?」 비꼬는 말이 아니다. 정말로 묻는 얼굴이다. 「나는 걷는 것보다 쓰는 것을 잘하오. 밖은 아직 저녁이라지. 나 같은 사람은 몇 걸음 못 가 느려질 거요. 그걸 감수할 만한 일이면 말해 보시오.」","\"And do what?\" It isn't a taunt. The judge truly wants to know. \"I'm better at writing than walking. It's still evening out there, I hear. Someone like me would slow down within a few steps. If there's something worth that, tell me what it is.\"",[
  O("「판결문을 완성해 주십시오.」","\"Finish the verdict.\"","rest"),O("「그 판결을 직접 읽어 주십시오. 사람들 앞에서.」","\"Read it aloud, in front of the people it was for.\"","ask")]),
 N("write","판사는 반쪽을 촛불에 비춰 본다. 그을음을 털지 않고 그대로 이어 쓴다. 글씨가 이어진다. 십오 년이 그 사이에 있는 줄 모르게. 「…이에 본 법정은 왕이 거둔 것을 돌려줄 것을 명한다. 또한 이 판결이 읽히기까지 모든 형을 멈춘다. 로엔 하스트.」","The judge holds the half page to the candle and goes on from where it breaks off, without brushing away the soot. The hand is the same. You would never know fifteen years lay in between. \"...This court therefore orders the king to return what he has taken. Until this verdict is read, all sentences are hereby stayed. Roen Hast.\"",[
  O("(보관실에서 가져온 인장을 건넨다)","(Hand over the seal from the evidence room)","seal",req="lg_seal"),
  O("판결문을 받는다. 「함께 가시지요.」","Take it. \"Come with us.\"","stays"),
  O("「이걸 직접 읽어 주십시오. 광장에서.」","\"Then read it yourself. In the square.\"","ask",req="lg_half")]),
 N("seal","판사는 인장을 받아 들고 한참 말이 없다. 자루가 손때로 반들거린다. 「…이것까지 압수했더군. 물건이 무슨 죄라고.」 촛농을 떨어뜨리고 누른다. 이제 누구도 이것을 의견이라고 부를 수 없다.","The judge takes the seal and is silent for a while. The handle is polished from years of use. \"...They seized even this. As if a thing could be guilty.\" A drop of wax, and the seal comes down. No one can call it an opinion now.",[
  O("판결문을 받는다. 「함께 가시지요.」","Take it. \"Come with us.\"","stays",fx="flag:lg_verdict_sealed")]),
 N("stays","「형이 집행되기 전에 판사가 자리를 뜨면 도망이 되오. 나는 여기서 기다리겠소. 읽거든 문을 두드리시오. 세 번이면 알아듣지.」 판사는 다시 책을 편다. 촛불은 아직 한참 남았다.","\"If a judge leaves before the sentence is carried out, that's flight. I'll wait here. When you've read it, knock. Three times will do.\" The judge opens the book again. There is plenty of candle left.",[
  O("고개를 숙인다.","Bow.",fx="flag:lg_verdict flag:lg_roen_stay xp:200 give:roens_verdict end")]),
 N("ask","판사의 펜이 멎는다. 「내가 느려지기 전에 끝까지 읽을 수 있겠소? 판결문은 서른 줄이오.」","The pen stops. \"Could I finish before I slowed? It's thirty lines long.\"",[
  O("「도르나가 위에 있습니다. 당신이 멈추면 그다음 줄부터 읽을 겁니다.」","\"Dorna is upstairs. If you stop, Dorna will read on from the next line.\"","come",req="lg_free_dorna|lg_met_dorna"),
  O("「한 줄만 읽어도 됩니다. 사람들이 본 적 없는 건 글이 아니라 판사예요.」","\"One line would be enough. They've seen writing. What they haven't seen is a judge.\"",ck="cha persuasion 15 come decline"),
  O("「그럼 써 주십시오.」","\"Then write it down.\"","rest")]),
 N("decline","「듣기 좋은 말이오. 듣기 좋은 말로는 법정을 못 옮기지.」 판사가 종이를 당겨 놓는다. 「반쪽을 가져오시오. 쓰는 건 할 수 있으니.」","\"That's a pretty thing to say. You can't move a court with pretty things.\" The judge draws the paper closer. \"Bring me the half. Writing I can do.\"",[
  O("(타다 만 반쪽을 내민다)","(Hold out the charred half)","write",req="lg_half"),O("「찾아오겠습니다.」","\"We'll find it.\"","bye")]),
 N("come","판사가 책을 덮는다. 십오 년 만에 읽던 데를 접지 않고 덮는다. 「…그렇다면 가야지. 이건 두고 가겠소. 두드리면 조용해지는 물건인데, 광장은 조용할 필요가 없을 테니.」 판사봉을 당신 손에 쥐여 준다.","The judge closes the book, and for the first time in fifteen years doesn't mark the page. \"...Then I must go. You'd better have this. It makes a room go quiet, and I don't think that square needs to be.\" The gavel is pressed into your hand.",[
  O("「배수로에서 뵙겠습니다.」","\"We'll see you at the drain.\"",fx="flag:lg_judge_free flag:lg_judge_known xp:200 give:judges_gavel end")]),
 N("sold","판사는 당신을 보고, 빈손을 보고, 촛불을 본다. 「값을 받았군. 얼마였소? …기록해 두려는 거요. 판결이 얼마에 팔렸는지도 판결의 일부니까.」","The judge looks at you, then at your empty hands, then at the candle. \"You were paid for it. How much? ...I only want it for the record. What a verdict sold for is part of the verdict.\"",[
  O("「오백 골드였습니다.」","\"Five hundred gold.\"","sold2"),O("말없이 돌아선다.","Turn away without a word.",fx="end")]),
 N("sold2","판사가 적는다. 「왕의 값치고는 싸군. 내 값치고는 비싸고.」","The judge writes it down. \"Cheap for a king. Dear for me.\"",fx="end"),
 N("waiting","「아직이오? 괜찮소. 기다리는 데는 이력이 났으니.」 판사는 읽던 데를 손가락으로 짚고 있다.","\"Not yet? That's all right. I've had practice at waiting.\" The judge keeps a finger on the line.",[
  O("「곧 읽겠습니다.」","\"We'll read it soon.\"",fx="end")]),
 N("again","「방청인께서 돌아오셨군.」","\"My audience returns.\"",[
  O("(타다 만 반쪽을 내민다) 「여기 있습니다.」","(Hold out the charred half) \"Here.\"","write",req="lg_half"),
  O("「그 판결을 직접 읽어 주십시오. 사람들 앞에서.」","\"Read it aloud, in front of the people it was for.\"","ask"),O("「조금 더 찾아보겠습니다.」","\"We'll keep looking.\"","bye")]),
 N("bye","「서두를 것 없소. 여기서는 서른 줄이 하룻밤이니.」","\"No hurry. Down here, thirty lines will last you a night.\"",fx="flag:lg_met_roen flag:lg_judge_known end")],
 starts=[("lg_sold","sold"),("lg_roen_stay","waiting"),("lg_met_roen","again")],note="sq_judge. 판결문을 완성(남는다) / 직접 데려감(광장에 선다) — 간수장에게 팔았으면 둘 다 못 한다. 판결문의 '모든 형을 멈춘다'가 타울을 푼다.",
 after=[("iren","「묻지 않고 거두면 빼앗는 거다. …나도 물은 적이 없었어요.」","\"Collecting without asking is taking. ...I never asked, either.\"","")])
# ── 간수장 바스크 ──
CALM="pacify:lg_yard pacify:lg_block pacify:lg_upper"
talk("lg_bask",("간수장 바스크","Warden Bask"),"indifferent",[
 N("greet","간수장은 책상에 등불 하나를 놓고 앉아 있다. 다른 간수들과 달리 고개를 들어 얼굴을 본다. 「등불도 없이 이 방까지 왔다. 밖에서 온 산 사람이군. 칼을 뽑을 텐가, 앉을 텐가.」","The warden sits at a desk with a single lamp. Unlike the turnkeys, this one looks up and sees your faces. \"You got as far as this room without a lamp. Living people, then, from outside. Will you draw, or will you sit?\"",[
  O("앉는다. 「화로에서 종이를 도로 꺼낸 사람이 당신이지요.」","Sit. \"You're the one who pulled that page back out of the fire.\"","page",req="lg_half"),
  O("「죄수들을 데려가겠습니다.」","\"We're taking the prisoners.\"","terms"),
  O("(기만) 「순찰입니다.」 표찰을 보인다.","(Deception) \"Rounds.\" Show the tag.","tag",req="lg_pass"),
  O("칼을 뽑는다.","Draw your weapon.","fight"),O("문을 닫고 나간다.","Close the door behind you.",fx="end")]),
 N("tag","바스크가 표찰을 본다. 「그건 오른의 것이다. 스무 밤째 교대를 기다리던. …오른은 잠들었나?」 대답을 듣기 전에 손을 젓는다. 「됐다. 하고 싶은 말을 해라.」","Bask looks at the tag. \"That's Orn's. Orn has been waiting twenty nights for relief. ...Asleep at last?\" A hand waves before you can answer. \"Never mind. Say what you came to say.\"",[
  O("「죄수들을 데려가겠습니다.」","\"We're taking the prisoners.\"","terms"),O("나간다.","Leave.",fx="end")]),
 N("terms","「내 등불이 켜져 있는 동안은 안 된다. 그게 맡은 일이다.」 그가 서랍을 두드린다. 「하지만 왕이 정말 무서워하는 건 죄수가 아니다. 종이 한 장이지. 그 판결문을 넘기면 오백 골드를 주고, 여섯은 못 본 걸로 하겠다. 수문도 열어라. 아무도 안 쫓는다.」","\"Not while my lamp is lit. That's the charge I was given.\" The warden taps the drawer. \"But it isn't prisoners the king is afraid of. It's a sheet of paper. Give me the verdict, and I'll pay you five hundred gold and never have seen those six. Raise the gate if you like. No one will come after you.\"",[
  O("판결문을 판다. (반쪽)","Sell the verdict. (The charred half)","sell",req="lg_half !lg_verdict !lg_judge_free"),
  O("판결문을 판다. (완성된 것)","Sell the verdict. (The finished one)","sell_full",req="lg_verdict !lg_judge_free"),
  O("「왕의 명령서를 봤습니다. '죽이면 그 말이 옳은 것이 된다.' 왕도 압니다. 당신도 알고요.」","\"We've read the king's order. 'A dead judge is a judge proven right.' The king knows. So do you.\"",ck="cha persuasion 17 turn fight",req="lg_royal_order"),
  O("「거절합니다.」 칼을 뽑는다.","\"No.\" Draw your weapon.","fight"),O("「생각해 보겠습니다.」","\"We'll think about it.\"",fx="end")]),
 N("page","바스크가 제 장갑을 내려다본다. 엄지 쪽이 그을렸다. 「불쏘시개로는 아까운 글씨였다. 그뿐이다.」 그뿐이 아닌 목소리다.","Bask looks down at the glove. The thumb is scorched. \"It was too fine a hand for kindling. That's all.\" It doesn't sound like all.",[
  O("「왕의 명령서도 봤습니다. '죽이면 그 말이 옳은 것이 된다.'」","\"We've seen the king's order, too. 'A dead judge is a judge proven right.'\"",ck="cha persuasion 14 turn fight",req="lg_royal_order"),
  O("「그래서 어쩌실 겁니까?」","\"So what will you do?\"","terms")]),
 N("turn","바스크는 오래 등불을 본다. 그리고 손바닥으로 덮는다. 살 타는 냄새가 난다. 방이 어두워지고, 처음으로 그의 눈이 밖을 본다. 「…교대다. 다들 등을 내려라.」 아래층에서 쇠 부딪는 소리가 하나씩 멎는다.","Bask looks at the lamp for a long time, then puts a palm over it. There is a smell of burning skin. The room goes dark, and for the first time the warden's eyes look past the light. \"...Relief. Lamps down, all of you.\" On the floors below, the clank of iron stops, one by one.",[
  O("「고맙습니다.」","\"Thank you.\"",fx="flag:lg_dealt flag:lg_bask_turned flag:lg_key_seven xp:300 %s end"%CALM)]),
 N("sell","바스크가 반쪽을 받아 이번에는 끝까지 태운다. 재가 책상 위에 떨어진다. 셈은 정확하다. 「여섯 사람과 글 서른 줄이다. 잘 바꿨다고 생각해라. 나는 스무 밤째 그렇게 생각하고 있다.」","This time Bask burns the half page to the end. The ash falls on the desk. The coins are counted exactly. \"Six people for thirty lines of writing. Tell yourself it was a good trade. I've been telling myself that for twenty nights.\"",[
  O("돈을 챙긴다.","Take the money.",fx="gold:500 flag:lg_dealt flag:lg_sold %s end"%CALM)]),
 N("sell_full","바스크가 판결문을 펴고 끝까지 읽는다. 읽고 나서 태운다. 「…모든 형을 멈춘다, 라.」 불빛에 그의 얼굴이 늙어 보인다. 「안 읽을 걸 그랬군.」","Bask unfolds the verdict and reads it to the last line, and only then burns it. \"...'All sentences are stayed.'\" In the firelight the warden looks old. \"I shouldn't have read it.\"",[
  O("돈을 챙긴다.","Take the money.",fx="take:roens_verdict gold:500 flag:lg_dealt flag:lg_sold %s end"%CALM)]),
 N("quiet","방에 등불이 하나 켜져 있다. 바스크는 이쪽을 보지 않는다. 「못 봤다. 가라.」","One lamp burns in the room. Bask does not look round. \"I saw nothing. Go.\"",fx="end"),
 N("dark","바스크는 불 꺼진 등을 무릎에 놓고 앉아 있다. 「이상하군. 어두우니까 문이 보여.」","Bask sits with the dead lamp in their lap. \"Strange. In the dark, I can see the door.\"",fx="end"),
 N("fight","「그럼 하던 대로 하자.」 바스크가 큰 등을 든다. 방 안의 그림자가 모두 한쪽으로 쓰러진다.","\"Then we'll do it the usual way.\" Bask lifts the great lamp, and every shadow in the room falls to one side.",fx="hostile:lg_upper end")],
 starts=[("lg_bask_turned","dark"),("lg_dealt","quiet")],note="왕을 두려워하면서 판결문을 태우지 못한 사람. 판결문을 팔면 추격이 없다(배수로가 조용하다) / 명령서로 돌려세움 / 싸움.",
 after=[("torvan","「명을 어기는 데 스무 밤이 걸렸군. 난 더 걸렸다.」","\"Twenty nights to disobey an order. It took me longer.\"","lg_bask_turned"),("tis","「오백이면 후하지. 후한 게 늘 냄새가 나.」","\"Five hundred's generous. Generous always smells.\"","lg_sold")])
# ── 칼레단: 나온 뒤 ──
talk("lg_after",("배수로 밖","Outside the Drain"),"friendly",[
 N("six","하나, 둘, 셋. 배수로에서 나온 사람들이 저녁빛에 손을 들어 본다. 넷, 다섯, 여섯. 다 있다. 미로가 두 번 세고, 도르나가 한 번 더 센다. 시에나의 입에서 소리가 나온다. 이번에는 입을 벌리고 부른다. 아무도 말리지 않는다.","One, two, three. They come out of the drain and raise their hands against the evening light. Four, five, six. All of them. Miro counts twice, and Dorna counts once more. Then Siena begins to sing, with an open mouth this time, and nobody stops the song.",[
  O("노래를 듣는다.","Listen to the song.","six2")]),
 N("six2","베라가 열쇠를 꿰던 고리를 줄여 만든 반지를 내민다. 그리고 여섯 사람이 옷자락을 한 조각씩 뜯는다. 바느질은 도르나가 했다. 땀이 고르다.","Vera holds out a ring, cut down from the hoop that once held the keys. Then each of the six tears a strip from their prison clothes. Dorna does the sewing. The stitches are very even.",[
  O("받는다. 「광장에서 봅시다.」","Take them. \"We'll see you in the square.\"",fx="flag:lg_home flag:lg_home_six give:gaolers_ring give:patched_cloak xp:300 end")]),
 N("vera","뒤에서 쇠가 떨어지는 소리가 났다. 수문이다. 나온 사람들이 서로를 센다. 한 사람이 빈다. 「베라 님이 줄을 잡고 있었어요.」 미로가 말한다. 「우리더러 먼저 가라고. 늙은이는 버티기를 잘한다고.」 손에는 반지 하나가 쥐여 있다.","Iron crashes down behind you. The gate. Those who made it out count each other, and come up one short. It was Vera who held the rope, and who told the rest to go first. Someone puts a ring in your hand. \"This was to be for you. For after.\"",[
  O("반지를 쥔다.","Close your hand on the ring.",fx="flag:lg_home flag:lg_vera_stayed give:gaolers_ring xp:150 end")]),
 N("three","사람들이 저녁빛 속에 선다. 눈을 가늘게 뜨고, 서로의 얼굴을 본다. 스무 밤 동안 목소리로만 알던 얼굴이다. 다 나온 것은 아니다. 다들 그걸 알고, 아무도 먼저 말하지 않는다. 누군가 열쇠 고리를 줄여 만든 반지를 내민다.","They stand in the evening light with narrowed eyes and look at one another. For twenty nights they have known only voices. Not everyone is here. They all know it, and no one wants to be first to say so. Someone holds out a ring, cut down from the hoop that held the keys.",[
  O("받는다. 「광장에서 봅시다.」","Take it. \"We'll see you in the square.\"",fx="flag:lg_home give:gaolers_ring xp:220 end")]),
 N("one","발소리가 적다. 배수로는 여럿이 나오도록 넓은데, 넓어서 더 비어 보인다. 나온 사람이 몇 번이고 뒤를 돌아본다. 「…고맙습니다. 남은 사람들 이름은 제가 외우고 있어요.」","There are very few footsteps. The drain is wide enough for a crowd, which makes it look emptier. The one who came out keeps turning to look back. \"...Thank you. I know the names of the ones who stayed. All of them.\"",[
  O("「기억해 두십시오.」","\"Hold on to them.\"",fx="flag:lg_home gold:80 xp:120 end")]),
 N("none","배수로 밖은 조용하다. 우물 쪽에서 두드리는 소리는 이제 나지 않는다.","It is quiet outside the drain. No one is knocking in the well any more.",[
  O("걷는다.","Walk on.",fx="flag:lg_home end")])],
 note="수문으로 나와 칼레단에 서면 한 번. 구한 사람 수(1~2·3~5·6)에 따라 다른 장면·보상. 달아났고 베라를 풀어 줬으면 베라가 남았다.",
 on_flags={"map":"calledan","requires":["lg_gate_up","!lg_home"],"priority":6},
 starts=[("lg_fled lg_free_vera lg_saved_3","vera"),("lg_saved_6","six"),("lg_saved_3","three"),("lg_saved_1","one"),("!lg_saved_1","none")],
 after=[("bruna","「여섯이면 여섯 번의 저녁이에요. 오늘은 그걸로 됐어요.」","\"Six people. That's six evenings. It's enough for today.\"","lg_home_six"),("torvan","「누가 줄을 잡고 있었는지, 잊지 말자.」","\"Let's not forget who was holding that rope.\"","lg_vera_stayed")])
FACE={
 "havel":("하벨이 분수에 등을 기대고 광장의 문들을 하나씩 본다. 「전부 열려 있군. 닫힌 게 하나 남았고.」 그의 눈이 해시계탑에 멎는다. 「딸을 찾았소. 빵을 굽더군. 나보다 주름이 많아. 나를 보고 웃었소.」","Havel leans against the fountain and studies the gates around the square. \"All open. Only one left shut.\" The gaze stops at the Gnomon. \"I found my daughter. She bakes. She has more lines than I do. She laughed when she saw me.\""),
 "siena":("시에나가 분수 가에 앉아 노래한다. 굳은 사람들 사이로 노래가 지나간다. 끝 소절이 나온다. 아침에 보자. 「다 불렀어요. 그런데 아무도 안 잡아가네요.」","Siena sits at the edge of the fountain and sings, and the song passes among the stopped people. The last line comes. See you in the morning. \"I sang all of it. And nobody came to take me.\""),
 "miro":("미로가 기둥을 두드린다. 똑똑똑. 굳은 사람들을 하나씩 돌며 두드린다. 「혹시 안에서 듣고 있을까 봐요. 들리는 건 중요하거든요.」","Miro knocks on a pillar. Knock, knock, knock. Then moves on among the stopped people, tapping each gently on the shoulder. \"In case they can hear, in there. It matters, being heard.\""),
 "dorna":("도르나가 분수 턱에 종이를 펴 놓고 쓴다. 손목에 천을 감았다. 「아홉 번째 사본이에요. 이번엔 숨기지 않고 쓰려고요. 구경하셔도 됩니다.」","Dorna has paper spread along the fountain's rim, a cloth wound around each wrist. \"The ninth copy. I'm not hiding while I write this one. You're welcome to watch.\""),
 "vera":("베라가 광장의 꺼진 등들을 올려다본다. 「켤까 말까 하고 있었소. 마흔 해 만에 내가 정해도 되는 등이라.」 그가 부싯돌을 만지작거린다. 「조금 더 어두운 채로 두지. 예쁘잖소.」","Vera looks up at the dark lamps around the square. \"I was wondering whether to light them. First lamps in forty years I've been free to decide about.\" The flint turns over in one hand. \"Let's leave them a while. It's pretty.\""),
 "pavel":("파벨이 광장 끝에 혼자 서 있다. 「다섯 사람한테 말했어요. 미로는 물통을 걷어찼고, 시에나는 아무 말 안 했고, 하벨은 빵을 달라더군요. 그게 제일 힘들었어요.」 손에 밀가루가 묻어 있다.","Pavel stands alone at the edge of the square. \"I told all five. Miro kicked a pail. Siena said nothing. Havel asked me for bread. That was the hardest.\" There is flour on both hands."),
}
for k,(ko,en) in FACE.items():
    talk("lg_face_"+k,NAME[k],"friendly",[N("greet",ko,en,[O("고개를 끄덕인다.","Nod.",fx="end")])],note="광장의 얼굴 — 풀어 준 사람만 선다.")
talk("lg_face_roen",("판사 로엔 하스트","Judge Roen Hast"),"friendly",[
 N("greet","판사가 분수 턱에 올라서 있다. 굳은 사람과 산 사람이 섞여 듣는다. 한 줄을 읽고, 숨을 쉬고, 또 한 줄을 읽는다. 줄과 줄 사이가 조금씩 길어진다. 「열한 줄까지 왔소. 서른 줄이오. 끝까지 갈 거요.」","The judge stands on the rim of the fountain, and the stopped and the living listen together. A line, a breath, another line. The gaps are growing longer. \"I'm at the eleventh. There are thirty. I'll get to the end.\"",[
  O("「왕에게도 전하겠습니다.」","\"We'll take it to the king.\"","king")]),
 N("king","「전할 것 없소. 탑까지 들릴 거요. 거기 있는 사람한테 하나만 물어 주시오. 물었느냐고.」","\"No need. It carries as far as the tower. Only ask him one thing for me, when you get there. Ask him whether he asked.\"",fx="end")],note="데려온 판사 — 광장에서 판결을 읽는다. 왕 앞의 말(vesperon_last)로 이어진다.")
# ── 퀘스트 ──
book(R5,"quests",[
 quest("sq_gaolbreak",("등불 없는 탈출","The Lampless Escape"),("칼레단 서문 탑 마당의 마른 우물 밑에서 누가 두드리고 있다.","Someone is knocking at the bottom of the dry well in Calledan's western tower yard."),["flag lg_knock","flag lg_rule","map lightless_gaol","flag lg_gate_up"],[
  ("listen","map lightless_gaol | flag lg_knock","우물 밑에서 두드리는 소리가 난다. 내려가 보자.","There is knocking beneath the well. Go down and see."),
  ("rule","flag lg_rule","옥이 있다. 간수들은 등불이 닿는 곳만 본다. 어둠으로 다니거나, 벽의 등을 끄거나, 교대인 척할 수 있다.","There is a gaol. The turnkeys see only what lamplight touches. Keep to the dark, put out the lamps on the walls, or pass as their relief."),
  ("six","flag lg_register | flag lg_met_miro","갇힌 사람은 여섯. 하벨·시에나·파벨·미로는 첫째 옥, 도르나는 위층 심문실, 베라는 물 감옥. 이야기를 나누고 족쇄를 풀자.","Six are held here. Havel, Siena, Pavel and Miro in the first gaol, Dorna in the question room above, Vera in the water gaol. Speak to them and unfasten their shackles."),
  ("riot","flag lg_riot","큰 빗장을 풀었다. 문이 한꺼번에 열렸고, 복도에서 못 나온 사람이 있다.","The master bar is off. Every door opened at once, and not everyone made it out of the corridor."),
  ("gate","flag lg_saved_1 | flag lg_drain_known","풀려난 이들은 동쪽 배수로에 모인다. 물 건너 감개로 수문을 올려야 한다. 온 옥이 들을 것이다.","Those you free are gathering at the storm drain to the east. The winch across the water raises the gate. The whole gaol will hear."),
  ("run","flag lg_gate_up","수문이 열렸다. 뒤를 막아서거나, 북쪽 수문 밖으로 달려라.","The gate is up. Hold the way behind them, or run north and out."),
  ("home_six","flag lg_home & flag lg_saved_6 & !flag lg_vera_stayed","여섯을 모두 데리고 나왔다. 칼레단 광장에 그들이 있다.","You brought out all six. They are in the square at Calledan.",1),
  ("home_vera","flag lg_home & flag lg_vera_stayed","달려서 나왔다. 베라가 수문 줄을 잡고 남았다.","You ran, and got out. Vera stayed behind, holding the gate rope.",1),
  ("home_three","flag lg_home & flag lg_saved_3 & !flag lg_saved_6 & !flag lg_vera_stayed","여럿을 데리고 나왔다. 모두는 아니다.","You brought out most of them. Not everyone.",1),
  ("home_one","flag lg_home & flag lg_saved_1 & !flag lg_saved_3","한둘만 데리고 나왔다. 남은 이름은 나온 사람이 외우고 있다.","Only one or two came out with you. They remember the names of the rest.",1),
  ("home_none","flag lg_home & !flag lg_saved_1","아무도 데려오지 못했다. 우물은 조용해졌다.","You brought out no one. The well has gone quiet.",1)]),
 quest("sq_judge",("왕을 재판한 사람","The One Who Tried a King"),("심문실 화로에서 타다 만 판결문 반쪽이 나왔다. 피고의 이름은 왕이다.","Half of a charred verdict lay in the question room's brazier. The accused was the king."),["flag lg_half","flag lg_judge_known"],[
  ("half","flag lg_judge_known | flag lg_half","판결문의 앞 반쪽은 심문실 화로에, 뒤는 판사 로엔 하스트의 머릿속에 있다. 판사는 물 감옥보다 더 아래에 갇혀 있다.","The first half of the verdict is in the question room's brazier. The rest is in the mind of Judge Roen Hast, held somewhere below the water gaol."),
  ("bask","flag lg_dealt","간수장 바스크가 길을 비켰다.","Warden Bask has stood aside."),
  ("written","flag lg_verdict & !flag lg_sold","판결문이 완성되었다. 판사는 형이 집행될 때까지 독방에서 기다리겠다고 했다. 왕 앞에서 읽을 수 있다.","The verdict is complete. The judge will wait in the cell until it is carried out. You can read it before the king."),
  ("walks","flag lg_judge_free","판사가 직접 읽으러 나섰다. 함께 배수로로 나가자.","The judge is coming to read it in person. Get out through the storm drain together."),
  ("end_sold","flag lg_sold","판결문을 간수장에게 팔았다. 아무도 쫓지 않았고, 아무도 그 글을 읽지 못한다.","You sold the verdict to the warden. No one gave chase. No one will read it.",1),
  ("end_written","flag lg_home & flag lg_verdict & !flag lg_sold","로엔의 판결문을 가지고 나왔다. 해시계탑 꼭대기에서 왕에게 읽을 수 있다.","You carried Roen's verdict out. It can be read to the king at the top of the Gnomon.",1),
  ("end_walks","flag lg_home & flag lg_judge_free","판사가 칼레단 광장에서 판결을 읽고 있다. 소리는 탑까지 간다.","The judge is reading the verdict in Calledan's square. The sound carries to the tower.",1)]),
 quest("sq_last_sentence",("마지막 형","The Last Sentence"),("물 감옥 끝, 잠기지 않은 문 안에서 형리가 새벽을 기다린다.","At the end of the water gaol, behind a door that was never locked, a headsman is waiting for dawn."),["flag lg_last_words","flag lg_met_taul"],[
  ("door","flag lg_last_words | flag lg_met_taul","「열지 마시오.」 문 안쪽에서 새긴 글이다. 안에 누가 있다.","\"Do not open.\" The words were cut from inside the door. Someone is in there."),
  ("oath","flag lg_taul_oath","타울이 판결을 받아들였다. 배수로에서 문 하나를 막아 주기로 했다.","Taul has accepted the stay. The headsman will hold a door for you at the drain."),
  ("wild","flag lg_taul_wild","타울이 어둠 속으로 걸어 나갔다. 명은 거두어지지 않았다.","Taul walked out into the dark. The order was never withdrawn."),
  ("end_done","flag lg_taul_ended","타울의 형을 집행했다. 서른두 번째 이름은 제 이름이었다.","You carried out Taul's sentence. The thirty-second name was Taul's own.",1),
  ("end_wild","flag lg_taul_wild & flag lg_taul_down","배수로에서 타울을 쓰러뜨렸다. 하던 일은 거기서 멈췄다.","You struck Taul down at the drain. The work ended there.",1),
  ("end_loose","flag lg_taul_wild & flag lg_home & !flag lg_taul_down","타울은 옥의 어둠 속에 아직 있다. 도끼도 함께.","Taul is still out there in the dark of the gaol. So is the axe.",1),
  ("end_oath","flag lg_taul_oath & flag lg_home","타울이 배수로에서 함께 싸웠다.","Taul stood with you at the drain.",1),
  ("end_left","flag lg_taul_left & flag lg_home","타울을 남겨 두고 나왔다. 문은 닫혀 있고, 잠겨 있지 않다.","You left Taul behind. The door is shut. It isn't locked.",1)]),
],"빛 없는 옥(월드 확장 R5) 퀘스트 — docs/content_expansion/DESIGN.md 3절 14~16번")
# ── 조우 ── 자리는 맵 도구가 찍은 맵 JSON에서 읽는다(층 자리가 바뀌어도 따라간다)
mp=json.load(open("data/maps/%s.json"%R5)); PLACE={s["id"]:s["cell"] for s in mp["spawns"]}
at=lambda i,dx=0,dy=0:[PLACE[i][0]+dx,PLACE[i][1]+dy]
def wave(rnd,sign,text,foes,mn="normal",caller=None): return {**({"caller":caller} if caller else {}),"round":rnd,"min":mn,"sign":T(*sign),"text":T(*text),"foes":[{"monster":m,"cell":c} for m,c in foes]}
BELL=("간수가 쇠막대로 벽을 친다 — 부르는 이가 쓰러지지 않으면 등불이 더 온다","A turnkey beats the wall with an iron bar. More lamps will come unless the caller falls")
MORE=("계단에서 등불이 하나 더 내려온다","Another lamp comes down the stair")
book(R5,"encounters",[
 {"id":"lg_yard","map":R5,"zone":"gaol_yard","source":"original","waves":[wave(2,BELL,("옥문에서 등불이 하나 더 나온다","Another lamp comes through the gaol door"),[("lg_turnkey",[35,28])],caller="yard_a")]},
 {"id":"lg_block","map":R5,"zone":"first_gaol","source":"original","waves":[wave(2,BELL,MORE,[("lg_turnkey",at("block_a",12,1))],caller="block_a")]},
 {"id":"lg_office","map":R5,"zone":"warden_office","source":"original","waves":[wave(4,("막사에서 침대가 끌리는 소리가 난다","Beds scrape across the floor of the barracks"),("막사 간수들이 문을 밀고 들어온다","The off-duty turnkeys shoulder through the door"),[("lg_turnkey",at("bask",-1,2))],"hard")],"spoils":[{"on":"bask","item":"lantern_glass","count":1}]},
 {"id":"lg_water","map":R5,"zone":"water_gaol","source":"original","waves":[wave(2,("배수구가 울컥거린다","The drain gulps"),("물 밑의 죄수 하나가 배수구를 짚고 올라온다","One more convict climbs up out of the drain"),[("lg_drowned_convict",at("water_1",1,3))],"hard")]},
 {"id":"lg_drain","map":R5,"zone":"storm_drain","source":"original","waves":[wave(3,("쪽문 너머로 등불이 늘어선다","More lamps line up beyond the wicket"),("간수들이 쪽문으로 들어온다","Turnkeys pour in through the wicket"),[("lg_turnkey",[51,35])],"hard")],"spoils":[{"on":"bask_chase","item":"lantern_glass","count":1},{"on":"taul_wild","item":"condemned_hood","count":1}]},
],"빛 없는 옥(월드 확장 R5) 조우 — 증원·전리품")
# ── 왕 앞의 새 말(더하기만 — 다시 돌려도 하나) ──
p="data/dialogues/vesperon_last.json"; d=json.load(open(p)); node=[n for n in d["nodes"] if n["id"]=="talk"][0]
MARK=("lg_verdict","lg_judge_free","lg_verdict_sealed")
node["options"]=[o for o in node["options"] if not any(t.lstrip("!") in MARK for t in o.get("requires",[]))]
new=[]
for req,dc,ko,en in (
 ("lg_verdict lg_verdict_sealed !lg_sold",12,"[설득] (판결문을 편다. 하스트의 인장이 찍혀 있다) 「왕은 백성의 끝을 세금이라 부를 수 없다.」 태우지 못한 건 당신이에요. 옳은 줄 알았으니까.","[Persuasion] (Unfold the verdict, with Hast's seal on it.) \"A king may not call his people's endings a tax.\" You could have had it burned. You knew it was right."),
 ("lg_verdict !lg_verdict_sealed !lg_sold",14,"[설득] (로엔의 판결문을 편다) 「왕은 백성의 끝을 세금이라 부를 수 없다.」 판사는 아직 기다려요. 당신이 읽기를.","[Persuasion] (Unfold Roen's verdict.) \"A king may not call his people's endings a tax.\" The judge is still waiting. For you to read it."),
 ("lg_judge_free lg_home",12,"[설득] (광장에서 글 읽는 소리가 올라온다) 들려요? 하스트 판사예요. 하나만 물어 달랬어요. 물었느냐고.","[Persuasion] (A voice is reading aloud, far down in the square.) Can you hear? That's Judge Hast. I was told to put one question to you. Did you ask them?")):
    new.append({"text":T(ko,en),"requires":req.split(),"check":{"ability":"cha","skill":"persuasion","dc":dc},"success":"yield","fail":"fight"})
i=[k for k,o in enumerate(node["options"]) if o.get("check")][-1]+1
node["options"][i:i]=new
open(p,"w").write(json.dumps(d,ensure_ascii=False,indent=2)+"\n")
print("왕 앞 새 말",len(new))
