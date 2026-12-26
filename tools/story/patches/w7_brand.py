# 낙인·거래·반동인물·담판(기획서 6-6, 6-9 ② — A8·B7·B8·C8·C13)
SAY = lambda ko, en, to: O(ko, en, to)

# ── 왕의 세 물음(B7·B8) ── 물음마다 맞는 증거는 굴림 없이 받아친다. 증거가 없으면 설득 DC 20. 셋 중 둘이면 이긴다.
V = "vesperon_last"
REFUSED = ["mark_refused_1", "mark_refused_2", "mark_refused_3"]
talk = next(n for n in dlg(V)["nodes"] if n["id"] == "talk")
talk["options"] = [
    O("물어보세요. 당신이 묻고 내가 답할게요.", "Then ask. You ask, I'll answer.", "q1"),
    O("당신을 도울게요.", "I'll help you.", "sided"),
    O("칼로 하자.", "Swords, then.", "fight")]


def ask(nid, ko, en, proofs, nxt):
    """proofs = [(조건, 한국어, 영어)]: 고르면 그 물음을 받아친 것(nxt+'_yes')"""
    opts = [O(k, e, nid + "_yes", requires=r) for r, k, e in proofs]
    opts.append({"text": T("[설득] 증거는 없어요. 그래도 내 말로 답할게요.", "[Persuasion] I have no proof. I'll answer in my own words anyway."),
                 "check": {"ability": "cha", "skill": "persuasion", "dc": 20}, "success": nid + "_yes", "fail": nid + "_no"})
    opts.append(O("(대답하지 못한다)", "(You have no answer)", nid + "_no"))
    node(V, N(nid, ko, en, opts))


ask("q1", "그래. 셋을 묻겠다. 140년 동안 아무도 내게 답하지 않은 것들이다. (해에서 눈을 떼지 않는다) 왜 끝나야 하느냐.",
    "Very well. Three questions. In a hundred and forty years no one has answered me. (He doesn't take his eyes off the sun.) Why must things end?", [
    (["torvan_daughter_woken"], "리네는 자라고 싶어 해요. 끝이 없으면 아이는 안 자라요.", "Rine wants to grow up. Without endings, children don't."),
    (["first_anchor_cut"], "테반이 전해 달랬어요. 울어도 된다고.", "Teven asked me to tell you. It's all right to cry."),
    (["vesperon_heard_out"], "정원에서 끝까지 들었어요. 당신은 140년 동안 이름을 읽었죠. 끝난 이름만 읽을 수 있어요.", "I heard you out in the garden. A hundred and forty years you read the names. Only a name that has ended can be read."),
    (["bargain_for_torvan", "torvan_in_party"], "[토르방] (토르방이 앞으로 나온다) 다섯 살 그대로라고 하셨지. 싫소. 그 애가 늙는 걸 내가 못 보는 게 맞소.", "[Torvan] (Torvan steps forward.) Five years old forever, you said. No. She should grow old, and I should not be there to see it."),
    (["bargain_for_iren", "iren_in_party"], "[이렌] (이렌이 숨을 한 번 고른다) 첫 번째로 고쳐 주신다고 하셨죠. 안 고쳐도 됩니다. 별을 보고 싶거든요. 해가 져야 보이는.", "[Iren] (Iren steadies his breath.) You said you'd heal me first. You needn't. I want to see the stars. They only come out when the sun goes down."),
    ], "q2")
node(V, N("q1_yes", "(그의 손끝이 흔들린다. 해가 아주 조금 내려앉았다가 멈춘다.) …그 답은 들어 본 적이 없다. 다음이다.",
    "(His fingertips waver. The sun sinks by the smallest measure, and stops.) …I have never heard that answer. The next.", [SAY("…", "…", "q2")], effects=[flag("king_q1")]))
