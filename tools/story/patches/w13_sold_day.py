"""팔아 버린 하루(2026-12-27 — 기획 6, 하루장터): 하루를 팔고, 그 하루에 내가 한 일을 거꾸로 맞춘다.
셈: 장부에는 세 병(벨로) — 하를 두 병 + 우르사·덴 한 병씩(밥집) = 네 병. 한 병은 내가 숨겼다 → 빈 쪽방 벽돌 뒤, 카야 거."""
import json
OPEN = ["!lm_market_freed", "!lm_uprising", "!lm_sand_burned"]
F = lambda f: {"type": "set_flag", "flag": f}
END = {"type": "end"}
SOLD = ["sd_sold", "!sd_done"]
opt("lm_vello", "greet", O("하루를 팔면 얼마 줘요?", "What do you pay for a day?", goto="sell", requires=OPEN + ["!sd_sold"]), at=2)
opt("lm_vello", "greet", O("어제 제가 뭘 했어요?", "What did I do yesterday?", goto="sd_ledger", requires=OPEN + ["sd_sold"]), at=2)
opt("lm_vello", "greet", O("(카야의 모래병을 올려놓는다)", "(Put Kaya's bottle on the counter.)", goto="sd_turnin", requires=OPEN + ["sd_bottle", "!sd_done"]), at=2)
node("lm_vello", N("sell", "벨로가 저울에서 눈을 떼고 당신 손의 굳은살을 봅니다. 허리의 칼도 봅니다. 「보통은 금화 스물이요. …일행까지 통째로면 [gold]삼백[/gold]. 오늘은 조합이 그런 손을 찾거든요.」",
  "Vello looks up from the scale, at the calluses on your hands, then at your weapons. \"Twenty gold, normally. ...For the whole group, [gold]three hundred[/gold]. The Guild's looking for hands like those today.\"",
  options=[O("무슨 일을 시키는데요?", "To do what?", goto="sell_what"), O("(일행의 하루를 판다)", "(Sell the party's day.)", goto="sell_sure"), O("다음에 올게요.", "Another time.", effects=[END])]))
node("lm_vello", N("sell_what", "「그건 산 쪽에서 정하죠. 파신 분은 모르시는 게 깔끔하고요. 눈 감았다 뜨면 내일이에요. 쉬신 건 아니니까 몸은 좀 무거우실 거고.」",
  "\"That's up to the buyer. It's cleaner if you don't know. Close your eyes, open them, and it's tomorrow. You won't have rested, mind. You'll feel it.\"",
  options=[O("(일행의 하루를 판다)", "(Sell the party's day.)", goto="sell_sure"), O("다음에 올게요.", "Another time.", effects=[END])]))
node("lm_vello", N("sell_sure", "벨로가 금화 주머니를 먼저 밀어 줍니다. 그러고는 빈 모래병 하나를 당신 앞에 놓고, 종이에 당신 이름을 적어 붙입니다. 「선불이에요. 여기 보세요. 병이요.」",
  "Vello slides the purse over first. Then an empty sand bottle goes down in front of you, with your name on the label. \"Paid in advance. Now look here. At the bottle.\"",
  options=[O("(병을 본다)", "(Look at the bottle.)", effects=[F("sd_sold"), {"type": "gold", "add": 300}, {"type": "lost_day"}, END]), O("(주머니를 도로 민다)", "(Push the purse back.)", effects=[END])]))
node("lm_vello", N("sd_ledger", "벨로가 장부를 당신 쪽으로 반만 돌립니다. 「빚 받으러 다니셨죠. 네 집. 세 집에서 [b]모래 세 병[/b] 걷어 오셨고, 한 집은 '집에 없음'. 글씨 좋으시던데요.」 장부의 글씨는 당신 글씨입니다.",
  "Vello turns the ledger halfway toward you. \"You were collecting debts. Four houses. You brought back [b]three bottles[/b] from three of them, and the last one was 'not home.' Lovely handwriting.\" It's your handwriting.", effects=[F("sd_c_vello")]))
