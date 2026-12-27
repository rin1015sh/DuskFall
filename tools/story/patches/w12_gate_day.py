"""문을 닫은 날(2026-12-27 — 기획 5): 토르방이 기억을 꺼내는 말, 끝난 뒤의 말, 내보낸 사람 일곱을 지금 만나는 대화, 남은 사람의 굳은 모습."""

import json
ASK = O("그날 문 앞에는 누가 있었어요?", "Who was at the gate that day?", goto="day")
GO = O("(광장 쪽으로 간다)", "(Head for the square.)")
for n in json.load(open("data/dialogues/torvan_faces.json", encoding="utf-8"))["nodes"]:
    if n["id"] in ("lamps", "must"):
        node("torvan_faces", N(n["id"], n["text"]["ko"], n["text"]["en"], options=[ASK, GO]))
node("torvan_faces", N("day", "토르방이 계단 아래를 봅니다. 여기서는 성벽 윗줄만 보입니다. 「[tired]…여섯을 세겠다고 했다. 그 기사가. 여섯이면 몇 명인지 아나.[/tired]」",
  "Torvan looks down the steps. From here you can only see the top of the wall. \"[tired]...He said he'd count to six. The knight. You know how many people six is?[/tired]\"",
  options=[O("말해 줘요.", "Tell me.", effects=[{"type": "gate_day", "gate_day": "seventh_gate"}]), O("말 안 해도 돼요.", "You don't have to.", goto="quiet")]))
node("torvan_faces", N("quiet", "토르방이 갑옷 끈을 당겨 봅니다. 두 번 당깁니다. 「됐다. …됐다. 내려가지.」", "Torvan tugs at the strap of his armor, and tugs it again. \"It's fine. ...It's fine. Let's go down.\""))

dialogue("torvan_gate_day", "문을 닫은 날이 끝난 뒤(gate_day.gd finish가 연다). gate_day_tried면 한 발 뗀 이야기부터.", T("토르방 하르크", "Torvan Hark"),
 N("tried", "토르방은 아직 계단 아래를 보고 있습니다. 「한 발 뗐다. …한 발. 어깨에 손이 올라왔고, 나는 돌아섰다. 뿌리칠 수 있는 손이었어.」",
   "Torvan is still looking down the steps. \"I took one step. ...One. There was a hand on my shoulder, and I turned back. I could have shaken it off.\"",
   options=[O("먼저 나간 사람들은 어떻게 됐어요?", "What happened to the ones who got out?", goto="where"), O("(곁에 서 있는다)", "(Stand beside him.)", goto="stand", favor={"torvan": 2})]),
 N("still", "토르방은 아직 계단 아래를 보고 있습니다. 「뛰어 내려오는 건 봤다. 문도 보고 있었고. …둘 다 봤어.」",
   "Torvan is still looking down the steps. \"I saw her running. I was watching the gate, too. ...I saw both.\"",
   options=[O("먼저 나간 사람들은 어떻게 됐어요?", "What happened to the ones who got out?", goto="where"), O("(곁에 서 있는다)", "(Stand beside him.)", goto="stand", favor={"torvan": 2})]),
 N("where", "「모른다. 칼레단으로 간다는 놈도 있었고, 장터로 간다는 놈도 있었다. 찾아본 적은 없다.」 토르방이 손바닥을 바지에 문지릅니다. 「만나면 뭐라고 하겠나. 잘 지냈냐고?」",
   "\"No idea. Some said they were heading for Calledan, some for the market. I never looked.\" Torvan rubs his palm on his trousers. \"What would I say to them? How've you been?\"",
   options=[O("만나면 같이 물어봐요.", "If we meet them, we'll ask together.", goto="stand"), O("남은 사람들은 아래에 있겠네요.", "Then the others are still down there.", goto="below")]),
 N("below", "「있지. 선 자리까지 안다.」 토르방이 먼저 계단을 내려갑니다.", "\"They are. I know the exact spots.\" Torvan goes down the steps first."),
 N("stand", "토르방이 갑옷 끈을 두 번 확인합니다. 「…됐다. 됐어. 내려가자.」", "Torvan checks the strap of his armor twice. \"...Right. That's it. Let's go down.\""),
 start="still", starts=[{"requires": ["gate_day_tried"], "node": "tried"}])

def folk(id, name, note, *nodes, starts=None):
    dialogue(id, "문을 닫은 날에 먼저 나간 사람 — " + note, name, *nodes, **({"starts": starts} if starts else {}))