node(V, N("q1_no", "모르는구나. 괜찮다. 나도 몰라서 묻는 거다. 다음이다.", "You don't know. That's all right. I ask because I don't know either. The next.", [SAY("…", "…", "q2")]))
ask("q2", "너희가 '해방'이라 부르는 건 15년 미뤄 둔 장례다. 한꺼번에 온다. 누가 그 값을 치르느냐.",
    "What you call freedom is fifteen years of funerals, put off, arriving all at once. Who pays for that?", [
    (["lg_verdict", "lg_verdict_sealed", "!lg_sold"], "(판결문을 편다. 하스트의 인장이 찍혀 있다) 「왕은 백성의 끝을 세금이라 부를 수 없다.」 태우지 못한 건 당신이에요. 옳은 줄 알았으니까.", "(Unfold the verdict, with Hast's seal on it.) \"A king may not call his people's endings a tax.\" You could have had it burned. You knew it was right."),
    (["lg_verdict", "!lg_verdict_sealed", "!lg_sold"], "(로엔의 판결문을 편다) 「왕은 백성의 끝을 세금이라 부를 수 없다.」 판사는 아직 기다려요. 당신이 읽기를.", "(Unfold Roen's verdict.) \"A king may not call his people's endings a tax.\" The judge is still waiting. For you to read it."),
    (["house_kept_freed"], "쉼터에서 깨어난 사람들이 치렀어요. 아파도 살고 싶어 했어요. 물어봤거든요.", "The ones who woke in the sanctuary paid it. It hurt, and they still wanted to live. I know because I asked."),
    (["iren_withdrew"], "이렌이 당신 대신 물었어요. 몇이 원했냐고. 셋이었어요.", "Iren asked them in your place. How many wanted this. It was three."),
    (["fenel_ledger_given"], "(페넬의 장부를 편다) 여기 다 적혀 있어요. 값은 벌써 치렀어요. 한 번도 갚은 적 없는 사람들이요.", "(Open Fenel's ledger.) It's all written here. It has been paid already. By people who never owed anything."),
    (["anchors_left"], "우리는 네 사람 중 아무도 안 줬어요. 당신은 넷을 묶었고요. 그 셈부터 다시 해요.", "We gave you none of ours. You bound four of yours. Start the sum again from there."),
    (["bruna_mantle_taken", "bruna_in_party"], "[브루나] (브루나가 뜨거운 손을 든다) 내가 치러요. 이름마다 하나씩. 원래 그러라고 있는 손이에요.", "[Bruna] (Bruna raises a burning hand.) I'll pay it. One name at a time. That's what this hand was always for."),
    ], "q3")
node(V, N("q2_yes", "(그가 처음으로 해가 아니라 당신을 본다.) …내가 물어본 적이 없다는 말이구나. 마지막이다.",
    "(For the first time he looks at you and not the sun.) …You are saying I never asked. The last one, then.", [SAY("…", "…", "q3")], effects=[flag("king_q2")]))
node(V, N("q2_no", "너희가 치르지 않는다. 그 아이들이 치른다. 늘 그랬지. 마지막이다.", "You won't be the ones paying. The children will. It was ever so. The last one, then.", [SAY("…", "…", "q3")]))
ask("q3", "너도 끝을 나눠 주며 여기까지 왔다. (당신의 손을 본다) 너는 무엇이 다르냐.",
    "You came all this way handing out endings of your own. (He looks at your hands.) What makes you different?", [
    (REFUSED, "(손을 편다) 세 번 다 뿌리쳤어요. 내 손은 당신 것이 아니에요.", "(Open your hand.) I refused you all three times. This hand was never yours."),
    (["lg_judge_free", "lg_home"], "(광장에서 글 읽는 소리가 올라온다) 들려요? 하스트 판사예요. 하나만 물어 달랬어요. 물었느냐고. 나는 물었어요.", "(A voice is reading aloud, far down in the square.) Can you hear? That's Judge Hast. I was told to put one question to you. Did you ask them? I did."),
    (["tl_roen_letters"], "당신한테 온 편지가 여섯 통 있어요. 부치지 못했대요. 나는 읽었어요. 당신도 읽어야 해요.", "There are six letters addressed to you. They were never sent. I read them. You should too."),
    (["names:read"], "(이름의 책을 편다. 줄이 모두 그어져 있다) 내가 끝낸 이름은 다 여기 있어요. 하나씩 소리 내 읽었어요.", "(Open your own book of names. Every line is struck through.) Everyone I ended is in here. I read each of them aloud."),
    (["names:none", "read_book_of_names"], "이름의 책을 읽었어요. 마지막 장이 비어 있었죠. 나는 거기 쓸 이름을 하나도 가져오지 않았어요.", "I read the Book of Names. The last page was blank. I haven't brought you a single name to put on it."),
    ], "end")
