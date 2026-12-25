"""바르탄, 먹힌 뒤(기획서 7-2 ⑤): 집사 엠릭의 대화, 레오닉이 읽는 편지, 오드릭에게 돌려주는 마지막 장, 퀘스트, 들머리. 맵은 tools/story/vartan_swallowed.py가 굽는다."""
SAVED, GIVEN, HOME = "act1_refugees_saved", "act1_refugees_given", "act1_odric_blackmailed"
LAMP = [flag("vs_lamp_carried"), flag("vs_steward_rested"), {"type": "xp", "add": 900}]

dialogue("vartan_steward", "먹힌 바르탄의 집사(기획서 7-2 ⑤) — 등을 넘겨받으면 vs_lamp_carried(홀의 망령이 빛에 굳는다 — 싸움 없이) · 거짓이 들키면 vs_steward_knows", T("집사 엠릭", "Emric the Steward"),
    N("greet", "(등을 든 노인이 현관 앞에 서 있다. 말 한마디가 입에서 나오는 데 숨 세 번이 걸린다) 어서… 오십시오. …나가시는 분은… 저쪽입니다. (등으로 정문을 가리킨다. 팔이 다 올라가는 동안 당신은 계단을 다 오른다)",
        "(An old man stands at the door with a lamp. It takes him three breaths to get a word out.) Good... evening. ...If you're leaving... it's that way. (He points the lamp at the gate. You've climbed all the steps by the time his arm is up.)", [
        O("계속 여기 서 있었어요?", "Have you been standing here all this time?", "why"),
        O("안에 뭐가 있어요?", "What's inside?", "inside"),
        O("[레오닉] (레오닉이 모자를 벗는다)", "[Leonic] (Leonic's hat comes off)", "leonic", requires=["leonic_in_party"]),
        O("일흔은 걸어서 나갔어요. 전부.", "The seventy walked out. All of them.", "saved", requires=[SAVED]),
        O("캠프 사람들은… 집에 있었어요.", "The people in the camp... were at home.", "home", requires=[HOME, "!" + GIVEN]),
        O("일흔은 문으로 갔어요. 내가 거들었어요.", "The seventy went to the gate. I helped.", "given", requires=[GIVEN]),
        {"text": T("[기만] 다 나갔어요. 마지막 한 사람까지.", "[Deception] Everyone's out. Every last one."), "requires": [GIVEN, "!vs_steward_knows"], "check": {"ability": "cha", "skill": "deception", "dc": 17}, "success": "lied", "fail": "caught"},
        O("(지나간다)", "(Go past)", "leave")]),
    N("why", "문간이… 어두우면… 못 찾습니다. (기름은 가득하다. 줄지 않는다) 다 나가시면… 끄려고요. …몇 분이… 남으셨는지… 제가… 셈이 느려서.",
        "If the doorway's... dark... they won't find it. (The oil is full. It isn't going down.) When everyone's out... I'll put it out. ...How many are... still in... I'm slow... at sums.", [O("…", "...", "greet")]),
    N("inside", "전에 가신… 분들입니다. 명단에… 계시던. (홀 쪽에서 무언가 마룻바닥을 끈다) 어두우면… 걸으십니다. 불이 있으면… 그냥… 사람이십니다. 홀의 등은… 난로 옆에… 줄이 있습니다.",
        "The ones who... went before. From the lists. (Something drags across the boards in the hall.) In the dark... they walk. With a light on... they're just... people. The hall lamp has... a pull... by the hearth.", [O("…", "...", "greet")], effects=[flag("vs_told_lamp")]),
    N("leonic", "(등이 처음으로 흔들린다) 아가씨. …모자가… 크십니다. 아버님 것을… 또. (레오닉) …엠릭. 이제 나오셔도 됩니다. 제가 마지막입니다. (엠릭이 레오닉의 뒤를 오래 본다. 아무도 없다는 걸 확인한다)",
        "(For the first time the lamp wavers.) Miss. ...That hat's... too big. Your father's... again. (Leonic) ...Emric. You can come out now. I'm the last. (Emric looks past Leonic for a long time, making sure there's no one behind.)", [
        O("(등을 받아 든다)", "(Take the lamp)", "lamp")]),
    N("saved", "(셈을 한다. 입술이 일흔 번 움직인다. 당신은 끝까지 기다린다) …맞습니다. 그럼… 여섯이군요. 저희는… 원래… 문 닫는 사람들이라. (웃는 데도 한참 걸린다. 등을 내민다)",
        "(He counts. His lips move seventy times. You wait for all of them.) ...That's right. Then... six. But we... are the ones who... lock up. (Even the smile takes a while. He holds out the lamp.)", [
        O("(등을 받아 든다)", "(Take the lamp)", "lamp")]),
    N("home", "예. …올해는 아무도… 안 부르셔서… 다들 저녁을… 드시고 계셨지요. (캠프 쪽을 본다) 국이… 식기 전에… 앉으라고… 제가… 종을 쳤습니다. (등을 든 손이 떨린다)",
        "Yes. ...No one was called... this year... so they were all... having supper. (He looks toward the camp.) So it wouldn't... get cold... I rang... the bell. (The hand with the lamp is shaking.)", [
        {"text": T("[설득] 저녁 먹으라고 부른 거잖아요. 그 사람들, 웃고 있어요. 봤어요.", "[Persuasion] You called them to supper. They're smiling. I saw them."), "check": {"ability": "cha", "skill": "persuasion", "dc": 14}, "success": "home_lamp", "fail": "stay"},
        O("그날 장부를 쥐고 있던 건 나예요. 당신이 아니라.", "I was the one holding the ledger that night. Not you.", "home_lamp"),
        O("…", "...", "greet")]),
    N("home_lamp", "(오래 듣는다. 말이 닿는 데도 시간이 걸리는 모양이다) …웃고… 계셨군요. 그럼… 상은… 안 치워도… 되겠습니다. (등을 내민다)",
        "(He listens for a long time. Words take a while to arrive, too, it seems.) ...Smiling... were they. Then I needn't... clear the table. (He holds out the lamp.)", [O("(등을 받아 든다)", "(Take the lamp)", "lamp")]),
    N("given", "압니다. (안주머니에서 접은 종이를 꺼낸다. 접힌 데가 닳았다) 제가… 깨끗이… 옮겨 적었으니까요. 글씨가… 좋다고… 하셔서. …그분들 몫으로… 켜 둔 겁니다. 이건… 못… 드립니다.",
        "I know. (He takes a folded sheet from his coat. It's worn through at the folds.) I made... the fair copy. He always said... I had a good hand. ...It's them... I keep this lit for. This one... I can't... give you.", [
        O("그럼 켜 두세요.", "Then keep it lit.", "keep"),
        O("…", "...", "greet")], effects=[flag("vs_steward_knows")]),
    N("keep", "예. (등을 조금 더 높이 든다. 그게 당신에게도 비친다) …안은… 난로 옆… 줄을… 당기십시오.", "Yes. (He lifts the lamp a little higher. It falls on you, too.) ...Inside... by the hearth... pull... the cord.", effects=[flag("vs_told_lamp")], end=True),
    N("lied", "(눈을 감는다. 감기는 데 숨 다섯 번) …다행… 입니다. 제가… 적은… 이름들이라. (등을 내민다. 손이 가볍다. 당신 손만 무겁다)",
        "(He closes his eyes. It takes five breaths.) ...Thank... goodness. I... wrote those... names. (He holds out the lamp. His hand is light. It's yours that's heavy.)", [O("(등을 받아 든다)", "(Take the lamp)", "lamp")], effects=[flag("vs_lied_to_steward")]),
    N("caught", "(당신을 본다. 화내는 얼굴이 아니다) …명단은… 제가… 적었습니다. 돌아온 분이… 없는 건… 제가… 압니다.", "(He looks at you. It isn't anger.) ...I wrote... the list. That no one... came back... I would know.", [O("…", "...", "greet")], effects=[flag("vs_steward_knows")]),
    N("stay", "(고개를 젓는다. 한 번 젓는 데 구름이 하나 지나갈 만큼 걸린다. 구름은 움직이지 않는다)", "(He shakes his head. A cloud could cross the sky in the time it takes. The clouds here don't move.)", [O("…", "...", "home")]),
    N("lamp", "(등이 당신 손으로 넘어온다. 따뜻하다. 엠릭이 현관 계단에 앉는다. 서른 해 만에 앉는 사람처럼. 눈이 감기고, 다시 뜨이지 않는다. 홀 안에서 끌리던 소리가 멎는다. 빛이 문턱을 넘는다)",
        "(The lamp passes into your hand. It's warm. Emric sits down on the steps like someone who hasn't sat in thirty years. His eyes close, and don't open again. In the hall, the dragging stops. The light goes in over the threshold.)", effects=LAMP, end=True),
    N("leave", "살펴… (당신은 이미 안에 있다) …가십시오.", "Mind... (you're already inside) ...how you go.", end=True))

