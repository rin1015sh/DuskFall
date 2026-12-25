"""W9 동료의 갈등 네 쌍(기획서 6-12). 한 쌍 = 대화 하나, 세 걸음: 첫 다툼(경고) → 다시(두 번째 경고) → 떠나려 함.
  걸음 사이에는 긴 휴식이 하나 있어야 한다(wait_로 시작하는 깃발은 긴 휴식에 지워진다 — rest.gd).
  셋째 걸음(clash_<쌍>_2)에서 붙잡는 굴림은 마음이 기울었으면(sour:<사람>) DC 16, 아니면 10. clash_<쌍>_ok면 끝."""


def clash(key, leaver, other, start, texts, lead=None):
    w, a, b = "wait_clash_" + key, "clash_" + key + "_1", "clash_" + key + "_2"
    ok, both = "clash_" + key + "_ok", [leaver + "_in_party", other + "_in_party", "!clash_" + key + "_ok", "!wait_clash_" + key]
    x = texts
    dialogue("clash_" + key, "동료의 갈등(w9_clash.py) — " + key, lead,
        N("greet", *x["first"], [
            O(*x["side_leaver"], "with_leaver"),
            O(*x["side_other"], "with_other"),
            {"text": T("[설득] " + x["calm"][0], "[Persuasion] " + x["calm"][1]), "check": {"ability": "cha", "skill": "persuasion", "dc": 13}, "success": "calmed", "fail": "ignored"},
            O("(끼어들지 않는다)", "(Stay out of it)", "ignored")]),
        N("with_leaver", *x["thanks"], effects=[flag(ok)], end=True),
        N("with_other", *x["stung"], effects=[flag(a), flag(w)], end=True),
        N("ignored", *x["silence"], effects=[flag(a), flag(w)], end=True),
        N("calmed", *x["peace"], effects=[flag(ok), {"type": "xp", "add": 100}], end=True),
        N("again", *x["second"], [
            O(*x["sorry"], "calmed2"),
            O(*x["again_other"], "warned"),
            O("…", "...", "warned")]),
        N("calmed2", *x["peace2"], effects=[flag(ok), {"type": "xp", "add": 100}], end=True),
        N("warned", *x["warning"], effects=[flag(b), flag(w)], end=True),
        N("last", *x["bags"], [
            {"text": T("[설득] " + x["stay"][0], "[Persuasion] " + x["stay"][1]), "requires": ["sour:" + leaver], "check": {"ability": "cha", "skill": "persuasion", "dc": 16}, "success": "stays", "fail": "goes"},
            {"text": T("[설득] " + x["stay"][0], "[Persuasion] " + x["stay"][1]), "requires": ["!sour:" + leaver], "check": {"ability": "cha", "skill": "persuasion", "dc": 10}, "success": "stays", "fail": "goes"},
            O(*x["let_go"], "goes")]),
        N("stays", *x["stays"], effects=[flag(ok)], end=True),
        N("goes", *x["goodbye"], effects=[flag(ok), flag(leaver + "_walked_out"), {"type": "leave_party", "who": leaver}], end=True),
        starts=[{"requires": [b], "node": "last"}, {"requires": [a], "node": "again"}],
        companion_talk={"who": leaver, "requires": both + start, "priority": 40})