q3 = next(n for n in dlg(V)["nodes"] if n["id"] == "q3")
q3["options"][0]["goto"] = "q3_ash"
node(V, N("q3_ash", "(낙인이 재가 되어 손등에서 떨어진다. 그가 그 재를 눈으로 좇는다. 오래.) …그래. 남의 손으로는 안 되는구나. 140년 동안 내 손으로도 못 한 걸.",
    "(The mark falls from the back of your hand as ash. He follows it down with his eyes, for a long time.) …So. It cannot be done with another's hand. Nor with mine, in a hundred and forty years.", [SAY("…", "…", "weigh")],
    effects=[flag("king_q3"), flag("mark_ash_fallen")]))
node(V, N("q3_yes", "(긴 침묵. 바람이 이름처럼 들린다.) …그렇구나.", "(A long silence. The wind sounds like names.) …I see.", [SAY("…", "…", "weigh")], effects=[flag("king_q3")]))
node(V, N("q3_no", "다르지 않구나. 우리는 다르지 않아. (웃지 않는다)", "No different, then. We are no different. (He isn't smiling.)", [SAY("…", "…", "weigh")]))
TWO = ["king_q1|king_q2", "king_q2|king_q3", "king_q1|king_q3"]
node(V, N("weigh", "(종이 한 번 운다. 그가 세 물음을 손가락으로 되짚는다.)", "(The bell sounds once. He counts the three questions back on his fingers.)", [
    O("(그의 손이 내려오기를 기다린다)", "(Wait for his hand to come down)", "yield", requires=TWO),
    O("(하나는 닿았다. 칼을 뽑는다)", "(One of them reached him. Draw your sword)", "shaken", requires=["king_q1", "!king_q2", "!king_q3"]),
    O("(하나는 닿았다. 칼을 뽑는다)", "(One of them reached him. Draw your sword)", "shaken", requires=["!king_q1", "king_q2", "!king_q3"]),
    O("(하나는 닿았다. 칼을 뽑는다)", "(One of them reached him. Draw your sword)", "shaken", requires=["!king_q1", "!king_q2", "king_q3"]),
    O("(답이 되지 못했다. 칼을 뽑는다)", "(None of it was an answer. Draw your sword)", "fight", requires=["!king_q1", "!king_q2", "!king_q3"])]))
fight = next(n for n in dlg(V)["nodes"] if n["id"] == "fight")
node(V, N("shaken", "(그가 한숨을 쉰다. 해를 쥔 손 하나가 이미 조금 풀려 있다.) 하나는 맞았다. 하나로는 모자라. …와라. (빛이 그의 손에서 칼처럼 늘어난다. 아까보다 짧다.)",
    "(He sighs. One of the hands that holds the sun has already loosened.) You were right about one. One isn't enough. …Come, then. (Light draws out of his hand like a blade. It's shorter than it was.)",
    effects=[{"type": "weaken", "hp": 0.75}] + [dict(e) for e in fight["effects"]]))
dlg(V)["nodes"][:] = [n for n in dlg(V)["nodes"] if n["id"] != "released"]

# ── 점등인의 거래(C8·C13) ── 왕은 값을 숨기고, 점등인은 값을 먼저 말한다.
paid = next(n for n in dlg("lamplighter_bill")["nodes"] if n["id"] == "paid")
paid["effects"] = [flag("leonic_paid_with_ally"), {"type": "brand", "op": "lend_ally", "by": "leonic"}]
BRAND = lambda op: {"type": "brand", "op": op}
opt("lamplighter_bells", "greet", O("등지기는 거래를 한다던데요.", "I hear the Lamplighter makes bargains.", "deal"), 5)
node("lamplighter_bells", N("deal", "한다. 왕께서는 공짜라고 하시지. 나는 값부터 말한다. 궁정에서 배운 유일한 예의다. (등을 들어 당신을 비춘다) 값은 눈이다. 준 사람은 어둠을 못 본다. 돌려받는 길은 하나 있고, 물으면 말해 주마.",
    "I do. His Majesty will tell you it costs nothing. I name the price first. It's the only manners the court ever taught me. (He lifts the lamp to look at you.) The price is an eye. Whoever gives it can't see in the dark. There is one way to get it back. Ask, and I'll tell you.", [
    O("손등의 물을 빼 주세요. 값은 동료의 눈으로.", "Draw the evening out of my hand. A companion's eye will pay.", "cleanse_ally", requires=["brand_used", "!eye_lent"]),
    O("손등의 물을 빼 주세요. 값은 내 눈으로.", "Draw the evening out of my hand. Take my eye.", "cleanse_self", requires=["brand_used", "!eye_lent"]),
    O("[레오닉] 레오닉이 진 빚, 내가 질게요. 그 사람 눈은 돌려줘요.", "[Leonic] I'll carry Leonic's debt. Give that eye back.", "debt", requires=["leonic_paid_with_ally", "eye_lent", "!leonic_debt_taken"]),
    O("죽은 이름 하나를 되돌릴 수 있어요?", "Can you give back one of the dead?", "name", requires=["read_book_of_names", "!name_erased"]),
    O("눈은 어떻게 돌려받아요?", "How does one get the eye back?", "how"),
    O("안 해요.", "No bargain.", "greet")]))
