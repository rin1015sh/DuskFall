# 페넬 둘째·셋째, 종골의 비밀·저녁의 집 차지·동료의 눈·소원 거래의 결과 한 장면, 이름의 책 장례(기획서 6-6 · C13 · 6-9 ②)
E_ = lambda to, ko="…", en="…": O(ko, en, to)

# ── 페넬 둘째: 빛 없는 옥의 증거 보관실 ──
spawn("lightless_gaol", {"id": "fenel_vault", "story_id": "fenel", "cell": [199, 5], "monster": "priest", "team": "neutral", "faction": "house_debt", "facing": [0, 1],
    "name": T("수금 수사 페넬", "Fenel the Collector"), "dialogue": "fenel_vault", "when": ["!fenel_vault_done", "!lg_gate_up", "!dead_fenel|spared_fenel"]})
dialogue("fenel_vault", "빛 없는 옥 증거 보관실의 페넬(기획서 6-6 두 번째) — 압수 장부에서 자기 이름을 찾는다. fenel_shared(정보 교환) · fenel_beaten(앞지르기) · fenel_left", T("수금 수사 페넬", "Fenel the Collector"),
    N("greet", "(선반 앞에 사람이 하나 있다. 장부를 무릎에 펴고 손가락으로 줄을 훑는다. 고개를 들지 않는다) 자물쇠 아홉 중 일곱은 제가 열었어요. 나머지 둘을 열어 주셔서 감사해요. 수고비는 달아 두죠.",
        "(Someone's already at the shelves, a ledger open on their knees, one finger going down the lines. They don't look up.) I opened seven of the nine locks. Thank you for doing the other two. I'll put your labour on account.", [
        O("뭘 찾아요?", "What are you looking for?", "what"),
        O("장터 금고에서 쪽지를 봤어요. 페넬은 없음.", "I saw your note in the market vault. No Fenel.", "self", requires=["fenel_seeks_self"]),
        O("그 장부, 내려놔요.", "Put that ledger down.", "race"),
        O("(건드리지 않고 볼일을 본다)", "(Leave them to it)", "leave")]),
    N("what", "셈이 안 맞는 줄이요. 수도로 간 사람이 삼백열둘, 받았다는 사람이 삼백열셋. 하나가 남아요. 제 일은 남는 하나를 없애는 거예요.",
        "A line that doesn't add up. Three hundred and twelve sent to the capital, three hundred and thirteen received. One too many. My job is to make the extra one go away.", [
        O("그 하나가 누군데요?", "Who's the extra one?", "self"), E_("greet")]),
    N("self", "(손가락이 멎는다. 처음으로 고개를 든다) …저는 저녁의 집 문 앞에 놓여 있었대요. 이름표도 없이. 원장님이 이름을 지어 주셨죠. 그러니 어딘가에 저를 데려온 줄이 있어야 해요. 어느 장부에든. 없으면 저는 셈 밖이에요.",
        "(The finger stops. For the first time they look up.) …They tell me I was left at the door of the House. No name tag. The Abbess gave me one. So there has to be a line somewhere that brought me in. In some ledger. If there isn't, I'm not part of the sum.", [
        O("같이 찾아요. 우리가 본 이름을 다 말해 줄게요.", "Let's look together. I'll tell you every name we've seen.", "share"),
        {"text": T("[조사] (어깨 너머로 읽는다) 남는 하나 옆에 글씨가 달라요. 나중에 누가 끼워 넣은 줄이에요.", "[Investigation] (Read over their shoulder) The hand's different beside the extra one. Someone added that line later."), "check": {"ability": "int", "skill": "investigation", "dc": 13}, "success": "found", "fail": "miss"},
        E_("greet", "유감이네요.", "Too bad.")]),
    N("share", "(적는다. 하나도 되묻지 않고 전부. 다 적고 나서 펜을 닦는다) …교환이니까 저도 하나 드리죠. 판결문은 셋째 선반이에요. 간수장이 '태움'이라고 적어 놓고 태우지 않았어요. 거짓 기재예요. 아주 나쁜 거죠.",
        "(They write. All of it, without asking you to repeat a single one, and then wipe the pen.) …It's an exchange, so here's one for you. The verdict is on the third shelf. The Warden entered it as burned and never burned it. A false entry. That's a very bad thing.", effects=[flag("fenel_shared"), flag("fenel_vault_done"), {"type": "xp", "add": 150}]),
    N("found", "(당신 손가락 끝을 본다. 오래.) …원장님 글씨네요. 십구 년 전. 「아이 하나. 셈에 넣지 말 것.」 (장부를 덮는다. 다시 편다. 덮는다) 칼레단으로 가야겠어요. 원본은 거기 있으니까.",
        "(They look at the tip of your finger for a long time.) …It's the Abbess's hand. Nineteen years ago. \"One child. Not to be counted.\" (They close the ledger. Open it. Close it.) I'll have to go to Calledan. That's where the original is.", effects=[flag("fenel_shared"), flag("fenel_found_line"), flag("fenel_vault_done"), {"type": "xp", "add": 250}]),
    N("miss", "그건 제가 방금 묻힌 잉크예요. …그래도 읽으려고는 하셨네요. 그런 사람은 드물어요.", "That's ink I just dripped. …You did try to read it, though. Not many do.", [E_("greet")]),
    N("race", "싫은데요. (장부를 안은 채 일어선다. 문까지의 걸음을 세는 눈이다)", "No, thank you. (They stand up, hugging it. Those are the eyes of someone counting the steps to the door.)", [
        {"text": T("[운동] (문을 먼저 막는다)", "[Athletics] (Get to the door first)"), "check": {"ability": "str", "skill": "athletics", "dc": 13}, "success": "beaten", "fail": "slip"},
        {"text": T("[기만] 간수가 올라와요. 장부를 들고 있으면 증거가 되겠네요.", "[Deception] There's a turnkey on the stairs. That ledger would make fine evidence."), "check": {"ability": "cha", "skill": "deception", "dc": 14}, "success": "beaten", "fail": "slip"},
        E_("greet", "됐어요. 앉아요.", "Never mind. Sit down.")]),
    N("beaten", "(장부를 내려놓는다. 모서리를 선반에 맞춰서) …일 대 영으로 적어 두죠. 다음 장에서 봬요.", "(They set the ledger down, squaring its corners with the shelf.) …I'll enter that as one to nothing. See you on the next page.", effects=[flag("fenel_beaten"), flag("fenel_vault_done"), {"type": "xp", "add": 150}]),
    N("slip", "(당신 겨드랑이 밑으로 빠져나간다. 계단에서 목소리만 들린다) 수고비는 두 배로 달아 뒀어요!", "(They duck under your arm and are gone. A voice comes back up the stairs.) I've put you down for double!", effects=[flag("fenel_left"), flag("fenel_vault_done")]),
    N("leave", "(장부 넘기는 소리가 등 뒤에서 이어진다. 한 줄도 건너뛰지 않는다)", "(Behind you the pages go on turning. They don't skip a line.)", end=True))

