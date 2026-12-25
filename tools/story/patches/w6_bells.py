# 종이 울린 뒤의 자리(기획서 6-3 — B3·B10·D6): 할다는 종 5에 칼레단으로, 미오와 어머니는 종 3에 방앗간으로.
# 옮기는 사람은 이유·시점·목적지·재회·새 할 말·퀘스트 영향 여섯을 모두 갖춘다. 죽은 이는 옮겨 가지 않는다(dead_ 조건).
SHOP = lambda s: [{"type": "open_shop", "shop": s}]
spawn_set("amber_fields", "halda", {"when": ["act1_refugees_saved", "!bell_5"]})
opt("ose_healer", "greet", O("할다의 가게는요?", "What about Halda's shop?", "heir", requires=["dead_halda"]), 1)
opt("ose_healer", "greet", O("할다가 안 보이네요.", "I don't see Halda.", "halda_gone", requires=["bell_5", "!dead_halda"]), 1)
node("ose_healer", N("halda_gone", "칼레단에 갔어요. 곡식을 얻어 온다고. 저울은 두고 갔어요. 돌아올 사람은 저울을 두고 가는 거래요. …물건은 제가 내드릴게요.",
    "She's gone to Calledan. For grain. She left her scales. Someone who means to come back leaves their scales, she says. …I'll get you what you need.", effects=SHOP("shop_mill")))
spawn("calledan", {"id": "halda", "story_id": "halda", "cell": [58, 78], "monster": "commoner", "team": "neutral", "faction": "refugees", "facing": [1, 0],
    "name": T("할다", "Halda"), "dialogue": "calledan_halda", "when": ["bell_5", "act1_refugees_saved", "!dead_halda"]})
dialogue("calledan_halda", "종 5 뒤 칼레단에 온 할다 — 방앗간 곡식이 떨어졌다. 광장 사람들의 마음(refugees)이 여기서 이어진다.", T("할다", "Halda"),
    N("greet", "(빈 자루 셋을 깔고 앉아 있다가 일어선다) 거기도 살아 있었네! 빵 그냥 줬던 거, 기억해요? 그 빵이 마지막 밀이었어요. 말 안 했죠. 말하면 안 먹을 얼굴이라.",
        "(Gets up off three empty sacks.) You're alive too! That bread I wouldn't take money for, remember? That was the last of the flour. I didn't say. You had the face of someone who wouldn't have eaten it.", [
        O("방앗간 사람들은 어때요?", "How's everyone at the mill?", "mill"),
        O("여긴 왜 왔어요?", "What brings you here?", "why"),
        O("(가진 보급품을 나눈다)", "(Share your supplies)", "fed", requires=["item:supply_pack", "!halda_fed"], effects=[{"type": "take_item", "item": "supply_pack"}]),
        O("광장이 위험해질지도 몰라요.", "The square may get dangerous.", "square", requires=["!halda_square"]),
        O("또 봐요.", "See you.", "bye")]),
    N("mill", "일흔 그대로. 하나도 안 줄었어요. 이다는 아직 그 노래를 불러요. 요즘은 둘째 절도 불러요. 둘째 절이 있는 노래였더라고.",
        "Still seventy. Not one fewer. Ida's still singing that song. She sings the second verse now. Turns out it had one.", [O("…", "…", "greet")]),
    N("why", "곡식 얻으러요. 안 늙고 안 아픈데 배는 고프대요, 애들이. 배고픈 건 좋은 거라고 오세가 그러데요. 하루가 돌아오는 중이라고. 그래서 왔죠. 하루 치가 얼만지 물어보러.",
        "For grain. Nobody ages, nobody ails, and now the little ones say they're hungry. Ose says that's good. Says it means the days are coming back. So here I am, asking the price of one.", [O("…", "…", "greet")]),
    N("fed", "(자루에 넣지 않고 두 손으로 든다) …이건 외상 아니에요. 저울 없이 받은 건 갚는 법이 달라요. 광장 사람들한테 당신 얘기를 할게요. 나쁜 얘기 빼고.",
        "(She doesn't put it in the sack. She holds it in both hands.) …This isn't credit. What you take without scales, you pay back differently. I'll tell the folk in the square about you. Leaving out the bad parts.", [O("…", "…", "greet")],
        effects=[flag("halda_fed"), {"type": "xp", "add": 100}]),
    N("square", "알아요. 헌납의 밤도 광장이었어요. 그때는 다들 줄을 섰죠. 이번엔 줄 말고 뒷문 쪽에 서 있으라고 할게요. 서로 손 잡고요. 뛰면 넘어지니까.",
        "I know. The tithe was in a square too. We all stood in line. This time I'll have them stand by the back way instead. Holding hands. People fall when they run.", [O("…", "…", "greet")], effects=[flag("halda_square")]),
    N("bye", "살아서 봐요. 그게 제일 싼 거예요.", "See you alive. It's the cheapest thing there is."))