node("lamplighter_bells", N("cleanse_ally", "(당신이 한 사람을 가리킨다. 등불이 그쪽으로 기울었다가 바로 선다. 그 사람은 한쪽 눈을 천천히 깜박인다. 그리고 당신을 본다. 알고 있다.) 받았다. 네 손은 깨끗하다. 네 손은.",
    "(You point at someone. The lamp leans that way, then straightens. They blink one eye, slowly. Then they look at you. They know.) Paid. Your hand is clean. Your hand is.", [SAY("…", "…", "greet")],
    effects=[BRAND("cleanse"), BRAND("lend_ally"), {"type": "regard", "marks": ["cruelty"]}]))
node("lamplighter_bells", N("cleanse_self", "(등불이 당신 눈에 비친다. 한쪽이 꺼진다. 아프지 않다. 손등의 호박빛이 옅어진다.) 받았다. …네 것을 내는 사람은 오랜만이다.",
    "(The lamp shines in your eyes. In one of them it goes out. It doesn't hurt. The amber on the back of your hand fades.) Paid. …It's a long while since anyone gave their own.", [SAY("…", "…", "greet")],
    effects=[BRAND("cleanse"), BRAND("lend_player"), {"type": "regard", "marks": ["sacrifice"]}]))
node("lamplighter_bells", N("debt", "(등불 속에서 작은 빛 하나가 나와 원래 주인에게 돌아간다. 다음은 당신 차례다. 레오닉이 모자를 벗는다. 쓰지 않고 들고 있다.) …장부에서 이름을 옮겨 적으마. 레오닉 바르탄. 빚 없음.",
    "(A small light leaves the lamp and goes home to its owner. Then it's your turn. Leonic takes off the hat and stands there holding it.) …I'll move the name in the ledger. Leonic Vartan. Nothing owed.", [SAY("…", "…", "greet")],
    effects=[BRAND("return"), BRAND("lend_player"), flag("leonic_debt_taken"), {"type": "regard", "marks": ["sacrifice"]}, {"type": "xp", "add": 200}]))
node("lamplighter_bells", N("name", "하나. 한 번. 대신 왕의 책에서 다른 이름 하나를 지운다. 누구의 이름인지는 나도 모르고 너도 모르게 된다. 그 사람을 아는 이가 세상에 하나도 없게 되는 거다. 죽는 것과는 다르다.",
    "One. Once. In exchange, another name is struck from the King's book. I won't know whose, and neither will you. No one left in the world will ever have known them. It is not the same as dying.", [
    O("(지운다) 돌려줘요.", "(Strike it out.) Give them back.", "name_yes"),
    O("…그건 끝보다 나빠요.", "…That's worse than ending.", "name_no")]))
node("lamplighter_bells", N("name_yes", "(등불이 한 번 어두워졌다 밝아진다. 쓰러졌던 사람이 숨을 들이쉰다. 당신은 무언가를 잊었다. 무엇을 잊었는지도 잊었다.) 받았다.",
    "(The lamp dims, then brightens. Someone who had fallen draws breath. You've forgotten something. You've forgotten what it was.) Paid.", [SAY("…", "…", "greet")],
    effects=[{"type": "camp_revive"}, flag("name_erased")]))
node("lamplighter_bells", N("name_no", "(그가 처음으로 고개를 끄덕인다.) …그래. 열다섯 해 동안 그렇게 대답한 사람은 둘이다. 하나는 이름을 잊었다. 농담이다. 등지기도 농담을 한다.",
    "(He nods. It's the first time.) …Yes. In fifteen years, two people have given that answer. One of them, I forget the name. That was a joke. Lamplighters make jokes.", [SAY("…", "…", "greet")]))