WT = [{"requires": ["torvan_in_party"], "node": "torvan"}]
BYE = O("(인사한다)", "(Say goodbye.)")

folk("gd_mira", T("미라", "Mira"), "아이를 업은 어머니. 아이 토비는 열여섯이 됐다",
 N("greet", "여자가 키 큰 소년의 신발 끈을 다시 묶어 주고 있습니다. 미라: 「일곱째 관문에서 나왔어요. 이 애는 그때 제 등에 있었고요.」 소년: 「저는 하나도 기억 안 나요. 엄마는 문 얘기만 나오면 제 신발 끈을 봐요.」",
   "A woman is retying the laces of a boy taller than she is. Mira: \"We came out of the Seventh Gate. He was on my back.\" Boy: \"I don't remember any of it. Whenever someone mentions the gate, she checks my laces.\"",
   options=[O("문을 닫던 하사를 알아요.", "I know the sergeant who closed it.", goto="know"), BYE]),
 N("know", "「그 사람이 등을 밀었어요. 멍이 한 달 갔죠.」 미라가 끈을 두 번 당겨 봅니다. 「전해 주세요. 애가 저만큼 컸다고.」", "\"He pushed me through. I had the bruise for a month.\" Mira pulls the laces twice. \"Tell him. Tell him how tall the boy got.\""),
 N("torvan", "여자가 키 큰 소년의 신발 끈을 묶다가 토르방을 봅니다. 손이 멎습니다. 미라: 「…토비. 인사해. 엄마 등 민 아저씨야.」 소년이 꾸벅합니다. 토르방: 「몇 살이냐.」 소년: 「열여섯이요.」",
   "A woman tying a tall boy's laces looks up and sees Torvan. Her hands stop. Mira: \"...Toby. Say hello. That's the man who pushed me through.\" The boy bobs his head. Torvan: \"How old are you?\" Boy: \"Sixteen.\"",
   options=[O("(토르방을 본다)", "(Look at Torvan.)", goto="torvan2")]),
 N("torvan2", "토르방이 손을 들어 소년의 키를 재 보고는 도로 내립니다. 토르방: 「…신발 끈은 네가 묶어라. 다 컸다.」 미라가 소리 내어 웃습니다. 눈은 닦지 않습니다.",
   "Torvan lifts a hand to measure the boy's height, then lowers it. Torvan: \"...Tie your own laces. You're grown.\" Mira laughs out loud. She doesn't wipe her eyes."), starts=WT)

folk("gd_osk", T("오스크의 손녀", "Osk's Granddaughter"), "영감은 세 해 더 살고 죽었다",
 N("greet", "젊은 여자가 지팡이를 들고 있습니다. 다리는 멀쩡합니다. 「할아버지 거예요. 일곱째 관문에서 나와서 세 해 더 사셨어요. 저녁마다 문 쪽으로 의자를 돌려놓으셨고요.」",
   "A young woman is carrying a cane. There's nothing wrong with her legs. \"It was my grandfather's. He got out of the Seventh Gate and lived three more years. Every evening he turned his chair to face it.\"",
   options=[O("왜요?", "Why?", goto="why"), BYE]),
 N("why", "「자기 걸음이 느려서 뒤에 둘은 못 나왔다고요. 세어 보셨대요.」 여자가 지팡이로 바닥을 한 번 짚습니다. 「저는 그 세 해가 좋았는데.」", "\"He said two people behind him didn't make it, because he was slow. He'd counted.\" She taps the cane once on the ground. \"I loved those three years.\""),
 N("torvan", "젊은 여자가 지팡이로 토르방의 갑옷을 가리킵니다. 「그 끈. 할아버지가 말한 하사님 맞죠? 왜 할아버지였어요? 따지는 게 아니라 여쭤보는 거예요.」 토르방: 「앞에 있었다.」",
   "A young woman points a cane at Torvan's armor. \"Those straps. You're the sergeant he talked about. Why him? I'm not blaming you, I'm asking.\" Torvan: \"He was in front of me.\"",
   options=[O("그게 다예요?", "Is that all?", goto="torvan2"), BYE]),
 N("torvan2", "토르방: 「지팡이를 떨어뜨렸다. 줍지 말라고 했는데 줍더군.」 여자가 지팡이를 내려다봅니다. 손잡이에 문틈에 긁힌 자국이 있습니다. 「…이거예요. 그 자국.」", "Torvan: \"He dropped his cane. I told him to leave it. He picked it up.\" The woman looks down. There's a long scrape on the handle, the width of a gate. \"...This is it. That's the mark.\""), starts=WT)