MIO = ["bell_3", "act1_refugees_saved", "bruna_voice_answered|bruna_voice_refused"]
spawn("amber_fields", {"id": "mio_mother", "cell": [22, 114], "monster": "commoner", "team": "neutral", "faction": "refugees", "facing": [1, 0], "name": T("미오의 어머니", "Mio's Mother"), "dialogue": "af_mio", "when": MIO})
spawn("amber_fields", {"id": "mio", "cell": [23, 114], "monster": "goblin_minion", "team": "neutral", "faction": "refugees", "facing": [-1, 0], "name": T("미오", "Mio"), "dialogue": "af_mio", "when": MIO,
    "look": {"skin": "#d8a880", "hair": "#4a3020", "hair_style": "hair_short", "tunic": "#8a6a4a", "extras": [], "anatomy": {"skull": "human", "hands": "human", "feet": "bare"}}})
dialogue("af_mio", "종 3 뒤 방앗간의 미오와 어머니 — 열이 내린 아이가 브루나를 찾아 경계를 넘었다. mio_keeps_bell → 브루나 결말 한 장", T("미오", "Mio"),
    N("greet", "(이마에 아직 젖은 천을 두르고 있다. 이제는 자랑으로) 나 이제 안 뜨거워요. 만져 봐도 돼요. 엄마가 아무나 만지게 하지 말랬는데 당신은 아무나 아니래요.",
        "(There's still a wet cloth round his forehead. These days he wears it with pride.) I'm not hot any more. You can feel. Mama said don't let just anyone, but she says you're not just anyone.", [
        O("[브루나] (브루나가 이마에 손등을 댄다)", "[Bruna] (Bruna lays the back of his hand on the boy's forehead)", "bruna", requires=["bruna_in_party", "!mio_met"]),
        O("왜 여기까지 왔어?", "Why did you come all this way?", "why"),
        O("종 치는 법은 배웠어?", "Have you learned to ring the bell?", "bell", requires=["mio_met", "!mio_keeps_bell"]),
        O("이마 식었네. 다행이다.", "Nice and cool. Good.", "bye")]),
    N("why", "열이 안 내릴 때 옆에 있던 사람이 여기로 갔대서요. 엄마는 고맙다고 하러 왔고, 나는 그 종 보러 왔어요. 허리에 달린 거. 소리 안 내던데. 고장 났어요?",
        "The man who sat by me when I was hot went this way. Mama came to say thank you. I came to see the bell. On his belt. It never made a noise. Is it broken?", [O("…", "…", "greet")]),
    N("bruna", "(브루나) 식었네요. 진짜로. (아이가 허리의 종을 만지작거린다. 브루나가 말리지 않는다) …이거 고장 난 거 아니에요. 칠 때를 기다리는 거예요. 언제냐고요? 음. 누가 다 끝냈을 때. 잘 끝냈을 때요. (아이가 묻는다) 못 끝내면요? (한참) 그때도 쳐요. 그때는 더 크게요.",
        "(Bruna) Cool as anything. It really is. (The boy is fiddling with the bell on his belt. Bruna lets him.) …It's not broken. It's waiting for its turn. When? Well. When somebody's finished. Finished properly. (The boy asks: what if they don't?) (A long pause.) Then too. Louder, then.", [
        O("…", "…", "greet")], effects=[flag("mio_met"), {"type": "xp", "add": 80}]),
    N("bell", "브루나 아저씨가 가르쳐 줬어요. 세게 치는 게 아니래요. 치고 나서 손을 안 떼는 거래요. 끝날 때까지. (어머니가) 방앗간에 작은 사당을 하나 놓기로 했어요. 누가 돌볼지는 아직인데… 애가 자꾸 자기래요.",
        "Bruna taught me. It isn't about hitting it hard. You hit it and then you don't take your hand away. Not till it's done. (His mother) We're putting up a little shrine at the mill. We haven't settled who'll mind it, but… he keeps saying him.", [
        O("미오가 하면 되겠네요. 끝까지 손을 안 떼니까.", "Mio, then. He doesn't take his hand away.", "keeper"),
        O("아이한테는 너무 무거운 일이에요. 어른이 하세요.", "That's a heavy thing for a child. Let a grown-up do it.", "grown")]),
    N("keeper", "(어머니가 아이를 본다. 아이는 벌써 손을 내밀고 있다) 그럼 어른 될 때까지는 내가 옆에 있을게요. …종은 하나 더 만들어야겠네요. 작은 걸로.",
        "(She looks at the boy. He already has his hand out.) Then I'll stand next to him till he's grown. …We'll need another bell. A small one.", effects=[flag("mio_keeps_bell")]),
    N("grown", "(아이가 입을 내민다. 어머니가 웃는다) 그래요. 애는 애 일을 해야죠. 뛰고, 넘어지고. 내가 할게요. 나도 사흘 밤 손을 안 뗐으니까.",
        "(The boy sticks out his lip. His mother laughs.) You're right. A child's work is running and falling over. I'll do it. I didn't take my hand away for three nights either.", effects=[flag("mio_mother_keeps_bell")]),
    N("bye", "(아이가 천을 고쳐 묶는다) 이건 안 벗을 거예요. 이겨서 받은 거니까.", "(He reties the cloth.) I'm keeping this on. I won it."))