node("lamplighter_bells", N("how", "칼레단 탑 앞에 꺼진 등이 일곱 있다. 서른부터 서른여섯. 내가 마지막으로 켰던 것들이지. 순서대로 켜면 나는 내가 누구였는지 떠올릴 거다. 그 사람은 남의 눈을 들고 있을 사람이 아니다. …나를 꺼도 돌아간다. 빠르기는 그쪽이 빠르다.",
    "There are seven dead lamps before the tower in Calledan. Thirty through thirty-six. The last ones I ever lit. Light them in order and I'll remember who I was. That man would not be standing here with other people's eyes. …Put me out and they go home too. That's the quicker way.", [SAY("…", "…", "deal")]))
opt("gnomon_gate", "greet", O("이 문을 여는 값은 얼마예요?", "What's the price of opening this gate?", "price"), 2)
node("gnomon_gate", N("price", "하룻밤. (값부터 말한다.) 너희가 아껴 둔 쉼을 내게 다오. 짧은 쉼은 지금, 다음 긴 밤은 반만. 문은 열어 주마. 싸울 것 없이. 위에서 후회하겠지만, 그건 문값에 안 들어간다.",
    "One night. (He names it first.) Give me the rest you've been saving. The short ones now, and half of your next long night. I'll open the gate. No quarrel. You'll be sorry at the top, but that isn't part of the price.", [
    O("(하룻밤을 내준다)", "(Give him the night)", "night_paid"),
    O("그건 못 줘요.", "That I can't give.", "greet")]))
node("gnomon_gate", N("night_paid", "(하품이 나온다. 네 사람 모두, 한꺼번에. 등불이 조금 밝아진다.) …열다섯 해 만에 졸리는구나. 올라가라. 눈 감지 말고.",
    "(A yawn takes you. All of you at once. The lamp burns a little brighter.) …Fifteen years, and I'm sleepy. Go on up. Don't shut your eyes.", effects=[flag("gate_open"), flag("gate_night_paid"), BRAND("owe_rest"), {"type": "pacify"}]))

# ── 오드릭(C8) ── 1막의 선택마다 첫마디가 다르다. 종 5 뒤에는 영지를 잃었다.
OD = "calledan_odric"
dlg(OD)["starts"] = [
    {"requires": ["leonic_opened_land"], "node": "greet"}, {"requires": ["odric_met_3"], "node": "greet"},
    {"requires": ["bell_5"], "node": "lost"}, {"requires": ["act1_odric_blackmailed"], "node": "ledger"},
    {"requires": ["act1_refugees_given"], "node": "thanks"}, {"requires": ["act1_refugees_saved"], "node": "seventy"}]
MET = [flag("odric_met_3")]
node(OD, N("lost", "(외투에 흙이 묻어 있다. 털지 않는다) 어젯밤 종에 장원이 넘어갔다. 집사가 마지막까지 등을 들고 있었다더군. 이제 나는 땅 없는 영주다. 그런 건 말이 안 되지. 말이 안 되는 채로 서 있는 거다.",
    "(There's earth on his coat. He hasn't brushed it off.) The manor went at the last bell. They tell me the steward held up a lamp to the end. So I am a lord with no land. There's no such thing. And yet here I stand, being one.", [
    O("그 땅 사람들은 살았어요. 땅만 없는 거예요.", "Your people are alive. It's only the land that's gone.", "people", requires=["act1_refugees_saved"]),
    O("이제 줄 게 없네요.", "Then you've nothing left to give him.", "nothing"), SAY("…", "…", "greet")], effects=MET))
node(OD, N("people", "…할다라는 여자가 빈 자루를 들고 지나가면서 나한테 고개를 숙였다. 내가 저 문으로 보내려던 여자다. (한참) 돌려 숙이는 데 오래 걸렸다.",
    "…A woman called Halda went by with empty sacks and bowed to me. I'd meant to send her through that gate. (A long pause.) It took me some time to bow back.", [SAY("…", "…", "greet")]))
node(OD, N("nothing", "하나 있다. (사슬 끝을 쥔 손을 본다) 셈하는 버릇. 그건 땅이랑 같이 안 넘어가더군.", "One thing. (He looks at the hand holding the end of the chain.) The habit of counting. That didn't go down with the land.", [SAY("…", "…", "greet")]))
node(OD, N("ledger", "장부로 나를 쥔 사람들이군. 올해는 한 명도 안 보냈다. 약속은 지켰지. 그랬더니 경계가 석 달 치를 하루에 먹었다. 너희 장부에 그 줄도 적어 두었나.",
    "The ones who held my own ledger to my throat. I sent no one this year. I kept my word. The border ate three months of land in a day. Did you write that line in your ledger too?", [
    O("그게 당신 탓은 아니에요.", "That part isn't your doing.", "greet"), SAY("(대답하지 않는다)", "(Say nothing)", "greet")], effects=MET))