folk("gd_teo", T("테오", "Teo"), "토르방의 동료 병사. 다음에 나가겠다던 사람",
 N("greet", "수염이 센 남자가 빈 허리춤을 더듬다가 맙니다. 「일곱째 관문 근무였소. 난 다음에 나간다고 했지. 그 말을 네 번 했고, 다섯 번째에 걷어차였소.」", "A gray-bearded man feels for something at his empty belt, then stops. \"I was posted at the Seventh Gate. I kept saying I'd go next. I said it four times. The fifth time, I got kicked.\"",
   options=[O("걷어찬 사람을 원망해요?", "Do you hold it against him?", goto="grudge"), BYE]),
 N("grudge", "「그 자리에 애 하나쯤 더 넣을 수 있었소.」 남자가 입가를 문지릅니다. 「그 생각을 안 하는 날도 있소. 어제가 그랬지.」", "\"There was room for a child where I went through.\" He rubs his mouth. \"Some days I don't think about it. Yesterday was one.\""),
 N("torvan", "테오: 「하르크.」 토르방: 「테오.」 두 사람은 거기까지 말하고 한동안 서 있습니다. 테오: 「내 창은 어쨌냐.」 토르방: 「팔았다. 밥 사 먹었다.」", "Teo: \"Hark.\" Torvan: \"Teo.\" That's as far as they get, for a while. Teo: \"What did you do with my spear?\" Torvan: \"Sold it. Bought dinner.\"",
   options=[O("(둘이 얘기하게 둔다)", "(Let them talk.)", goto="torvan2")]),
 N("torvan2", "테오가 숨이 넘어가게 웃습니다. 그러고는 품에서 병 하나를 꺼내 당신에게 던집니다. 테오: 「저놈 옆에 있으면 필요할 거요. 저놈은 자기 차례를 안 챙겨.」", "Teo laughs until he can't breathe. Then he pulls out a bottle and tosses it to you. Teo: \"You'll need it, standing next to him. He never takes his own turn.\"",
   effects=[{"type": "give_item", "item": "potion_of_greater_healing"}, {"type": "set_flag", "flag": "gd_teo_gift"}]),
 N("again", "테오와 토르방이 고개만 끄덕입니다. 테오: 「창값은 달아 둔다.」", "Teo and Torvan nod at each other. Teo: \"You still owe me for the spear.\""),
 starts=[{"requires": ["gd_teo_gift"], "node": "again"}] + WT)

folk("gd_dell", T("우편꾼 델", "Dell the Postman"), "편지 서른네 통",
 N("greet", "남자의 편지 자루는 한쪽 귀퉁이가 뜯겨 있습니다. 「관문에서요. 자루가 문틈에 끼었는데 안 놨거든요. 서른네 통이었어요. 스물다섯 통은 배달했고요.」", "One corner of the man's mail sack is torn. \"That was the gate. It got stuck, and I wouldn't let go. Thirty-four letters. I've delivered twenty-five.\"",
   options=[O("나머지는요?", "And the rest?", goto="rest"), BYE]),
 N("rest", "델이 끈으로 묶은 아홉 통을 보여 줍니다. 「받는 사람이 문 안쪽이에요.」 겉봉마다 날짜가 같습니다.", "Dell shows you nine letters tied with string. \"They're addressed to people inside.\" Every envelope has the same date."),
 N("torvan", "델이 자루를 등 뒤로 숨기다가 멋쩍게 도로 내놓습니다. 델: 「버릇이에요. 하사님이 '그거 놔' 하고 소리 질러서.」 토르방: 「안 놨잖아.」 델: 「안 놨죠.」", "Dell hides the sack behind his back, then sheepishly brings it out again. Dell: \"Habit. You kept shouting 'Drop it.'\" Torvan: \"You didn't.\" Dell: \"I didn't.\"",
   options=[O("몇 통이었는데요?", "How many letters?", goto="torvan2"), BYE]),
 N("torvan2", "「서른네 통이요. 아홉 통은 아직 못 갔어요. 받는 사람이 문 안쪽이라.」 토르방이 묶음 맨 위의 이름을 읽습니다. 토르방: 「…빵집 헨. 외상값 얘기겠군.」", "\"Thirty-four. Nine still to go. They're for people inside.\" Torvan reads the name on top of the bundle. Torvan: \"...Hen, the baker. That'll be about his debts.\""), starts=WT)