# ── 페넬 셋째: 칼레단 ──
spawn("calledan", {"id": "fenel_last", "story_id": "fenel", "cell": [66, 75], "monster": "priest", "team": "neutral", "faction": "house_debt", "facing": [1, 0],
    "name": T("수금 수사 페넬", "Fenel the Collector"), "dialogue": "fenel_last", "when": ["fenel_trail_1|fenel_vault_done|debt_shifted_to_odric|debt_forged|orso_given_to_house|spared_fenel", "!fenel_closed", "!dead_fenel|spared_fenel"]})
dialogue("fenel_last", "칼레단의 페넬(기획서 6-6 세 번째) — 장부의 마지막 줄. fenel_ledger_given → 왕의 둘째 물음, fenel_named → 결말 한 장", T("수금 수사 페넬", "Fenel the Collector"),
    N("greet", "(길바닥에 장부 여덟 권을 펴 놓고 앉아 있다. 바람이 불 때마다 손으로 한 장씩 누른다) 밟지 마세요. 그쪽은 열두 해 전이에요.",
        "(They're sitting in the road with eight ledgers open around them, holding down a page whenever the wind blows.) Don't step there. That's twelve years ago.", [
        O("들판에서 쓰러뜨렸었죠. 멀쩡하네요.", "We put you on the ground, back in the fields. You look well.", "spared", requires=["spared_fenel"]),
        O("찾았어요?", "Did you find it?", "line"),
        O("장부를 왕에게 보여 주고 싶어요.", "I want to show those to the King.", "king"),
        O("(발을 조심해서 지나간다)", "(Step round them carefully)", "leave")]),
    N("spared", "네. 갈비뼈 둘. 끝내지 않으셨더라고요. 그런 건 어느 칸에 적어야 하는지 몰라서 비워 뒀어요. 빈칸은 싫은데, 그 칸은 그렇게 싫지 않네요.",
        "Yes. Two ribs. And you stopped there. I didn't know which column that belongs in, so I left it blank. I can't stand a blank. I don't mind that one so much.", [E_("greet")]),
    N("line", "(가장 얇은 장부를 편다. 마지막 장) 찾았어요. 「여자 하나와 아이 하나. 헌납. 여자는 쉼터 첫 줄. 아이는 문 앞에 둘 것.」 …저도 누가 갚은 거였어요. 평생 남의 빚을 받으러 다녔는데.",
        "(They open the thinnest of the ledgers to the last page.) I found it. \"One woman, one child. Tithe. The woman to the first row. Leave the child at the door.\" …Someone paid me over. All my life I've gone round collecting what other people owed.", [
        O("그 줄에 이름을 적어요. 당신 손으로.", "Write a name on that line. In your own hand.", "named"),
        O("그 여자, 첫 줄에 있던 사람들은 깨어났어요.", "That first row. Those people woke up.", "woke", requires=["house_kept_freed"]),
        O("그럼 그 빚은 받을 사람이 없네요.", "Then there's no one left to collect it.", "void")]),
    N("woke", "(펜을 떨어뜨린다. 줍지 않는다) …깨어났다고요. 첫 줄이. (장부 여덟 권을 그대로 두고 일어선다. 바람이 십이 년 치를 넘긴다) 저, 가 봐야 해요. 셈은 — 셈은 나중에요.",
        "(The pen drops. They don't pick it up.) …Woke up. The first row. (They stand up, leaving all eight where they lie. The wind turns over twelve years.) I have to go. The sum — the sum can wait.", effects=[flag("fenel_named"), flag("fenel_mother_woke"), flag("fenel_ledger_given"), flag("fenel_closed"), {"type": "xp", "add": 300}]),
    N("named", "(오래 걸린다. 두 글자인데도) …페넬. 원장님이 지어 준 거지만, 지금은 제가 적었으니까 제 거예요. (장부를 내민다) 가져가세요. 다 맞춘 장부는 저한테 쓸모가 없어요.",
        "(It takes a long while, for so short a name.) …Fenel. The Abbess chose it. But I'm the one who wrote it down just now, so it's mine. (They hold the ledger out.) Take it. A ledger that balances is no use to me.", effects=[flag("fenel_named"), flag("fenel_ledger_given"), flag("fenel_closed"), {"type": "xp", "add": 250}]),
    N("void", "받을 사람이 없는 빚. (그 말을 장부 귀퉁이에 적는다) 그런 항목은 없어요. 만들어야겠네요.", "A debt with no one to collect it. (They write that in the corner of the page.) There's no heading for that. I'll have to make one.", [E_("greet")]),
    N("king", "왕께요? 이건 저녁의 집 자산이에요. …셈이 틀렸다는 걸 보여 주러 가는 거예요, 맞다는 걸 보여 주러 가는 거예요?", "To the King? These are the property of the House. …Are you going to show him the sum is wrong, or that it's right?", [
        O("맞아요. 전부 맞아요. 그게 문제예요.", "It's right. Every line of it. That's what's wrong.", "king_yes"),
        O("숫자가 아니라 이름이라는 걸요.", "That they aren't numbers. They're names.", "king_yes", requires=["fenel_shared|fenel_beaten|fenel_seeks_self"]),
        E_("greet", "다시 생각해 볼게요.", "Let me think about it.")]),
    N("king_yes", "(한참 만에 가장 두꺼운 것을 민다) …보여 드리세요. 한 장도 안 빠졌어요. 빠진 게 없다는 게 이렇게 무거울 줄은 몰랐네요.", "(It's a while before they push the thickest one across to you.) …Show him, then. Not a page missing. I never knew nothing missing could weigh this much.", [E_("greet")], effects=[flag("fenel_ledger_given")]),
    N("leave", "(등 뒤에서 종이 누르는 소리가 난다. 탁. 탁.)", "(Behind you, the sound of a hand on paper. Pat. Pat.)", end=True))