clash("torvan_tis", "torvan", "tis", ["regard:torvan_deceit"], {
    "first": ("(토르방이 솥을 내려놓는다. 세게) 어제 그 사람한테 한 말. 거짓말이었지. (티스가 동전을 튕긴다) 거짓말 덕에 아무도 안 죽었잖아요, 아저씨. (토르방) 나도 그 말 들으면서 문을 닫았다. 열다섯 해 전에.",
              "(Torvan sets the pot down, hard.) What we told that man yesterday. It was a lie. (Tis flips the coin.) And nobody died of it, mister. (Torvan) That's what they told me, while I was shutting a gate. Fifteen years ago."),
    "side_leaver": ("토르방이 맞아요. 다음엔 그냥 말할게요.", "Torvan's right. Next time I'll just say it."),
    "side_other": ("티스가 맞아요. 거짓말이 칼보다 싸요.", "Tis is right. A lie's cheaper than a sword."),
    "calm": ("둘 다 같은 걸 걱정하잖아요. 사람이 다칠까 봐.", "You're both afraid of the same thing. Someone getting hurt."),
    "thanks": ("…그래. (솥을 다시 건다) 짜면 말해라. 그것도 거짓말하지 말고.", "...Good. (He hangs the pot back up.) If it's salty, say so. No lying about that, either."),
    "stung": ("(토르방이 당신을 오래 본다) …알았다. (티스가 동전을 손에 쥔 채 안 튕긴다. 이긴 얼굴이 아니다)", "(Torvan looks at you for a long time.) ...Right. (Tis closes a hand over the coin and doesn't flip it. That isn't the face of someone who won.)"),
    "silence": ("(둘 다 당신을 본다. 당신은 불을 본다. 토르방이 먼저 일어난다)", "(They both look at you. You look at the fire. Torvan gets up first.)"),
    "peace": ("(티스가 먼저 그릇을 내민다) …아저씨 거짓말 못 하는 거, 그거 재능이에요. 부러워서 그래. (토르방) …네 거짓말도 쓸 데가 있더라. 세 번에 한 번쯤.", "(Tis holds out a bowl first.) ...Not being able to lie, mister, that's a gift. I'm jealous, all right? (Torvan) ...Yours have their uses. One time in three."),
    "second": ("또다. (토르방은 이번엔 솥을 안 내려놓는다. 목소리도 안 높인다. 그게 더 나쁘다) 두 번은 참는다. 문지기는 두 번까지 부르거든. 누구냐, 하고. 세 번째는 안 부른다.", "Again. (He doesn't slam the pot this time. He doesn't raise his voice. That's worse.) I'll take it twice. A gatekeeper calls out twice. 'Who goes there.' There isn't a third."),
    "sorry": ("…미안해요. 편해서 그랬어요.", "...I'm sorry. It was easier, that's all."),
    "again_other": ("앞으로도 필요하면 할 거예요.", "I'll do it again, if I have to."),
    "peace2": ("편하지. 문 닫는 것도 편했다. (어깨를 한 번 친다) 됐다. 말했으면 됐어.", "It is easier. So was shutting the gate. (He claps your shoulder, once.) That'll do. You said it, so that'll do."),
    "warning": ("(고개를 끄덕인다. 끈을 두 번 확인한다. 짐 끈을) 두 번이다.", "(He nods. He checks the straps twice. The ones on his pack.) That's two."),
    "bags": ("(짐이 싸여 있다. 솥은 닦아서 엎어 놓았다) 셋째는 안 부른다고 했지. (티스가 불가에서 일어선다. 웃지 않는다)", "(His pack is tied. The pot's been scrubbed and turned over.) I said there wasn't a third. (By the fire, Tis stands up. No smile.)"),
    "stay": ("가지 말아요. 당신이 부르는 소리가 있어야 우리가 멈춰요.", "Don't go. We need someone who calls out. It's how we know to stop."),
    "let_go": ("…조심히 가요.", "...Travel safe."),
    "stays": ("(한참 서 있다) …끈이 풀렸군. (풀리지 않았다. 그는 짐을 내려놓는다. 티스가 조용히 솥을 다시 건다)", "(He stands there a good while.) ...Strap's come loose. (It hasn't. He puts the pack down. Tis quietly hangs the pot back up.)"),
    "goodbye": ("스튜는 소금 반만 넣어라. (문이 없는데도, 나가면서 뒤로 손을 뻗어 닫는 시늉을 한다)", "Half the salt, in the stew. (There's no door. Going out, he reaches behind him anyway, as if to close one.)")},
    T("토르방과 티스", "Torvan and Tis"))

