"""W9 마지막 밤(기획서 6-12): 첫 말은 그 동료가 가장 많이 본 표식이 고르고(says), 답 셋 중 하나는 왕과 싸울 때의 약속(vow_*, scripts/rules/vows.gd)이 된다."""


def says(who, mark, ko, en):
    return {"requires": ["most:%s_%s" % (who, mark)], "text": T(ko, en)}


def night(who, name, base, openings, answers):
    """answers: [(내 말 ko, en, 대답 ko, en, 약속?)]"""
    nodes = [N(who, base[0], base[1], options=[O(a[0], a[1], goto="%s_%d" % (who, i + 1)) for i, a in enumerate(answers)], says=[says(who, *o) for o in openings])]
    for i, a in enumerate(answers):
        fx = [flag("night_" + who)] + ([flag("vow_" + who)] if len(a) > 4 else [])
        nodes.append(N("%s_%d" % (who, i + 1), a[2], a[3], options=[O("…", "...", goto="greet")], effects=fx))
    for n in nodes:
        node("camp_last_night", n)
    for o in [x for x in dlg("camp_last_night")["nodes"] if x["id"] == "greet"][0]["options"]:
        if o.get("goto") == who:
            o["requires"] = [who + "_in_party", "!night_" + who]


night("torvan", "토르방", ("고맙다는 말은 내려간 다음에.", "Thanks can wait till we're back down."), [
    ("mercy", "칼 뽑기 전에 한 번씩 멈추더군, 당신. 처음엔 답답했다. …난 그때 안 멈췄거든. 명령이라서.", "You stop, every time, before you draw. Drove me mad at first. ...I didn't stop, back then. It was an order."),
    ("sacrifice", "당신은 늘 문 쪽에 서더군. 나가는 쪽 말고, 닫히는 쪽. …그 자리가 어떤 자린지 난 안다.", "You always stand by the door. Not the side that leads out. The side that shuts. ...I know what that place is."),
    ("cruelty", "15년 전에 내가 모시던 사람이 당신 같았다. 틀린 말을 안 했지. …그래서 따랐고.", "The man I served fifteen years ago was like you. Never said a thing that was wrong. ...So I followed him."),
], [
    ("내일 문이 닫히면, 같이 잡읍시다.", "If a gate starts closing tomorrow, we hold it together.",
     "…둘이면 안 닫힐지도 모르겠군. (갑옷 끈을 확인한다. 두 번.) 당신 앞엔 내가 선다. 이번엔 명령 아니다.", "...With two, it might not close. (He checks his straps. Twice.) I'll stand in front of you. Not an order, this time.", 1),
    ("나무 말은 다 깎았소?", "Did you finish the wooden horse?",
     "다리 하나 남았다. (주머니에서 꺼내 본다) …일부러 남겼다. 할 일이 있어야 돌아오지.", "One leg to go. (He takes it out and looks at it.) ...Left it on purpose. A man needs a chore to come back to."),
    ("무섭소?", "Are you afraid?",
     "무섭지. 무서운 놈이 문을 제일 잘 지킨다. 겁 없는 놈은 잠을 자거든.", "Of course. Scared men make the best gate guards. The brave ones fall asleep."),
])
night("tis", "티스", ("내일 날씨는 저녁. 마지막으로.", "Tomorrow's weather: evening. One last time."), [
    ("deceit", "당신 거짓말 늘었더라. 눈도 안 깜박이고. …누가 가르쳤나 몰라. (동전이 손가락 사이를 한 바퀴 돈다)", "Your lying's come along. You don't even blink. ...Wonder who taught you. (The coin goes once around her fingers.)"),
    ("freedom", "가둬 놓은 건 다 열고 다녔지, 우리. 새장도, 사람도. 나도 그중 하나인 거 알지?", "We opened everything anyone had locked. Cages. People. You know I'm one of them, right?"),
    ("order", "당신, 규칙대로 하는 거 좋아하잖아. 난 규칙대로 하면 진작 감옥이야. …근데 왜 안 넘겼어?", "You like things by the rules. By the rules I'd be in a cell. ...So why didn't you hand me over?"),
], [
    ("그 왕, 같이 속입시다.", "Let's con that king. Together.",
     "(동전이 멈춘다) 해까지 속인 사람을? …그거 내 평생 제일 큰 판인데. 신호는 당신이 줘. 당신이 앞에서 치면, 내가 뒤에서.", "(The coin stops.) The man who conned the sun? ...That's the biggest game of my life. You give the signal. You hit the front, I'll take the back.", 1),
    ("누구 목소리가 듣고 싶소?", "Whose voice would you want to hear?",
     "…내 거. 웃기지. 남의 목소리는 백 개쯤 있는데.", "...Mine. Funny, isn't it. I've got a hundred of other people's."),
    ("내일은 거짓말 하지 마시오. 하나만 빼고.", "No lies tomorrow. Except one.",
     "하나? 좋아. '나 안 무서워.' (사이) …방금 그게 그 하나였어.", "A whole one? All right. 'I'm not scared.' (A beat.) ...That was it, just now."),
])
night("isern", "이세른", ("틀리면 고쳐 줘요. 내일도.", "Correct me if I'm wrong. Tomorrow, too."), [
    ("honesty", "당신은 틀린 말을 하면 틀렸다고 말하더군요. 드문 재능이에요. 나는 146년을 살고도 못 익혔는데.", "When you're wrong, you say so. A rare talent. I've lived a hundred and forty-six years and never learned it."),
    ("order", "당신은 순서가 맞아요. 먼저 묻고, 그다음에 정하고. …마렌이 좋아했을 거예요. 늘 내 순서를 고쳤으니까.", "You do things in the right order. First you ask, then you decide. ...Maren would have liked that. Maren was always fixing my order."),
    ("deceit", "당신이 한 거짓말을 세어 봤어요. 버릇이에요. (멈춘다) 숫자는 말하지 않을게요. 나도 감춘 게 있으니까.", "I counted your lies. It's a habit. (She stops.) I won't say the number. I've hidden things, too."),
], [
    ("쓰러지면 내가 깨우겠소.", "If you fall, I'll wake you.",
     "코를 곤다고 놀릴 거잖아요. (사이) …알겠어요. 쓰러져도 한 번은 일어날게요. 깨우는 사람이 있는데 안 일어나는 건 예의가 아니니까.", "You'll only tease me for snoring. (A beat.) ...Very well. If I fall, I'll get up once. When someone's calling you, it's rude not to.", 1),
    ("계산은 끝났소?", "Are the sums done?",
     "세 번 했어요. 세 번 다 같은 답이에요. (분필을 내려놓는다) 답이 마음에 안 들 때는, 보통 계산이 맞은 거예요.", "Three times. The same answer, three times. (She sets the chalk down.) When you don't like the answer, the sums are usually right."),
    ("편지는 썼소?", "Did you write the letter?",
     "'마렌에게.' 거기까지요. (웃지 않는다) 오늘은 그다음 줄을 쓸 수 있을 것 같아요.", "'To Maren.' That far. (She isn't smiling.) I think tonight I can manage the next line."),
])
night("bruna", "브루나", ("종 닦아 놨어요.", "I've polished the bell."), [
    ("mercy", "당신 덕에 장례를 몇 번 덜 했어요. 세어 봤거든요. 일이 줄어서 기분 좋은 건 처음이네.", "I did a few funerals fewer, thanks to you. I counted. First time I've ever liked being short of work."),
    ("sacrifice", "요즘 자꾸 맨 앞에 서죠. 장례 치르는 사람 눈엔 딱 보이거든요. 그러지 마요. …아니, 해요. 대신 나 보이는 데서.", "You keep standing at the very front lately. Someone in my trade notices. Don't. ...No, do. But where I can see you."),
    ("cruelty", "당신이 보낸 사람들 이름, 제가 적어 뒀어요. 원망하려고 적은 거 아니에요. 누군가는 적어야 해서.", "I wrote down the names of the ones you sent on. Not to hold them against you. Someone has to write them down."),
], [
    ("내일 우리 장례는 치르지 맙시다.", "Let's not have our funerals tomorrow.",
     "(크게 웃다가 입을 막는다) 젠장— 아니, 죄송해요. 네. 내일은 휴무예요. 쓰러진 사람한테는 이렇게 말할 거예요. '누워 있지 말고 일어나요.' 저한테도요.", "(He laughs out loud, then covers his mouth.) Damn— no, sorry. Yes. Closed tomorrow. Anyone who drops, I'll say: 'Don't lie there. Up.' Me included.", 1),
    ("술은 뭐가 제일 좋소?", "What's the best drink?",
     "(손가락을 편다) 맥주, 능금주, 꿀술, 그리고 이름 모르는 거. 네 번째가 제일 좋아요. 누가 따라 줬는지만 기억나는 거.", "(He counts on his fingers.) Beer, cider, mead, and the one I don't know the name of. The fourth's the best. The kind where you only remember who poured it."),
    ("기도는 했소?", "Did you pray?",
     "했어요. 대답은 없었고요. …없어서 좋았어요. 조용한 게 뭔지 이제 아니까.", "I did. No answer. ...I was glad of it. I know what quiet is, now."),
])
night("leonic", "레오닉", ("예의상이 아니라 — 함께여서 다행입니다.", "Not out of courtesy — I'm glad we're together."), [
    ("order", "약속한 걸 지키는 분이더군요. 우리 집에서는 그걸 순진하다고 했습니다. …저는 순진한 분이 좋습니다. 예의상 드리는 말씀이 아니고요.", "You keep your word. In my house they called that naive. ...I like naive people. And I'm not being polite."),
    ("honesty", "저한테 듣기 싫은 말을 해 주신 분은 당신이 처음입니다. 다들 제 아버지를 봐서 참았거든요.", "You're the first to tell me things I didn't want to hear. Everyone else held back, for my father's sake."),
    ("greed", "값을 잘 매기시더군요. 아버지도 그러셨습니다. …죄송합니다. 이건 예의가 아니었습니다.", "You're good at naming a price. So was my father. ...Forgive me. That was discourteous."),
], [
    ("내일은 내가 옆에 서겠소.", "I'll stand beside you tomorrow.",
     "…아니요. (그림자가 반 박자 늦게 고개를 든다) 제가 앞에 서겠습니다. 누가 저를 막아 준 적은 많습니다. 제가 막아 본 적은 없어서요.", "...No. (Her shadow lifts its head half a beat late.) I'll stand in front. Plenty of people have shielded me. I've never once done the shielding.", 1),
    ("오늘은 모자 벗고 이야기하시오.", "Take the hat off tonight.",
     "(모자챙을 쥔다. 한참 뒤, 벗는다.) …바람이 부는군요. 몰랐습니다. 늘 여기까지는 안 들어와서.", "(She holds the brim. After a long while, she takes it off.) ...There's a wind. I hadn't noticed. It never got this far in."),
    ("칭찬 하나 하겠소. 여기까지 잘 왔소.", "A compliment, then. You've come a long way.",
     "아. 그. 예. (모자를 고쳐 쓴다. 두 번.) …날씨가 참. 저녁이군요.", "Ah. I. Yes. (She straightens her hat. Twice.) ...The weather is very. Evening."),
])
night("iren", "이렌", ("별 얘기, 내일 밤에 해요.", "Let's talk about stars tomorrow night."), [
    ("mercy", "당신은 끝까지 손을 놓지 않더군요. 저는 안 놓는 법만 배웠어요. 보내는 법은 당신한테 배웠고.", "You hold a hand to the end. I only ever learned how not to let go. How to send someone off, I learned from you."),
    ("order", "정해진 대로 하는 게 편하죠. 저도 그랬어요. 원장님이 정하시면 저는 손만 잡으면 됐으니까.", "It's easy, doing as it's been decided. I was the same. The abbess decided, and all I had to do was hold a hand."),
    ("cruelty", "당신 곁에서 죽은 사람들은 손이 차가웠어요. 제가 잡아 봤거든요. …그것도 저녁이긴 하네요.", "The ones who died beside you had cold hands. I held them. ...I suppose that's an evening, too."),
], [
    ("끝이 와도 내가 손을 잡고 있겠소.", "When the end comes, I'll be holding your hand.",
     "…그럼 한 번은 돌아올게요. 잡은 손이 있으면 길을 안 잃는다고, 제가 남들한테 백 번쯤 말했거든요. 맞는지 한번 보죠.", "...Then I'll come back once. 'You can't lose your way while someone has your hand.' I've told people that a hundred times. Let's see if it's true.", 1),
    ("숨은 쉬고 있소?", "Are you breathing?",
     "(멎었던 숨이 돌아온다) 쉬는 거예요. …세고 있었어요? 걱정하는 사람은 다 세더라고요.", "(The stopped breath comes back.) Just resting it. ...Were you counting? Everyone who worries counts."),
    ("경계 밖에서 먹은 것 중에 뭐가 제일 맛있었소?", "What was the best thing you ate outside the border?",
     "양파요. 구운 거. (웃는다) 안에서는 아무것도 안 타거든요. 탄 데가 제일 맛있었어요.", "Onion. Roasted. (A smile.) Nothing burns in there, you see. The burnt part was the best."),
])
night("sayra", "사이라", ("쏠 일 없게 해 줘. 부탁이야.", "Make it so I don't have to shoot. Please."), [
    ("freedom", "너랑 다니면서 명령을 안 들은 지 꽤 됐어. 이상하지. 밤에 잠이 와.", "It's been a while since I took an order, travelling with you. Strange. I sleep at night."),
    ("honesty", "넌 숨긴 걸 말하라고 안 했어. 네 걸 먼저 말했지. …그게 더 치사해. 말하게 되잖아.", "You never asked what I was hiding. You just told me yours first. ...That's dirtier. It makes a person talk."),
    ("order", "네가 시키면 다들 움직이더라. 우리 단장님도 그랬어. …그래서 가끔 무서워.", "When you say so, people move. The captain was like that. ...So sometimes you scare me."),
], [
    ("활 말고, 손을 빌려주시오.", "Not the bow. Lend me your hand.",
     "(왼손 장갑을 벗는다. 반쪽 해가 불빛에 보인다.) …한 번 놓은 손이야. 알지? 이번엔 안 놔. 네가 맞을 거, 나도 맞는다.", "(She takes off the left glove. Half a sun shows in the firelight.) ...This hand let go once. You know that. Not this time. What hits you hits me.", 1),
    ("보초는 내가 서겠소.", "I'll take the watch.",
     "…자라고? 열다섯 해 만에 듣네, 그 말. (활을 옆에 내려놓는다. 손 닿는 데에.) 한 시간만.", "...Sleep, you mean? Fifteen years since anyone told me that. (She sets the bow down. Within reach.) One hour."),
    ("장갑은 왜 자꾸 고쳐 끼오?", "Why do you keep fixing that glove?",
     "맞은 적이 없어서. 열네 살 때 받은 거거든. …아니다. 장갑은 멀쩡해. 손이 문제지.", "It's never fit. I got it at fourteen. ...No. The glove's fine. It's the hand."),
])
night("orso", "오르소", ("끝나면 술 한잔. 내가 산다. …농담 아니고 진짜로.", "Drinks after. My treat. ...Not a joke. Really."), [
    ("freedom", "너 때문에 손님들이 다 깨어나면 난 뭘 파냐? 장사 망했어. …축하해. 나 이런 축하 잘 안 해.", "If all my customers wake up because of you, what do I sell? I'm ruined. ...Congratulations. I don't hand those out."),
    ("mercy", "넌 사람 값은 안 깎더라. 나 같은 놈이 제일 곤란해하는 손님이야.", "You never haggle over people. You're the worst kind of customer for a man like me."),
    ("cruelty", "농담 하나 할까? …아니다. 네 앞에서는 요즘 농담이 빨라져. 그게 무슨 뜻인지는 나만 알고 있을게.", "Want a joke? ...No. They come out faster around you lately. What that means, I'll keep to myself."),
], [
    ("거래합시다. 내가 치면 당신도 치는 걸로.", "Let's deal. When I strike, you strike.",
     "(손을 내민다) 선금은? …됐다. 외상으로 해 줄게. 평생 외상 준 적 없는데. 네 박자에 들어갈 테니까, 틀리지나 마.", "(He holds out a hand.) Deposit? ...Forget it. On credit. I've never given credit in my life. I'll come in on your beat, so don't miss it.", 1),
    ("내일 부를 노래는 있소?", "Got a song for tomorrow?",
     "있지. 한 줄이 반음 낮은 걸로. …왕이 조율해 달라고 하면 어떡하냐.", "I do. The one with a string half a step flat. ...What if the king asks me to tune it?"),
    ("그 줄, 왜 안 고치오?", "Why don't you fix that string?",
     "고치면 누가 난 줄 알겠어. (줄을 튕긴다. 낮다.) 어머니는 저 소리로 날 찾거든. 부엌에서도.", "Then who'd know it was me? (He plucks it. Flat.) My mother finds me by that sound. Even from the kitchen."),
])