node("lm_vello", N("sd_turnin", "벨로가 종이에 적힌 이름을 읽고, 병을 들어 불빛에 비춰 봅니다. 「…한 병이 비더라니. 찾아 주신 값이에요.」 금화 백 닢이 저울 접시에 쌓입니다. 접시가 내려가는 데 한참 걸립니다.",
  "Vello reads the name on the label and holds the bottle up to the light. \"...I knew we were one short. Here's your finder's fee.\" A hundred gold coins go onto the pan. It takes a long time to sink.",
  effects=[F("sd_given_guild"), F("sd_done"), {"type": "gold", "add": 100}]))

dialogue("sd_wake", "판 하루가 지난 뒤 장마당에서 눈을 뜬다(lost_day_view.gd 뒤 on_flags로 열린다).", T("이튿날", "The Next Day"),
 N("wake", "장마당 걸상입니다. 해는 어제 그 자리에 있습니다. 허리가 뻐근하고, 왼손 마디가 까져 있습니다. 손바닥은 분필 가루로 허옇습니다.",
   "You're on a bench in the market square. The sun is right where it was yesterday. Your back aches, and the knuckles of your left hand are skinned. Your palms are white with chalk.",
   options=[O("(주머니를 뒤진다)", "(Go through your pockets.)", goto="note")]),
 N("note", "몽당분필 하나와 접은 쪽지가 나옵니다. 쪽지에는 당신 글씨로 한 줄이 적혀 있습니다. 「[letter]셋이라고 했다. 넷이다.[/letter]」",
   "You find a stub of chalk and a folded note. There's one line on it, in your own hand. \"[letter]I told them three. It's four.[/letter]\"",
   options=[O("(쪽지를 접어 넣는다)", "(Fold the note away.)", effects=[F("sd_note"), END])]),
 attitude="indifferent", on_flags={"map": "lent_market", "requires": ["sd_sold"], "priority": 50},
 after=[{"who": "torvan", "text": T("내 장갑에 나뭇조각이 박혀 있다. 떡갈나무. 문짝이야.", "There are splinters in my glove. Oak. That's a door.")},
        {"who": "tis", "text": T("나 배불러. 근데 뭘 먹은 기억이 없어. 이게 제일 억울해.", "I'm full, and I don't remember eating. That's the worst part.")},
        {"who": "bruna", "text": T("저쪽에서 아이가 손을 흔드는데요. 아는 아이예요?", "There's a child waving at us over there. Do you know her?")}])

def folk(id, name, note, *nodes, starts):
    dialogue(id, "팔아 버린 하루 — " + note, name, *nodes, starts=starts)