clash("sayra_bruna", "sayra", "bruna", ["regard:bruna_mercy"], {
    "first": ("(사이라가 화살을 센다) 놓아준 게 몇이지. 그중에 하나는 돌아와서 쏴. 내가 그런 놈을 봤어. (브루나가 종을 닦으며) 묻어 준 게 몇인지는 안 세요? (사이라) …세.",
              "(Sayra's counting arrows.) How many have we let go? One of them will come back and shoot. I've seen it. (Bruna, polishing the bell) Do you count the ones we've buried? (Sayra) ...Yes."),
    "side_leaver": ("사이라 말이 맞아요. 뒤를 더 볼게요.", "Sayra's right. I'll watch our backs."),
    "side_other": ("브루나가 맞아요. 돌아오면 그때 생각해요.", "Bruna's right. If one comes back, we'll deal with it then."),
    "calm": ("놓아주는 사람이랑 지켜보는 사람, 둘 다 필요해요.", "One of us to let them go, and one to watch them leave. We need both."),
    "thanks": ("…볼 사람은 나로 해. (화살통을 멘다. 조금 가벼운 손짓이다)", "...I'll do the watching. (She slings the quiver. It looks a little lighter.)"),
    "stung": ("(사이라가 화살 하나를 부러뜨린다. 못 쓰는 화살이었다. 아마도)", "(Sayra snaps an arrow. It was a bad one. Probably.)"),
    "silence": ("(대답하는 사람이 없다. 종 닦는 소리와 화살 세는 소리만 난다)", "(No one answers. There's only the cloth on the bell, and arrows being counted.)"),
    "peace": ("(브루나) 그럼 돌아오는 놈은 네가 쏴. 묻는 건 내가 할게. (사이라) …그건 좀 웃기네. (안 웃는다. 하지만 화살을 세다 만다)", "(Bruna) Fine. If one comes back, you shoot him. I'll do the burying. (Sayra) ...That's almost funny. (She doesn't laugh. But she's stopped counting.)"),
    "second": ("또 놓아줬지. (낮게) 재망토에서는 이런 걸 세 번 하면 망토를 벗어. 난 한 번 벗어 봤어. 두 번은 쉽더라. …한 번 더 보면 갈게. 이번엔 말하고 가는 거야.", "We let another one go. (Low.) In the Ashcloaks, three times and you hand in the cloak. I've done it once. The second time's easier. ...Once more, and I'm gone. I'm telling you first, this time."),
    "sorry": ("당신이 잠 못 자는 걸 몰랐어요. 미안해요.", "I didn't know you weren't sleeping. I'm sorry."),
    "again_other": ("그래도 놓아줄 거예요.", "I'm still going to let them go."),
    "peace2": ("…원래 안 자. (시위를 푼다) 오늘은 자 볼게.", "...I never do. (She unstrings the bow.) I'll try, tonight."),
    "warning": ("(고개만 끄덕인다. 시위를 풀지 않은 채 돌아눕는다)", "(She just nods, and turns over with the bow still strung.)"),
    "bags": ("(활과 화살통. 짐은 그게 전부다. 브루나가 먼저 와서 앞에 서 있다) 비켜, 사제. 말하고 간다고 했잖아.", "(A bow and a quiver. That's all she owns. Bruna's got there first and is standing in the way.) Move, priest. I said I'd tell you first."),
    "stay": ("돌아오는 놈을 본 게 당신이면, 안 돌아온 놈들도 봐 줘요.", "You saw the one who came back. Stay, and see the ones who don't."),
    "let_go": ("말해 줘서 고마워요.", "Thank you for telling me."),
    "stays": ("…몇이나 되는데. (브루나) 세어 봐. (사이라가 앉는다. 손가락으로 센다. 한 손이 모자란다)", "...How many is that? (Bruna) Count. (Sayra sits down and counts on her fingers. She runs out of hand.)"),
    "goodbye": ("망토는 안 벗어도 돼서 좋네. (어둠 속으로 두 걸음. 소리가 없다. 원래 없는 사람처럼)", "At least there's no cloak to hand in. (Two steps into the dark, and no sound at all. As if she'd never been there.)")},
    T("사이라와 브루나", "Sayra and Bruna"))