node(OD, N("thanks", "그날 밤 일은 고맙게 생각한다. 일흔으로 칠백을 샀지. …이번엔 열이다. 같이 서 주겠나. 한 번 해 봤으니 어렵지 않을 거다.",
    "I've not forgotten that night. Seventy bought seven hundred. …It's ten this time. Will you stand with me? You've done it once. It won't be hard.", [
    O("한 번 해 봐서 알아요. 어려워요.", "I've done it once. That's how I know it's hard.", "hard"), SAY("(고개를 젓는다)", "(Shake your head)", "greet")], effects=MET))
node(OD, N("hard", "(당신을 오래 본다. 눈을 먼저 피하는 쪽은 그다.) …그런가. 다들 나만 그런 줄 알았는데.", "(He looks at you for a long time. He's the one who looks away.) …Is it. I had thought it was only me.", [SAY("…", "…", "greet")], effects=[flag("odric_shaken")]))
node(OD, N("seventy", "일흔을 데려간 사람들이군. 다른 길을 찾아 준다고 했지. 일 년 기다렸다. 찾았나.", "You're the ones who walked off with my seventy. You said you'd find another way. I've waited. Did you find one?", [
    O("지금 찾으러 올라가요.", "I'm on my way up to it now.", "up"), SAY("아직이요.", "Not yet.", "greet")], effects=MET))
node(OD, N("up", "(코웃음을 치려다 그만둔다) …그럼 이 열은 네가 내려올 때까지 세지 않고 있으마. 오래는 못 버틴다.", "(He starts to scoff, and doesn't.) …Then I'll leave these ten uncounted until you come down. I can't hold out long.", [SAY("…", "…", "greet")], effects=[flag("odric_waits")]))
opt("gnomon_gate", "leonic", {"text": T("[설득] (오드릭에게) 세지 않고 기다린다고 했죠. 레오닉한테 넘기고 기다려요.", "[Persuasion] (To Odric) You said you'd leave them uncounted. Then hand it to Leonic, and wait."),
    "requires": ["odric_waits|odric_shaken"], "check": {"ability": "cha", "skill": "persuasion", "dc": 12}, "success": "opened", "fail": "odric_refuses"}, 1)

# ── 오렐의 편지(C8) ── 원장의 책상. 바꿔치기하면 광장의 수사 하나가 자리를 비우고, 여관에서 오렐과 결판이 난다.
thing("house_of_evening", "examines", {"id": "orel_letters", "cell": [114, 62], "ability": "int", "skill": "investigation", "dc": 10, "name": T("원장의 책상", "The Abbess's Desk"),
    "success": {"text": T("편지 묶음은 이제 없다. 끈만 남았다.", "The bundle of letters is gone. Only the string is left.")}, "fail": {"text": T("편지 묶음은 이제 없다. 끈만 남았다.", "The bundle of letters is gone. Only the string is left.")}})