folk("gd_nella", T("산파 넬라", "Nella the Midwife"), "그날 뒤로 아이를 이백열하나 받았다",
 N("greet", "손이 붉은 할머니가 대야를 비웁니다. 「이백열하나. 일곱째 관문에서 나온 뒤로 받은 애들이에요. 누가 세라고 한 건 아닌데 세게 되데요.」", "An old woman with red hands is emptying a basin. \"Two hundred and eleven. That's how many I've delivered since I got out of the Seventh Gate. Nobody asked me to count. I just did.\"",
   options=[O("그날 문 앞은 어땠어요?", "What was it like at the gate?", goto="gate"), BYE]),
 N("gate", "「내 뒤에 하나 더 있었어요. 만삭이었고.」 넬라가 대야를 털어 엎어 놓습니다. 「이백열둘째는 아직 문 안에 있는 거지.」", "\"There was one more behind me. Nine months along.\" Nella shakes out the basin and sets it upside down. \"So the two hundred and twelfth is still inside.\""),
 N("torvan", "손이 붉은 할머니가 토르방을 보자마자 말합니다. 넬라: 「이백열하나.」 토르방: 「뭐가.」 넬라: 「자네가 날 먼저 밀어내고 나서 받은 애들. 듣고 싶지 않아도 들어.」", "The old woman with red hands speaks the moment she sees Torvan. Nella: \"Two hundred and eleven.\" Torvan: \"What is?\" Nella: \"The babies I've delivered since you pushed me out first. You don't have to like it. Just hear it.\"",
   options=[O("(토르방을 본다)", "(Look at Torvan.)", goto="torvan2")]),
 N("torvan2", "토르방이 입속으로 숫자를 한 번 되풀이합니다. 넬라가 젖은 손으로 그의 뺨을 두 번 두드립니다. 넬라: 「수염은 깎고. 딸이 못 알아봐.」", "Torvan repeats the number under his breath. Nella pats his cheek twice with a wet hand. Nella: \"And shave. Your girl won't know you.\""), starts=WT)

folk("gd_jon", T("대장장이 욘", "Jon the Smith"), "혼자서도 나갈 수 있었다고 원망한다",
 N("greet", "대장장이가 말굽을 두드리다가 멈춥니다. 「일곱째 관문? 난 제일 빨랐소. 스무 살이었고. 혼자 뛰어도 나갔을 거요.」 다시 망치질을 합니다. 「그런데 하사가 날 잡아 던졌지.」", "A smith stops hammering a horseshoe. \"The Seventh Gate? I was the fastest one there. Twenty years old. I'd have made it on my own.\" He goes back to hammering. \"But the sergeant grabbed me and threw me.\"",
   options=[O("그래서 화가 나요?", "And that makes you angry?", goto="angry"), BYE]),
 N("angry", "「그 손으로 딴 사람을 잡았으면 둘이 나갔소. 그게 다요.」 말굽은 이미 식었는데 욘은 계속 두드립니다.", "\"If he'd used that hand on someone else, two of us would've got out. That's all.\" The horseshoe's gone cold. Jon keeps hammering."),
 N("torvan", "욘이 망치를 내려놓습니다. 욘: 「당신이군.」 토르방: 「그래.」 욘: 「[angry]난 혼자서도 나갔어. 왜 나였소? 왜 그 손을 나한테 썼냐고.[/angry]」", "Jon puts down his hammer. Jon: \"It's you.\" Torvan: \"It is.\" Jon: \"[angry]I'd have made it alone. Why me? Why waste that hand on me?[/angry]\"",
   options=[O("(토르방이 대답하게 둔다)", "(Let Torvan answer.)", goto="torvan2"), O("그때는 아무도 몰랐잖아요.", "Nobody could have known that then.", goto="torvan3")]),
 N("torvan2", "토르방: 「잘못 골랐다.」 욘이 다음 말을 기다립니다. 토르방은 더 말하지 않습니다. 욘이 식은 말굽을 화덕에 도로 넣습니다. 욘: 「…끈 줘 보쇼. 버클이 다 닳았네.」", "Torvan: \"I chose wrong.\" Jon waits for more. There isn't any. He puts the cold horseshoe back in the fire. Jon: \"...Give me that strap. Your buckle's worn through.\""),
 N("torvan3", "욘: 「당신한테 안 물었소.」 토르방이 고개를 젓습니다. 토르방: 「나는 알았어야 했다. 문지기니까.」 욘은 대꾸 없이 망치를 듭니다.", "Jon: \"I wasn't asking you.\" Torvan shakes his head. Torvan: \"I should have known. It was my gate.\" Jon picks up his hammer and says nothing."), starts=WT)