clash("leonic_isern", "leonic", "isern", ["isern_memory_restored"], {
    "first": ("(레오닉의 그림자가 먼저 이세른 쪽으로 기울어 있다) 여쭙겠습니다. 그 계산으로 몇 사람이 죽었습니까. (이세른이 펜을 놓는다) 일곱 도시. 그 뒤로는 안 셌어. (레오닉) 제 아버지는 백열둘을 세셨습니다. 적어도 세셨죠.",
              "(Leonic's shadow is already leaning toward Isern.) May I ask. How many people died of that calculation? (Isern puts the pen down.) Seven cities. I stopped counting after that. (Leonic) My father counted a hundred and twelve. He did, at least, count."),
    "side_leaver": ("레오닉 말이 맞아요. 세는 건 해야 해요.", "Leonic's right. Someone has to count them."),
    "side_other": ("이세른은 이미 알아요. 그걸로 충분히 벌받고 있어요.", "Isern knows. That's punishment enough."),
    "calm": ("둘 다 남의 장부를 물려받은 사람이에요.", "You've both been left with someone else's ledger."),
    "thanks": ("(이세른) …같이 세어 줄래? 혼자서는 숫자가 자꾸 얼굴이 돼. (레오닉이 모자를 벗고 앉는다)", "(Isern) ...Would you count with me? On my own, the numbers keep turning into faces. (Leonic takes off the hat and sits down.)"),
    "stung": ("(모자챙이 내려간다) 충분하다. 저희 집에서도 자주 쓰던 말입니다.", "(The brim of the hat comes down.) 'Enough.' We used that word a great deal at home."),
    "silence": ("(이세른이 편지지를 접는다. 레오닉의 그림자가 한 박자 늦게 물러난다)", "(Isern folds the paper. Leonic's shadow draws back, a beat late.)"),
    "peace": ("(이세른) 네 아버지 장부, 지금도 있어? (레오닉) …있습니다. (이세른) 내 것도 있어. 둘 다 펴 놓자. 끝까지.", "(Isern) Your father's ledger. Do you still have it? (Leonic) ...I do. (Isern) I have mine. Let's open them both. To the last page."),
    "second": ("한 번 더 여쭙겠습니다, 예의를 갖춰서요. (그림자가 레오닉보다 먼저 일어선다) 저 사람은 용서받고 제 아버지는 아닙니까. 그 차이를 말씀해 주시지 못하면, 다음에는 여쭙지 않고 가겠습니다.", "I'll ask once more, as politely as I can. (The shadow stands up before Leonic does.) Isern is forgiven, and my father isn't. If you can't tell me the difference, next time I won't ask. I'll go."),
    "sorry": ("차이는 하나예요. 이세른은 지금 고치러 가고 있어요. 용서한 적은 없어요.", "There's one difference. Isern's on the way to put it right. I never said forgiven."),
    "again_other": ("그건 당신 아버지 문제예요.", "That's about your father, not Isern."),
    "peace2": ("(오래 생각한다) …고치러 간다. 그건 셀 수 있군요. (이세른을 본다) 가는 길을 세겠습니다.", "(A long thought.) ...On the way to put it right. Now that can be counted. (To Isern.) I'll count the steps."),
    "warning": ("감사합니다. (예의상도 아니었다)", "Thank you. (It wasn't even a courtesy.)"),
    "bags": ("(모자, 장갑, 작은 가방. 그림자는 이미 길에 나가 있다) 여쭙지 않겠다고 했지요. 약속은 지킵니다. 그것 하나는 아버지와 달라서.", "(Hat, gloves, a small case. The shadow's already out on the road.) I said I wouldn't ask. I keep my word. It's the one way I'm not like my father."),
    "stay": ("하나만 더 달라져 봐요. 남아요.", "Be unlike him one more way. Stay."),
    "let_go": ("잘 가요, 레오닉 바르탄.", "Goodbye, Leonic Vartan."),
    "stays": ("(그림자가 돌아온다. 레오닉보다 먼저 앉는다) …저것이 저보다 솔직하군요. (모자를 벗는다)", "(The shadow comes back, and sits down before Leonic does.) ...It's more honest than I am. (The hat comes off.)"),
    "goodbye": ("바르탄은 빼 주십시오. (그림자가 한 박자 늦게 손을 흔든다. 그쪽은 섭섭했던 모양이다)", "Leave off the Vartan, please. (A beat late, the shadow waves. That one, it seems, was sorry to go.)")},
    T("레오닉과 이세른", "Leonic and Isern"))