folk("sd_bomi", T("보미", "Bomi"), "빚꾼 카야의 딸. 어제의 나에게 고맙다고 한다",
 N("greet", "「어제 그 목마!」 아이가 손을 흔들며 뛰어오다가 당신 얼굴을 보고 멈춥니다. 「…왜 모르는 척해요? 어제 우리 엄마 업어다 등 밑에 놔줬잖아요. 나는 목에 태우고.」",
   "\"You gave me a ride yesterday!\" The girl runs up waving, sees your face, and stops. \"...Why are you acting like you don't know me? You carried my mom to the lamp. I was on your shoulders.\"",
   options=[O("미안. 어제 일이 기억 안 나.", "I'm sorry. I don't remember yesterday.", goto="sold")]),
 N("sold", "「하루 팔았구나.」 아이는 놀라지 않습니다. 「괜찮아요. 어제 그랬어요. 내일 모른 척해도 화내지 말라고. 그리고 문패에 '[b]집에 없음[/b]'이라고 써 줬어요.」 아이 뒤에서 여자 하나가 눈을 반쯤 감은 채 서 있습니다.",
   "\"Oh. You sold it.\" She isn't surprised. \"It's all right. You told me yesterday not to be cross if you didn't know me. And you wrote '[b]NOT HOME[/b]' on our door.\" Behind her, a woman stands with her eyes half closed.", effects=[F("sd_c_bomi")]),
 N("wait", "보미가 어머니의 손가락을 하나씩 펴 주고 있습니다. 「오늘은 눈꺼풀이 조금 움직였어요. 어제보다요. 아마도.」", "Bomi is straightening her mother's fingers, one at a time. \"Her eyelids moved a little today. More than yesterday. I think.\""),
 N("bottle", "아이가 당신 손의 병을 봅니다. 종이에 적힌 이름을 소리 내어 읽습니다. 「…카야. 우리 엄마 거예요.」", "The girl looks at the bottle in your hand and reads the label out loud. \"...Kaya. That's my mom's.\"",
   options=[O("(병을 준다)", "(Give her the bottle.)", goto="give"), O("(병을 도로 넣는다)", "(Put it away.)", effects=[END])]),
 N("give", "아이가 두 손으로 병을 기울입니다. 한 알도 흘리지 않습니다. 여자의 가슴이 천천히 올라갔다가 내려옵니다. 카야: 「…보미야. 머리 누가 묶어 줬어?」 보미: 「어제 이 사람이요. 되게 못 묶어요.」",
   "The girl tips the bottle with both hands and doesn't spill a grain. The woman's chest slowly rises, and falls. Kaya: \"...Bomi. Who did your hair?\" Bomi: \"They did, yesterday. They're really bad at it.\"",
   effects=[F("sd_given_kaya"), F("sd_done"), {"type": "xp", "add": 200}]),
 N("happy", "보미가 손가락을 꼽습니다. 「하루치니까 다 말하려면 빨리 해야 돼요. 서른두 개 적어 놨어요. 지금 아홉 개째.」 카야가 아이의 머리를 풀어 다시 묶습니다.",
   "Bomi is counting on her fingers. \"It's only a day's worth, so I have to talk fast. I wrote down thirty-two things. I'm on nine.\" Kaya undoes the girl's hair and ties it again."),
 N("cold", "보미가 어머니 앞을 막아섭니다. 「[sad]어제 그 사람은 안 이랬어요.[/sad]」", "Bomi steps in front of her mother. \"[sad]You weren't like this yesterday.[/sad]\""),
 starts=[{"requires": ["sd_given_kaya"], "node": "happy"}, {"requires": ["sd_given_guild|sd_given_harl"], "node": "cold"}, {"requires": ["sd_bottle"], "node": "bottle"}, {"requires": ["sd_c_bomi"], "node": "wait"}])