folk("gd_ruo", T("루오", "Ruo"), "뒤에 할머니가 있던 아이. 스물둘이 됐다",
 N("greet", "젊은 남자가 관문 쪽 길을 보며 앉아 있습니다. 「할머니 기다려요. 일곱 살 때 헤어졌는데, 저 길로밖에 못 나오시거든요.」", "A young man is sitting where he can see the road to the gate. \"I'm waiting for my gran. We got separated when I was seven. There's only one road she can come out by.\"",
   options=[O("어떻게 헤어졌어요?", "How did you get separated?", goto="how"), BYE]),
 N("how", "「하사 아저씨가 저를 옆구리에 끼고 뛰었어요. 할머니가 뒤에 있다고 세 번 말했는데, 세 번 다 '알았다'고 했어요.」", "\"The sergeant tucked me under his arm and ran. I told him three times Gran was behind me. Three times he said, 'I heard you.'\""),
 N("torvan", "길가에 앉은 젊은 남자가 토르방을 올려다봅니다. 루오: 「할머니가 뒤에 있다고 했잖아요.」 인사도 없습니다. 루오: 「세 번 말했어요.」 토르방: 「…알았다고 했지.」", "The young man by the road looks up at Torvan. Ruo: \"I told you Gran was behind me.\" There's no hello. Ruo: \"I said it three times.\" Torvan: \"...And I said I heard you.\"",
   options=[O("(기다린다)", "(Wait.)", goto="torvan2")]),
 N("torvan2", "토르방이 그 옆에 앉습니다. 둘 다 길을 봅니다. 루오: 「회색 숄이에요. 나오시면요.」 토르방: 「회색. 알았다.」 이번에는 한 번 더 말합니다. 토르방: 「회색 숄.」", "Torvan sits down next to him. They both watch the road. Ruo: \"She'll have a gray shawl. When she comes.\" Torvan: \"Gray. I heard you.\" This time he says it again. Torvan: \"Gray shawl.\""),
 N("open", "루오 옆에 회색 숄을 두른 할머니가 앉아 사과를 깎고 있습니다. 할머니: 「루오 아버지인가? 우리 루오 못 봤수?」 루오가 사과 한 쪽을 받아 듭니다. 루오: 「…조금 있으면 와요.」", "An old woman in a gray shawl is sitting beside Ruo, peeling an apple. Old woman: \"Are you Ruo's father? Have you seen my Ruo?\" Ruo takes a slice of the apple. Ruo: \"...He'll be along soon.\""),
 starts=[{"requires": ["seventh_anchor_cut"], "node": "open"}] + WT)

LK = {"mira": ("#d8b090", "#6a5a50", "#5a5a6a", "hair_bun"), "osk": ("#c89878", "#5a3a24", "#4a5a72", "hair_long"), "teo": ("#c09070", "#a09a90", "#4a3a34", "hair_short"), "dell": ("#d0a080", "#7a5a48", "#4a5a72", "hair_short"),
      "nella": ("#c09070", "#d8d4c8", "#b8b0a0", "hair_bun"), "jon": ("#b88860", "#2e241c", "#3a3a40", "hair_short"), "ruo": ("#d0a888", "#3a2a1e", "#5a6a50", "hair_messy")}
AT = {"mira": ("calledan", [34, 121], [-1, 0]), "osk": ("calledan", [22, 125], [1, 0]), "teo": ("calledan", [36, 126], [-1, 0]), "dell": ("lent_market", [38, 35], [1, 0]), "nella": ("lent_market", [36, 40], [-1, 0]),
      "jon": ("amber_fields", [149, 130], [1, 0]), "ruo": ("amber_fields", [151, 134], [1, 0])}
NM = {"mira": T("미라", "Mira"), "osk": T("오스크의 손녀", "Osk's Granddaughter"), "teo": T("테오", "Teo"), "dell": T("우편꾼 델", "Dell the Postman"), "nella": T("산파 넬라", "Nella the Midwife"), "jon": T("대장장이 욘", "Jon the Smith"), "ruo": T("루오", "Ruo")}
for k, (m, c, f) in AT.items():
    s, h, t, st = LK[k]
    spawn(m, {"id": "gd_" + k, "cell": c, "monster": "commoner", "team": "neutral", "faction": "gate_out", "facing": f, "name": NM[k], "dialogue": "gd_" + k, "when": ["gd_out_" + k],
              "look": {"skin": s, "hair": h, "tunic": t, "hair_style": st, "weapon": "", **({"beard": "beard_short"} if k in ("teo", "jon") else {})}})