clash("orso_iren", "orso", "iren", ["act2_started"], {
    "first": ("(오르소의 셋째 줄이 오늘따라 더 낮다) 야, 흰 천. 우리 어머니는 열다섯 해째 길 한가운데 서 계셔. 너희 집은 그걸 '쉰다'고 부르더라. 두고 온 사람은 뭐라고 부르는데? (이렌) …저희는 떠나는 분만 적었어요. 남은 분을 적는 칸은 없었어요.",
              "(Orso's third string is flatter than usual.) Hey. White cloth. My mother's been standing in the middle of a street for fifteen years. Your House calls that 'rest.' What do you call the ones who left them there? (Iren) ...We only wrote down the ones who came. There was no column for the ones who stayed."),
    "side_leaver": ("오르소 말이 맞아요. 남은 사람도 사람이에요.", "Orso's right. The ones left behind are people, too."),
    "side_other": ("이렌은 몰랐어요. 이렌도 남겨진 사람이고요.", "Iren didn't know. Iren was left behind as well."),
    "calm": ("그럼 지금 적어요. 남은 사람 칸에, 오르소부터.", "Then write it now. The ones left behind. Start with Orso."),
    "thanks": ("(이렌) …성함이 어떻게 되셨어요, 어머님. (오르소가 줄을 퉁긴다. 대답은 안 하는데 노래가 된다)", "(Iren) ...What was her name, your mother? (Orso plucks the string. He doesn't answer, but it turns into a song.)"),
    "stung": ("(오르소가 웃는다. 손님한테 웃는 웃음이다) 그래, 다들 몰랐대. 나도 상자 안에 뭐가 들었는지 몰랐고.", "(Orso smiles. It's the one he keeps for customers.) Sure. Nobody knew. I didn't know what was in the crates, either."),
    "silence": ("(오르소가 류트를 자루에 넣는다. 이렌은 숨을 멈춘 채 다섯을 센다)", "(Orso puts the lute in its sack. Iren holds a breath and counts to five.)"),
    "peace": ("(이렌이 종이를 편다. 펜을 쥐고 기다린다. 오르소가 한참 만에 말한다) …성은 케인. 이름은 내가 부를게. 쓰지 말고 들어. (노래한다. 셋째 줄이 맞는다)", "(Iren unfolds a sheet of paper, takes up a pen, and waits. It's a long time before Orso speaks.) ...Surname's Kane. The rest I'll sing. Don't write. Listen. (He sings. The third string is in tune.)"),
    "second": ("(오르소가 불가에 안 앉는다) 저 천 쓴 친구 옆에선 노래가 안 나와. 난 도망 잘 치거든. 알지? 이번엔 미리 말해 주는 거야. 다음엔 자리가 비어 있을 거다.", "(Orso won't sit by the fire.) I can't sing next to that cloth. I'm good at running. You know that. I'm telling you in advance, for once. Next time there'll just be an empty place."),
    "sorry": ("어머니 얘기, 내가 들을게요. 끝까지.", "Tell me about your mother. All of it. I'll listen."),
    "again_other": ("그건 둘이 풀어요.", "Sort it out between the two of you."),
    "peace2": ("…길어. (앉는다) 노래로 하면 짧고. (둘 다 한다)", "...It's long. (He sits.) Shorter if I sing it. (He does both.)"),
    "warning": ("그럴 줄 알았어. (웃는다. 이번엔 손님용도 아니다)", "Thought so. (He grins. It isn't even the one for customers.)"),
    "bags": ("(자리가 비어 있다. 류트 자루만 있다. 덤불 뒤에서 목소리가 난다) …류트를 두고 갈 수가 있어야지. 못 본 걸로 해.", "(His place is empty. Only the lute sack's there. A voice from behind the bush.) ...Can't leave without the lute, can I? You didn't see me."),
    "stay": ("셋째 줄, 이렌이 고쳐 놨어요. 한 번만 쳐 봐요.", "Iren fixed the third string. Play it once."),
    "let_go": ("(류트를 던져 준다)", "(Toss him the lute)"),
    "stays": ("(한 음. 맞는다. 덤불이 한참 조용하다) …누가 고치면 도망간다고 했는데. (나온다) 늙었나 봐.", "(One note. It's true. The bush is quiet for a long time.) ...I said if anyone fixed it, I'd run. (He comes out.) Must be getting old."),
    "goodbye": ("(받는다. 안 떨어뜨린다) 거 봐, 진짜로 간다고 했지. (노래가 멀어진다. 반음 낮게)", "(He catches it. Doesn't drop it.) See? I said I meant it. (A song, getting further off. Half a tone flat.)")},
    T("오르소와 이렌", "Orso and Iren"))