dialogue("orel_letters", "저녁의 집 원장 책상의 편지 묶음 — 오렐이 우리를 적어 보낸 것(기획서 6-6). orel_letters_read → 여관의 오렐, swapped → 광장의 수사 하나가 빠진다", T("편지 묶음", "A Bundle of Letters"),
    N("greet", "(책상 위, 흰 끈으로 묶은 편지 다섯 통. 맨 위 글씨가 낯익다. 오렐 수사의 글씨다.)", "(On the desk, five letters tied with white string. You know the hand on the top one. It's Brother Orel's.)", [
        O("(묶음을 푼다)", "(Untie the bundle)", "read", requires=["serei_went_down|dead_serei|house_seized|house_kept_freed|house_protected"]),
        {"text": T("[손재주] (원장이 등을 돌린 사이 맨 위 것만 뺀다)", "[Sleight of Hand] (Slip out the top one while the Abbess's back is turned)"), "requires": ["!serei_went_down", "!dead_serei", "!house_seized", "!house_kept_freed", "!house_protected"],
         "check": {"ability": "dex", "skill": "sleight_of_hand", "dc": 13}, "success": "read", "fail": "seen"},
        O("(그대로 둔다)", "(Leave them)", "leave")]),
    N("seen", "(끈이 책상을 스친다. 원장은 돌아보지 않는다.) 그 아이 글씨가 예쁘지요. 나중에 보여 드릴게요. 나중에요.", "(The string brushes the desk. The Abbess doesn't turn round.) He has a lovely hand, that boy. I'll show you later. Later.", end=True),
    N("read", "「원장님께. 반쪽 해를 지닌 분들은 오늘 양초 셋과 마른 빵을 사셨습니다. 한 분은 잠을 못 주무십니다. 서쪽으로 가신답니다. 친절한 분들입니다. 꼭 쉬게 해 드렸으면 합니다.」 다섯 통이 다 그렇다. 당신들이 산 물건, 한 말, 가는 길. 그리고 매번 마지막 줄에, 친절한 분들입니다.",
        "\"To the Abbess. The bearers of the half-sun bought three candles and some dry bread today. One of them isn't sleeping. They say they're headed west. They are kind people. I do hope we can bring them rest.\" All five are like that. What you bought, what you said, where you were going. And each time, on the last line: they are kind people.", [
        {"text": T("[기만] (오렐의 글씨로 한 통을 더 쓴다) 「광장은 비워 두셔도 됩니다.」", "[Deception] (Write a sixth in Orel's hand) \"There is no need to guard the square.\""), "check": {"ability": "cha", "skill": "deception", "dc": 14}, "success": "swapped", "fail": "blot"},
        O("(편지를 챙긴다)", "(Take the letters)", "taken"), O("(도로 묶어 둔다)", "(Tie them up again)", "leave_read")], effects=[flag("orel_letters_read")]),
    N("swapped", "(마지막 줄까지 똑같이 쓴다. 친절한 분들입니다. 손이 조금 떨리지만, 오렐의 글씨도 그렇다.)", "(You copy it down to the last line. They are kind people. Your hand shakes a little, but then so does Orel's.)", effects=[flag("orel_letters_swapped"), {"type": "xp", "add": 150}]),
    N("blot", "(잉크가 번진다. 여섯 번째 편지는 불쏘시개가 된다. 다섯 통은 도로 묶어 둔다.)", "(The ink runs. The sixth letter becomes kindling. You tie the five up again.)", end=True),
    N("taken", "(품에 넣는다. 얇다. 우리 이야기가 이렇게 얇다.)", "(You put them inside your coat. They're thin. The whole story of you, and it's this thin.)", effects=[flag("orel_letters_taken")]),
    N("leave_read", "(끈을 똑같이 묶는다. 두 번 돌리고 한 번 매듭.)", "(You tie the string just as it was. Twice round, one knot.)", end=True),
    N("leave", "(끈은 단단히 묶여 있다.)", "(The string is tied tight.)", end=True))
dlg("orel_letters")["on_spot"] = {"map": "house_of_evening", "examine": "orel_letters", "requires": ["!orel_letters_read"]}
spawn_set("calledan", "square_brother_1", {"when": ["!act3_with_house", "!square_blocked", "!orel_letters_swapped"]})
IN = "calledan_inn_orel"
opt(IN, "greet", O("(편지를 꺼내 놓는다) 「친절한 분들입니다.」", "(Lay the letters down.) \"They are kind people.\"", "letters", requires=["orel_letters_read", "!orel_faced"]), 1)
node(IN, N("letters", "(오렐이 빗자루를 벽에 세운다. 세 번 만에 선다.) …거짓말은 한 줄도 안 썼습니다. 그게 더 나쁘다는 건 요즘 알았습니다. 원장님이 물으셔서 대답했어요. 저는 묻는 말에 대답하는 사람이라서요.",
    "(Orel props the broom against the wall. It takes three tries to stay.) …I never wrote one false line. I've only lately understood that that's worse. The Abbess asked, so I answered. I'm someone who answers when asked.", [
    O("마지막으로 하나만 더 써 줘요. 「아무 데도 안 갔습니다.」", "Then write one more for me. \"They haven't gone anywhere.\"", "turned"),
    {"text": T("[통찰] 당신은 우리가 쉬기를 바랐죠. 진심으로.", "[Insight] You wanted us to have rest. You meant it."), "check": {"ability": "wis", "skill": "insight", "dc": 12}, "success": "meant", "fail": "quiet"},
    O("이 여관에서 나가요.", "Get out of this inn.", "out")], effects=[flag("orel_faced")]))