folk("sd_harl", T("하를", "Harl"), "문을 뜯기고 두 병을 빼앗긴 목수",
 N("greet", "문짝 없는 문틀을 어깨에 멘 남자가 당신을 보고 한 발 물러섭니다. 「[angry]또 왔냐. 남은 거 없다.[/angry] 어제 [b]두 병[/b] 다 가져갔잖아.」", "A man with an empty door frame on his shoulder sees you and takes a step back. \"[angry]Back again? There's nothing left.[/angry] You took [b]both bottles[/b] yesterday.\"",
   options=[O("제가 뭘 했는지 말해 주세요.", "Tell me what I did.", goto="tell")]),
 N("tell", "「문을 잠갔더니 어깨로 받더라. 떡갈나문데. 그러고는 영수증을 써 줬어. 글씨를 얼마나 꾹꾹 누르던지.」 하를이 종이를 내밉니다. 두 병. 당신 글씨입니다. 「나가면서 뭐라는 줄 알아? '사과는 내일 하겠다'고. 그래, 내일이다.」",
   "\"I locked the door. You put your shoulder through it. That's oak. Then you wrote me a receipt, pressing so hard you nearly tore it.\" Harl holds out the paper. Two bottles, in your handwriting. \"Know what you said on the way out? 'I'll apologize tomorrow.' Well. It's tomorrow.\"",
   effects=[F("sd_c_harl")], options=[O("미안해요.", "I'm sorry.", goto="sorry"), O("그건 제가 아니었어요.", "That wasn't me.", goto="notme")]),
 N("sorry", "하를이 문틀을 내려놓습니다. 「…어제는 울더라. 문 받을 때는 안 울더니, 영수증 쓰면서.」", "Harl sets down the door frame. \"...You were crying yesterday. Not when you hit the door. When you wrote the receipt.\"", effects=[F("sd_sorry")]),
 N("notme", "하를이 당신의 까진 손마디를 턱으로 가리킵니다. 「문은 그 손을 기억할 거다.」", "Harl nods at your skinned knuckles. \"The door would know that hand.\""),
 N("after", "하를이 문틀에 못을 박고 있습니다. 「모래 두 병이면 금화 마흔이다. 문값은 안 받아. 내 손으로 달 거니까.」", "Harl is hammering nails into the door frame. \"Two bottles, that's forty gold. I won't charge for the door. I'm hanging that myself.\"",
   options=[O("(금화 마흔 닢을 준다)", "(Give him forty gold.)", goto="paid", cost_gold=40, effects=[{"type": "gold", "add": -40}, F("sd_harl_paid"), {"type": "xp", "add": 60}]), O("(카야의 모래병을 준다)", "(Give him Kaya's bottle.)", goto="kaya", requires=["sd_bottle", "!sd_done"]), O("(물러난다)", "(Step away.)", effects=[END])]),
 N("paid", "하를이 금화를 세지 않고 앞치마에 넣습니다. 「문 다 달면 두드려 봐라. 이번엔 손등으로.」", "Harl drops the gold in his apron without counting it. \"Come and knock when it's up. Use your knuckles this time.\""),
 N("kaya", "하를이 종이에 적힌 이름을 읽습니다. 못 두 개를 입에 문 채로 한참 그대로 있습니다. 「…이건 내 게 아닌데.」 그래도 병은 받습니다. 하를에게도 식구가 있습니다.", "Harl reads the name on the label. He stands there a while with two nails between his teeth. \"...This isn't mine.\" He takes the bottle all the same. Harl has a family, too.",
   effects=[F("sd_given_harl"), F("sd_done"), {"type": "xp", "add": 100}]),
 N("done", "새 문짝에 대패질이 한창입니다. 하를이 고개만 까딱합니다. 「덜 말랐다. 만지지 마.」", "Harl is busy planing a new door. He gives you a nod. \"It's not dry. Hands off.\""),
 starts=[{"requires": ["sd_harl_paid|sd_given_harl"], "node": "done"}, {"requires": ["sd_c_harl"], "node": "after"}])
folk("sd_ama", T("밥집 주인", "Eating House Keeper"), "어제의 내가 밥을 먹고 간 집",
 N("greet", "앞치마를 두른 여자가 국자로 당신을 가리킵니다. 「국밥 세 그릇. 어제 저녁. 은화 아홉 닢인데, 넌 '내일의 나한테 받으라'고 하더라.」", "A woman in an apron points her ladle at you. \"Three bowls of soup. Last night. Nine silver, and you said, 'Get it from me tomorrow.'\"",
   options=[O("(금화 한 닢을 준다)", "(Give her a gold coin.)", goto="tell", cost_gold=1, effects=[{"type": "gold", "add": -1}]), O("어제 제가 또 뭐랬어요?", "What else did I say?", goto="tell")]),
 N("tell", "「아무 말도 안 했지. 옆자리에서 우르사랑 덴이 [b]한 병씩[/b] 뺏겼다고 우는데, 넌 벽만 보고 먹더라.」 여자가 국자를 텁니다. 「그러더니 분필을 빌려 달래. 골목 끝 [b]빈 쪽방[/b]이 비었느냐고도 묻고.」",
   "\"Not a word. Ursa and Den were at the next table, crying that they'd lost [b]a bottle each[/b], and you ate and stared at the wall.\" She shakes out the ladle. \"Then you asked to borrow some chalk. And whether that [b]empty room[/b] down the alley was still empty.\"", effects=[F("sd_c_ama")]),
 N("after", "「분필은 돌려줘. 외상판에 써야 돼.」", "\"I want that chalk back. I need it for the tabs.\""),
 starts=[{"requires": ["sd_c_ama"], "node": "after"}])