# ── 종골의 비밀을 덮었으면(db_oda_covered): 레나가 칼레단까지 따라와 묻는다 ──
spawn("calledan", {"id": "renna_asks", "story_id": "renna", "cell": [66, 80], "monster": "commoner", "team": "neutral", "faction": "folk", "facing": [1, 0],
    "name": T("베 짜는 레나", "Renna the Weaver"), "dialogue": "calledan_renna", "when": ["db_oda_covered", "!renna_answered", "!dead_renna"]})
spawn_set("drowned_bells", "renna", {"story_id": "renna"})
dialogue("calledan_renna", "종골의 비밀을 덮은 뒤 칼레단까지 온 레나(C13). renna_told / renna_lied", T("베 짜는 레나", "Renna the Weaver"),
    N("greet", "(베 짜는 북을 손에 쥔 채 왔다. 두고 오는 걸 잊은 모양이다) 여기까지 걸었어요. 하나만 물으려고요. 당신들이 다녀간 뒤로 오다가 밤마다 쉰셋까지 세요. 쉰둘이었잖아요. 늘 쉰둘이었는데.",
        "(She's come with the shuttle still in her hand. She seems to have forgotten to leave it.) I walked all this way to ask one thing. Since you left, Oda counts to fifty-three every night. It was fifty-two. It was always fifty-two.", [
        O("수문은 오다가 닫았어요. 우리가 덮었고요.", "Oda closed the gate. And we covered it up.", "told"),
        O("하나는 바엘 둔이에요. 도둑이 아니었어요.", "The extra one is Bael Dunn. He was no thief.", "told"),
        O("나이 들면 숫자를 틀려요.", "People lose count when they get old.", "lied")]),
    N("told", "(북을 쥔 손에 힘이 들어간다. 풀린다) …장화 값은 받았어요, 거기서? (대답을 기다리지 않는다) 됐어요. 말해 줬으니까 됐어요. 돌아가서 내가 말할게요. 내 목소리로 하는 게 나아요. 거기 사람들은 내 욕은 들어 봤거든요.",
        "(Her grip tightens on the shuttle, and lets go.) …Did you get paid for that? In boots? (She doesn't wait for an answer.) Never mind. You told me, that'll do. I'll go home and say it myself. It's better coming from me. They've heard me swear before.", effects=[flag("renna_answered"), flag("renna_told"), {"type": "regard", "marks": ["honesty"]}, {"type": "xp", "add": 200}]),
    N("lied", "(당신의 신발을 본다. 오래.) …좋은 장화네요. 둑지기 거랑 똑같이 생겼어요. (돌아선다. 북을 손에 쥔 채) 나이 들면 그렇죠. 그런가 봐요.",
        "(She looks at your feet for a long while.) …Good boots. Just like the dam-keeper's. (She turns away, the shuttle still in her hand.) That's what happens when you get old. I suppose.", effects=[flag("renna_answered"), flag("renna_lied"), {"type": "regard", "marks": ["deceit"]}]))