# 종 4 뒤: 우물방의 그루샥 — 새끼들의 이름
opt("gw_pib_after", "greet", O("「다른 애들 이름은 정했니?」", "\"Have the others got names yet?\"", "names", requires=["bell_4", "!gw_pups_named"]), 1)
node("gw_pib_after", N("names", "「여덟 중에 셋은 이름이 없대. 이름 붙이기 전에 잠들어서.」 핍이 손가락을 꼽는다. 「그루샥 아저씨가 나보고 정하래. 하나는 버섯. 하나는 버섯 둘. 하나는… 키 큰 거로 하고 싶은데. 너희처럼.」",
    "\"Three of the eight haven't got one. They fell asleep before anybody gave them.\" Pib counts on his fingers. \"Grushak says I get to pick. One's Mushroom. One's Mushroom Two. One's… I want a tall one. Like you lot.\"", [
    O("「내 이름을 줄게.」", "\"Take mine.\"", "mine"),
    O("「버섯 셋.」", "\"Mushroom Three.\"", "three")]))
node("gw_pib_after", N("mine", "핍이 이름을 입속에서 굴려 본다. 「너무 길다. 앞에만 쓸게.」 그리고 잠든 새끼 하나의 귀에 대고 속삭인다. 아이의 발가락이 꼼지락거린다.",
    "Pib rolls the name about in his mouth. \"Too long. We'll use the front bit.\" Then he whispers it into a sleeping pup's ear. Its toes wriggle.", effects=[flag("gw_pups_named"), flag("gw_pup_has_your_name")]))
node("gw_pib_after", N("three", "「그치!」 핍이 처음으로 눈을 다 뜬다. 「나도 그 생각 했어. 근데 어른이 말해야 진짜가 되는 거래.」",
    "\"Right?\" For the first time Pib's eyes open all the way. \"I thought that too. But it only counts if a grown-up says it.\"", effects=[flag("gw_pups_named")]))

# 해가 내려앉는다: 바탕 빛이 종마다 낮고 붉게(맵의 구역 빛은 그 위에 그대로)
SUN = [("bell_3", 0.98, [1.05, 0.98, 0.9], [0.97, 0.93, 0.98]), ("bell_4", 0.94, [1.09, 0.95, 0.82], [0.92, 0.86, 0.98]), ("bell_5", 0.9, [1.12, 0.92, 0.76], [0.86, 0.8, 0.99])]
for m, bells in (("amber_fields", SUN), ("house_of_evening", SUN[1:]), ("drowned_bells", SUN), ("lent_market", SUN)):
    for b, e, t, s in bells:
        mood(m, {"when": [b], "exposure": e, "tint": t, "shadow": s})
mood("calledan", {"when": ["bell_6"], "exposure": 0.93, "tint": [1.12, 0.92, 0.76], "shadow": [0.86, 0.8, 0.99]})