dialogue("sd_wall", "빈 쪽방의 벽. 병 셈(하를 2 + 우르사 1 + 덴 1 = 4, 장부 3)을 맞추거나 벽돌을 두드려 찾는다.", T("벽의 분필 글씨", "Chalk on the Wall"),
 N("wall", "벽에 당신 글씨로 이름 넷이 적혀 있습니다. 하를, 우르사, 덴, 카야. 앞의 셋에는 이름마다 작은 병이 그려져 있고, 카야 옆에는 '집에 없음'이라고 썼다가 지운 자국이 있습니다. 맨 아래에 한 줄이 더 있습니다. 「[letter]세어 봐라.[/letter]」",
   "Four names are chalked on the wall in your handwriting: Harl, Ursa, Den, Kaya. The first three have little bottles drawn beside them. Next to Kaya, 'not home' has been written and rubbed out. There's one more line at the bottom. \"[letter]Count them.[/letter]\"",
   options=[O("하를이 두 병, 우르사와 덴이 한 병씩. 장부에는 세 병. 한 병이 비어요.", "Harl lost two, Ursa and Den one each. The ledger says three. One's missing.", goto="found", requires=["sd_c_vello", "sd_c_harl", "sd_c_ama"], effects=[{"type": "xp", "add": 100}]),
            O("(벽돌을 하나씩 두드려 본다)", "(Tap the bricks one by one.)", check={"ability": "int", "skill": "investigation", "dc": 14}, success="found", fail="bruise"),
            O("(사람들에게 더 물어보고 온다)", "(Go and ask around some more.)", effects=[END])]),
 N("bruise", "서른 장째에서 벽돌 하나가 통째로 빠져 발등에 떨어집니다. 틀린 벽돌입니다. 그 뒤로 옆 벽돌이 흔들리는 것이 보입니다.", "On the thirtieth, a whole brick comes loose and lands on your foot. It's the wrong brick. Behind it, though, you can see the next one wobble.",
   effects=[{"type": "hurt", "dice": "1d4"}], options=[O("(옆 벽돌을 뺀다)", "(Pull out the next brick.)", goto="found")]),
 N("found", "카야의 이름 바로 밑, 분필 가루가 묻은 벽돌이 빠집니다. 안에 모래병 하나가 누워 있습니다. 종이에 당신 글씨가 있습니다. 「[letter]카야 거. 조합은 카야한테 안 판다. 하를한테는 네가 사과해라. 나는 못 하겠더라.[/letter]」",
   "Right under Kaya's name, a brick smudged with chalk slides out. A bottle of sand is lying inside, with a label in your handwriting. \"[letter]Kaya's. The Guild won't sell to her. You apologize to Harl. I couldn't.[/letter]\"",
   options=[O("(병을 챙긴다)", "(Take the bottle.)", effects=[F("sd_bottle"), END])]),
 attitude="indifferent", on_spot={"map": "lent_market", "examine": "sd_wall", "requires": SOLD + ["!sd_bottle"]})
h = next(x for x in gmap("lent_market")["houses"] if x["id"] == "lm_h_empty")["storeys"][0]
WT = T("이름 넷이 적혀 있던 자리입니다. 문질러 지운 분필 가루가 바닥에 떨어져 있습니다.", "Four names used to be written here. There's chalk dust on the floor below.")
put(h["examines"], {"id": "sd_wall", "cell": [2, 1], "ability": "wis", "skill": "perception", "dc": 5, "name": T("벽의 분필 글씨", "Chalk on the Wall"), "requires": ["sd_sold"], "success": {"text": WT}, "fail": {"text": T("벽에 분필 가루가 허옇게 번져 있습니다.", "The wall is smeared white with chalk.")}})

def man(id, cell, facing, name, dlgid, look, when, **k):
    spawn("lent_market", {"id": id, "cell": cell, "monster": "commoner", "team": "neutral", "faction": "lm_folk", "facing": facing, "dialogue": dlgid, "name": name, "look": {"weapon": "", **look}, "when": when, **k})