# ── 저녁의 집을 차지했으면(house_seized): 수사들이 다음 말을 기다린다 ──
spawn("calledan", {"id": "house_asks", "cell": [92, 74], "monster": "priest_acolyte", "team": "neutral", "faction": "house_square", "facing": [-1, 0],
    "name": T("젊은 수사", "A Young Brother"), "dialogue": "calledan_house_asks", "when": ["house_seized", "!house_orders_given", "!square_blocked"]})
dialogue("calledan_house_asks", "저녁의 집을 차지한 뒤(C13) — 집이 주인에게 묻는다. house_told_wake · house_told_wait · house_told_free", T("젊은 수사", "A Young Brother"),
    N("greet", "저… 이제 이 집은 당신들 거라고 들었습니다. 그럼 여쭤봐도 됩니까. 아침 기도는 뭐라고 하면 됩니까? 아침이 없어서 안 했는데, 주인이 바뀌면 하는 건지. 그리고 쉼터의 사람들은요. 등에 기름은 계속 채웁니까?",
        "Um… they say the House is yours now. May I ask, then? What do we say at morning prayer? We never said it, there being no morning, but with a new master I wasn't sure. And the people in the sanctuary. Do we go on filling the lamp?", [
        O("해가 지면 등을 꺼요. 그 전에 물을 데워 두고, 담요를 접어 둬요.", "When the sun sets, put out the lamp. Before that, heat water. Fold blankets.", "wake"),
        O("그대로 두세요. 우리가 내려올 때까지.", "Leave it as it is. Until we come down.", "wait"),
        O("이 집은 우리 게 아니에요. 당신들이 정해요.", "It isn't ours. You decide.", "free")]),
    N("wake", "(받아 적는다. 물, 담요, 등.) 몇 명분입니까. …전부요. 네. 전부. (처음 받아 본 지시처럼 뛰어간다)", "(He writes it down. Water, blankets, lamp.) For how many? …All of them. Yes. All of them. (He runs off as if it were the first order anyone ever gave him.)",
        effects=[flag("house_orders_given"), flag("house_told_wake"), {"type": "standing", "community": "mill", "add": 1, "why": T("쉼터 사람들이 깨어날 준비를 시켰다", "Had the sanctuary made ready for its sleepers to wake")}, {"type": "xp", "add": 150}]),
    N("wait", "네. 그대로. (고개를 숙인다) 원장님도 늘 그렇게 말씀하셨습니다.", "Yes. As it is. (He bows.) That's what the Abbess always said, too.", effects=[flag("house_orders_given"), flag("house_told_wait")]),
    N("free", "…저희가요? (주위를 본다. 다른 수사들도 주위를 본다) 정해 본 적이 없어서요. (조금 뒤) 저는 — 저는 물을 데우고 싶습니다.", "…Us? (He looks round. So do the others.) We've never decided anything. (After a moment.) I think — I'd like to heat some water.",
        effects=[flag("house_orders_given"), flag("house_told_wake"), {"type": "regard", "marks": ["freedom"]}, {"type": "xp", "add": 200}]))