dialogue("leonic_mother_letter", "레오닉이 어머니의 편지를 읽는다(기획서 7-2 ⑤) — leonic_read_letter", T("레오닉 바르탄", "Leonic Vartan"),
    N("greet", "(레오닉이 편지를 읽는다. 끝까지 읽고, 처음으로 돌아가 다시 읽는다) …열병이었다고 들었습니다. 장례도 했습니다. 관이 가벼웠다는 건— 열두 살이라, 원래 그런 줄 알았고요.",
        "(Leonic reads the letter. Gets to the end, goes back to the top, and reads it again.) ...I was told it was a fever. There was a funeral. The coffin was light, and I— I was twelve. I thought that's how they were.", [
        O("첫 줄에 자기 이름을 적었네요.", "She put her own name on the first line.", "first"),
        O("모자, 잠깐 벗을래요?", "Do you want to take the hat off for a minute?", "hat"),
        O("(말없이 옆에 앉는다)", "(Sit down beside Leonic, saying nothing)", "sit")]),
    N("first", "예. 그래서 아버지는 둘째 줄부터만 세셨군요. 장부가 늘 하나씩 안 맞았습니다. 저는… 아버지가 셈을 틀리신 줄 알고, 몰래 고쳐 놓곤 했습니다. (웃으려다 만다)",
        "Yes. So Father only ever counted from the second line. The books were always out by one. I... thought he'd slipped, and used to correct it when he wasn't looking. (The laugh doesn't quite come.)", [O("…", "...", "fold")]),
    N("hat", "(벗는다. 안쪽 띠에 실로 꿰맨 글자가 둘 있다. 전에는 상표인 줄 알았던 것) …이분 글씨체군요. 이것도. (다시 쓴다. 이번에는 바로 쓴다)",
        "(It comes off. Two letters are stitched into the band; Leonic had always taken them for a maker's mark.) ...Hers. This, too. (It goes back on. Straight, this time.)", [O("…", "...", "fold")]),
    N("sit", "(한참 있다가) …예의상 여쭙는 건데, 얼마나 앉아 계실 겁니까. (대답을 기다리지 않는다) 조금만 더 앉아 계십시오.", "(After a long while) ...I ask only out of politeness: how long do you mean to sit there? (No waiting for an answer.) Do stay a little longer.", [O("…", "...", "fold")]),
    N("fold", "(편지를 접는다. 접힌 자국대로) 하나부터 세겠습니다. 어머니 다음이 저니까, 둘까지는 셌습니다. 나머지는… 가서 셉시다. 칼레단에 이천 명이 걸어가고 있습니다.",
        "(Leonic folds the letter along its own creases.) From one person, then. Mother first; I come after. That's two. As for the rest... let's go and count them. There are two thousand people walking to Calledan.", effects=[flag("leonic_read_letter"), {"type": "xp", "add": 400}], end=True),
    on_spot={"map": "vartan_swallowed", "examine": "vs_mother_letter", "requires": ["leonic_in_party", "!leonic_read_letter"]})