man("sd_harl", [40, 30], [0, 1], T("하를", "Harl"), "sd_harl", {"skin": "#b88860", "hair": "#5a3a24", "hair_style": "hair_short", "beard": "beard_short", "tunic": "#7a6a4a"}, ["sd_sold"])
man("sd_ama", [27, 48], [1, 0], T("밥집 주인", "Eating House Keeper"), "sd_ama", {"skin": "#c89878", "hair": "#6a5a50", "hair_style": "hair_bun", "tunic": "#c8c0b0"}, ["sd_sold"])
man("sd_bomi", [37, 45], [-1, 0], T("보미", "Bomi"), "sd_bomi", {"skin": "#d8b090", "hair": "#3a2a1e", "hair_style": "hair_braid", "tunic": "#a86a4a", "template": "small", "body_mul": {"head_r": 1.16}}, ["sd_sold"])
for fid, amber, w in (("sd_kaya_still", True, ["sd_sold", "!sd_given_kaya"]), ("sd_kaya", False, ["sd_given_kaya"])):
    thing("lent_market", "figures", {"id": fid, "cell": [38, 45], "look": {"skin": "#d8b090", "hair": "#3a2a1e", "hair_style": "hair_long", "tunic": "#5a6a72", "weapon": ""}, "facing": [-1, 0], "pose": ["idle", 0.0], "amber": amber, "dialogue": "sd_bomi", "when": w})

Q = "data/content/regions/lent_market_quests.json"
q = json.load(open(Q, encoding="utf-8"))
step = lambda id, when, ko, en, **k: {"id": id, "when": when, "text": T(ko, en), **k}
f = lambda x: {"flag": x}
QUEST = ({"id": "sq_sold_day", "name": T("팔아 버린 하루", "The Day We Sold"), "desc": T("금화 삼백에 하루를 팔았다. 처음 보는 사람들이 우리를 안다.", "We sold a day for three hundred gold. People we've never met know us."), "start": [f("sd_sold")], "steps": [
 step("wake", f("sd_note"), "우리 글씨로 된 쪽지가 있었다. '셋이라고 했다. 넷이다.' 장마당 사람들이 어제의 우리를 보았을 것이다.", "There was a note in our own hand: 'I told them three. It's four.' People in the square must have seen us yesterday."),
 step("bomi", f("sd_c_bomi"), "보미의 어머니를 업어다 등 밑에 놓았다. 그 집 문에는 '집에 없음'이라고 적었다.", "We carried Bomi's mother to the lamp, and wrote 'not home' on her door."),
 step("harl", f("sd_c_harl"), "하를의 문을 뜯고 모래 두 병을 가져갔다.", "We broke down Harl's door and took two bottles of sand."),
 step("vello", f("sd_c_vello"), "조합의 빚을 걷으러 다녔다. 장부에는 세 병이라고 적혀 있다.", "We were collecting debts for the Guild. The ledger says three bottles."),
 step("ama", f("sd_c_ama"), "우르사와 덴도 한 병씩 빼앗겼다. 우리는 분필을 빌려 빈 쪽방 쪽으로 갔다.", "Ursa and Den lost a bottle each. We borrowed some chalk and went off toward the empty room."),
 step("bottle", f("sd_bottle"), "숨겨 둔 모래병을 찾았다. 카야의 것이라고 적혀 있다. 하를도 두 병을 잃었고, 조합은 한 병이 빈다.", "We found the bottle we'd hidden. The label says it's Kaya's. Harl is out two, though, and the Guild is one short."),
 step("kaya", f("sd_given_kaya"), "병을 보미에게 주었다. 카야가 하루 동안 깨어 있다.", "We gave Bomi the bottle. Kaya is awake, for a day.", completes=True),
 step("harl_end", f("sd_given_harl"), "병을 하를에게 주었다. 카야는 아직 서 있다.", "We gave Harl the bottle. Kaya is still standing there.", completes=True),
 step("guild", f("sd_given_guild"), "병을 조합에 넘기고 금화 백을 받았다.", "We turned the bottle in to the Guild for a hundred gold.", completes=True)], "source": "original"})
L = [json.dumps(x, ensure_ascii=False) for x in q["quests"] if x["id"] != QUEST["id"]] + [json.dumps(QUEST, ensure_ascii=False)]
open(Q, "w", encoding="utf-8").write('{\n "schema": "quest_v1",\n "note_ko": "하루장터 서브퀘스트 넷",\n "quests": [\n  ' + ",\n  ".join(L) + "\n ]\n}\n")