node(IN, N("turned", "(펜을 든다. 오래 걸린다.) …처음 써 보는 거짓말이라서요. 글씨가 예쁘게 안 나오네요. (봉투를 봉한다) 원장님은 아실 겁니다. 그래도 보낼게요.",
    "(He takes up the pen. It takes him a long time.) …It's my first lie. It isn't coming out neatly. (He seals the envelope.) She'll know. I'll send it anyway.", [SAY("…", "…", "greet")], effects=[flag("orel_turned"), {"type": "xp", "add": 100}]))
node(IN, N("meant", "네. …지금도요. (침상 쪽을 본다) 그런데 요즘은 잠에서 깨는 소리가 들렸으면 좋겠어요. 코 고는 소리도요. 이상하죠. (열쇠 하나를 내민다) 창고예요. 필요한 만큼 가져가세요. 이건 편지에 안 써요.",
    "Yes. …I still do. (He looks toward the beds.) Only, these days I'd like to hear someone wake up. Someone snoring, even. Isn't that strange. (He holds out a key.) The storeroom. Take what you need. I won't write this one down.", [SAY("…", "…", "greet")],
    effects=[flag("orel_turned"), {"type": "give_item", "item": "supply_pack", "count": 2}, {"type": "xp", "add": 100}]))
node(IN, N("quiet", "…모르겠습니다. 저는 진심으로 한 일이 제일 많이 틀려서요.", "…I don't know. The things I've meant most are the ones I've got most wrong.", [SAY("…", "…", "greet")]))
node(IN, N("out", "(앞치마를 푼다. 접는다. 문지방의 재를 넘다가 발자국이 남는다. 그가 그걸 본다.) …침상은 데워 뒀습니다. 식지 않으니까요.", "(He unties his apron. Folds it. Stepping over the ash at the threshold, he leaves a footprint, and looks at it.) …The beds are warm. They don't go cold here.", effects=[flag("orel_sent_away")]))

# ── 페넬의 세 번(C8) ── 하루장터의 쪽지 → 빛 없는 옥의 증거 보관실 → 칼레단. 장부를 끝까지 채우는 라이벌. 죽었으면 흔적도 없다.
thing("lent_market", "examines", {"id": "fenel_note", "cell": [182, 31], "ability": "int", "skill": "investigation", "dc": 10, "name": T("먼지 위의 네모 자국", "A Square in the Dust"),
    "success": {"text": T("장부 한 권이 있던 자리. 쪽지는 이미 읽었다.", "Where a ledger used to be. You've read the note already.")}, "fail": {"text": T("장부 한 권이 있던 자리.", "Where a ledger used to be.")}})
dialogue("fenel_note", "하루장터 금고 앞, 수금 수사 페넬이 한발 먼저 다녀간 자리(기획서 6-6 첫 번째)", T("쪽지", "A Note"),
    N("greet", "(먼지 위에 네모난 자국이 있다. 장부 한 권만 한 자국. 그 자리에 쪽지가 놓여 있다. 글씨가 자로 그은 듯 곧다.) 「살로메 님. 예순하나의 이름은 제가 옮겨 적었습니다. 원본은 저녁의 집 소유이니 가져갑니다. 셈이 맞지 않는 것은 악입니다. — 수금 페넬」",
        "(There's a square in the dust, the size of a ledger. A note sits in the middle of it. The hand is so straight it might have been ruled.) \"Mistress Salome. I have copied out the sixty-one names. The original belongs to the House of Evening and goes with me. A sum left wrong is an evil. — Fenel, Collections.\"", [
        O("(뒷면을 본다)", "(Turn it over)", "back"), O("(내려놓는다)", "(Put it down)", "leave")], effects=[flag("fenel_trail_1")]),
    N("back", "(뒷면에 작은 글씨.) 「예순하나 중에 페넬은 없음.」 (줄이 두 번 그어져 있다.)", "(In small writing on the back:) \"No Fenel among the sixty-one.\" (It's underlined twice.)", [O("(내려놓는다)", "(Put it down)", "leave")], effects=[flag("fenel_seeks_self")]),
    N("leave", "(먼지에 당신 손자국이 하나 더 남는다.)", "(Now there's a handprint of yours in the dust too.)", end=True))
dlg("fenel_note")["on_spot"] = {"map": "lent_market", "examine": "fenel_note", "requires": ["!fenel_trail_1", "spared_fenel|!dead_fenel"]}