# ── 칼레단의 오드릭·정문: 마지막 장을 돌려준다 ──
opt("calledan_odric", "greet", O("(장부의 마지막 장을 내민다)", "(Hold out the last page of the ledger)", "page", requires=["vartan_last_page", "!odric_page_returned"]), 0)
node("calledan_odric", N("page", "(받지 않는다. 자기 글씨라는 건 안다) …거기까지 갔나. 엠릭은.", "(He doesn't take it. He knows his own hand.) ...You went back there. Emric—", [
    O("등을 넘겨줬어요. 이제 앉아 있어요.", "He gave us the lamp. He's sitting down now.", "page_rest", requires=["vs_lamp_carried"]),
    O("아직 등을 들고 있어요. 다 나갈 때까지.", "He's still holding the lamp. Until everyone's out.", "page_lit", requires=["!vs_lamp_carried"])], effects=[flag("odric_page_returned"), flag("odric_met_3"), {"type": "xp", "add": 500}]))
CHAIN = [O("부인 편지도 읽었어요.", "We read your wife's letter, too.", "page_wife", requires=["vartan_mother_letter"]), O("…", "...", "page_ten")]
node("calledan_odric", N("page_rest", "…앉으라고 해도 안 앉던 사람이야. 삼십 년을. (종이를 받는다. 접지 못하고 들고 있다)", "...I told that man to sit down for thirty years. He never would. (He takes the page. He can't seem to fold it.)", CHAIN))
node("calledan_odric", N("page_lit", "(눈을 감는다) 내가 '다 나갔다'고 말해 주지 않고 나왔다. 말해 주는 데 숨 한 번이면 됐는데.", "(He shuts his eyes.) I left without telling him everyone was out. It would have taken one breath.", CHAIN))
node("calledan_odric", N("page_wife", "(처음으로 목소리가 갈라진다) 첫 줄을 지우려고 했다. 칼로. 종이가 안 지워져서 그림을 그었지. …그 사람이 하나부터 세라고 했나. 그래. 그게 그 사람 셈이다.",
    "(For the first time, his voice cracks.) I tried to scrape out that first line. The paper wouldn't give, so I took the knife to the painting. ...Count from one person, she said? Yes. That's how she did her sums.", [O("…", "...", "page_ten")], effects=[flag("odric_heard_wife")]))