# ── 이름의 책: 브루나가 소리 내 읽는다 ──
for did in ("camp_bruna_act1", "camp_bruna_act2", "camp_bruna_act3"):
    opt(did, "greet", O("[이름의 책] 읽어 줄 이름이 있어요.", "[Book of Names] There are names I'd like read.", "names", requires=["names:unread"]), 0)
    node(did, N("names", "(브루나가 묻지 않는다. 책을 받아 펴고, 종을 한 번 울린다. 하나씩 읽는다. 좋은 사람이었는지는 말하지 않는다. 이름과, 무엇을 하던 사람인지만. 다 읽으면 줄을 긋는다.) …됐어요. 이제 이건 당신만 아는 이름이 아니에요. 그게 장례예요. 별거 아니죠. 별거 아닌 걸 안 하면 별일이 돼요.",
        "(Bruna doesn't ask. He takes the book, opens it, rings the bell once, and reads them out one at a time. He doesn't say whether they were good people. Only the name, and what they did. When he's done he draws the lines through.) …There. Now you're not the only one who knows them. That's all a funeral is. It isn't much. It's when you skip it that it turns into something.",
        [E_("greet")], effects=[{"type": "names_rite"}]))

# ── 물듦과 맡긴 눈: 말이 달라진다 ──
opt("dream_garden_3", "greet", O("(손등이 식지 않는다) 당신이 준 걸 썼어요.", "(The back of your hand won't cool.) I used what you gave me.", "used", requires=["brand_used"]), 2)
node("dream_garden_3", N("used", "안다. 나도 거기 있었으니까. 쓰러지려던 그 한순간, 멈춘 건 너지만 붙든 건 나다. (빈손을 쥐었다 편다) 고맙다는 말은 하지 마라. 버릇이 된다.",
    "I know. I was there. In that instant when you should have fallen, it was you who stopped, but I who held. (He closes his empty hand, and opens it.) Don't thank me. It becomes a habit.", [E_("greet")]))
opt("dream_garden_4", "greet", O("(손등이 이제 밤에도 빛난다)", "(The back of your hand glows even with your eyes shut.)", "tint", requires=["brand_tinted"]), 2)
node("dream_garden_4", N("tint", "보기 좋구나. (당신의 손을 자기 손 옆에 나란히 둔다. 색이 같다.) 봐라. 이제 누가 누구 손인지 모르겠지.", "It suits you. (He lays your hand beside his. They're the same colour.) Look. You couldn't say now which is whose.", [E_("greet")]))
opt("camp_leonic_act2", "greet", O("그 눈, 돌려받는 길을 물어봤어요.", "I asked how to get that eye back.", "eye", requires=["leonic_paid_with_ally", "eye_lent"]), 3)
node("camp_leonic_act2", N("eye", "(모자챙을 만지던 손이 멎는다) …제가 가리킨 사람이 저한테 불을 건네줍니다. 매일 밤요. 어두워서 안 보이니까, 불 쪽에 앉겠다고. 화를 안 냅니다. 예의상이라도 내 줬으면 좋겠는데요.",
    "(Her hand stops on the brim of the hat.) …The one I pointed at hands me the lantern. Every night. Can't see in the dark, so they'd sooner sit by the fire, they say. They aren't angry. I wish they would be, as a courtesy if nothing else.", [E_("greet")]))

# ── 이름의 책에 적힐 사람들: 이야기 이름이 없어 죽어도 기록되지 않던 이들(칼레단의 '!dead_odric'은 켜지는 곳이 없었다) ──
for m, ids in {"calledan": "odric fence_ruka", "vartan_march": "odric mio_mother", "amber_fields": "ose per_neighbor feran mio mio_mother", "noonhold": "gav", "fallen_watch": "hamon",
               "ashbrook_vale": "hollow_boss tower_captain", "lent_market": "vello salome orven trick berge"}.items():
    for i in ids.split():
        spawn_set(m, i, {"story_id": i})