thing("calledan", "figures", {"id": "gd_toby", "cell": [33, 121], "look": {"skin": "#d8b090", "hair": "#5a3a24", "hair_style": "hair_messy", "tunic": "#6a5a3a", "weapon": ""}, "facing": [1, 0], "pose": ["idle", 0.0], "amber": False, "size": 0.96, "dialogue": "gd_mira", "when": ["gd_out_mira"]})
# 남은 사람: 광장에 굳어 있다
P = {p["id"]: p for p in json.load(open("data/content/gate_days.json", encoding="utf-8"))["gate_days"][0]["people"]}
SEE = {"mira": T("여자가 업은 아이의 신발 한 짝이 벗겨지다 만 채 멎어 있습니다. 양손의 보따리는 놓지 않았습니다.", "The child on the woman's back has one shoe half off, and it's stopped there. She still has both bundles."),
 "osk": T("노인의 지팡이가 땅에 닿기 한 뼘 전에 멎어 있습니다. 노인은 지팡이가 아니라 앞사람 등을 봅니다.", "The old man's cane has stopped a hand's breadth above the ground. His eyes are on the back of whoever was ahead of him."),
 "ruo": T("남자아이가 뒤를 돌아보고 있습니다. 입 모양이 '할머니'입니다.", "The boy is looking back. His mouth is shaped around the word \"Gran.\""),
 "jon": T("젊은 남자는 두 발이 다 땅에서 떨어져 있습니다. 문까지 다섯 걸음 남았습니다.", "Both of the young man's feet are off the ground. He's five strides from the gate."),
 "nella": T("여자의 소매가 걷혀 있고 손끝에 물방울이 맺혀 있습니다. 물방울은 떨어지지 않습니다.", "The woman's sleeves are rolled up, and there's a drop of water at the end of her finger. It doesn't fall."),
 "dell": T("자루에서 편지 한 통이 반쯤 삐져나와 있습니다. 받는 사람은 칼레단의 빵집입니다.", "One letter is sliding out of the sack. It's addressed to a bakery in Calledan."),
 "teo": T("병사가 창대를 가로로 들고 사람들을 막고 있습니다. 등은 문 쪽입니다. 돌아보지 않습니다.", "The guard is holding his spear crosswise against the crowd, with his back to the gate. He isn't looking round.")}
MISS = {"mira": T("보따리를 든 여자가 아이를 업고 서 있습니다. 문 쪽으로 몸이 기울어 있습니다.", "A woman with bundles is standing here with a child on her back. She's leaning toward the gate."),
 "osk": T("지팡이 짚은 노인이 문을 향해 한 발을 내밀고 굳어 있습니다.", "An old man with a cane is frozen with one foot out toward the gate."),
 "ruo": T("예닐곱 살 먹은 남자아이입니다. 혼자만 문을 등지고 있습니다.", "It's a boy, six or seven. He's the only one with his back to the gate."),
 "jon": T("달리던 젊은 남자입니다. 앞치마에 불똥 자국이 있습니다.", "A young man, caught running. There are spark burns on his apron."),
 "nella": T("소매를 걷은 여자가 사람들 사이에 끼어 있습니다.", "A woman with her sleeves rolled up is wedged in the crowd."),
 "dell": T("우편 자루를 멘 남자가 자루 끈을 두 손으로 쥐고 있습니다.", "A man is gripping the strap of his mailbag with both hands."),
 "teo": T("관문 병사 하나가 사람들 앞을 막고 서 있습니다.", "One of the gate guards is standing in front of the crowd.")}
for k, p in P.items():
    w = ["gate_day_done", "!gd_out_" + k]
    thing("seventh_gate", "figures", {"id": "gd_still_" + k, "cell": p["cell"], "look": p["look"], "facing": [-1, -1] if k == "ruo" else [0, 1], "pose": ["walk", 0.12 + 0.1 * (len(k) % 4)] if k not in ("teo", "nella") else ["idle", 0.0], "when": w + ["!seventh_anchor_cut"], **({"size": p["size"]} if "size" in p else {})})
    thing("seventh_gate", "examines", {"id": "gd_look_" + k, "cell": p["cell"], "ability": "wis", "skill": "perception", "dc": 5, "name": p["name"], "requires": w + ["!seventh_anchor_cut"], "success": {"text": SEE[k]}, "fail": {"text": MISS[k]}})