node("calledan_odric", N("page_ten", "(묶인 열 사람을 돌아본다. 맨 앞 사람에게 묻는다) …이름이 뭔가. (한 명씩, 열 번 묻는다. 종이 뒷면에 적는다. 열을 다 적고 나자 펜을 쥔 채 서 있다) 이렇게 적어 놓으니… 못 보내겠군.",
    "(He turns to the ten in chains, and asks the one at the front.) ...What's your name? (One at a time; ten times. He writes them on the back of the page. When all ten are down he just stands there with the pen.) Now it's written like this... I can't send them.", [
    O("그러라고 적는 거예요.", "That's what writing it down is for.", "greet")], effects=[flag("odric_waits"), flag("odric_wrote_names")]))
opt("gnomon_gate", "leonic", O("(오드릭에게) 열 명의 이름, 아직 들고 있죠.", "(To Odric) You've still got the ten names.", "names", requires=["odric_wrote_names"]), 0)
node("gnomon_gate", N("names", "(오드릭이 종이를 꺼낸다. 앞면은 헌납, 뒷면은 이름 열 개. 레오닉에게 뒷면이 보이게 준다) 이쪽이 앞이다. 네 어머니 셈으로는. (사슬 열쇠를 함께 얹는다)",
    "(Odric takes out the page. Tithe on the front, ten names on the back. He hands it to Leonic with the names up.) This is the front. By your mother's reckoning. (He sets the key to the chains on top of it.)", [O("…", "...", "opened")]))
opt("gnomon_gate", "greet", O("(오드릭에게) 적은 이름은 어디 있어요?", "(To Odric) Where are the names you wrote down?", "names_alone", requires=["odric_wrote_names", "!leonic_in_party", "!odric_freed_ten"]), 1)
node("gnomon_gate", N("names_alone", "(수사들이 사슬을 당긴다. 오드릭이 사슬 앞에 선다) 읽어 줄까. (열 이름을 소리 내어 읽는다. 하나마다 고리 하나를 연다. 수사가 손을 뻗다가, 다음 이름이 들리자 거둔다) …셈이 끝났다. 영이다.",
    "(The brothers pull at the chain. Odric steps in front of it.) Shall I read them to you? (He reads ten names aloud, and opens a shackle for each. One of the brothers reaches out, hears the next name, and draws the hand back.) ...The sum's done. It's zero.", [O("(점등인을 본다)", "(Look to the lamplighter)", "greet")], effects=[flag("odric_freed_ten"), {"type": "xp", "add": 600}]))

# ── 퀘스트·사건 장부·전리품·성장 ──
put(load("data/content/quests.json")["quests"], {"id": "sq_swallowed_vartan", "name": T("등을 켜 둔 집", "The House with a Lamp Lit"), "desc": T("다섯째 종에 경계가 바르탄을 삼켰다. 호박 평원의 서쪽 끝, 예전에 경계가 서 있던 자리로 이제 걸어 들어갈 수 있다. 장원에 불빛 하나가 켜져 있다고 한다.", "At the fifth bell the border swallowed Vartan. At the western edge of the amber plain, where the border used to stand, you can now simply walk in. They say there's one light still lit at the manor."),
    "start": [{"map": "vartan_swallowed"}, {"all": [{"flag": "bell_5"}, {"map": "amber_fields"}]}], "steps": [
    {"id": "lamp", "when": {"flag": "vs_lamp_carried"}, "text": T("집사 엠릭이 등을 넘겼다. 홀의 망령들은 불빛 아래에서 도로 사람이 되어 섰다.", "Emric the steward handed over the lamp. In its light the wraiths in the hall stood still, and were people again.")},
    {"id": "hall", "when": {"all": [{"zone_cleared": "manor"}, {"not": {"flag": "vs_lamp_carried"}}]}, "text": T("홀의 망령들을 쓰러뜨렸다. 집사는 아직 문간에 서 있다.", "We put down the wraiths in the hall. The steward's still at the door.")},
    {"id": "letter", "when": {"flag": "vartan_mother_letter"}, "text": T("2층 숨은 방에서 영주 부인의 편지를 찾았다. 첫 명단의 첫 이름은 부인 자신이었다.", "In the hidden room upstairs we found a letter from the lord's wife. The first name on the first list was her own.")},
    {"id": "page", "when": {"flag": "vartan_last_page"}, "text": T("장부의 마지막 장을 챙겼다. 오드릭은 칼레단에 있다.", "We have the last page of the ledger. Odric is in Calledan.")},
    {"id": "returned", "when": {"flag": "odric_page_returned"}, "text": T("마지막 장을 오드릭에게 돌려주었다. 그는 뒷면에 사슬에 묶인 열 사람의 이름을 적었다.", "We gave Odric back his last page. On the other side he wrote the names of the ten in chains."), "completes": True}], "source": "original"})
D = load("data/content/deeds.json")["deeds"]
put(D, {"id": "d_vs_lamp_carried", "flag": "vs_lamp_carried", "marks": ["mercy"], "standing": {"manor": 1}, "text": T("바르탄의 집사에게서 등을 넘겨받았다.", "Took the lamp from Vartan's steward."), "source": "original"})
put(D, {"id": "d_vs_lied_to_steward", "flag": "vs_lied_to_steward", "marks": ["deceit"], "standing": {}, "text": T("집사에게 다 나갔다고 거짓말했다.", "Told the steward everyone got out. They didn't."), "source": "original"})
put(D, {"id": "d_odric_freed_ten", "flag": "odric_freed_ten", "marks": ["freedom"], "standing": {"calledan": 1, "manor": 1}, "text": T("오드릭이 사슬에 묶인 열 사람의 이름을 불러 풀어 주게 했다.", "Got Odric to name the ten in chains, and free them."), "source": "original"})
put(load("data/content/loot_tables.json")["placed"], {"id": "p_vartan_swallowed_vs_cradle_box_vowkeeper_ring", "map": "vartan_swallowed", "item": "vowkeeper_ring", "source": "original", "at": "vs_cradle_box"})
put(load("data/rules/pacing.json")["maps"], {"id": "vartan_swallowed", "level": 8, "floor": 7, "xp_rate": 0.7, "source": "original"})

# ── 들머리: 호박 평원 서쪽 끝(다섯째 종 뒤) ──
A = gmap("amber_fields")
for y in (69, 70, 71):
    t = {"cell": [3, y], "to": "vartan_swallowed", "spawn": "amber_entry", "when": ["bell_5"], "name": T("먹힌 바르탄으로", "Into Swallowed Vartan")}
    put(A["transitions"], t, "cell")
spawn("amber_fields", {"id": "vartan_after_entry", "cell": [8, 70]})
thing("amber_fields", "examines", {"id": "border_gone", "cell": [5, 67], "ability": "wis", "skill": "perception", "dc": 8, "requires": ["bell_5"], "name": T("경계가 서 있던 자리", "Where the Border Stood"),
    "success": {"text": T("빛의 벽이 없다. 땅에 불에 그은 듯한 금만 남았다. 금 너머 바르탄의 들이 이쪽과 같은 빛깔이다. 멀리 언덕 위에 노란 점 하나. 등불이다. 그것만 흔들린다.", "The wall of light is gone. There's only a line on the ground, as if scorched. Beyond it the fields of Vartan are the same colour as these. Far off, on the hill, there's a yellow speck. A lamp. It's the only thing that moves.")},
    "fail": {"text": T("빛의 벽이 없다. 걸어서 넘어갈 수 있다.", "The wall of light is gone. You could just walk across.")}})
